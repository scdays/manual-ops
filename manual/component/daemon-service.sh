#!/bin/bash
#
# 中间件随机启动管理（交互式）
# 1) 展示本机已分配组件
# 2) 重新生成 unit/init + enable / daemon-reload / enable / disable
#

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../variables/public.conf"
. "${BIN}/../variables/component.conf"
. "${BIN}/../public.sh"
. "${BIN}/component-daemon-lib.sh"
# shellcheck disable=SC1091
. "${BIN}/../lib/daemon-ui.sh"

declare -a selected_scripts=()
declare -a comp_menu_array

count=$(comp_list_daemon_components)
comp_print_component_menu
if [ "${count}" -eq 0 ]; then
  print_red "本机 ${LOCAL_SERVER_ADDRESS} 未分配任何可管理的中间件组件（检查 public.conf 中 CLUSTER_ARRAY_*）"
  exit 1
fi

print_default_minus
printf "\033[1m%s\033[0m" "请输入组件序号 [0-选择全部]:"
read -r comp_id
printf "\033[1m\n%s\033[0m\n" "已选择序号: [${comp_id}]"

read -r -a selected_scripts <<< "$(comp_resolve_selection "${comp_id}")"
if [ ${#selected_scripts[@]} -eq 0 ]; then
  print_red "未选择任何组件"
  exit 1
fi

print_yellow "已选组件: ${selected_scripts[*]}"

op_regen_and_enable() {
  local script ok=0 fail=0
  for script in "${selected_scripts[@]}"; do
    if comp_regen_and_enable_one "${script}"; then
      print_green "[regen+enable] ${script}"
      ok=$((ok + 1))
    else
      print_red "[regen+enable] 失败: ${script}"
      fail=$((fail + 1))
    fi
  done
  comp_systemctl_daemon_reload || true
  print_default_minus
  printf "完成：重新生成并设置随机启动 "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

op_daemon_reload() {
  systemctl daemon-reload
  print_green "已执行 systemctl daemon-reload"
}

op_daemon_enable() {
  local script ok=0 fail=0
  comp_systemctl_daemon_reload || true
  for script in "${selected_scripts[@]}"; do
    if comp_run_script_opt "${script}" "-en"; then
      print_green "[enable] ${script}"
      ok=$((ok + 1))
    else
      print_red "[enable] 失败: ${script}"
      fail=$((fail + 1))
    fi
  done
  print_default_minus
  printf "完成：设置随机启动 "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

op_daemon_disable() {
  local script ok=0 fail=0
  for script in "${selected_scripts[@]}"; do
    if comp_run_script_opt "${script}" "-d"; then
      print_green "[disable] ${script}"
      ok=$((ok + 1))
    else
      print_yellow "[disable] 失败或本未 enable: ${script}"
      fail=$((fail + 1))
    fi
  done
  print_default_minus
  printf "完成：禁止随机启动 "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

print_default_minus
echo "请选择操作:"
echo "  1. 重新生成随机启动文件并设置随机启动（各组件 -r + -en + daemon-reload）"
echo "  2. daemon-reload（仅重载 systemd 配置）"
echo "  3. 设置随机启动（各组件 -en / chkconfig）"
echo "  4. 禁止随机启动（各组件 -d）"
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
