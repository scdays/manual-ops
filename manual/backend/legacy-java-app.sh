#!/bin/bash
#
# 遗留后端 Java 服务（目录内 start.sh，非标准 startup.sh）
# 配置：manual/backend/legacy-services.ini
# 格式：服务ID|相对BACKEND_DIR目录|JAR匹配串|依赖服务ID(可选)
#

LEGACY_JAVA_APP_LIST=()

legacy_java_app_load_list() {
  local ini="${CONTROL_MANUAL_DIR}/backend/legacy-services.ini"
  local line id
  LEGACY_JAVA_APP_LIST=()
  [ -f "${ini}" ] || return 0
  while IFS= read -r line || [ -n "${line}" ]; do
    line="${line#"${line%%[![:space:]]*}"}"
    line="${line%"${line##*[![:space:]]}"}"
    [[ "${line}" == \#* ]] && continue
    [ -z "${line}" ] && continue
    id="${line%%|*}"
    id="${id#"${id%%[![:space:]]*}"}"
    id="${id%"${id##*[![:space:]]}"}"
    [ -n "${id}" ] && LEGACY_JAVA_APP_LIST+=("${id}")
  done < "${ini}"
}

# 解析一行 → 设置 legacy_id legacy_dir legacy_jar legacy_dep legacy_flags
legacy_java_app_parse() {
  local id="$1"
  local ini="${CONTROL_MANUAL_DIR}/backend/legacy-services.ini"
  local line cur_id
  legacy_id="" legacy_dir="" legacy_jar="" legacy_dep="" legacy_flags=""
  [ -f "${ini}" ] || return 1
  while IFS= read -r line || [ -n "${line}" ]; do
    line="${line#"${line%%[![:space:]]*}"}"
    [[ "${line}" == \#* ]] && continue
    [ -z "${line}" ] && continue
    cur_id="${line%%|*}"
    cur_id="${cur_id#"${cur_id%%[![:space:]]*}"}"
    cur_id="${cur_id%"${cur_id##*[![:space:]]}"}"
    [ "${cur_id}" = "${id}" ] || continue
    IFS='|' read -r legacy_id legacy_dir legacy_jar legacy_dep legacy_flags _ <<< "${line}|"
    legacy_id="${legacy_id#"${legacy_id%%[![:space:]]*}"}"
    legacy_id="${legacy_id%"${legacy_id##*[![:space:]]}"}"
    legacy_dir="${legacy_dir#"${legacy_dir%%[![:space:]]*}"}"
    legacy_dir="${legacy_dir%"${legacy_dir##*[![:space:]]}"}"
    legacy_jar="${legacy_jar#"${legacy_jar%%[![:space:]]*}"}"
    legacy_jar="${legacy_jar%"${legacy_jar##*[![:space:]]}"}"
    legacy_dep="${legacy_dep#"${legacy_dep%%[![:space:]]*}"}"
    legacy_dep="${legacy_dep%"${legacy_dep##*[![:space:]]}"}"
    legacy_flags="${legacy_flags#"${legacy_flags%%[![:space:]]*}"}"
    legacy_flags="${legacy_flags%"${legacy_flags##*[![:space:]]}"}"
    return 0
  done < "${ini}"
  return 1
}

legacy_java_app_is() {
  local id="$1" x
  legacy_java_app_load_list
  for x in "${LEGACY_JAVA_APP_LIST[@]}"; do
    [ "${x}" = "${id}" ] && return 0
  done
  return 1
}

# 部署目录名（如 tools-agent-1.0-SNAPSHOT）是否为遗留服务
legacy_java_app_is_deploy_dir() {
  local dir_name="$1" id
  legacy_java_app_load_list
  for id in "${LEGACY_JAVA_APP_LIST[@]}"; do
    legacy_java_app_parse "${id}" || continue
    [ "${legacy_dir}" = "${dir_name}" ] && return 0
  done
  return 1
}

legacy_java_app_svc_dir() {
  local id="$1"
  legacy_java_app_parse "${id}" || return 1
  echo "${BACKEND_DIR}/${legacy_dir}"
}

legacy_java_app_has_startup() {
  local id="$1" dir
  dir="$(legacy_java_app_svc_dir "${id}")" || return 1
  [ -d "${dir}" ] && [ -x "${dir}/startup.sh" ]
}

legacy_java_app_pid() {
  local id="$1"
  local dir jar
  legacy_java_app_parse "${id}" || return 1
  dir="${BACKEND_DIR}/${legacy_dir}"
  jar="${legacy_jar}"
  ps -ef 2>/dev/null | grep -v grep | grep '[j]ava' | grep -F "${jar}" | awk '{print $2}' | head -1
}

legacy_java_app_unit_id() {
  echo "java_app-$1.service"
}

# 是否在 daemon-startup 中跳过 Nacos 注册校验
legacy_java_app_skip_nacos() {
  local id="$1"
  legacy_java_app_parse "${id}" || return 1
  case "${legacy_flags}" in
  skip_nacos|no_nacos|1|yes|true) return 0 ;;
  esac
  return 1
}

# 安装 startup.sh 包装器（调用同目录 start.sh，兼容 systemd / daemon-startup）
legacy_java_app_install_wrapper() {
  local id="$1"
  local dir tpl dst
  legacy_java_app_parse "${id}" || return 1
  dir="${BACKEND_DIR}/${legacy_dir}"
  tpl="${CONTROL_MANUAL_DIR}/backend/legacy/startup-wrapper.sh"
  dst="${dir}/startup.sh"
  if [ ! -d "${dir}" ]; then
    print_red "目录不存在: ${dir}"
    return 1
  fi
  if [ ! -f "${dir}/start.sh" ]; then
    print_red "缺少 start.sh: ${dir}/start.sh"
    return 1
  fi
  if [ ! -f "${tpl}" ]; then
    print_red "缺少模板: ${tpl}"
    return 1
  fi
  cp -pf "${tpl}" "${dst}"
  chmod 755 "${dst}"
  if declare -F tools_agent_strip_crlf >/dev/null 2>&1; then
    tools_agent_strip_crlf "${dst}" "${dir}/start.sh"
  else
    sed -i 's/\r$//' "${dst}" 2>/dev/null || sed -i '' 's/\r$//' "${dst}" 2>/dev/null || true
    [ -f "${dir}/start.sh" ] && sed -i 's/\r$//' "${dir}/start.sh" 2>/dev/null || true
  fi
  print_green "已安装 startup.sh 包装器: ${dst}"
  return 0
}

legacy_java_app_install_all_wrappers() {
  local id
  legacy_java_app_load_list
  for id in "${LEGACY_JAVA_APP_LIST[@]}"; do
    legacy_java_app_install_wrapper "${id}" || print_yellow "跳过: ${id}"
  done
}

# 写入 java_app-<id>.service（依赖 legacy-services.ini）
write_java_app_legacy_unit_file() {
  local id="$1"
  local unit_file="$2"
  local svc_dir dep_unit delay slice after_dep pre_dep

  legacy_java_app_parse "${id}" || return 1
  svc_dir="${BACKEND_DIR}/${legacy_dir}"
  delay="$(java_app_randomized_delay_sec)"
  slice="$(java_app_slice_name)"

  if [ ! -x "${svc_dir}/startup.sh" ]; then
    print_yellow "遗留服务 ${id} 缺少 startup.sh，请先运行: backend/legacy-enable.sh ${id}"
    return 1
  fi

  after_dep=""
  pre_dep=""
  if [ -n "${legacy_dep}" ]; then
    dep_unit="$(legacy_java_app_unit_id "${legacy_dep}")"
    after_dep="
After=${dep_unit}
Wants=${dep_unit}"
    pre_dep="ExecStartPre=/bin/bash ${CONTROL_MANUAL_DIR}/backend/wait-backend-service.sh ${legacy_dep}"
  fi

  cat > "${unit_file}" <<-EOF
[Unit]
Description=Java backend legacy service (${id})
Wants=network-online.target nacos.service mysql.service redis.service
After=network-online.target nacos.service mysql.service redis.service${after_dep}
RandomizedDelaySec=${delay}

[Service]
Type=oneshot
RemainAfterExit=yes
Slice=${slice}
ExecStartPre=/bin/bash ${CONTROL_MANUAL_DIR}/backend/wait-middleware.sh
${pre_dep}
ExecStart=/bin/bash -lc 'LEGACY_START_QUIET=1 nice -n 10 ${svc_dir}/startup.sh start -q'
ExecStop=/bin/bash -lc '${svc_dir}/startup.sh stop'
TimeoutStartSec=300
TimeoutStopSec=180

[Install]
WantedBy=multi-user.target
EOF
  chmod 644 "${unit_file}"
  return 0
}

# 启动顺序：依赖项靠前
legacy_java_app_sort_for_start() {
  local -a ids=("$@")
  local -a out=()
  local id dep placed
  local -a pending=("${ids[@]}")

  while [ "${#pending[@]}" -gt 0 ]; do
    placed=0
    for id in "${pending[@]}"; do
      if legacy_java_app_is "${id}"; then
        legacy_java_app_parse "${id}" || continue
        if [ -n "${legacy_dep}" ]; then
          dep="${legacy_dep}"
          if printf '%s\n' "${pending[@]}" | grep -qx "${dep}"; then
            continue
          fi
        fi
      fi
      out+=("${id}")
      pending=($(printf '%s\n' "${pending[@]}" | grep -vx "${id}" || true))
      placed=1
      break
    done
    [ "${placed}" -eq 1 ] || break
  done
  out+=("${pending[@]}")
  echo "${out[@]}"
}

legacy_java_app_write_unit() {
  local id="$1"
  local unit_file="$2"
  if legacy_java_app_is "${id}"; then
    write_java_app_legacy_unit_file "${id}" "${unit_file}"
  else
    write_java_app_unit_file "${id}" "${unit_file}"
  fi
}
