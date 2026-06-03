#!/bin/bash
# 部署验收（P0）

pf_check_port() {
  local host="$1" port="$2" label="$3"
  if (echo >"/dev/tcp/${host}/${port}") >/dev/null 2>&1; then
    pf_ok "[OK] ${label} ${host}:${port}"
    return 0
  fi
  pf_err "[FAIL] ${label} ${host}:${port}"
  return 1
}

pf_check_systemd() {
  local unit="$1"
  if systemctl is-active --quiet "${unit}" 2>/dev/null; then
    pf_ok "[OK] systemd active: ${unit}"
    return 0
  fi
  pf_warn "[--] systemd inactive: ${unit}"
  return 1
}

pf_verify_pipeline() {
  local manual_dir="$1"
  local ok=0 fail=0

  pf_title "步骤 3/3 · 部署验收"

  pf_load_conf "${manual_dir}" public component mysql nacos || return 1
  # shellcheck disable=SC1091
  . "${manual_dir}/lib/lite.sh"
  BACKEND_DIR="$(pf_conf_var "${manual_dir}/variables/backend.conf" BACKEND_DIR)"
  BACKEND_DIR="${BACKEND_DIR:-/opt/backend}"

  pf_warn "--- 端口 / 进程 ---"
  pf_check_port "${MYSQL_MASTER_HOST:-127.0.0.1}" "${MYSQL_MASTER_PORT:-3306}" "MySQL" && ok=$((ok + 1)) || fail=$((fail + 1))
  pf_check_port "${REDIS_HOST:-127.0.0.1}" "${REDIS_PORT:-6379}" "Redis" && ok=$((ok + 1)) || fail=$((fail + 1))
  pf_check_port "${NACOS_HOST:-127.0.0.1}" "${NACOS_PORT:-8848}" "Nacos" && ok=$((ok + 1)) || fail=$((fail + 1))
  pf_check_port "$(pf_cluster_first_host CLUSTER_ARRAY_ZOOKEEPER)" "${ZOOKEEPER_PORT:-2181}" "Zookeeper" && ok=$((ok + 1)) || fail=$((fail + 1))

  if [ -n "${KAFKA_HOSTS:-}" ]; then
    IFS=',' read -ra _kafka_items <<< "${KAFKA_HOSTS}"
    for _item in "${_kafka_items[@]}"; do
      _host="${_item%%:*}"
      _port="${_item##*:}"
      if [ -z "${_host}" ] || [ -z "${_port}" ] || [ "${_host}" = "${_port}" ]; then
        pf_err "[FAIL] Kafka KAFKA_HOSTS 格式无效: ${_item}"
        fail=$((fail + 1))
        continue
      fi
      pf_check_port "${_host}" "${_port}" "Kafka" && ok=$((ok + 1)) || fail=$((fail + 1))
    done
  else
    pf_check_port "$(pf_cluster_first_host CLUSTER_ARRAY_KAFKA)" "${KAFKA_PORT:-9092}" "Kafka" && ok=$((ok + 1)) || fail=$((fail + 1))
  fi

  _es_host="$(pf_pick_host "${ES_HOST:-}" "$(pf_cluster_host CLUSTER_ARRAY_ELASTICSEARCH)")"
  pf_check_port "${_es_host}" "${ES_HTTP_PORT:-9200}" "Elasticsearch" && ok=$((ok + 1)) || fail=$((fail + 1))

  for _host in ${MINIO_HOSTS:-127.0.0.1}; do
    pf_check_port "${_host}" "${MINIO_PORT:-9000}" "MinIO" && ok=$((ok + 1)) || fail=$((fail + 1))
  done

  pf_warn "--- systemd 中间件 ---"
  for u in mysql.service redis nacos.service zookeeper.service elasticsearch.service kafka.service minio.service; do
    case "${u}" in
    redis)
      if service "redis_${REDIS_PORT:-6379}" status >/dev/null 2>&1; then
        pf_ok "[OK] init.d active: redis_${REDIS_PORT:-6379}"
        ok=$((ok + 1))
      else
        pf_warn "[--] redis_${REDIS_PORT:-6379} inactive"
        fail=$((fail + 1))
      fi
      ;;
    elasticsearch.service)
      if pf_es_is_local "${_es_host}"; then
        pf_check_systemd "${u}" && ok=$((ok + 1)) || fail=$((fail + 1))
      else
        pf_ok "[SKIP] elasticsearch.service（ES 在 ${_es_host}，非本节点）"
        ok=$((ok + 1))
      fi
      ;;
    *)
      pf_check_systemd "${u}" && ok=$((ok + 1)) || fail=$((fail + 1))
      ;;
    esac
  done

  pf_warn "--- 中间件屏障 wait-middleware ---"
  if bash "${manual_dir}/backend/wait-middleware.sh"; then
    pf_ok "[OK] wait-middleware 通过"
    ok=$((ok + 1))
  else
    pf_err "[FAIL] wait-middleware 未通过"
    fail=$((fail + 1))
  fi

  pf_warn "--- 后端 unit 抽样 ---"
  local backend_dir="${BACKEND_DIR}"
  local svc n=0
  if [ -d "${backend_dir}" ]; then
    for svc_dir in "${backend_dir}"/*; do
      [ -d "${svc_dir}" ] || continue
      svc=$(basename "${svc_dir}")
      [ -x "${svc_dir}/startup.sh" ] || continue
      n=$((n + 1))
      if [ "${n}" -gt 3 ]; then
        break
      fi
      if systemctl is-enabled --quiet "java_app-${svc}.service" 2>/dev/null; then
        pf_ok "[OK] enabled: java_app-${svc}.service"
        ok=$((ok + 1))
      else
        pf_warn "[--] 未 enable: java_app-${svc}.service"
        fail=$((fail + 1))
      fi
    done
  fi
  if [ "${n}" -eq 0 ]; then
    pf_warn "未找到已部署的后端服务目录"
  fi

  pf_line
  if ! pf_is_valid_host "${LOCAL_SERVER_ADDRESS:-}"; then
    pf_warn "提示: variables/public.conf 中 LOCAL_SERVER_ADDRESS=${LOCAL_SERVER_ADDRESS:-空} 不是合法 IP，建议运行 playbook/variables.sh -l 修正"
  fi
  if [ "${fail}" -eq 0 ]; then
    pf_ok "验收通过（${ok} 项 OK）— 可继续安装业务平台"
  else
    pf_warn "验收完成：${ok} 项 OK，${fail} 项需处理（可在「高级 · 启停/日志」排查）"
  fi

  local report="/opt/backend_backend/daemon-service/preflight-verify-$(date +%Y%m%d%H%M%S).txt"
  mkdir -p "$(dirname "${report}")"
  {
    echo "preflight verify $(date)"
    echo "host: ${LOCAL_SERVER_ADDRESS:-}"
    echo "ok=${ok} fail=${fail}"
  } >"${report}"
  pf_ok "报告: ${report}"
  return 0
}

pf_verify_menu() {
  pf_verify_pipeline "${MANUAL_DIR}"
  pf_pause
}
