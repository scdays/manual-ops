#!/bin/bash
# 一键部署流水线（P0）
# 组件顺序与菜单一致：JDK → SFTP → MySQL → Redis → ZK → Kafka → ES → Nacos → MinIO

PF_COMP_IDS=(01 09 05 06 02 03 04 07 08)
PF_COMP_NAMES=(jdk sftp mysql redis zookeeper kafka elasticsearch nacos minio)
PF_COMP_LABELS=(JDK SFTP MySQL Redis Zookeeper Kafka Elasticsearch Nacos MinIO)

pf_component_install_one() {
  local id="$1"
  local name="$2"
  local script="${MANUAL_DIR}/component/${id}.${name}.sh"
  local pkg_dir="${CONTROL_PACKAGE_DIR:-/opt/resources/binary}"

  if [ ! -f "${script}" ]; then
    pf_err "缺少脚本: ${script}"
    return 1
  fi

  if [ "${name}" != "sftp" ] && [ "${name}" != "jdk" ]; then
    mkdir -p /tmp/resources/binary
    if ls "${pkg_dir}/${name}"*.tar.gz "${pkg_dir}/${name}"*.tgz "${pkg_dir}/${name}"*.xz 2>/dev/null | head -1 | grep -q .; then
      cp -fv "${pkg_dir}/${name}"*.tar.gz "${pkg_dir}/${name}"*.tgz "${pkg_dir}/${name}"*.xz /tmp/resources/binary/ 2>/dev/null || true
    fi
  fi

  bash "${script}" -i
}

pf_enable_all_components() {
  local entry script
  # shellcheck disable=SC1091
  . "${MANUAL_DIR}/component/component-daemon-lib.sh"
  for entry in "${COMP_DAEMON_LIST[@]}"; do
    comp_parse_entry "${entry}"
    if ! comp_is_local_node "${comp_cluster}"; then
      continue
    fi
    pf_warn "enable/regen: ${comp_script}"
    comp_regen_and_enable_one "${comp_script}" || pf_warn "组件 ${comp_script} enable 未完全成功，可稍后重试"
  done
  comp_systemctl_daemon_reload || true
}

pf_enable_selected_components() {
  # 仅对“本次自定义选择”的组件执行 regen+enable，避免误触发其它已分配组件
  # 入参：组件脚本名数组（如：zookeeper kafka mysql）
  local -a selected=("$@")
  local entry
  local -a enabled=()
  local s

  if [ "${#selected[@]}" -eq 0 ]; then
    return 0
  fi

  # shellcheck disable=SC1091
  . "${MANUAL_DIR}/component/component-daemon-lib.sh"

  for entry in "${COMP_DAEMON_LIST[@]}"; do
    comp_parse_entry "${entry}"
    if ! comp_is_local_node "${comp_cluster}"; then
      continue
    fi
    for s in "${selected[@]}"; do
      if [ "${comp_script}" = "${s}" ]; then
        pf_warn "enable/regen: ${comp_script}"
        comp_regen_and_enable_one "${comp_script}" || pf_warn "组件 ${comp_script} enable 未完全成功，可稍后重试"
        enabled+=("${comp_script}")
      fi
    done
  done
  comp_systemctl_daemon_reload || true
  pf_ok "已处理组件: ${enabled[*]}"
}

# 将安装短名（zookeeper）映射为 component/daemon-startup 菜单序号
pf_daemon_comp_ids_for_names() {
  local -a names=("$@")
  local -a ids=()
  local name idx script

  if [ "${#names[@]}" -eq 0 ]; then
    echo ""
    return 0
  fi

  # shellcheck disable=SC1091
  . "${MANUAL_DIR}/component/component-daemon-lib.sh"
  comp_print_component_menu >/dev/null

  for name in "${names[@]}"; do
    for idx in "${!comp_menu_array[@]}"; do
      script="${comp_menu_array[$idx]%%:*}"
      if [ "${script}" = "${name}" ]; then
        ids+=("${idx}")
        break
      fi
    done
  done
  (IFS=' '; echo "${ids[*]}")
}

pf_daemon_start_selected_components() {
  local -a names=("$@")
  local -a need=()
  local name ids

  # shellcheck disable=SC1091
  . "${MANUAL_DIR}/component/component-daemon-lib.sh"

  for name in "${names[@]}"; do
    if comp_component_is_active "${name}"; then
      pf_ok "${name} 已在运行，跳过重复启动"
      continue
    fi
    need+=("${name}")
  done

  if [ "${#need[@]}" -eq 0 ]; then
    pf_ok "所选中间件均已运行，无需 daemon-startup"
    return 0
  fi

  ids="$(pf_daemon_comp_ids_for_names "${need[@]}")"
  if [ -z "${ids}" ]; then
    pf_warn "待启动项无可 daemon 管理的组件（如 jdk/sftp），跳过"
    return 0
  fi
  pf_warn "按依赖顺序启动中间件: ${need[*]} → 序号 [${ids}]"
  START_INTERVAL=10 bash "${MANUAL_DIR}/component/daemon-startup.sh" -o 0 -s "${ids}" || pf_warn "部分中间件启动失败"
}

pf_ensure_backend_conf() {
  if [ -n "${BACKEND_DIR:-}" ]; then
    return 0
  fi
  if [ -f "${MANUAL_DIR}/lib/lite.sh" ]; then
    # shellcheck disable=SC1091
    . "${MANUAL_DIR}/lib/lite.sh"
    lite_load_conf_install "${MANUAL_DIR}/backend" 2>/dev/null && return 0
  fi
  # shellcheck disable=SC1091
  . "${MANUAL_DIR}/variables/backend.conf" 2>/dev/null || true
}

pf_backend_daemon_ids_for_services() {
  local -a want=("$@")
  declare -a service_array=()
  local svc_dir svc u c=0 i ids="" w

  if [ "${#want[@]}" -eq 0 ]; then
    echo ""
    return 0
  fi

  pf_ensure_backend_conf || true
  # shellcheck disable=SC1091
  . "${MANUAL_DIR}/backend/legacy-java-app.sh"

  for svc_dir in "${BACKEND_DIR}"/*; do
    [ -d "${svc_dir}" ] || continue
    svc=$(basename "${svc_dir}")
    legacy_java_app_is_deploy_dir "${svc}" && continue
    [ -x "${svc_dir}/startup.sh" ] || continue
    u=$((c + 1))
    service_array[$u]=${svc}
    c=$((c + 1))
  done
  legacy_java_app_load_list
  for svc in "${LEGACY_JAVA_APP_LIST[@]}"; do
    legacy_java_app_has_startup "${svc}" || continue
    u=$((c + 1))
    service_array[$u]=${svc}
    c=$((c + 1))
  done

  for w in "${want[@]}"; do
    for i in "${!service_array[@]}"; do
      if [ "${service_array[$i]}" = "${w}" ]; then
        ids="${ids} ${i}"
        break
      fi
    done
  done
  echo "${ids# }"
}

pf_daemon_start_last_backend_deployed() {
  local f="${MANUAL_DIR}/.state/last-backend-deployed.list"
  local -a deployed=()
  local line ids

  if [ ! -f "${f}" ] || [ ! -s "${f}" ]; then
    pf_warn "未找到本次 backend 部署记录，跳过后端启动"
    return 0
  fi
  while IFS= read -r line || [ -n "${line}" ]; do
    [ -n "${line}" ] && deployed+=("${line}")
  done < "${f}"

  ids="$(pf_backend_daemon_ids_for_services "${deployed[@]}")"
  if [ -z "${ids}" ]; then
    pf_warn "无法在 daemon 菜单匹配本次部署的后端: ${deployed[*]}"
    return 0
  fi
  pf_warn "启动后端（仅本次部署）: ${deployed[*]} → 序号 [${ids}]"
  START_MODE=serial START_INTERVAL=15 bash "${MANUAL_DIR}/backend/daemon-startup.sh" -o 0 -s "${ids}" || pf_warn "部分后端启动失败"
}

pf_daemon_start_frontend_nginx() {
  if [ -x "${MANUAL_DIR}/frontend/daemon-startup.sh" ]; then
    pf_warn "启动前端 nginx..."
    bash "${MANUAL_DIR}/frontend/daemon-startup.sh" -o 0 || pf_warn "nginx 启动失败"
  else
    pf_warn "未找到 frontend/daemon-startup.sh，跳过前端启动"
  fi
}

pf_deploy_confirm_local() {
  if pf_cluster_is_multi "${MANUAL_DIR}" 2>/dev/null; then
    pf_warn "检测到多节点集群分配（host-all.ini）"
    pf_warn "本菜单仅在本机 ${LOCAL_SERVER_ADDRESS:-$(pf_display_local_host)} 执行；多节点请用主菜单 [5]"
    pf_confirm "仍继续本机部署" || return 1
  fi
  return 0
}

PF_SELECTED_COMP_IDS=()
PF_SELECTED_COMP_NAMES=()

pf_deploy_pick_components() {
  PF_SELECTED_COMP_IDS=()
  PF_SELECTED_COMP_NAMES=()

  pf_title "自定义 · 选择组件（本机）"
  echo "输入序号（空格分隔），0=全选；直接回车=取消"
  echo
  local i u
  for i in "${!PF_COMP_IDS[@]}"; do
    u=$((i + 1))
    printf "  [%d] %s\n" "${u}" "${PF_COMP_LABELS[$i]}"
  done
  echo
  read -r -p "请输入序号: " REPLY

  if [ -z "${REPLY}" ]; then
    return 0
  fi

  if [ "${REPLY}" = "0" ]; then
    PF_SELECTED_COMP_IDS=("${PF_COMP_IDS[@]}")
    PF_SELECTED_COMP_NAMES=("${PF_COMP_NAMES[@]}")
    return 0
  fi

  for i in ${REPLY}; do
    if [[ "${i}" =~ ^[0-9]+$ ]] && [ "${i}" -ge 1 ] && [ "${i}" -le "${#PF_COMP_IDS[@]}" ]; then
      PF_SELECTED_COMP_IDS+=("${PF_COMP_IDS[$((i - 1))]}")
      PF_SELECTED_COMP_NAMES+=("${PF_COMP_NAMES[$((i - 1))]}")
    else
      pf_warn "忽略无效序号: ${i}"
    fi
  done
  return 0
}

pf_deploy_install_components() {
  local do_start="${1:-0}"
  local i=0

  if [ "${#PF_SELECTED_COMP_IDS[@]}" -eq 0 ]; then
    pf_warn "未选择任何组件"
    return 1
  fi

  pf_title "安装组件"
  while [ "${i}" -lt "${#PF_SELECTED_COMP_IDS[@]}" ]; do
    pf_run_step "安装 ${PF_SELECTED_COMP_NAMES[$i]}" pf_component_install_one "${PF_SELECTED_COMP_IDS[$i]}" "${PF_SELECTED_COMP_NAMES[$i]}" || return 1
    i=$((i + 1))
  done

  if [ "${do_start}" = "0" ]; then
    pf_run_step "组件随机启动 unit（仅本次选择）" pf_enable_selected_components "${PF_SELECTED_COMP_NAMES[@]}" \
      || pf_warn "部分组件 enable 失败，可在高级菜单重试"
  else
    pf_warn "安装脚本已配置 unit/enable/启动，跳过重复 regen"
    pf_daemon_start_selected_components "${PF_SELECTED_COMP_NAMES[@]}"
  fi
  return 0
}

pf_deploy_custom_components() {
  local do_start=0

  pf_deploy_confirm_local || return 1
  pf_title "[1] 自定义部署组件"

  pf_deploy_pick_components || return 1
  if [ "${#PF_SELECTED_COMP_IDS[@]}" -eq 0 ]; then
    pf_warn "未选择组件，已取消"
    return 1
  fi

  if pf_confirm "是否安装完成后按依赖顺序启动未运行的组件"; then
    do_start=1
  fi

  pf_deploy_install_components "${do_start}" || return 1
  pf_ok "自定义组件部署完成"
  return 0
}

pf_deploy_custom_backend() {
  local do_start=0 backend_input=1

  pf_deploy_confirm_local || return 1
  pf_title "[2] 自定义部署后端（JAVA）"

  pf_title "自定义 · 后端 JAVA 服务"
  echo "  [1] 交互选择（可选一个/多个/0=全部）"
  echo "  [2] 部署全部后端 JAR"
  echo
  read -r -p "请选择 [1-2]: " REPLY
  case "${REPLY}" in
    2) backend_input=0 ;;
    1|"") backend_input=1 ;;
    *) pf_warn "无效选择，按交互模式"; backend_input=1 ;;
  esac
  if pf_confirm "是否在部署完成后启动本次部署的后端服务（串行）"; then
    do_start=1
  fi

  pf_run_step "部署后端 JAR" bash "${MANUAL_DIR}/backend/setup.sh" -i "${backend_input}" || return 1

  if [ "${do_start}" = "1" ]; then
    pf_daemon_start_last_backend_deployed
  else
    pf_warn "未自动启动后端；可在高级菜单 backend/daemon-startup 启停"
  fi
  pf_ok "自定义后端部署完成"
  return 0
}

pf_deploy_custom_frontend() {
  local do_start=0

  pf_deploy_confirm_local || return 1
  pf_title "[3] 自定义部署前端（NGINX / STATIC）"

  if pf_confirm "是否在部署完成后启动 nginx"; then
    do_start=1
  fi

  pf_run_step "部署前端（交互选择 STATIC/NGINX）" bash "${MANUAL_DIR}/frontend/setup.sh" -i || return 1

  if [ "${do_start}" = "1" ]; then
    pf_daemon_start_frontend_nginx
  fi
  pf_ok "自定义前端部署完成"
  return 0
}

pf_deploy_all_components() {
  pf_deploy_confirm_local || return 1
  pf_title "[4] 一键部署全部组件"
  pf_warn "将安装: ${PF_COMP_LABELS[*]}"

  if ! pf_confirm "确认开始（耗时较长）"; then
    return 1
  fi

  PF_SELECTED_COMP_IDS=("${PF_COMP_IDS[@]}")
  PF_SELECTED_COMP_NAMES=("${PF_COMP_NAMES[@]}")
  pf_deploy_install_components 0 || return 1
  pf_ok "一键组件部署完成"
  return 0
}

pf_deploy_all_backend() {
  local do_start=0

  pf_deploy_confirm_local || return 1
  pf_title "[5] 一键部署全部后端（JAVA）"

  if ! pf_confirm "将部署 template/jar 目录下全部后端 JAR"; then
    return 1
  fi
  if pf_confirm "是否在部署完成后启动全部已部署的后端服务"; then
    do_start=1
  fi

  pf_run_step "部署后端 JAR（全部）" bash "${MANUAL_DIR}/backend/setup.sh" -i 0 || return 1

  if [ "${do_start}" = "1" ]; then
    pf_daemon_start_last_backend_deployed
  fi
  pf_ok "一键后端部署完成"
  return 0
}

pf_deploy_all_frontend() {
  local do_start=0

  pf_deploy_confirm_local || return 1
  pf_title "[6] 一键部署全部前端（NGINX + STATIC）"

  if ! pf_confirm "将部署全部前端项（静态资源 + Nginx 配置）"; then
    return 1
  fi
  if pf_confirm "是否在部署完成后启动 nginx"; then
    do_start=1
  fi

  pf_run_step "部署前端（全部）" bash -lc "printf '0\n' | bash '${MANUAL_DIR}/frontend/setup.sh' -i" || return 1

  if [ "${do_start}" = "1" ]; then
    pf_daemon_start_frontend_nginx
  fi
  pf_ok "一键前端部署完成"
  return 0
}

pf_deploy_menu() {
  pf_title "步骤 2/3 · 部署"
  echo "  [1] 自定义部署组件（JDK / SFTP / MySQL / Redis / ZK / Kafka / ES / Nacos / MinIO）"
  echo "  [2] 自定义部署后端服务（JAVA）"
  echo "  [3] 自定义部署前端服务（NGINX / STATIC）"
  echo "  [4] 一键部署组件（JDK & SFTP & MySQL & Redis & ZK & Kafka & ES & Nacos & MinIO）"
  echo "  [5] 一键部署后端服务（JAVA）"
  echo "  [6] 一键部署前端服务（NGINX & STATIC）"
  echo "  [0] 返回"
  echo
  read -r -p "请选择: " REPLY
  case "${REPLY}" in
  1) pf_deploy_custom_components; pf_pause ;;
  2) pf_deploy_custom_backend; pf_pause ;;
  3) pf_deploy_custom_frontend; pf_pause ;;
  4) pf_deploy_all_components; pf_pause ;;
  5) pf_deploy_all_backend; pf_pause ;;
  6) pf_deploy_all_frontend; pf_pause ;;
  0|"") return 1 ;;
  *) pf_warn "无效选项"; pf_pause ;;
  esac
}
