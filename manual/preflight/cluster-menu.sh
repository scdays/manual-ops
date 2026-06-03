#!/bin/bash
# 多节点集群 · TUI 入口（环境 / 部署 / 验收）

pf_cluster_menu() {
  local manual_dir="${MANUAL_DIR}"

  while true; do
    pf_cluster_warn_experimental
    pf_title "多节点集群 · Playbook"

    if pf_cluster_is_multi "${manual_dir}"; then
      pf_ok "已识别为多节点（$(pf_cluster_node_count "${manual_dir}") 个节点）"
    else
      pf_warn "当前 host-all.ini 似为单机；可先完成节点/组件分配"
    fi
    echo
    echo "  --- 环境 ---"
    echo "  [1]  节点与组件分配总览"
    echo "  [2]  SSH 连通性检查"
    echo "  [3]  SSH 免密配置 (playbook/ssh.sh)"
    echo "  [4]  配置节点列表 (variables.sh -n / -o)"
    echo "  [5]  组件节点分配 (variables.sh -c)"
    echo "  [6]  变量与地址回填 (variables.sh -v)"
    echo "  [7]  后端分组分配 (variables.sh -b)"
    echo "  --- 部署 ---"
    echo "  [8]  批量安装中间件 (playbook/component.sh -i)"
    echo "  [9]  批量部署后端 JAR (playbook/backend.sh -i)"
    echo "  [10] 批量部署前端 (playbook/frontend.sh -i)"
    echo "  [11] 本机中间件 enable (daemon-service，仅本机组件)"
    echo "  --- 验收 ---"
    echo "  [12] 多节点端口验收"
    echo "  [13] 本机部署验收 (preflight verify)"
    echo "  [0]  返回主菜单"
    echo
    read -r -p "请选择: " REPLY
    case "${REPLY}" in
    1)
      pf_cluster_print_matrix "${manual_dir}"
      pf_pause
      ;;
    2)
      pf_cluster_ssh_test_all "${manual_dir}"
      pf_pause
      ;;
    3)
      bash "${manual_dir}/playbook/ssh.sh"
      ;;
    4)
      pf_title "配置节点列表"
      echo "  [1] 手动输入节点 (variables.sh -n)"
      echo "  [2] 从 /etc/hosts 导入 (variables.sh -o)"
      read -r -p "请选择: " sub
      case "${sub}" in
      1) bash "${manual_dir}/playbook/variables.sh" -n ;;
      2) bash "${manual_dir}/playbook/variables.sh" -o ;;
      *) pf_warn "已取消" ;;
      esac
      ;;
    5) bash "${manual_dir}/playbook/variables.sh" -c ;;
    6) bash "${manual_dir}/playbook/variables.sh" -v ;;
    7) bash "${manual_dir}/playbook/variables.sh" -b ;;
    8)
      pf_cluster_confirm_playbook "component.sh -i" || continue
      bash "${manual_dir}/playbook/component.sh" -i
      pf_pause
      ;;
    9)
      pf_cluster_confirm_playbook "backend.sh -i" || continue
      bash "${manual_dir}/playbook/backend.sh" -i
      pf_pause
      ;;
    10)
      pf_cluster_confirm_playbook "frontend.sh -i" || continue
      bash "${manual_dir}/playbook/frontend.sh" -i
      pf_pause
      ;;
    11)
      pf_warn "仅对本机 (${LOCAL_SERVER_ADDRESS:-?}) 上安装的组件生成 systemd unit"
      bash "${manual_dir}/component/daemon-service.sh"
      pf_pause
      ;;
    12)
      pf_cluster_verify_multi "${manual_dir}"
      pf_pause
      ;;
    13)
      pf_verify_pipeline "${manual_dir}"
      pf_pause
      ;;
    0|"") return 0 ;;
    *) pf_warn "无效选择" ;;
    esac
  done
}

# 按 host-all.ini 在各节点 IP 上探测组件端口（从控制机发起 TCP）
pf_cluster_verify_multi() {
  local manual_dir="$1"
  local ok=0 fail=0
  local h comp port comps

  pf_title "多节点端口验收"

  pf_load_conf "${manual_dir}" public component mysql nacos || return 1

  pf_cluster_unique_nodes "${manual_dir}" || return 1

  if [ "${#PF_CLUSTER_NODES[@]}" -eq 0 ]; then
    pf_warn "未解析到集群节点，将仅执行 nacos.conf 地址探测（请先 variables.sh -n/-c）"
  else
    pf_warn "--- 按节点探测（控制机 → 节点:端口）---"
    for h in ${PF_CLUSTER_NODES[@]+"${PF_CLUSTER_NODES[@]}"}; do
      comps="$(pf_cluster_components_on_host "${h}" "${manual_dir}")"
      if [ -z "${comps}" ]; then
        pf_warn "节点 ${h}: 未在 host-all.ini 分配中间件组件"
        continue
      fi
      pf_warn "节点 ${h}: ${comps}"
      for comp in ${comps}; do
        port="$(pf_cluster_port_for_comp "${comp}")"
        [ -n "${port}" ] || continue
        pf_check_port "${h}" "${port}" "${comp}@${h}" && ok=$((ok + 1)) || fail=$((fail + 1))
      done
    done
  fi

  pf_warn "--- 配置一致性（nacos.conf 地址）---"
  pf_check_port "${MYSQL_MASTER_HOST:-127.0.0.1}" "${MYSQL_MASTER_PORT:-3306}" "MySQL(cfg)" && ok=$((ok + 1)) || fail=$((fail + 1))
  pf_check_port "${NACOS_HOST:-127.0.0.1}" "${NACOS_PORT:-8848}" "Nacos(cfg)" && ok=$((ok + 1)) || fail=$((fail + 1))
  pf_check_port "${REDIS_HOST:-127.0.0.1}" "${REDIS_PORT:-6379}" "Redis(cfg)" && ok=$((ok + 1)) || fail=$((fail + 1))

  if [ -n "${KAFKA_HOSTS:-}" ]; then
    IFS=',' read -ra _ki <<< "${KAFKA_HOSTS}"
    for _item in "${_ki[@]}"; do
      _h="${_item%%:*}"
      _p="${_item##*:}"
      pf_check_port "${_h}" "${_p}" "Kafka(cfg)" && ok=$((ok + 1)) || fail=$((fail + 1))
    done
  fi

  _es="$(pf_pick_host "${ES_HOST:-127.0.0.1}")"
  if [ -n "${_es}" ]; then
    pf_check_port "${_es}" "${ES_HTTP_PORT:-9200}" "ES(cfg)" && ok=$((ok + 1)) || fail=$((fail + 1))
  fi

  for _h in ${MINIO_HOSTS:-127.0.0.1}; do
    pf_check_port "${_h}" "${MINIO_PORT:-9000}" "MinIO(cfg)" && ok=$((ok + 1)) || fail=$((fail + 1))
  done

  pf_line
  if [ "${fail}" -eq 0 ]; then
    pf_ok "多节点验收通过（${ok} 项 OK）"
  else
    pf_warn "多节点验收：${ok} 项 OK，${fail} 项需处理"
  fi

  local report="/opt/backend_backend/daemon-service/preflight-cluster-verify-$(date +%Y%m%d%H%M%S).txt"
  mkdir -p "$(dirname "${report}")"
  {
    echo "preflight cluster verify $(date)"
    echo "nodes: ${PF_CLUSTER_NODES[*]:-}"
    echo "ok=${ok} fail=${fail}"
  } >"${report}"
  pf_ok "报告: ${report}"
  return 0
}
