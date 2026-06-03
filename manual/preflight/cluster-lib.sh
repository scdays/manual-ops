#!/bin/bash
# 多节点集群 · 公共库（读取 host-all.ini、SSH 探测、分配总览）
# 兼容 preflight.sh 的 set -u

PF_CLUSTER_SSH_USER="${PF_CLUSTER_SSH_USER:-root}"
PF_CLUSTER_SSH_OPTS=(-o BatchMode=yes -o ConnectTimeout=8 -o StrictHostKeyChecking=accept-new)
PF_CLUSTER_NODES=()
PF_CLUSTER_U_DEPTH=0

# 临时关闭 set -u（可嵌套；解析 host-all.ini / 空数组展开）
pf_cluster_u_off() {
  if [ "${PF_CLUSTER_U_DEPTH}" -eq 0 ]; then
    PF_CLUSTER_U_WAS=""
    case $- in
    *u*) PF_CLUSTER_U_WAS=1; set +u ;;
    esac
  fi
  PF_CLUSTER_U_DEPTH=$((PF_CLUSTER_U_DEPTH + 1))
}

pf_cluster_u_restore() {
  [ "${PF_CLUSTER_U_DEPTH}" -gt 0 ] || return 0
  PF_CLUSTER_U_DEPTH=$((PF_CLUSTER_U_DEPTH - 1))
  if [ "${PF_CLUSTER_U_DEPTH}" -eq 0 ] && [ -n "${PF_CLUSTER_U_WAS:-}" ]; then
    set -u
    unset PF_CLUSTER_U_WAS
  fi
}

pf_cluster_first_host() {
  pf_cluster_host "$1"
}

pf_cluster_host() {
  local arr_name="$1" host=""
  pf_cluster_u_off
  host="$(eval "echo \${${arr_name}[0]:-}")"
  pf_cluster_u_restore
  pf_pick_host "${host}" "${NACOS_HOST:-}" "${MYSQL_MASTER_HOST:-}" "${REDIS_HOST:-}" "127.0.0.1"
}

pf_cluster_warn_experimental() {
  pf_warn "【多节点模式】依赖 playbook SSH 批量脚本，尚未经充分生产验证；建议先在测试环境演练。"
  pf_warn "控制节点: $(pf_display_local_host)  手册: preflight/CHECKLIST.md"
  pf_line
}

pf_cluster_load_host_ini() {
  local manual_dir="$1"
  local host_ini="${manual_dir}/variables/host-all.ini"
  if [ ! -f "${host_ini}" ]; then
    pf_err "缺少 ${host_ini}"
    return 1
  fi
  pf_cluster_u_off
  # shellcheck disable=SC1090
  . "${host_ini}"
  pf_cluster_u_restore
  return 0
}

# 安全追加去重节点
pf_cluster_nodes_add() {
  local h="$1" existing
  pf_is_valid_host "${h}" || return 0
  for existing in ${PF_CLUSTER_NODES[@]+"${PF_CLUSTER_NODES[@]}"}; do
    if [ "${existing}" = "${h}" ]; then
      return 0
    fi
  done
  PF_CLUSTER_NODES+=("${h}")
}

# 收集 host-all.ini 中全部合法节点 IP（去重）→ PF_CLUSTER_NODES
pf_cluster_unique_nodes() {
  local manual_dir="$1"
  local -a all=()
  local var val h

  PF_CLUSTER_NODES=()

  pf_cluster_u_off
  pf_cluster_load_host_ini "${manual_dir}" || {
    pf_cluster_u_restore
    return 1
  }

  if declare -p node >/dev/null 2>&1; then
  if [ "${#node[@]}" -gt 0 ]; then
    all+=("${node[@]}")
  fi
  fi

  for var in node_jdk node_zookeeper node_kafka node_elasticsearch node_mysql node_redis \
    node_nacos node_minio node_sftp node_backend node_frontend node_nginx; do
    val="$(eval "echo \${${var}[@]:-}")"
    for h in ${val}; do
      [ -n "${h}" ] && all+=("${h}")
    done
  done

  for h in "${all[@]}"; do
    pf_cluster_nodes_add "${h}"
  done

  export PF_CLUSTER_NODES
  pf_cluster_u_restore
  return 0
}

pf_cluster_node_count() {
  local manual_dir="$1"
  local n=0
  pf_cluster_unique_nodes "${manual_dir}" || return 1
  n=${#PF_CLUSTER_NODES[@]}
  echo "${n}"
}

pf_cluster_is_multi() {
  local manual_dir="$1"
  local n=0
  n="$(pf_cluster_node_count "${manual_dir}" 2>/dev/null || echo 0)"
  n="${n:-0}"
  [ "${n}" -gt 1 ] 2>/dev/null
}

pf_cluster_is_local_host() {
  local h="$1"
  local local_hint
  local_hint="$(pf_pick_host "${LOCAL_SERVER_ADDRESS:-}" "${NACOS_HOST:-}" "${MYSQL_MASTER_HOST:-}" "")"
  [ "${h}" = "${local_hint}" ] || [ "${h}" = "127.0.0.1" ] || [ "${h}" = "localhost" ]
}

pf_cluster_node_ips_for_comp() {
  local comp="$1"
  local var="node_${comp}" out=""
  pf_cluster_u_off
  out="$(eval "echo \${${var}[@]:-}")"
  pf_cluster_u_restore
  echo "${out}"
}

pf_cluster_print_matrix() {
  local manual_dir="$1"
  local comp nodes_line

  pf_cluster_u_off
  pf_cluster_load_host_ini "${manual_dir}" || {
    pf_cluster_u_restore
    return 1
  }
  pf_cluster_u_restore

  pf_cluster_unique_nodes "${manual_dir}" || return 1

  nodes_line="${PF_CLUSTER_NODES[*]:-}"
  pf_warn "集群节点 (${#PF_CLUSTER_NODES[@]}): ${nodes_line:-（无）}"
  pf_warn "组件 → 节点 IP（host-all.ini）"
  printf "  %-18s %s\n" "组件" "节点"
  pf_line

  pf_cluster_u_off
  if declare -p script_component >/dev/null 2>&1; then
    for comp in "${script_component[@]}"; do
      printf "  %-18s %s\n" "${comp}" "$(pf_cluster_node_ips_for_comp "${comp}")"
    done
  else
    pf_warn "host-all.ini 未定义 script_component"
  fi

  if declare -p script_backend >/dev/null 2>&1 && [ "${#script_backend[@]}" -gt 0 ]; then
    pf_line
    printf "  %-18s %s\n" "backend(默认)" "$(pf_cluster_node_ips_for_comp backend)"
    local name
    for name in botany asset base vul; do
      if declare -p "node_backend_${name}" >/dev/null 2>&1; then
        printf "  %-18s %s\n" "backend_${name}" "$(eval "echo \${node_backend_${name}[@]}")"
      fi
    done
  fi
  pf_cluster_u_restore
  return 0
}

pf_cluster_ssh_test_one() {
  local host="$1"
  if pf_cluster_is_local_host "${host}"; then
    pf_ok "[OK] SSH/本机 ${host}"
    return 0
  fi
  if ssh "${PF_CLUSTER_SSH_OPTS[@]}" "${PF_CLUSTER_SSH_USER}@${host}" "echo OK" >/dev/null 2>&1; then
    pf_ok "[OK] SSH ${PF_CLUSTER_SSH_USER}@${host}"
    return 0
  fi
  pf_err "[FAIL] SSH ${PF_CLUSTER_SSH_USER}@${host}（请先 playbook/ssh.sh 或配置密钥）"
  return 1
}

pf_cluster_ssh_test_all() {
  local manual_dir="$1"
  local ok=0 fail=0 h

  pf_title "SSH 连通性检查"
  pf_cluster_unique_nodes "${manual_dir}" || return 1

  if [ "${#PF_CLUSTER_NODES[@]}" -eq 0 ]; then
    pf_err "未解析到合法节点 IP，请先配置 host-all.ini / variables.sh -n"
    return 1
  fi

  for h in ${PF_CLUSTER_NODES[@]+"${PF_CLUSTER_NODES[@]}"}; do
    if pf_cluster_ssh_test_one "${h}"; then
      ok=$((ok + 1))
    else
      fail=$((fail + 1))
    fi
  done

  pf_line
  if [ "${fail}" -eq 0 ]; then
    pf_ok "全部 ${ok} 个节点 SSH 可用"
    return 0
  fi
  pf_warn "${ok} 成功，${fail} 失败"
  return 1
}

pf_cluster_port_for_comp() {
  case "$1" in
  mysql) echo "${MYSQL_MASTER_PORT:-3306}" ;;
  redis) echo "${REDIS_PORT:-6379}" ;;
  nacos) echo "${NACOS_PORT:-8848}" ;;
  zookeeper) echo "${ZOOKEEPER_PORT:-2181}" ;;
  kafka) echo "${KAFKA_PORT:-9092}" ;;
  elasticsearch) echo "${ES_HTTP_PORT:-9200}" ;;
  minio) echo "${MINIO_PORT:-9000}" ;;
  *) echo "" ;;
  esac
}

pf_cluster_components_on_host() {
  local target="$1"
  local manual_dir="$2"
  local comp ips ip

  pf_cluster_u_off
  pf_cluster_load_host_ini "${manual_dir}" || {
    pf_cluster_u_restore
    return 1
  }
  for comp in mysql redis nacos zookeeper kafka elasticsearch minio; do
    ips="$(pf_cluster_node_ips_for_comp "${comp}")"
    for ip in ${ips}; do
      if [ "${ip}" = "${target}" ]; then
        echo "${comp}"
      fi
    done
  done
  pf_cluster_u_restore
}

pf_cluster_confirm_playbook() {
  local action="$1"
  pf_warn "将调用 playbook: ${action}"
  pf_warn "要求: 各节点 root SSH 免密、/opt/resources 在控制机可访问"
  pf_confirm "确认继续" || return 1
  if ! pf_cluster_ssh_test_all "${MANUAL_DIR}"; then
    pf_warn "部分节点 SSH 未通过，仍继续可能导致远程安装失败"
    pf_confirm "仍要继续" || return 1
  fi
  return 0
}
