#!/bin/bash
#
# 后端 Java 微服务启动屏障：等待依赖中间件就绪
# 控制台输出风格与 backend/script/startup.sh 停止等待一致（旋转动画 + OK）
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../lib/lite.sh"
lite_load_conf "${BIN}" public component mysql nacos

MAX_TRY=${MAX_TRY:-60}
SLEEP_SEC=${SLEEP_SEC:-2}

print_yellow "[wait-middleware] 开始等待中间件就绪（MAX_TRY=${MAX_TRY}, SLEEP_SEC=${SLEEP_SEC}）"

# MySQL
if ! lite_mysql_client >/dev/null 2>&1; then
  print_red "[wait-middleware] 找不到 mysql 客户端"
  exit 1
fi
lite_wait_mysql "${MAX_TRY}" "${SLEEP_SEC}" || {
  print_red "[wait-middleware] MySQL 就绪超时: ${MYSQL_MASTER_HOST}:${MYSQL_MASTER_PORT}"
  exit 1
}

# Nacos readiness
if ! lite_wait_until "Nacos [${NACOS_HOST}:${NACOS_PORT}]" "${MAX_TRY}" "${SLEEP_SEC}" \
    lite_http_ping "http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/console/health/readiness"; then
  print_red "[wait-middleware] Nacos readiness 超时"
  exit 1
fi

# Redis
if ! lite_wait_until "Redis [${REDIS_HOST}:${REDIS_PORT}]" "${MAX_TRY}" "${SLEEP_SEC}" \
    lite_tcp_ping "${REDIS_HOST}" "${REDIS_PORT}"; then
  print_red "[wait-middleware] Redis TCP 超时: ${REDIS_HOST}:${REDIS_PORT}"
  exit 1
fi

# Kafka
if [ -n "${KAFKA_HOSTS:-}" ]; then
  IFS=',' read -ra _kafka_items <<< "${KAFKA_HOSTS}"
  for item in "${_kafka_items[@]}"; do
    host="${item%%:*}"
    port="${item##*:}"
    if [ -z "${host}" ] || [ -z "${port}" ] || [ "${host}" = "${port}" ]; then
      print_red "[wait-middleware] KAFKA_HOSTS 格式无效: ${item}"
      exit 1
    fi
    if ! lite_wait_until "Kafka [${host}:${port}]" "${MAX_TRY}" "${SLEEP_SEC}" \
        lite_tcp_ping "${host}" "${port}"; then
      print_red "[wait-middleware] Kafka TCP 超时: ${host}:${port}"
      exit 1
    fi
  done
else
  if ! lite_wait_until "Kafka [127.0.0.1:${KAFKA_PORT}]" "${MAX_TRY}" "${SLEEP_SEC}" \
      lite_tcp_ping "127.0.0.1" "${KAFKA_PORT}"; then
    print_red "[wait-middleware] Kafka TCP 超时: 127.0.0.1:${KAFKA_PORT}"
    exit 1
  fi
fi

# Elasticsearch
_es_host="${ES_HOST:-127.0.0.1}"
_es_port="${ES_HTTP_PORT:-9200}"
if ! lite_wait_until "Elasticsearch TCP [${_es_host}:${_es_port}]" "${MAX_TRY}" "${SLEEP_SEC}" \
    lite_tcp_ping "${_es_host}" "${_es_port}"; then
  print_red "[wait-middleware] ES TCP 超时: ${_es_host}:${_es_port}"
  exit 1
fi
if ! lite_wait_until "Elasticsearch 健康 [${_es_host}:${_es_port}]" "${MAX_TRY}" "${SLEEP_SEC}" \
    lite_http_ping "http://${_es_host}:${_es_port}/_cluster/health?wait_for_status=yellow&timeout=1s"; then
  print_red "[wait-middleware] ES health 超时"
  exit 1
fi

# MinIO
_minio_hosts="${MINIO_HOSTS:-127.0.0.1}"
_minio_port="${MINIO_PORT:-9000}"
for host in ${_minio_hosts}; do
  if ! lite_wait_until "MinIO [${host}:${_minio_port}]" "${MAX_TRY}" "${SLEEP_SEC}" \
      lite_tcp_ping "${host}" "${_minio_port}"; then
    print_red "[wait-middleware] MinIO TCP 超时: ${host}:${_minio_port}"
    exit 1
  fi
done

print_green "[wait-middleware] 中间件已就绪，允许启动后端服务"
