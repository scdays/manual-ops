#!/bin/bash
#
# 后端 Java 微服务随机启动管理（交互式批量）
# 1) 展示已部署服务列表并手动选择
# 2) 选择操作：重新生成 unit+enable / daemon-reload / enable / disable
#

# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
BIN=${SCRIPT_AB_PATH%/*}

. $BIN/../variables/public.conf
. $BIN/../variables/backend.conf
. $BIN/../variables/component.conf
. $BIN/../variables/nacos.conf
. $BIN/../public.sh
. "${BIN}/java-app-unit.sh"
# shellcheck disable=SC1091
. "${BIN}/legacy-java-app.sh"
# shellcheck disable=SC1091
. "${BIN}/../lib/daemon-ui.sh"

UNIT_PREFIX="java_app"
UNIT_DIR="/usr/lib/systemd/system"

write_java_app_unit() {
  local svc="$1"
  local unit_file="${UNIT_DIR}/${UNIT_PREFIX}-${svc}.service"
  if legacy_java_app_is "${svc}"; then
    legacy_java_app_install_wrapper "${svc}" || return 1
    write_java_app_legacy_unit_file "${svc}" "${unit_file}"
  else
    write_java_app_unit_file "${svc}" "${unit_file}"
  fi
}

unit_name() {
  echo "${UNIT_PREFIX}-$1.service"
}

# 1) 重新生成随机启动文件 + enable + daemon-reload
op_regen_and_enable() {
  local ts backup_root svc unit_file ok=0 fail=0
  ts=$(date "+%Y%m%d%H%M%S")
  backup_root="/opt/backend_backend/daemon-service/java-units/${ts}"
  mkdir -p "${backup_root}"

  install_java_apps_slice

  for svc in "${selected_services[@]}"; do
    unit_file="${UNIT_DIR}/$(unit_name "${svc}")"
    if [ -f "${unit_file}" ]; then
      cp -pf "${unit_file}" "${backup_root}/"
    fi
    if write_java_app_unit "${svc}"; then
      systemctl enable "$(unit_name "${svc}")" >/dev/null 2>&1 && {
        print_green "[regen+enable] ${svc}"
        ok=$((ok + 1))
      } || {
        print_red "[regen+enable] enable 失败: ${svc}"
        fail=$((fail + 1))
      }
    else
      fail=$((fail + 1))
    fi
  done

  systemctl daemon-reload >/dev/null 2>&1 || true
  print_default_minus
  printf "完成：重新生成并设置随机启动 "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
  print_yellow "备份: ${backup_root}"
}

# 2) daemon-reload
op_daemon_reload() {
  systemctl daemon-reload
  print_green "已执行 systemctl daemon-reload"
}

# 3) 设置随机启动（enable）
op_daemon_enable() {
  local svc ok=0 fail=0
  for svc in "${selected_services[@]}"; do
    if [ ! -f "${UNIT_DIR}/$(unit_name "${svc}")" ]; then
      print_yellow "[enable] unit 不存在，跳过: $(unit_name "${svc}")（可先选「重新生成并 enable」）"
      fail=$((fail + 1))
      continue
    fi
    if systemctl enable "$(unit_name "${svc}")" >/dev/null 2>&1; then
      print_green "[enable] ${svc}"
      ok=$((ok + 1))
    else
      print_red "[enable] 失败: ${svc}"
      fail=$((fail + 1))
    fi
  done
  print_default_minus
  printf "完成：设置随机启动 "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

# 4) 禁止随机启动（disable）
op_daemon_disable() {
  local svc ok=0 fail=0
  for svc in "${selected_services[@]}"; do
    if systemctl disable "$(unit_name "${svc}")" >/dev/null 2>&1; then
      print_green "[disable] ${svc}"
      ok=$((ok + 1))
    else
      print_yellow "[disable] 失败或本未 enable: ${svc}"
      fail=$((fail + 1))
    fi
  done
  print_default_minus
  printf "完成：禁止随机启动 "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

# ---------- 列举并选择服务 ----------
if [ ! -d "${BACKEND_DIR}" ]; then
  print_red "BACKEND_DIR 不存在: ${BACKEND_DIR}"
  exit 1
fi

declare -a service_array
declare -a selected_services
c=0
daemon_ui_backend_table_header
for svc_dir in "${BACKEND_DIR}"/*; do
  [ -d "${svc_dir}" ] || continue
  svc=$(basename "${svc_dir}")
  legacy_java_app_is_deploy_dir "${svc}" && continue
  [ -x "${svc_dir}/startup.sh" ] || continue
  unit="$(unit_name "${svc}")"
  active="inactive"
  enabled="disabled"
  systemctl is-active --quiet "${unit}" 2>/dev/null && active="active"
  systemctl is-enabled --quiet "${unit}" 2>/dev/null && enabled="enabled"
  u=$((c + 1))
  daemon_ui_backend_menu_row "${u}" "${svc}" "${unit}" "${active}" "${enabled}"
  service_array[$u]=${svc}
  c=$((c + 1))
done
legacy_java_app_load_list
for svc in "${LEGACY_JAVA_APP_LIST[@]}"; do
  legacy_java_app_has_startup "${svc}" || continue
  unit="$(unit_name "${svc}")"
  active="inactive"
  enabled="disabled"
  systemctl is-active --quiet "${unit}" 2>/dev/null && active="active"
  systemctl is-enabled --quiet "${unit}" 2>/dev/null && enabled="enabled"
  u=$((c + 1))
  daemon_ui_backend_menu_row "${u}" "${svc} [legacy]" "${unit}" "${active}" "${enabled}"
  service_array[$u]=${svc}
  c=$((c + 1))
done
echo

if [ $c -eq 0 ]; then
  print_red "在 ${BACKEND_DIR} 下未找到可管理的后端服务（含 startup.sh 或 legacy-enable.sh 已配置的遗留服务）"
  exit 1
fi

print_default_minus
printf "\033[1m%s\033[0m" "请输入服务序号 [0-选择全部]:"
read -r service_id
printf "\033[1m\n%s\033[0m\n" "已选择序号: [${service_id}]"

for i in ${service_id}; do
  if [ "$i" -eq 0 ]; then
    for a in "${!service_array[@]}"; do
      selected_services+=("${service_array[$a]}")
    done
    break
  elif [[ -n "${service_array[$i]:-}" ]]; then
    selected_services+=("${service_array[$i]}")
  fi
done

if [ ${#selected_services[@]} -eq 0 ]; then
  print_red "未选择任何服务"
  exit 1
fi

print_yellow "已选服务: ${selected_services[*]}"

# ---------- 选择操作 ----------
print_default_minus
echo "请选择操作:"
echo "  1. 重新生成随机启动文件并设置随机启动（写 unit + systemctl enable + daemon-reload）"
echo "  2. daemon-reload（仅重载 systemd 配置）"
echo "  3. 设置随机启动（systemctl enable）"
echo "  4. 禁止随机启动（systemctl disable）"
echo "  0. 退出"
print_default_minus
printf "\033[1m%s\033[0m" "请输入操作序号:"
read -r action_id

case "${action_id}" in
  1) op_regen_and_enable ;;
  2) op_daemon_reload ;;
  3) op_daemon_enable ;;
  4) op_daemon_disable ;;
  0) print_yellow "已退出" ;;
  *)
    print_red "无效操作序号: ${action_id}"
    exit 2
    ;;
esac
