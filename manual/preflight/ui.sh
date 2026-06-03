#!/bin/bash
# ESMP 部署前置 — TUI 公共 UI（纯 bash，可选 dialog/whiptail）

pf_ui_init() {
  if [ -z "${CUT:-}" ]; then
    CUT=$(tput cols 2>/dev/null || true)
  fi
  if [ -z "${CUT:-}" ]; then
    CUT=80
  fi
}

pf_line() {
  pf_ui_init
  printf '%*s\n' "${CUT}" '' | tr ' ' '-'
}

pf_title() {
  pf_line
  printf "\033[1;36m%s\033[0m\n" "$*"
  pf_line
}

pf_ok() { echo -e "\033[32m$*\033[0m"; }
pf_warn() { echo -e "\033[33m$*\033[0m"; }
pf_err() { echo -e "\033[31m$*\033[0m" >&2; }

pf_pause() {
  read -r -p "按 Enter 继续..." _ || true
}

pf_has_dialog() {
  command -v dialog >/dev/null 2>&1
}

pf_has_whiptail() {
  command -v whiptail >/dev/null 2>&1
}

# 数字菜单；选中项写入 REPLY
pf_menu() {
  local title="$1"
  shift
  local -a items=("$@")
  local i n=${#items[@]}

  if [ "${n}" -eq 0 ]; then
    pf_err "菜单为空"
    return 1
  fi

  while true; do
    pf_title "${title}"
    for i in $(seq 0 $((n - 1))); do
      printf "  [%d] %s\n" "$((i + 1))" "${items[$i]}"
    done
    echo
    read -r -p "请选择 [1-${n}, 0=返回]: " REPLY
    if [ "${REPLY}" = "0" ]; then
      return 1
    fi
    if [[ "${REPLY}" =~ ^[0-9]+$ ]] && [ "${REPLY}" -ge 1 ] && [ "${REPLY}" -le "${n}" ]; then
      REPLY="${REPLY}"
      return 0
    fi
    pf_warn "无效输入，请重试"
  done
}

pf_confirm() {
  local msg="$1"
  local ans
  read -r -p "${msg} [y/N]: " ans
  case "${ans}" in
  y|Y|yes|YES) return 0 ;;
  esac
  return 1
}

pf_run_step() {
  local name="$1"
  shift
  pf_warn ">>> ${name}"
  if "$@"; then
    pf_ok ">>> 完成: ${name}"
    return 0
  fi
  pf_err ">>> 失败: ${name}"
  return 1
}

# 在 set -u 下安全加载 variables/*.conf（backend.conf 含 JVM 拼装逻辑，验收等场景勿直接 source）
pf_load_conf() {
  local manual_dir="$1"
  shift
  local name u_was
  u_was=""
  case $- in *u*) u_was=1; set +u ;; esac
  for name in "$@"; do
    if [ -f "${manual_dir}/variables/${name}.conf" ]; then
      # shellcheck disable=SC1090
      . "${manual_dir}/variables/${name}.conf"
    else
      pf_err "缺少配置: variables/${name}.conf"
      [ -n "${u_was}" ] && set -u
      return 1
    fi
  done
  [ -n "${u_was}" ] && set -u
  return 0
}

# 读取 conf 中单行 KEY=value（避免 source backend.conf 触发 JAVA_OPT/JAVA 依赖）
pf_conf_var() {
  local file="$1" key="$2"
  grep -E "^${key}=" "${file}" 2>/dev/null | head -1 | cut -d= -f2- | sed 's/^[[:space:]]*//;s/[[:space:]]*$//'
}

# 判断是否为可用 IP/主机名（排除菜单序号 "1" 等误写入 LOCAL_SERVER_ADDRESS 的情况）
pf_is_valid_host() {
  local h="$1"
  [ -n "${h}" ] || return 1
  [[ "${h}" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]] && return 0
  [[ "${h}" =~ ^[a-zA-Z][a-zA-Z0-9._-]{2,}$ ]] && return 0
  return 1
}

# 从候选地址中取第一个合法值，最后兜底 127.0.0.1
pf_pick_host() {
  local c
  for c in "$@"; do
    if pf_is_valid_host "${c}"; then
      echo "${c}"
      return 0
    fi
  done
  echo "127.0.0.1"
}

# 控制台展示用本机地址（LOCAL_SERVER_ADDRESS 异常时从已回填的中间件地址推断）
pf_display_local_host() {
  pf_pick_host \
    "${LOCAL_SERVER_ADDRESS:-}" \
    "${NACOS_HOST:-}" \
    "${MYSQL_MASTER_HOST:-}" \
    "${REDIS_HOST:-}" \
    "$(hostname -I 2>/dev/null | awk '{print $1}')"
}

# 解析 CLUSTER_ARRAY_* 首节点，并与中间件地址合并兜底
pf_cluster_host() {
  local arr_name="$1"
  local host=""
  host="$(eval "echo \${${arr_name}[0]}")"
  pf_pick_host "${host}" "${NACOS_HOST:-}" "${MYSQL_MASTER_HOST:-}" "${REDIS_HOST:-}" "127.0.0.1"
}

# ES 是否部署在本机（远程 ES 时不应检查本机 elasticsearch.service）
pf_es_is_local() {
  local es_host="${1:-${ES_HOST:-127.0.0.1}}"
  local local_hint
  local_hint="$(pf_pick_host "${LOCAL_SERVER_ADDRESS:-}" "${NACOS_HOST:-}" "${MYSQL_MASTER_HOST:-}" "")"
  if [ -n "${local_hint}" ] && [ "${es_host}" = "${local_hint}" ]; then
    return 0
  fi
  if [ "${es_host}" = "127.0.0.1" ] || [ "${es_host}" = "localhost" ]; then
    return 0
  fi
  return 1
}
