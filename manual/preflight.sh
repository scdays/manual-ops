#!/bin/bash
#
# ESMP 部署前置 · 纯 Bash TUI
# 适用 CentOS 7 / BC-Linux / openEuler 等（SSH 终端内运行）
#
# 用法:
#   /opt/install/manual/preflight.sh
#   preflight.sh          # 可 ln -s 到 /usr/local/bin（脚本会解析真实路径）
#   /opt/install/manual/preflight.sh deploy    # 快捷：一键部署
#   /opt/install/manual/preflight.sh verify    # 快捷：验收
#   /opt/install/manual/preflight.sh checklist # 首次安装一页纸
#

set -u

# 支持 symlink：须先 readlink 脚本本身，不能 readlink "${0%/*}"
PF_SCRIPT=$(readlink -f "${BASH_SOURCE[0]:-$0}")
PF_ROOT="${PF_SCRIPT%/*}"
MANUAL_DIR="${PF_ROOT}"

# shellcheck disable=SC1091
. "${MANUAL_DIR}/variables/public.conf" 2>/dev/null || true
# shellcheck disable=SC1091
. "${MANUAL_DIR}/variables/mysql.conf" 2>/dev/null || true
# shellcheck disable=SC1091
. "${MANUAL_DIR}/variables/nacos.conf" 2>/dev/null || true
# shellcheck disable=SC1091
. "${MANUAL_DIR}/public.sh" 2>/dev/null || true

CONTROL_MANUAL_DIR="${CONTROL_MANUAL_DIR:-${MANUAL_DIR}}"

. "${MANUAL_DIR}/preflight/ui.sh"
. "${MANUAL_DIR}/preflight/cluster-lib.sh"
. "${MANUAL_DIR}/preflight/cluster-menu.sh"
. "${MANUAL_DIR}/preflight/env-quick.sh"
. "${MANUAL_DIR}/preflight/pipeline-deploy.sh"
. "${MANUAL_DIR}/preflight/pipeline-verify.sh"
. "${MANUAL_DIR}/preflight/inspect.sh"
. "${MANUAL_DIR}/preflight/advanced.sh"

export MANUAL_DIR CONTROL_MANUAL_DIR

pf_main_menu() {
  while true; do
    pf_title "SVMP 部署前置控制台(Manual Ops Center)  |  $(pf_display_local_host)  |  ${CONTROL_MANUAL_DIR}"
    echo "  [1]  环境准备（单机 / 多节点 / 环境检测）"
    echo "  [2]  软件部署（组件 / 后端 / 前端 · 本机）"
    echo "  [3]  部署验收（本机）"
    echo "  ---"
    echo "  [4]  高级功能（启停 / MySQL / Nacos / 巡检 / 日志 / 增量）"
    echo "  [5]  多节点集群（playbook 批量 · 实验）"
    echo "  [0]  退出"
    echo
    read -r -p "请选择: " REPLY
    case "${REPLY}" in
    1) pf_env_wizard_menu "${MANUAL_DIR}" ;;
    2) pf_deploy_menu ;;
    3) pf_verify_menu ;;
    4) pf_advanced_menu ;;
    5) pf_cluster_menu ;;
    0|q|Q)
      pf_ok "再见"
      exit 0
      ;;
    *)
      pf_warn "无效选择"
      ;;
    esac
  done
}

case "${1:-}" in
deploy)
  pf_deploy_menu
  ;;
verify|check)
  pf_verify_menu
  ;;
checklist|check-list|清单)
  if [ -f "${MANUAL_DIR}/preflight/CHECKLIST.md" ]; then
    if [ -t 1 ] && command -v less >/dev/null 2>&1; then
      less "${MANUAL_DIR}/preflight/CHECKLIST.md"
    else
      cat "${MANUAL_DIR}/preflight/CHECKLIST.md"
    fi
  else
    pf_err "未找到 preflight/CHECKLIST.md"
  fi
  ;;
inspect)
  pf_inspect_run "${MANUAL_DIR}"
  ;;
advanced)
  pf_advanced_menu
  ;;
cluster|multi)
  pf_cluster_menu
  ;;
""|-h|--help)
  pf_main_menu
  ;;
*)
  pf_warn "未知参数: $1（进入主菜单）"
  pf_main_menu
  ;;
esac
