#!/bin/bash
#
# daemon-startup / daemon-service 共用表头与状态着色
#

daemon_ui_separator() {
  if declare -F print_default_minus >/dev/null 2>&1; then
    print_default_minus
  else
    printf '%*s\n' "${CUT:-80}" '' | tr ' ' '-'
  fi
}

daemon_ui_fmt_active() {
  local v="$1" width="${2:-10}"
  case "${v}" in
  active)
    printf "\033[32m%-${width}s\033[0m" "${v}"
    ;;
  inactive|failed|dead)
    printf "\033[31m%-${width}s\033[0m" "${v}"
    ;;
  *)
    printf "\033[33m%-${width}s\033[0m" "${v}"
    ;;
  esac
}

daemon_ui_fmt_enabled() {
  local v="$1"
  case "${v}" in
  enabled)
    printf "\033[32m%s\033[0m" "${v}"
    ;;
  disabled|masked)
    printf "\033[33m%s\033[0m" "${v}"
    ;;
  *)
    printf "\033[33m%s\033[0m" "${v}"
    ;;
  esac
}

daemon_ui_fmt_ok_fail() {
  local ok="$1" fail="$2"
  printf "success="
  printf "\033[32m%s\033[0m" "${ok}"
  printf " fail="
  printf "\033[31m%s\033[0m" "${fail}"
}

# 中间件列表/状态表头（与 component-daemon-lib comp_print_component_table_header 一致）
daemon_ui_component_table_header() {
  printf "\033[1m%-4s\033[0m" "序号"
  printf "\033[1m%-24s\033[0m" "组件"
  printf "\033[1m%-10s\033[0m" "类型"
  printf "\033[1m%-26s\033[0m" "服务/UNIT"
  printf "\033[1m%-12s\033[0m" "运行"
  printf "\033[1m%s\033[0m\n" "随机启动"
  daemon_ui_separator
}

# 中间件状态行（无序号）
daemon_ui_component_status_row() {
  local label="$1" type="$2" unit="$3" active="$4" enabled="$5"
  printf "     "
  printf "\033[32m%-24s\033[0m" "[${label}]"
  printf "%-10s" "${type}"
  printf "%-26s" "${unit}"
  daemon_ui_fmt_active "${active}" 12
  daemon_ui_fmt_enabled "${enabled}"
  printf "\n"
}

# 后端服务列表/状态表头
daemon_ui_backend_table_header() {
  printf "\033[1m%-4s\033[0m" "序号"
  printf "\033[1m%-28s\033[0m" "服务"
  printf "\033[1m%-30s\033[0m" "UNIT"
  printf "\033[1m%-12s\033[0m" "运行"
  printf "\033[1m%s\033[0m\n" "随机启动"
  daemon_ui_separator
}

daemon_ui_backend_menu_row() {
  local idx="$1" svc="$2" unit="$3" active="$4" enabled="$5"
  printf "\033[1m%-4s\033[0m" "${idx}."
  printf "\033[32m%-28s\033[0m" "[${svc}]"
  printf "%-30s" "${unit}"
  daemon_ui_fmt_active "${active}" 12
  daemon_ui_fmt_enabled "${enabled}"
  printf "\n"
}

daemon_ui_backend_status_row() {
  local svc="$1" unit="$2" active="$3" enabled="$4"
  printf "     "
  printf "\033[32m%-28s\033[0m" "[${svc}]"
  printf "%-30s" "${unit}"
  daemon_ui_fmt_active "${active}" 12
  daemon_ui_fmt_enabled "${enabled}"
  printf "\n"
}

# 后端 unit 摘要（巡检等，无序号列）
daemon_ui_backend_unit_header() {
  local indent="${1:-  }"
  printf "${indent}\033[1m%-28s\033[0m" "服务"
  printf "\033[1m%-30s\033[0m" "UNIT"
  printf "\033[1m%-12s\033[0m" "运行"
  printf "\033[1m%s\033[0m\n" "随机启动"
  if declare -F pf_line >/dev/null 2>&1; then
    pf_line
  elif declare -F daemon_ui_separator >/dev/null 2>&1; then
    daemon_ui_separator
  fi
}

daemon_ui_backend_unit_row() {
  local indent="${1:-  }" svc="$2" unit="$3" active="$4" enabled="$5"
  printf "${indent}"
  printf "\033[32m%-28s\033[0m" "${svc}"
  printf "%-30s" "${unit}"
  daemon_ui_fmt_active "${active}" 12
  daemon_ui_fmt_enabled "${enabled}"
  printf "\n"
}
