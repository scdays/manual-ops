#!/bin/bash
#
# 基于 systemd 的后端服务生命周期管理（在 startup.sh 交互习惯上优化）
# - 通过 java_app-<服务名>.service 执行 start/stop/restart/status
# - 启动/重启前等待中间件就绪；可选 Nacos 注册校验
#
# 非交互示例：
#   ./daemon-startup.sh -o 0 -s 0          # 启动全部
#   ./daemon-startup.sh -o 3 -s "1 2"      # 查看指定服务状态
#

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

. $BIN/../variables/public.conf
. $BIN/../variables/backend.conf
. $BIN/../variables/nacos.conf
. $BIN/../variables/component.conf
. $BIN/../public.sh
# shellcheck disable=SC1091
. "${BIN}/legacy-java-app.sh"
# shellcheck disable=SC1091
. "${BIN}/../lib/daemon-ui.sh"

UNIT_PREFIX="java_app"
# 0-启动 1-重启 2-停止 3-状态 4-Nacos注册检查
OPTION=""
# 非交互：-s "1 2" 或 -s 0 表示全选
CLI_SERVICE_IDS=""
# 限流：parallel=分批并行 | serial=逐个启动（微服务很多、CPU 紧张时推荐）
START_MODE=${START_MODE:-parallel}
MAX_PARALLEL=${MAX_PARALLEL:-2}
# 每拉起一个 systemctl 任务前的间隔（秒）
START_INTERVAL=${START_INTERVAL:-10}
# 每个服务启动前额外随机等待上限（秒，0 表示不随机）
START_JITTER=${START_JITTER:-0}
# 等待 Java 进程（startup.sh 返回后 JVM 可能仍在加载，慢机 1~数分钟）
JAVA_START_WAIT_MAX=${JAVA_START_WAIT_MAX:-600}
JAVA_START_POLL_SEC=${JAVA_START_POLL_SEC:-2}
VERIFY_NACOS=${VERIFY_NACOS:-1}
NACOS_VERIFY_RETRIES=${NACOS_VERIFY_RETRIES:-36}
NACOS_VERIFY_INTERVAL=${NACOS_VERIFY_INTERVAL:-10}

unit_name() {
  echo "${UNIT_PREFIX}-$1.service"
}

fun_print_usage() {
  printf "\033[33mUSAGE: $0 [-o 0-start|1-restart|2-stop|3-status|4-nacos] [-s \"1 2\"|0-全部]\033[0m\n"
  printf "\033[33mENV : START_MODE=%s MAX_PARALLEL=%s START_INTERVAL=%s START_JITTER=%s\033[0m\n" \
    "${START_MODE}" "${MAX_PARALLEL}" "${START_INTERVAL}" "${START_JITTER}"
  printf "\033[33mENV : JAVA_START_WAIT_MAX=%s VERIFY_NACOS=%s NACOS_VERIFY_RETRIES=%s NACOS_VERIFY_INTERVAL=%s\033[0m\n" \
    "${JAVA_START_WAIT_MAX}" "${VERIFY_NACOS}" "${NACOS_VERIFY_RETRIES}" "${NACOS_VERIFY_INTERVAL}"
  printf "\033[33mTIP : unit 名为 java_app-<服务名>.service，勿用 systemctl start <服务名>\033[0m\n"
  printf "\033[33mTIP : 微服务多、CPU 吃紧: START_MODE=serial MAX_PARALLEL=1 START_INTERVAL=15 ./daemon-startup.sh -o 0 -s 0\033[0m\n"
}

fun_shift() {
  while getopts ":o:s:h" opt; do
    case $opt in
    o)
      if [[ "${OPTARG}" =~ ^[0-4]$ ]]; then
        OPTION=$OPTARG
      else
        print_red "无效 -o 选项: ${OPTARG}"
        exit 2
      fi
      ;;
    s) CLI_SERVICE_IDS=$OPTARG ;;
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

if [ ! -d "${BACKEND_DIR}" ]; then
  print_red "BACKEND_DIR 不存在: ${BACKEND_DIR}"
  exit 1
fi

# ---------- 列举服务 ----------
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

# ---------- 选择服务 ----------
if [ -n "${CLI_SERVICE_IDS}" ]; then
  service_id=${CLI_SERVICE_IDS}
  print_yellow "非交互模式，已选序号: [${service_id}]"
else
  print_default_minus
  printf "\033[1m%s\033[0m" "请输入服务序号 [0-选择全部]:"
  read -r service_id
  printf "\033[1m\n%s\033[0m\n" "已选择序号: [${service_id}]"
fi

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

# 遗留服务依赖排序（如 tools-admin → tools-agent）
if [ "${#selected_services[@]}" -gt 1 ]; then
  read -ra selected_services <<< "$(legacy_java_app_sort_for_start "${selected_services[@]}")"
fi

# ---------- 选择操作 ----------
if [ -z "${OPTION}" ]; then
  print_default_minus
  echo "请选择操作（通过 systemctl 管理 java_app-<服务>.service）:"
  echo "  0. 启动（start）"
  echo "  1. 重启（restart）"
  echo "  2. 停止（stop）"
  echo "  3. 状态（status / is-active）"
  echo "  4. Nacos 注册检查"
  print_default_minus
  printf "\033[1m%s\033[0m" "请输入操作序号 [0-4]:"
  read -r OPTION
fi

case "${OPTION}" in
  0|1|2|3|4) ;;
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
  4) echo "Nacos注册检查" ;;
  esac
}

print_yellow "操作: $(show_action_name "${OPTION}") | 服务: ${selected_services[*]}"

ensure_unit_exists() {
  local svc="$1"
  local unit
  unit="$(unit_name "${svc}")"
  if [ ! -f "/usr/lib/systemd/system/${unit}" ]; then
    if legacy_java_app_is "${svc}"; then
      print_yellow "[${svc}] unit 不存在，请先执行: backend/legacy-enable.sh ${svc} --unit"
    else
      print_yellow "[${svc}] unit 不存在，请先执行: backend/daemon-service.sh 选择「重新生成并 enable」"
    fi
    return 1
  fi
  return 0
}

wait_middleware_once() {
  local ws="${CONTROL_MANUAL_DIR}/backend/wait-middleware.sh"
  if [ -f "${ws}" ]; then
    print_yellow "等待中间件就绪..."
    bash "${ws}" || {
      print_red "中间件未就绪，中止启动"
      exit 1
    }
  fi
}

# 解析服务 jar 文件名（与各服务 startup.sh / ps_pid 一致）
java_service_jar_basename() {
  local svc="$1"
  local dir="${BACKEND_DIR}/${svc}"
  local f

  if legacy_java_app_is "${svc}"; then
    legacy_java_app_parse "${svc}" || return 1
    echo "${legacy_jar}"
    return 0
  fi

  for f in "${dir}/${svc}-"*.jar "${dir}/lib/${svc}-"*.jar; do
    if [ -f "${f}" ]; then
      basename "${f}"
      return 0
    fi
  done
  return 1
}

java_service_pid() {
  local svc="$1"
  local jar_name pid legacy_pid

  if legacy_java_app_is "${svc}"; then
    legacy_pid="$(legacy_java_app_pid "${svc}" 2>/dev/null || true)"
    if [ -n "${legacy_pid}" ]; then
      echo "${legacy_pid}"
      return 0
    fi
  fi

  jar_name="$(java_service_jar_basename "${svc}" 2>/dev/null || true)"
  if [ -n "${jar_name}" ]; then
    pid=$(ps -ef 2>/dev/null | grep -v grep | grep -w "${jar_name}" | awk '{print $2}' | head -1)
    if [ -n "${pid}" ]; then
      echo "${pid}"
      return 0
    fi
  fi

  # 兜底：命令行含 BACKEND_DIR/<svc>/...jar（不用 grep -w，路径含 / 会匹配失败）
  pid=$(ps -ef 2>/dev/null | grep -v grep | grep '[j]ava' | grep -F "${BACKEND_DIR}/${svc}/" | grep '\.jar' | awk '{print $2}' | head -1)
  if [ -n "${pid}" ]; then
    echo "${pid}"
    return 0
  fi

  pid=$(pgrep -f "${BACKEND_DIR}/${svc}.*\\.jar" 2>/dev/null | head -1)
  [ -n "${pid}" ] && echo "${pid}"
}

wait_java_process() {
  local svc="$1"
  local max="${JAVA_START_WAIT_MAX:-600}"
  local interval="${JAVA_START_POLL_SEC:-2}"
  local elapsed=0 pid unit

  unit="$(unit_name "${svc}")"

  try_mark_ready() {
    pid="$(java_service_pid "${svc}")"
    if [ -n "${pid}" ] && [ -d "/proc/${pid}" ]; then
      print_green "[${svc}] Java 进程已就绪 pid=${pid}（${elapsed}s）"
      return 0
    fi
    # systemctl start 已成功且 oneshot unit 为 active，说明 ExecStart 已执行完
    if systemctl is-active --quiet "${unit}" 2>/dev/null; then
      print_green "[${svc}] systemd unit=${unit} 已为 active，视为启动完成（${elapsed}s）"
      return 0
    fi
    return 1
  }

  if try_mark_ready; then
    return 0
  fi

  while [ "${elapsed}" -lt "${max}" ]; do
    sleep "${interval}"
    elapsed=$((elapsed + interval))
    if try_mark_ready; then
      return 0
    fi
    if [ $((elapsed % 30)) -eq 0 ]; then
      print_yellow "[${svc}] 等待 Java 进程或 unit active... ${elapsed}/${max}s"
    fi
  done
  local log_hint="${BACKEND_DIR}/${svc}/logs"
  if legacy_java_app_is "${svc}"; then
    log_hint="$(legacy_java_app_svc_dir "${svc}")/logs"
  fi
  print_red "[${svc}] 超时：${max}s（journalctl -u ${unit} -n 30；日志 ${log_hint}）"
  return 1
}

run_systemctl_one() {
  local svc="$1"
  local cmd="$2"
  local unit rc=0
  unit="$(unit_name "${svc}")"
  ensure_unit_exists "${svc}" || return 1

  if [ "${cmd}" = "start" ] || [ "${cmd}" = "restart" ]; then
    print_yellow "[${cmd}] ${svc} → systemctl ${cmd} ${unit}"
    if ! systemctl "${cmd}" "${unit}"; then
      rc=$?
      if [ -n "$(java_service_pid "${svc}")" ]; then
        print_yellow "[${cmd}] systemctl 退出码=${rc}，但检测到 Java 进程（可能为旧 unit 含 ExecStartPost 导致失败），继续等待..."
      else
        print_red "[${cmd}] ${svc} 失败（journalctl -u ${unit} -n 80 --no-pager）"
        return 1
      fi
    else
      print_green "[${cmd}] systemctl 已执行完成"
    fi
    wait_java_process "${svc}" || return 1
    return 0
  fi

  if systemctl "${cmd}" "${unit}" >/dev/null 2>&1; then
    print_green "[${cmd}] ${svc} OK"
    return 0
  fi
  print_red "[${cmd}] ${svc} 失败（journalctl -u ${unit} -n 50）"
  return 1
}

verify_nacos_one() {
  local svc="$1"
  local checker="${CONTROL_MANUAL_DIR}/backend/check-nacos-register.sh"
  local n=0
  if [ ! -x "${checker}" ]; then
    print_yellow "[nacos] 跳过 ${svc}：未找到 ${checker}"
    return 1
  fi
  while [ "${n}" -lt "${NACOS_VERIFY_RETRIES}" ]; do
    if bash "${checker}" "${svc}"; then
      return 0
    fi
    n=$((n + 1))
    if [ "${n}" -lt "${NACOS_VERIFY_RETRIES}" ]; then
      sleep "${NACOS_VERIFY_INTERVAL}"
    fi
  done
  return 1
}

stagger_before_start() {
  local delay=0
  if [ "${START_JITTER:-0}" -gt 0 ] 2>/dev/null; then
    delay=$((RANDOM % START_JITTER))
    [ "${delay}" -gt 0 ] && sleep "${delay}"
  fi
  if [ "${START_INTERVAL:-0}" -gt 0 ] 2>/dev/null; then
    sleep "${START_INTERVAL}"
  fi
}

run_systemctl_with_verify() {
  local svc="$1"
  local cmd="$2"
  stagger_before_start
  if ! run_systemctl_one "${svc}" "${cmd}"; then
    return 1
  fi
  if [ "${VERIFY_NACOS}" = "1" ] && { [ "${OPTION}" = "0" ] || [ "${OPTION}" = "1" ]; }; then
    if legacy_java_app_is "${svc}" && legacy_java_app_skip_nacos "${svc}"; then
      print_yellow "[nacos] 跳过 ${svc}（legacy-services.ini 标记 skip_nacos）"
    else
      verify_nacos_one "${svc}" || return 1
    fi
  fi
  return 0
}

op_status() {
  local svc unit active enabled
  daemon_ui_backend_table_header
  for svc in "${selected_services[@]}"; do
    unit="$(unit_name "${svc}")"
    if systemctl is-active --quiet "${unit}" 2>/dev/null; then
      active="active"
    else
      active="inactive"
    fi
    if systemctl is-enabled --quiet "${unit}" 2>/dev/null; then
      enabled="enabled"
    else
      enabled="disabled"
    fi
    daemon_ui_backend_status_row "${svc}" "${unit}" "${active}" "${enabled}"
  done
  echo
}

op_nacos_check() {
  local ok=0 fail=0
  for svc in "${selected_services[@]}"; do
    if verify_nacos_one "${svc}"; then
      ok=$((ok + 1))
    else
      fail=$((fail + 1))
    fi
  done
  print_default_minus
  printf "Nacos 检查完成: "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

# 逐个 systemctl（CPU 最省）
run_systemctl_serial() {
  local cmd="$1"
  local ok=0 fail=0 svc first=1

  print_yellow "串行启动: interval=${START_INTERVAL}s jitter_max=${START_JITTER}"
  for svc in "${selected_services[@]}"; do
    if [ "${first}" -eq 1 ]; then
      first=0
      # 首个任务仅应用 jitter，不重复 START_INTERVAL
      if [ "${START_JITTER:-0}" -gt 0 ] 2>/dev/null; then
        sleep $((RANDOM % START_JITTER))
      fi
    else
      stagger_before_start
    fi
    if run_systemctl_with_verify "${svc}" "${cmd}"; then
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

# 分批并行 systemctl（限流；兼容 bash 4.2/CentOS7，不用 wait -n / nameref）
run_systemctl_batch() {
  local cmd="$1"
  local ok=0 fail=0
  local svc first=1
  local max="${MAX_PARALLEL:-2}"
  local -a pids=()
  local i pid

  print_yellow "并行启动: max=${max} interval=${START_INTERVAL}s jitter_max=${START_JITTER}"
  for svc in "${selected_services[@]}"; do
    while [ "${#pids[@]}" -ge "${max}" ]; do
      for i in "${!pids[@]}"; do
        pid="${pids[$i]}"
        if ! kill -0 "${pid}" 2>/dev/null; then
          if wait "${pid}"; then ok=$((ok + 1)); else fail=$((fail + 1)); fi
          unset "pids[$i]"
          pids=("${pids[@]}")
          break
        fi
      done
      if [ "${#pids[@]}" -ge "${max}" ]; then
        pid="${pids[0]}"
        if wait "${pid}"; then ok=$((ok + 1)); else fail=$((fail + 1)); fi
        pids=("${pids[@]:1}")
      fi
    done

    if [ "${first}" -eq 1 ]; then
      first=0
    else
      [ "${START_INTERVAL:-0}" -gt 0 ] 2>/dev/null && sleep "${START_INTERVAL}"
    fi
    (
      if [ "${START_JITTER:-0}" -gt 0 ] 2>/dev/null; then
        sleep $((RANDOM % START_JITTER))
      fi
      run_systemctl_with_verify "${svc}" "${cmd}"
    ) &
    pids+=($!)
  done
  while [ "${#pids[@]}" -gt 0 ]; do
    pid="${pids[0]}"
    if wait "${pid}"; then ok=$((ok + 1)); else fail=$((fail + 1)); fi
    pids=("${pids[@]:1}")
  done
  print_default_minus
  printf "完成: "
  daemon_ui_fmt_ok_fail "${ok}" "${fail}"
  echo
}

run_systemctl_throttled() {
  case "${START_MODE}" in
  serial|s|1)
    run_systemctl_serial "$1"
    ;;
  parallel|p|0|"")
    run_systemctl_batch "$1"
    ;;
  *)
    print_red "无效 START_MODE=${START_MODE}（可用 parallel / serial）"
    exit 2
    ;;
  esac
}

case "${OPTION}" in
  0)
    wait_middleware_once
    run_systemctl_throttled start
    ;;
  1)
    wait_middleware_once
    run_systemctl_throttled restart
    ;;
  2)
    ok=0 fail=0
    for svc in "${selected_services[@]}"; do
      if run_systemctl_one "${svc}" stop; then ok=$((ok + 1)); else fail=$((fail + 1)); fi
    done
    print_default_minus
    printf "停止完成: "
    daemon_ui_fmt_ok_fail "${ok}" "${fail}"
    echo
    ;;
  3)
    op_status
    ;;
  4)
    op_nacos_check
    ;;
esac
