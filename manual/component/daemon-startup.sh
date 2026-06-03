#!/bin/bash
#
# 基于 systemd / init.d 的中间件生命周期管理
# - 本机已分配组件（CLUSTER_ARRAY_*）启停/重启/状态
# - 批量启动按依赖顺序：MySQL → Zookeeper → … → Nacos → MinIO
#
# 非交互示例：
#   ./daemon-startup.sh -o 0 -s 0          # 按顺序启动全部
#   ./daemon-startup.sh -o 2 -s "3 5"      # 停止指定组件
#

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../variables/public.conf"
. "${BIN}/../variables/component.conf"
. "${BIN}/../public.sh"
. "${BIN}/component-daemon-lib.sh"

OPTION=""
CLI_COMP_IDS=""
START_INTERVAL=${START_INTERVAL:-5}

declare -a comp_menu_array
declare -a selected_scripts=()

fun_print_usage() {
  printf "\033[33mUSAGE: $0 [-o 0-start|1-restart|2-stop|3-status] [-s \"1 2\"|0-全部]\033[0m\n"
  printf "\033[33mENV : START_INTERVAL=%s（组件间间隔秒数）\033[0m\n" "${START_INTERVAL}"
  printf "\033[33mTIP : systemd 组件 unit 名为 <组件>.service；Redis 为 redis_<端口>\033[0m\n"
}

fun_shift() {
  while getopts ":o:s:h" opt; do
    case $opt in
    o)
      if [[ "${OPTARG}" =~ ^[0-3]$ ]]; then
        OPTION=$OPTARG
      else
        print_red "无效 -o 选项: ${OPTARG}"
        exit 2
      fi
      ;;
    s) CLI_COMP_IDS=$OPTARG ;;
    h)
      fun_print_usage
      exit 0
      ;;
    ?)
      print_red "无效选项: -${OPTARG}"
      fun_print_usage
      exit 2
      ;;
    esac
  done
}

fun_shift "$@"

count=$(comp_list_daemon_components)
comp_print_component_menu
if [ "${count}" -eq 0 ]; then
  print_red "本机 ${LOCAL_SERVER_ADDRESS} 未分配任何可管理的中间件组件"
  exit 1
fi

if [ -n "${CLI_COMP_IDS}" ]; then
  comp_id=${CLI_COMP_IDS}
  print_yellow "非交互模式，已选序号: [${comp_id}]"
else
  print_default_minus
  printf "\033[1m%s\033[0m" "请输入组件序号 [0-选择全部]:"
  read -r comp_id
  printf "\033[1m\n%s\033[0m\n" "已选择序号: [${comp_id}]"
fi

read -r -a selected_scripts <<< "$(comp_resolve_selection "${comp_id}")"
if [ ${#selected_scripts[@]} -eq 0 ]; then
  print_red "未选择任何组件"
  exit 1
fi

if [ -z "${OPTION}" ]; then
  print_default_minus
  echo "请选择操作:"
  echo "  0. 启动（start）"
  echo "  1. 重启（restart）"
  echo "  2. 停止（stop）"
  echo "  3. 状态（status）"
  print_default_minus
  printf "\033[1m%s\033[0m" "请输入操作序号 [0-3]:"
  read -r OPTION
fi

case "${OPTION}" in
0|1|2|3) ;;
*)
  print_red "无效操作: ${OPTION}"
  exit 2
  ;;
esac

show_action_name() {
  case "$1" in
  0) echo "启动" ;;
  1) echo "重启" ;;
  2) echo "停止" ;;
  3) echo "状态" ;;
  esac
}

comp_type_for_script() {
  local script="$1" entry
  for entry in "${COMP_DAEMON_LIST[@]}"; do
    comp_parse_entry "${entry}"
    if [ "${comp_script}" = "${script}" ]; then
      echo "${comp_type}"
      return 0
    fi
  done
  echo "systemd"
}

comp_label_for_script() {
  local script="$1" entry
  for entry in "${COMP_DAEMON_LIST[@]}"; do
    comp_parse_entry "${entry}"
    if [ "${comp_script}" = "${script}" ]; then
      echo "${comp_label}"
      return 0
    fi
  done
  echo "${script}"
}

run_one() {
  local script="$1" cmd="$2"
  local type unit
  type="$(comp_type_for_script "${script}")"
  unit="$(comp_unit_id "${script}" "${type}")"

  if [ "${cmd}" = "start" ] || [ "${cmd}" = "restart" ]; then
    comp_wait_before_start "${script}" || return 1
  fi

  print_yellow "[${cmd}] ${script} → ${unit}"
  if comp_systemctl_cmd "${script}" "${type}" "${cmd}"; then
    print_green "[${cmd}] ${script} OK"
    return 0
  fi
  print_red "[${cmd}] ${script} 失败"
  return 1
}

op_status() {
  local script type unit active enabled label
  comp_print_component_table_header
  for script in "${selected_scripts[@]}"; do
    type="$(comp_type_for_script "${script}")"
    label="$(comp_label_for_script "${script}")"
    unit="$(comp_unit_id "${script}" "${type}")"
    if comp_unit_active "${unit}" "${type}"; then
      active="active"
    else
      active="inactive"
    fi
    if comp_unit_enabled "${unit}" "${type}"; then
      enabled="enabled"
    else
      enabled="disabled"
    fi
    daemon_ui_component_status_row "${label}" "${type}" "${unit}" "${active}" "${enabled}"
  done
  echo
}

run_ordered() {
  local cmd="$1" mode ok=0 fail=0 first=1
  local -a ordered=()
  local script

  if [ "${cmd}" = "start" ] || [ "${cmd}" = "restart" ]; then
    mode="start"
  else
    mode="stop"
  fi

  read -r -a ordered <<< "$(comp_sort_selected "${mode}" "${selected_scripts[@]}")"

  print_yellow "操作: $(show_action_name "${OPTION}") | 顺序: ${ordered[*]}"
  for script in "${ordered[@]}"; do
    if [ "${first}" -eq 0 ] && [ "${START_INTERVAL:-0}" -gt 0 ] 2>/dev/null; then
      sleep "${START_INTERVAL}"
    fi
    first=0
    if run_one "${script}" "${cmd}"; then
      ok=$((ok + 1))
    else
      fail=$((fail + 1))
    fi
  done
  print_default_minus
  printf "完成: "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

print_yellow "操作: $(show_action_name "${OPTION}") | 组件: ${selected_scripts[*]}"

case "${OPTION}" in
0)
  run_ordered start
  ;;
1)
  run_ordered restart
  ;;
2)
  run_ordered stop
  ;;
3)
  op_status
  ;;
esac
