#!/bin/bash
# 高级功能：启停、数据、配置、增量（P0 完成后 / 熟手）

pf_advanced_menu() {
  while true; do
    pf_title "高级功能"
    echo "  --- 启停维护 ---"
    echo "  [1]  中间件 · 日常启停 (daemon-startup)"
    echo "  [2]  中间件 · 随机启动维护 (daemon-service)"
    echo "  [3]  后端 · 日常启停 (daemon-startup)"
    echo "  [4]  后端 · 随机启动维护 (daemon-service)"
    echo "  [14] 前端 · 日常启停 (daemon-startup)"
    echo "  [15] 前端 · 随机启动维护 (daemon-service)"
    echo "  --- 数据与配置 ---"
    echo "  [5]  MySQL 工具 (import/export)"
    echo "  [6]  Nacos 配置 (compile/publish/pull)"
    echo "  [7]  环境变量完整向导 (variables.sh)"
    echo "  --- 运维 ---"
    echo "  [8]  日常巡检"
    echo "  [9]  后端日志查看 (backend/log.sh)"
    echo "  [10] 增量更新 (apply-update)"
    echo "  [11] playbook 组件批量 → 建议用主菜单 [5] 多节点集群"
    echo "  [12] playbook 后端"
    echo "  [13] playbook 前端"
    echo "  [0]  返回主菜单"
    echo
    read -r -p "请选择: " REPLY
    case "${REPLY}" in
    1) bash "${MANUAL_DIR}/component/daemon-startup.sh" ;;
    2) bash "${MANUAL_DIR}/component/daemon-service.sh" ;;
    3) bash "${MANUAL_DIR}/backend/daemon-startup.sh" ;;
    4) bash "${MANUAL_DIR}/backend/daemon-service.sh" ;;
    5) bash "${MANUAL_DIR}/mysql/setup.sh" ;;
    6) bash "${MANUAL_DIR}/nacos/setup.sh" ;;
    7) bash "${MANUAL_DIR}/playbook/variables.sh" ;;
    8) pf_inspect_run "${MANUAL_DIR}" ;;
    9) bash "${MANUAL_DIR}/backend/log.sh" ;;
    10)
      if [ -f "${MANUAL_DIR}/incremental/apply-update.sh" ]; then
        PUB_CONF="${MANUAL_DIR}/variables/public.conf" bash "${MANUAL_DIR}/incremental/apply-update.sh"
      else
        pf_err "未找到 incremental/apply-update.sh"
        pf_pause
      fi
      ;;
    11) bash "${MANUAL_DIR}/playbook/component.sh" ;;
    12) bash "${MANUAL_DIR}/playbook/backend.sh" ;;
    13) bash "${MANUAL_DIR}/playbook/frontend.sh" ;;
    14) bash "${MANUAL_DIR}/frontend/daemon-startup.sh" ;;
    15) bash "${MANUAL_DIR}/frontend/daemon-service.sh" ;;
    0|"") return 0 ;;
    *) pf_warn "无效选择" ;;
    esac
  done
}
