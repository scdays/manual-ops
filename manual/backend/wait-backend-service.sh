#!/bin/bash
#
# 等待指定后端 Java 服务进程就绪（标准 startup.sh 或 legacy start.sh 部署）
# 用法: wait-backend-service.sh tools-admin
# 环境: MAX_TRY=120 SLEEP_SEC=2 WAIT_VERBOSE=1 可加大超时或打印等待进度
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0" 2>/dev/null || readlink "$0" 2>/dev/null || echo "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../lib/lite.sh"
if ! lite_load_conf_install "${BIN}"; then
  print_red "[wait-backend-service] 配置加载失败"
  exit 1
fi
# shellcheck disable=SC1091
. "${BIN}/legacy-java-app.sh"

DEP_SVC="${1:-}"
MAX_TRY="${MAX_TRY:-120}"
SLEEP_SEC="${SLEEP_SEC:-2}"
WAIT_VERBOSE="${WAIT_VERBOSE:-0}"

if [ -z "${DEP_SVC}" ]; then
  print_red "用法: wait-backend-service.sh <服务名>  例: wait-backend-service.sh tools-admin"
  exit 2
fi

# 与 daemon-startup.sh java_service_pid 一致
_backend_java_pid() {
  local svc="$1"
  local dir="${BACKEND_DIR}/${svc}"
  local jar_name pid f

  if legacy_java_app_is "${svc}"; then
    legacy_java_app_pid "${svc}" 2>/dev/null && return 0
    return 1
  fi

  for f in "${dir}/${svc}-"*.jar "${dir}/lib/${svc}-"*.jar "${dir}"/*.jar; do
    [ -f "${f}" ] || continue
    jar_name=$(basename "${f}")
    pid=$(ps -ef 2>/dev/null | grep -v grep | grep '[j]ava' | grep -F "${jar_name}" | awk '{print $2}' | head -1)
    [ -n "${pid}" ] && echo "${pid}" && return 0
  done

  pid=$(ps -ef 2>/dev/null | grep -v grep | grep '[j]ava' | grep -F "${dir}/" | grep '\.jar' | awk '{print $2}' | head -1)
  [ -n "${pid}" ] && echo "${pid}" && return 0

  pid=$(pgrep -f "${BACKEND_DIR}/${svc}.*\\.jar" 2>/dev/null | head -1)
  [ -n "${pid}" ] && echo "${pid}"
}

wait_dep_pid() {
  local pid
  pid="$(_backend_java_pid "${DEP_SVC}" 2>/dev/null || true)"
  [ -n "${pid}" ] && [ -d "/proc/${pid}" ]
}

_wait_diagnose() {
  local dir="${BACKEND_DIR}/${DEP_SVC}"
  print_yellow "── 排查 ${DEP_SVC} ──"
  if [ ! -d "${dir}" ]; then
    print_red "  目录不存在: ${dir}"
  else
    print_yellow "  目录: ${dir}"
    ls -la "${dir}"/*.jar "${dir}"/lib/*.jar 2>/dev/null | head -5 | sed 's/^/    /' || print_yellow "    (未找到 jar)"
  fi
  print_yellow "  Java 进程（含 ${DEP_SVC}）:"
  ps -ef 2>/dev/null | grep '[j]ava' | grep -F "${DEP_SVC}" | head -3 | sed 's/^/    /' || print_yellow "    (无)"
  print_yellow "  可先启动: cd ${CONTROL_MANUAL_DIR:-}/backend && ./daemon-startup.sh -o 0 -s <tools-admin序号>"
  print_yellow "  或: systemctl start java_app-${DEP_SVC}.service"
}

# TTY：旋转等待；每 15 次重试可选提示
if [ -t 1 ]; then
  try=0
  printf "\033[33m%-64s\033[0m" "后端依赖 [${DEP_SVC}]"
  printf "\033[?25l"
  while ! wait_dep_pid; do
    try=$((try + 1))
    if [ "${try}" -ge "${MAX_TRY}" ]; then
      lite_wait_spinner_fail
      printf "\033[?25h\n"
      _wait_diagnose
      print_red "后端依赖未就绪: ${DEP_SVC}（已等待约 $((MAX_TRY * SLEEP_SEC))s）"
      exit 1
    fi
    if [ "${WAIT_VERBOSE}" = "1" ] && [ $((try % 15)) -eq 0 ]; then
      printf "\n"
      print_yellow "  仍在等待 ${DEP_SVC} ... ${try}/${MAX_TRY}（请先启动 tools-admin）"
      printf "\033[33m%-64s\033[0m" "后端依赖 [${DEP_SVC}]"
    fi
    lite_waiting
    sleep "${SLEEP_SEC}"
  done
  lite_wait_spinner_ok
else
  if ! lite_wait_until "后端依赖 [${DEP_SVC}]" "${MAX_TRY}" "${SLEEP_SEC}" wait_dep_pid; then
    _wait_diagnose
    exit 1
  fi
fi

pid="$(_backend_java_pid "${DEP_SVC}" 2>/dev/null || true)"
print_green "[wait-backend-service] ${DEP_SVC} 已就绪 pid=${pid}"
