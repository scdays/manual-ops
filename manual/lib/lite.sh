#!/bin/bash
#
# manual 轻量公共库（供 wait-*.sh、check-*.sh 等探测/屏障脚本使用）
# - 仅包含日志输出、加载 variables/*.conf、少量工具函数
# - 禁止 source public.sh（public.sh 含安装态逻辑，且与 set -u 易冲突）
#
# 用法：
#   SCRIPT_AB_PATH=$(readlink -f "$0")
#   BIN=${SCRIPT_AB_PATH%/*}
#   # shellcheck disable=SC1091
#   . "${BIN}/../lib/lite.sh"
#   lite_load_conf "${BIN}" public component mysql
#

# 兼容 set -u
CUT="${CUT:-}"

lite_init_cut() {
  if [ -z "${CUT:-}" ]; then
    CUT=$(tput cols 2>/dev/null || true)
  fi
  if [ -z "${CUT:-}" ]; then
    CUT=130
  fi
}

print_green() { echo -e "\033[32m$*\033[0m"; }
print_red() { echo -e "\033[31m$*\033[0m" >&2; }
print_yellow() { echo -e "\033[33m$*\033[0m"; }

print_default_minus() {
  local length="${1:-}" i
  lite_init_cut
  length="${length:-${CUT:-80}}"
  # 不用 seq|while 管道，避免 set -o pipefail 时静默退出
  for ((i = 0; i < length; i++)); do
    printf "\033[2m-\033[0m"
  done
  echo
}

# 与 backend/script/startup.sh stop() 同款等待动画：\ | / -
lite_waiting() {
  echo -en "\\"
  sleep 0.1
  echo -en "\b|"
  sleep 0.1
  echo -en "\b/"
  sleep 0.1
  echo -en "\b-"
  sleep 0.1
  echo -en "\b"
}

lite_spin_clear() {
  echo -en "\b \b"
}

lite_wait_spinner_ok() {
  lite_spin_clear
  printf "\033[32m%-8s\033[0m\n" "OK"
  printf "\033[?25h"
}

lite_wait_spinner_fail() {
  lite_spin_clear
  printf "\033[31m%-8s\033[0m\n" "FAIL"
  printf "\033[?25h"
}

# 超时/失败时输出详情（尝试执行一次检查命令并捕获 stderr）
lite_wait_fail_message() {
  local label="$1" max_try="$2" sleep_sec="$3"
  shift 3
  local err=""
  err="$("$@" 2>&1)" || true
  print_red "${label} 连接失败（已重试 ${max_try} 次，约 $((max_try * sleep_sec))s）"
  if [ -n "${err}" ]; then
    print_red "  原因: ${err}"
  fi
}

# 等待条件满足；控制台为 TTY 时显示旋转动画，否则仅周期性静默重试
# 用法：lite_wait_until "等待 MySQL [host:port]" max_try sleep_sec check_fn [args...]
lite_wait_until() {
  local label="$1" max_try="$2" sleep_sec="$3"
  shift 3
  local try=0

  if [ -t 1 ]; then
    printf "\033[33m%-64s\033[0m" "${label}"
    printf "\033[?25l"
    while ! "$@" >/dev/null 2>&1; do
      try=$((try + 1))
      if [ "${try}" -ge "${max_try}" ]; then
        lite_wait_spinner_fail
        lite_wait_fail_message "${label}" "${max_try}" "${sleep_sec}" "$@"
        return 1
      fi
      lite_waiting
      sleep "${sleep_sec}"
    done
    lite_wait_spinner_ok
    return 0
  fi

  while ! "$@" >/dev/null 2>&1; do
    try=$((try + 1))
    if [ "${try}" -ge "${max_try}" ]; then
      lite_wait_fail_message "${label}" "${max_try}" "${sleep_sec}" "$@"
      return 1
    fi
    sleep "${sleep_sec}"
  done
  print_green "${label} OK"
  return 0
}

lite_mysql_ping() {
  local mysql_exec
  mysql_exec="$(lite_mysql_client)" || return 1
  "${mysql_exec}" \
    -h"${MYSQL_MASTER_HOST}" -P"${MYSQL_MASTER_PORT}" \
    -u"${MYSQL_MASTER_USERNAME}" -p"${MYSQL_MASTER_PASSWORD}" \
    -e "SELECT 1"
}

lite_tcp_ping() {
  local host="$1" port="$2"
  (echo >"/dev/tcp/${host}/${port}") >/dev/null 2>&1
}

lite_http_ping() {
  curl -fsS "$1" >/dev/null 2>&1
}

# 从脚本所在目录定位 manual 根，再加载 variables/<name>.conf
# 参数：$1=脚本目录(如 .../manual/component)，其余为 conf 名（不含 .conf）
# 只读取 KEY=value，不 source（避免 backend.conf 内 JAVA -version 等副作用）
lite_conf_get() {
  local file="$1" key="$2"
  [ -f "${file}" ] || return 1
  grep -E "^[[:space:]]*${key}=" "${file}" 2>/dev/null | head -1 | cut -d= -f2- | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | tr -d '"'
}

lite_load_conf() {
  local script_bin="$1"
  shift
  local name conf_path manual_root u_was _rc
  manual_root=$(cd "${script_bin}/.." && pwd) || {
    print_red "[lite] 无法定位 manual 根目录: ${script_bin}"
    return 1
  }
  u_was=""
  case $- in *u*) u_was=1; set +u ;; esac
  for name in "$@"; do
    conf_path="${manual_root}/variables/${name}.conf"
    if [ ! -f "${conf_path}" ]; then
      [ -n "${u_was}" ] && set -u
      print_red "[lite] 配置文件不存在: ${conf_path}"
      return 1
    fi
    # shellcheck disable=SC1090
    if ! . "${conf_path}"; then
      _rc=$?
      [ -n "${u_was}" ] && set -u
      print_red "[lite] 加载失败: ${conf_path} (退出码 ${_rc})"
      return 1
    fi
  done
  [ -n "${u_was}" ] && set -u
  return 0
}

# 安装/探测脚本用：只加载 public.conf，并从 backend.conf 读取 BACKEND_DIR（不 source backend.conf）
lite_load_conf_install() {
  local script_bin="$1"
  local manual_root backend_conf
  manual_root=$(cd "${script_bin}/.." && pwd) || return 1
  backend_conf="${manual_root}/variables/backend.conf"
  if ! lite_load_conf "${script_bin}" public; then
    return 1
  fi
  if [ ! -f "${backend_conf}" ]; then
    print_red "[lite] 配置文件不存在: ${backend_conf}"
    return 1
  fi
  BACKEND_DIR="$(lite_conf_get "${backend_conf}" BACKEND_DIR)"
  if [ -z "${BACKEND_DIR}" ]; then
    print_red "[lite] backend.conf 中未找到 BACKEND_DIR"
    return 1
  fi
  export BACKEND_DIR
  CONTROL_MANUAL_DIR="${manual_root}"
  export CONTROL_MANUAL_DIR
  return 0
}

# 解析 mysql 客户端路径
lite_mysql_client() {
  local mysql_exec
  mysql_exec="$(command -v mysql 2>/dev/null || true)"
  if [ -z "${mysql_exec}" ] && [ -n "${CONTROL_PACKAGE_DIR:-}" ]; then
    mysql_exec="${CONTROL_PACKAGE_DIR}/mysql/bin/mysql"
  fi
  if [ -z "${mysql_exec}" ] || [ ! -x "${mysql_exec}" ]; then
    return 1
  fi
  echo "${mysql_exec}"
}

# 等待 MySQL 可连接
lite_wait_mysql() {
  local max_try="${1:-60}"
  local sleep_sec="${2:-2}"
  lite_wait_until "MySQL [${MYSQL_MASTER_HOST}:${MYSQL_MASTER_PORT}]" \
    "${max_try}" "${sleep_sec}" lite_mysql_ping
}

# TCP 端口探测（bash /dev/tcp）
lite_tcp_ready() {
  local host="$1" port="$2" max_try="${3:-60}" sleep_sec="${4:-2}"
  local try=0
  while ! (echo >"/dev/tcp/${host}/${port}") >/dev/null 2>&1; do
    try=$((try + 1))
    if [ "${try}" -ge "${max_try}" ]; then
      return 1
    fi
    sleep "${sleep_sec}"
  done
  return 0
}

# HTTP 探测
lite_http_ready() {
  local url="$1" max_try="${2:-60}" sleep_sec="${3:-2}"
  local try=0
  while ! curl -fsS "${url}" >/dev/null 2>&1; do
    try=$((try + 1))
    if [ "${try}" -ge "${max_try}" ]; then
      return 1
    fi
    sleep "${sleep_sec}"
  done
  return 0
}

# Nacos 登录并输出 accessToken
lite_nacos_token() {
  # Nacos 不同版本登录接口不完全一致：
  # - 旧版：/nacos/v1/auth/login
  # - 新版：/nacos/v1/auth/users/login
  local login_data="username=${NACOS_USERNAME}&password=${NACOS_PASSWORD}"
  local resp token url

  for url in \
    "http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/auth/login" \
    "http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/auth/users/login"; do
    resp="$(curl -s -X POST "${url}" -d "${login_data}" || true)"
    token="$(echo "${resp}" | sed -n 's/.*"accessToken"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"
    if [ -n "${token}" ]; then
      echo "${token}"
      return 0
    fi
  done

  return 1
}

# 检查服务是否在 Nacos 注册且 healthy
lite_nacos_service_healthy() {
  local service_name="$1"
  local token instances_url resp
  token="$(lite_nacos_token)" || return 1
  instances_url="http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/ns/instance/list?namespaceId=${NACOS_NAMESPACE}&groupName=${NACOS_ENV}&serviceName=${service_name}&accessToken=${token}"
  resp="$(curl -s "${instances_url}" || true)"
  echo "${resp}" | grep -q '"instanceId"' || return 1
  echo "${resp}" | grep -q '"healthy"[[:space:]]*:[[:space:]]*true' || return 1
  return 0
}

lite_init_cut
