#!/bin/bash
#
# 前端（nginx）日常启停（systemd）
#
# 非交互示例：
#   ./daemon-startup.sh -o 0          # start
#   ./daemon-startup.sh -o 3          # status
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../variables/public.conf"
# shellcheck disable=SC1091
. "${BIN}/../public.sh"

UNIT="nginx.service"
# 0-start 1-restart 2-stop 3-status
OPTION=""

usage() {
  printf "\033[33mUSAGE: $0 [-o 0-start|1-restart|2-stop|3-status]\033[0m\n"
}

while getopts ":o:h" opt; do
  case "${opt}" in
    o)
      if [[ "${OPTARG}" =~ ^[0-3]$ ]]; then
        OPTION="${OPTARG}"
      else
        print_red "无效 -o 选项: ${OPTARG}"
        exit 2
      fi
      ;;
    h)
      usage
      exit 0
      ;;
    ?)
      print_red "无效选项: -${OPTARG}"
      usage
      exit 2
      ;;
  esac
done

show_action_name() {
  case "$1" in
    0) echo "启动" ;;
    1) echo "重启" ;;
    2) echo "停止" ;;
    3) echo "状态" ;;
  esac
}

run_cmd() {
  local cmd="$1"
  if [ "${cmd}" = "status" ]; then
    systemctl status "${UNIT}" || true
    return 0
  fi
  print_yellow "[${cmd}] systemctl ${cmd} ${UNIT}"
  if systemctl "${cmd}" "${UNIT}"; then
    print_green "[${cmd}] OK"
    return 0
  fi
  print_red "[${cmd}] 失败（journalctl -u ${UNIT} -n 80 --no-pager）"
  return 1
}

if [ -z "${OPTION}" ]; then
  print_default_minus
  echo "请选择操作（systemctl 管理 nginx.service）:"
  echo "  0. 启动（start）"
  echo "  1. 重启（restart）"
  echo "  2. 停止（stop）"
  echo "  3. 状态（status）"
  print_default_minus
  read -r -p "请输入操作序号 [0-3]:" OPTION
fi

case "${OPTION}" in
  0) print_yellow "操作: $(show_action_name "${OPTION}")"; run_cmd start ;;
  1) print_yellow "操作: $(show_action_name "${OPTION}")"; run_cmd restart ;;
  2) print_yellow "操作: $(show_action_name "${OPTION}")"; run_cmd stop ;;
  3) print_yellow "操作: $(show_action_name "${OPTION}")"; run_cmd status ;;
  *) print_red "无效操作: ${OPTION}"; exit 2 ;;
esac

