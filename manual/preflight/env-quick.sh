#!/bin/bash
# 单机全栈：快速写入 host-all.ini + public.conf CLUSTER_ARRAY（部署前置 P0）

pf_env_quick_single_node() {
  local ip="${1:-}"
  local manual_dir="$2"
  local public_conf="${manual_dir}/variables/public.conf"
  local host_conf="${manual_dir}/variables/host-all.ini"
  local comp script cluster_var

  if [ -z "${ip}" ]; then
    ip="${LOCAL_SERVER_ADDRESS:-}"
  fi
  if [ -z "${ip}" ]; then
    ip=$(hostname -I 2>/dev/null | awk '{print $1}')
  fi
  if [ -z "${ip}" ]; then
    pf_err "无法探测本机 IP，请手动运行 playbook/variables.sh -l"
    return 1
  fi
  if ! pf_is_valid_host "${ip}"; then
    pf_err "无效本机 IP: ${ip}（请勿输入菜单序号；可留空自动探测）"
    return 1
  fi

  pf_ok "本机 IP: ${ip}"

  if [ ! -f "${host_conf}" ] || [ ! -f "${public_conf}" ]; then
    pf_err "缺少配置文件: ${host_conf} 或 ${public_conf}"
    return 1
  fi

  # shellcheck disable=SC1091
  . "${host_conf}"

  sed -i "s|^LOCAL_SERVER_ADDRESS=.*|LOCAL_SERVER_ADDRESS=${ip}|g" "${public_conf}"
  sed -i "s|^node=.*|node=(${ip})|g" "${host_conf}"

  local -a comps=(jdk zookeeper kafka elasticsearch mysql redis nacos minio sftp backend frontend nginx)
  local -a clusters=(JDK ZOOKEEPER KAFKA ELASTICSEARCH MYSQL REDIS NACOS MINIO SFTP BACKEND FRONTEND NGINX)

  local i=0
  while [ "${i}" -lt "${#comps[@]}" ]; do
    comp="${comps[$i]}"
    cluster_var="CLUSTER_ARRAY_${clusters[$i]}"
    if [ "${comp}" = "frontend" ]; then
      cluster_var="CLUSTER_ARRAY_PAGE_VULN"
    fi
    sed -i "s|^node_${comp}=.*|node_${comp}=(${ip})|g" "${host_conf}"
    if grep -q "^${cluster_var}=" "${public_conf}" 2>/dev/null; then
      sed -i "s|^${cluster_var}=.*|${cluster_var}=(${ip})|g" "${public_conf}"
    else
      echo "${cluster_var}=(${ip})" >> "${public_conf}"
    fi
    i=$((i + 1))
  done

  # MinIO 单节点简单模式（写入 component.conf）
  local comp_conf="${manual_dir}/variables/component.conf"
  if [ -f "${comp_conf}" ]; then
    for kv in "MINIO_ERASURE_CODE_ENABLE=0" "MINIO_DISK_MNT_NUM=1" "MINIO_DISK_PREFIX=node"; do
      key="${kv%%=*}"
      val="${kv#*=}"
      if grep -q "^${key}=" "${comp_conf}" 2>/dev/null; then
        sed -i "s|^${key}=.*|${key}=${val}|g" "${comp_conf}"
      else
        echo "${key}=${val}" >> "${comp_conf}"
      fi
    done
  fi

  pf_ok "已应用单机全栈节点分配（${ip}）"
  pf_warn "密码/端口等仍使用 variables/*.conf 现有值；完整向导请选「环境配置 · 完整向导」"
  return 0
}

pf_env_wizard_menu() {
  local manual_dir="$1"
  local ip

  pf_title "步骤 1/3 · 环境准备"
  echo "  [1] 单机全栈（推荐：全部组件指向本机 IP）"
  echo "  [2] 完整配置向导（variables.sh：多节点 / 自定义分配）"
  echo "  [3] 仅检测环境（磁盘 / 内存 / 关键目录）"
  echo "  [4] 多节点集群向导（playbook · 实验）"
  echo "  [0] 返回主菜单"
  echo
  read -r -p "请选择: " REPLY
  case "${REPLY}" in
  1)
    ip="${LOCAL_SERVER_ADDRESS:-}"
    read -r -p "本机 IP [${ip:-自动}]: " ip_in
    ip="${ip_in:-${ip}}"
    pf_env_quick_single_node "${ip}" "${manual_dir}" || return 1
    pf_pause
    ;;
  2)
    bash "${manual_dir}/playbook/variables.sh"
    ;;
  3)
    bash "${manual_dir}/preflight/env-check.sh" "${manual_dir}"
    pf_pause
    ;;
  4)
    pf_cluster_menu
    ;;
  0|"") return 1 ;;
  *) pf_warn "无效选择" ;;
  esac
  return 0
}
