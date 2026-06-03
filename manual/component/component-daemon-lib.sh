#!/bin/bash
#
# 中间件 systemd / init.d 随机启动与启停 — 公共定义
# 供 daemon-service.sh、daemon-startup.sh 引用
#

# shellcheck disable=SC2034
COMP_DAEMON_LIST=(
  "02:zookeeper:ZOOKEEPER:systemd"
  "03:kafka:KAFKA:systemd"
  "04:elasticsearch:ELASTICSEARCH:systemd"
  "05:mysql:MYSQL:systemd"
  "06:redis:REDIS:initd"
  "07:nacos:NACOS:systemd"
  "08:minio:MINIO:systemd"
)

# 批量启动/停止顺序（依赖：MySQL→Nacos，Zookeeper→Kafka）
COMP_START_ORDER=(mysql zookeeper elasticsearch redis kafka nacos minio)
COMP_STOP_ORDER=(minio nacos kafka redis elasticsearch zookeeper mysql)

_COMP_DAEMON_LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC1091
if [ -f "${_COMP_DAEMON_LIB_DIR}/../lib/daemon-ui.sh" ]; then
  . "${_COMP_DAEMON_LIB_DIR}/../lib/daemon-ui.sh"
fi

comp_cluster_array_var() {
  echo "CLUSTER_ARRAY_${1}"
}

# 根据组件短名（zookeeper）查安装脚本序号（02）
comp_find_id_for_script() {
  local name="$1" entry
  for entry in "${COMP_DAEMON_LIST[@]}"; do
    comp_parse_entry "${entry}"
    if [ "${comp_script}" = "${name}" ]; then
      echo "${comp_id}"
      return 0
    fi
  done
  return 1
}

# 实际路径：component/02.zookeeper.sh（与 playbook/component.sh 一致）
comp_script_path() {
  local script="$1" id
  id="$(comp_find_id_for_script "${script}")"
  if [ -n "${id}" ]; then
    echo "${CONTROL_MANUAL_DIR}/component/${id}.${script}.sh"
  else
    echo "${CONTROL_MANUAL_DIR}/component/${script}.sh"
  fi
}

comp_is_local_node() {
  local cluster_key="$1"
  local varname arr=() ip
  varname="$(comp_cluster_array_var "${cluster_key}")"
  arr=($(eval echo '${'"${varname}"'[@]}'))
  for ip in "${arr[@]}"; do
    if [ "${ip}" = "${LOCAL_SERVER_ADDRESS}" ]; then
      return 0
    fi
  done
  return 1
}

# 解析 COMP_DAEMON_LIST 条目 → 设置全局 comp_id comp_script comp_label comp_type comp_cluster
comp_parse_entry() {
  local entry="$1"
  comp_id="${entry%%:*}"
  local rest="${entry#*:}"
  comp_script="${rest%%:*}"
  rest="${rest#*:}"
  comp_cluster="${rest%%:*}"
  comp_type="${rest#*:}"
  comp_label="${comp_script}"
}

# preflight 等场景可能未 source component.conf（set -u 下 REDIS_PORT 未定义）
comp_load_daemon_vars() {
  if [ -n "${REDIS_PORT:-}" ]; then
    return 0
  fi
  local cf="${_COMP_DAEMON_LIB_DIR}/../variables/component.conf"
  REDIS_PORT=6379
  if [ ! -f "${cf}" ]; then
    return 0
  fi
  if [ -f "${_COMP_DAEMON_LIB_DIR}/../lib/lite.sh" ]; then
    # shellcheck disable=SC1091
    . "${_COMP_DAEMON_LIB_DIR}/../lib/lite.sh"
    REDIS_PORT="$(lite_conf_get "${cf}" REDIS_PORT)"
  fi
  REDIS_PORT="${REDIS_PORT:-6379}"
}

comp_unit_id() {
  local script="$1" type="$2"
  case "${type}" in
  systemd)
    echo "${script}.service"
    ;;
  initd)
    comp_load_daemon_vars
    echo "redis_${REDIS_PORT}"
    ;;
  *)
    echo "${script}"
    ;;
  esac
}

comp_run_script_opt() {
  local script="$1" opt="$2"
  local path
  path="$(comp_script_path "${script}")"
  if [ ! -f "${path}" ]; then
    print_red "脚本不存在: ${path}"
    return 1
  fi
  bash "${path}" "${opt}"
}

# daemon-reload（带超时，避免 unit 变更后 enable 卡住）
comp_systemctl_daemon_reload() {
  local rc=0 out=""
  if command -v timeout >/dev/null 2>&1; then
    out="$(timeout 120 systemctl daemon-reload 2>&1)" || rc=$?
  else
    out="$(systemctl daemon-reload 2>&1)" || rc=$?
  fi
  if [ -n "${out}" ]; then
    echo "${out}" | grep -v "changed on disk" | grep -v "^$" || true
  fi
  if [ "${rc}" -eq 124 ]; then
    print_yellow "systemctl daemon-reload 超时(120s)，请稍后手动执行"
    return 1
  fi
  return 0
}

# 单组件：-r → daemon-reload → 短暂等待 → -en
comp_regen_and_enable_one() {
  local script="$1"
  if ! comp_run_script_opt "${script}" "-r"; then
    return 1
  fi
  comp_systemctl_daemon_reload || true
  sleep 1
  if ! comp_run_script_opt "${script}" "-en"; then
    return 1
  fi
  return 0
}

comp_unit_active() {
  local unit="$1" type="$2"
  case "${type}" in
  systemd)
    systemctl is-active --quiet "${unit}" 2>/dev/null
    ;;
  initd)
    service "${unit}" status >/dev/null 2>&1
    ;;
  *)
    return 1
    ;;
  esac
}

comp_unit_enabled() {
  local unit="$1" type="$2"
  case "${type}" in
  systemd)
    systemctl is-enabled --quiet "${unit}" 2>/dev/null
    ;;
  initd)
    chkconfig --list "${unit}" >/dev/null 2>&1
    ;;
  *)
    return 1
    ;;
  esac
}

comp_systemctl_cmd() {
  local script="$1" type="$2" cmd="$3"
  local unit
  unit="$(comp_unit_id "${script}" "${type}")"
  case "${type}" in
  systemd)
    systemctl "${cmd}" "${unit}"
    ;;
  initd)
    case "${cmd}" in
    start|stop|restart|status)
      service "${unit}" "${cmd}"
      ;;
    *)
      print_red "init.d 不支持: ${cmd}"
      return 1
      ;;
    esac
    ;;
  *)
    print_red "未知类型: ${type}"
    return 1
    ;;
  esac
}

# 按启动/停止顺序排序已选 comp_script 名称
comp_sort_selected() {
  local mode="$1"
  shift
  local -a selected=("$@")
  local -a order=()
  local -a out=()
  local item s found

  if [ "${mode}" = "start" ]; then
    order=("${COMP_START_ORDER[@]}")
  else
    order=("${COMP_STOP_ORDER[@]}")
  fi

  for item in "${order[@]}"; do
    for s in "${selected[@]}"; do
      if [ "${s}" = "${item}" ]; then
        out+=("${s}")
      fi
    done
  done
  for s in "${selected[@]}"; do
    found=0
    for item in "${out[@]}"; do
      [ "${item}" = "${s}" ] && found=1 && break
    done
    [ "${found}" -eq 0 ] && out+=("${s}")
  done
  echo "${out[@]}"
}

comp_wait_before_start() {
  local script="$1"
  case "${script}" in
  nacos)
    local ws="${CONTROL_MANUAL_DIR}/component/wait-mysql.sh"
    if [ -x "${ws}" ]; then
      print_yellow "Nacos 启动前等待 MySQL..."
      bash "${ws}" || return 1
    fi
    ;;
  kafka)
    local zp="${CONTROL_MANUAL_DIR}/component/02.zookeeper.sh"
    if [ -x "${zp}" ] && ! comp_unit_active "zookeeper.service" "systemd"; then
      print_yellow "Kafka 启动前尝试启动 Zookeeper..."
      bash "${zp}" -t || print_yellow "Zookeeper 未就绪，Kafka 可能启动失败"
    fi
    ;;
  esac
  return 0
}

comp_list_daemon_components() {
  comp_print_component_menu >/dev/null
  echo "${COMP_MENU_COUNT:-0}"
}

comp_print_component_table_header() {
  if declare -F daemon_ui_component_table_header >/dev/null 2>&1; then
    daemon_ui_component_table_header
    return 0
  fi
  printf "\033[1m%-4s\033[0m" "序号"
  printf "\033[1m%-24s\033[0m" "组件"
  printf "\033[1m%-10s\033[0m" "类型"
  printf "\033[1m%-26s\033[0m" "服务/UNIT"
  printf "\033[1m%-12s\033[0m" "运行"
  printf "\033[1m%s\033[0m\n" "随机启动"
  if declare -F print_default_minus >/dev/null 2>&1; then
    print_default_minus
  else
    printf '%*s\n' 80 '' | tr ' ' '-'
  fi
}

# MySQL unit 为 Type=oneshot，systemd 可能 active 但 socket 未就绪
comp_mysql_socket_ready() {
  local sock="/opt/storage/mysql/data/mysql.sock"
  local cf="${_COMP_DAEMON_LIB_DIR}/../variables/component.conf"
  if [ -f "${cf}" ] && [ -f "${_COMP_DAEMON_LIB_DIR}/../lib/lite.sh" ]; then
    # shellcheck disable=SC1091
    . "${_COMP_DAEMON_LIB_DIR}/../lib/lite.sh"
    local vd
    vd="$(lite_conf_get "${cf}" VAR_DIR)"
    [ -n "${vd}" ] && sock="${vd}/mysql/data/mysql.sock"
  fi
  [ -S "${sock}" ] && { pgrep -x mysqld >/dev/null 2>&1 || pgrep -x mysqld_safe >/dev/null 2>&1; }
}

# 本机已分配且可 daemon 管理的组件是否已在运行
comp_component_is_active() {
  local want="$1" entry type unit
  comp_load_daemon_vars
  for entry in "${COMP_DAEMON_LIST[@]}"; do
    comp_parse_entry "${entry}"
    if [ "${comp_script}" != "${want}" ]; then
      continue
    fi
    if ! comp_is_local_node "${comp_cluster}"; then
      return 1
    fi
    if [ "${comp_script}" = "mysql" ]; then
      comp_mysql_socket_ready
      return $?
    fi
    type="${comp_type}"
    unit="$(comp_unit_id "${comp_script}" "${type}")"
    comp_unit_active "${unit}" "${type}"
    return $?
  done
  return 1
}

comp_print_component_menu() {
  local entry c=0 u unit active enabled header_printed=0
  declare -g -a comp_menu_array
  comp_menu_array=()

  comp_load_daemon_vars

  for entry in "${COMP_DAEMON_LIST[@]}"; do
    comp_parse_entry "${entry}"
    if ! comp_is_local_node "${comp_cluster}"; then
      continue
    fi
    if [ "${header_printed}" -eq 0 ]; then
      comp_print_component_table_header
      header_printed=1
    fi
    unit="$(comp_unit_id "${comp_script}" "${comp_type}")"
    if comp_unit_active "${unit}" "${comp_type}"; then
      active="active"
    else
      active="inactive"
    fi
    if comp_unit_enabled "${unit}" "${comp_type}"; then
      enabled="enabled"
    else
      enabled="disabled"
    fi
    u=$((c + 1))
    printf "\033[1m%-4s\033[0m" "${u}."
    printf "\033[32m%-24s\033[0m" "[${comp_label}]"
    printf "%-10s" "${comp_type}"
    printf "%-26s" "${unit}"
    if [ "${active}" = "active" ]; then
      printf "\033[32m%-12s\033[0m" "${active}"
    else
      printf "\033[31m%-12s\033[0m" "${active}"
    fi
    if [ "${enabled}" = "enabled" ]; then
      printf "\033[32m%s\033[0m\n" "${enabled}"
    else
      printf "\033[33m%s\033[0m\n" "${enabled}"
    fi
    comp_menu_array[$u]="${comp_script}:${comp_type}:${comp_cluster}"
    c=$((c + 1))
  done
  echo
  COMP_MENU_COUNT=${c}
}

comp_resolve_selection() {
  local ids="$1"
  local -a selected_scripts=()
  local i

  for i in ${ids}; do
    if [ "${i}" -eq 0 ]; then
      for idx in "${!comp_menu_array[@]}"; do
        selected_scripts+=("${comp_menu_array[$idx]%%:*}")
      done
      break
    elif [[ -n "${comp_menu_array[$i]:-}" ]]; then
      selected_scripts+=("${comp_menu_array[$i]%%:*}")
    fi
  done
  echo "${selected_scripts[@]}"
}
