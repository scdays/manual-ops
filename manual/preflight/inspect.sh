#!/bin/bash
# 日常巡检（P1）

pf_inspect_run() {
  local manual_dir="$1"

  pf_title "日常巡检"

  # shellcheck disable=SC1091
  pf_load_conf "${manual_dir}" public component nacos 2>/dev/null || true

  echo "时间: $(date)"
  echo "节点: ${LOCAL_SERVER_ADDRESS:-未知}"
  pf_line

  pf_warn "[磁盘]"
  df -h /opt / 2>/dev/null | tail -n +2 || true

  pf_warn "[内存]"
  free -h 2>/dev/null || true

  pf_warn "[中间件 systemd / init.d]"
  # shellcheck disable=SC1091
  . "${manual_dir}/component/component-daemon-lib.sh"
  comp_print_component_menu

  pf_warn "[后端 java_app unit 摘要]"
  # shellcheck disable=SC1091
  . "${manual_dir}/lib/daemon-ui.sh" 2>/dev/null || true
  local backend_dir unit
  backend_dir="$(pf_conf_var "${manual_dir}/variables/backend.conf" BACKEND_DIR)"
  backend_dir="${backend_dir:-/opt/backend}"
  local svc active enabled n=0 fail=0
  if [ -d "${backend_dir}" ]; then
    if declare -F daemon_ui_backend_unit_header >/dev/null 2>&1; then
      daemon_ui_backend_unit_header "  "
    else
      printf "  %-28s %-30s %-12s %s\n" "服务" "UNIT" "运行" "随机启动"
      pf_line
    fi
    for svc_dir in "${backend_dir}"/*; do
      [ -d "${svc_dir}" ] || continue
      svc=$(basename "${svc_dir}")
      [ -x "${svc_dir}/startup.sh" ] || continue
      n=$((n + 1))
      unit="java_app-${svc}.service"
      if systemctl is-active --quiet "${unit}" 2>/dev/null; then
        active="active"
      else
        active="inactive"
        fail=$((fail + 1))
      fi
      if systemctl is-enabled --quiet "${unit}" 2>/dev/null; then
        enabled="enabled"
      else
        enabled="disabled"
      fi
      if declare -F daemon_ui_backend_unit_row >/dev/null 2>&1; then
        daemon_ui_backend_unit_row "  " "${svc}" "${unit}" "${active}" "${enabled}"
      else
        printf "  %-28s active=%-10s enabled=%s\n" "${svc}" "${active}" "${enabled}"
      fi
    done
    echo
  fi
  if [ "${fail}" -eq 0 ]; then
    pf_ok "后端服务数: ${n}，全部 active"
  else
    pf_warn "后端服务数: ${n}，未 active: ${fail}"
  fi

  pf_warn "[Nacos 就绪]"
  if curl -fsS "http://${NACOS_HOST:-127.0.0.1}:${NACOS_PORT:-8848}/nacos/v1/console/health/readiness" >/dev/null 2>&1; then
    pf_ok "Nacos readiness OK"
  else
    pf_err "Nacos readiness FAIL"
  fi

  pf_pause
}
