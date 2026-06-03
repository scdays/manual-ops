#!/bin/bash
#
# 前端（nginx）随机启动维护（systemd）
# - 目前前端可管理项以 nginx.service 为主；静态资源（page_vuln 等）无 systemd unit
#
# 交互使用：
#   ./daemon-service.sh
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../variables/public.conf"
# shellcheck disable=SC1091
. "${BIN}/../public.sh"

UNIT="nginx.service"

svc_active() {
  systemctl is-active --quiet "${UNIT}" 2>/dev/null && echo "active" || echo "inactive"
}

svc_enabled() {
  systemctl is-enabled --quiet "${UNIT}" 2>/dev/null && echo "enabled" || echo "disabled"
}

print_status() {
  print_default_minus
  echo "前端服务（systemd）"
  print_default_minus
  printf "UNIT: %-22s  active=%-8s  enabled=%s\n" "${UNIT}" "$(svc_active)" "$(svc_enabled)"
  echo
}

op_regen_tip() {
  print_yellow "[提示] nginx 配置/二进制若需重装，请使用："
  print_yellow "  cd ${CONTROL_MANUAL_DIR:-/opt/install/manual}/frontend && ./setup.sh -i"
  print_yellow "  或 playbook: ${CONTROL_MANUAL_DIR:-/opt/install/manual}/playbook/frontend.sh -i"
}

op_enable() {
  print_status
  if systemctl enable "${UNIT}" >/dev/null 2>&1; then
    print_green "[enable] ${UNIT}"
  else
    print_red "[enable] 失败: ${UNIT}"
    return 1
  fi
}

op_disable() {
  print_status
  if systemctl disable "${UNIT}" >/dev/null 2>&1; then
    print_green "[disable] ${UNIT}"
  else
    print_yellow "[disable] 失败或本未 enable: ${UNIT}"
  fi
}

op_daemon_reload() {
  systemctl daemon-reload >/dev/null 2>&1 || true
  print_green "已执行 systemctl daemon-reload"
}

while true; do
  print_status
  echo "请选择操作:"
  echo "  1. 设置随机启动（systemctl enable nginx.service）"
  echo "  2. 禁止随机启动（systemctl disable nginx.service）"
  echo "  3. daemon-reload（仅重载 systemd 配置）"
  echo "  4. 查看状态（systemctl status）"
  echo "  5. 重装提示（frontend/setup.sh -i）"
  echo "  0. 退出"
  print_default_minus
  read -r -p "请输入操作序号:" REPLY
  case "${REPLY}" in
    1) op_enable ;;
    2) op_disable ;;
    3) op_daemon_reload ;;
    4) systemctl status "${UNIT}" || true ;;
    5) op_regen_tip ;;
    0|q|Q|"") exit 0 ;;
    *) print_red "无效操作: ${REPLY}" ;;
  esac
done

