#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
. $BIN/../variables/host-all.ini
. $BIN/../variables/public.conf
. $BIN/../public.sh
. $BIN/../replace.sh
MANUAL_DIR=$(cd $BIN/.. && pwd)
PUBLIC_CONF=$MANUAL_DIR/variables/public.conf
COMPONENT_CONF=$MANUAL_DIR/variables/component.conf
HOST_CONF=$MANUAL_DIR/variables/host-all.ini
CONFIGURABLE_INI=$BIN/conf/configurable.ini

# 已由组件节点分配自动写入、不再交互询问的地址类变量
AUTO_NODE_ADDRESS_VARS=(
  MYSQL_MASTER_HOST MYSQL_SLAVE_HOST
  NACOS_HOST KAFKA_HOSTS ES_HOST REDIS_HOST MINIO_HOSTS SFTP_HOST
  GATEWAY_HOST
)

# 由 config_minio_storage 向导配置，避免 config_variables 重复询问
MINIO_STORAGE_VARS=(
  MINIO_ERASURE_CODE_ENABLE MINIO_DISK_MNT_NUM MINIO_DISK_PREFIX
)

reload_host_ini() {
  # shellcheck disable=SC1091
  . "${HOST_CONF}"
}

reload_public_conf() {
  # shellcheck disable=SC1091
  . "${PUBLIC_CONF}"
}

reload_component_conf() {
  # shellcheck disable=SC1091
  . "${COMPONENT_CONF}"
}

reload_all_ini() {
  reload_host_ini
  reload_public_conf
  reload_component_conf
}

# public.conf 中 CLUSTER_ARRAY 变量名（frontend 与 PAGE_VULN 对齐）
resolve_cluster_var_name() {
  local comp_upper="$1"
  if [ "${comp_upper}" = "FRONTEND" ]; then
    echo "CLUSTER_ARRAY_PAGE_VULN"
  else
    echo "CLUSTER_ARRAY_${comp_upper}"
  fi
}

first_ip_from_node_var() {
  local varname="$1"
  local -a arr=()
  # shellcheck disable=SC2178,SC2128
  arr=($(eval echo '${'"${varname}"'[@]}'))
  echo "${arr[0]:-}"
}

second_ip_from_node_var() {
  local varname="$1"
  local -a arr=()
  arr=($(eval echo '${'"${varname}"'[@]}'))
  if [ "${#arr[@]}" -ge 2 ]; then
    echo "${arr[1]}"
  else
    echo "${arr[0]:-}"
  fi
}

all_ips_from_node_var() {
  local varname="$1"
  eval echo '${'"${varname}"'[@]}'
}

# 将 host-all.ini 中的数组变量格式化为完整展示（多个 IP/名称空格分隔）
array_var_to_string() {
  local varname="$1"
  local -a arr=()
  arr=($(eval echo '${'"${varname}"'[@]}'))
  echo "${arr[*]}"
}

sed_set_conf() {
  local path="$1" key="$2" value="$3"
  if grep -q "^${key}=" "${path}" 2>/dev/null; then
    sed -i "s|^${key}=.*|${key}=${value}|g" "${path}"
  else
    echo "${key}=${value}" >> "${path}"
  fi
}

var_is_auto_node_address() {
  local k="$1" v
  for v in "${AUTO_NODE_ADDRESS_VARS[@]}"; do
    if [ "${v}" = "${k}" ]; then
      return 0
    fi
  done
  return 1
}

var_is_minio_storage_var() {
  local k="$1" v
  for v in "${MINIO_STORAGE_VARS[@]}"; do
    if [ "${v}" = "${k}" ]; then
      return 0
    fi
  done
  return 1
}

# 根据 host-all.ini 中 node_* 分配结果，写入 mysql/nacos/frontend 等 conf 的地址字段
apply_node_defaults_to_confs() {
  reload_all_ini
  # shellcheck disable=SC1091
  . "${MANUAL_DIR}/variables/component.conf"

  local mysql_ip mysql_slave nacos_ip redis_ip sftp_ip nginx_ip
  local kafka_hosts es_hosts minio_hosts ip

  mysql_ip="$(first_ip_from_node_var node_mysql)"
  mysql_slave="$(second_ip_from_node_var node_mysql)"
  nacos_ip="$(first_ip_from_node_var node_nacos)"
  redis_ip="$(first_ip_from_node_var node_redis)"
  sftp_ip="$(first_ip_from_node_var node_sftp)"
  nginx_ip="$(first_ip_from_node_var node_nginx)"

  print_yellow '根据「分配组件节点 IP」结果，自动填充配置文件中的节点地址...'
  print_default_minus

  if [ -n "${mysql_ip}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/mysql.conf" MYSQL_MASTER_HOST "${mysql_ip}"
    sed_set_conf "${MANUAL_DIR}/variables/mysql.conf" MYSQL_SLAVE_HOST "${mysql_slave}"
    print_green "mysql.conf <= node_mysql($(array_var_to_string node_mysql)): MASTER=${mysql_ip} SLAVE=${mysql_slave}"
  else
    print_yellow "跳过 mysql.conf：未配置 node_mysql"
  fi

  if [ -n "${nacos_ip}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/nacos.conf" NACOS_HOST "${nacos_ip}"
    print_green "nacos.conf <= node_nacos($(array_var_to_string node_nacos)): NACOS_HOST=${nacos_ip}"
  fi

  if [ -n "${redis_ip}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/nacos.conf" REDIS_HOST "${redis_ip}"
    print_green "nacos.conf <= node_redis($(array_var_to_string node_redis)): REDIS_HOST=${redis_ip}"
  fi

  kafka_hosts=""
  for ip in $(all_ips_from_node_var node_kafka); do
    if [ -z "${kafka_hosts}" ]; then
      kafka_hosts="${ip}:${KAFKA_PORT}"
    else
      kafka_hosts="${kafka_hosts},${ip}:${KAFKA_PORT}"
    fi
  done
  if [ -n "${kafka_hosts}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/nacos.conf" KAFKA_HOSTS "${kafka_hosts}"
    print_green "nacos.conf <= node_kafka($(array_var_to_string node_kafka)): KAFKA_HOSTS=${kafka_hosts}"
  fi

  es_hosts=""
  for ip in $(all_ips_from_node_var node_elasticsearch); do
    if [ -z "${es_hosts}" ]; then
      es_hosts="${ip}"
    else
      es_hosts="${es_hosts},${ip}"
    fi
  done
  if [ -n "${es_hosts}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/nacos.conf" ES_HOST "${es_hosts}"
    print_green "nacos.conf <= node_elasticsearch($(array_var_to_string node_elasticsearch)): ES_HOST=${es_hosts}"
  fi

  minio_hosts="$(all_ips_from_node_var node_minio | xargs echo)"
  if [ -n "${minio_hosts}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/nacos.conf" MINIO_HOSTS "${minio_hosts}"
    print_green "nacos.conf <= node_minio($(array_var_to_string node_minio)): MINIO_HOSTS=${minio_hosts}"
  fi

  if [ -n "${sftp_ip}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/nacos.conf" SFTP_HOST "${sftp_ip}"
    print_green "nacos.conf <= node_sftp($(array_var_to_string node_sftp)): SFTP_HOST=${sftp_ip}"
  fi

  if [ -n "${nginx_ip}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/frontend.conf" GATEWAY_HOST "${nginx_ip}"
    print_green "frontend.conf <= node_nginx($(array_var_to_string node_nginx)): GATEWAY_HOST=${nginx_ip}"
  elif [ -n "${LOCAL_SERVER_ADDRESS:-}" ]; then
    sed_set_conf "${MANUAL_DIR}/variables/frontend.conf" GATEWAY_HOST "${LOCAL_SERVER_ADDRESS}"
    print_yellow "frontend.conf: GATEWAY_HOST 使用本机 IP ${LOCAL_SERVER_ADDRESS}（未配置 node_nginx）"
  fi

  print_default_minus
}
## 设置本机IP地址
function config_local() {
    print_yellow '开始设置本机IP地址'
    print_default_minus
    declare -a addressArray
    if_cmd=`command -v ifconfig`
    if [ -z "$if_cmd" ]
    then
        localAddressArray=($(hostname -i))
    else
        localAddressArray=($(ifconfig | grep -E 'inet [0-9]' | awk '{print $2}'))
    fi
    for i in "${!localAddressArray[@]}"
    do
        if [ $i -gt 0 ]
        then
            sp1=`expr ${i} % 3`
            if [ $sp1 -eq 0 ]
            then
                echo
            fi
        fi
        printf "\033[1m%-32s%s\033[\0m" $i-${localAddressArray[i]}
        addressArray[$i]=${localAddressArray[i]}
    done
    echo
    print_default_minus
    read  -p "请选择使用的本机IP地址: [$LOCAL_SERVER_ADDRESS] " index
    if [ -n "$index" ] && [ -n "${addressArray[index]}" ]
    then
        localIp=${addressArray[index]}
        sed -i "s|^LOCAL_SERVER_ADDRESS=.*|LOCAL_SERVER_ADDRESS=${localIp}|g" $PUBLIC_CONF
        print_green "已设置本机IP地址为: ${localIp}"
    else
        print_yellow "输入不正确, 已忽略本机IP地址配置!"
    fi
    reload_public_conf    print_default_minus
}

## 设置所有节点IP地址
function config_nodes_hosts() {
    print_yellow '开始设置所有节点IP地址'
    print_default_minus
    hosts_ips=`cat /etc/hosts | awk '{print $1}'`
    hosts_ip_array=(`echo $hosts_ips`)
    i=0
    declare -a addressArray
    for ip in "${hosts_ip_array[@]}"
    do
        if [ $ip == "::1" ]
        then
            continue
        fi
        if [ $i -gt 0 ]
        then
            sp1=`expr ${i} % 3`
            if [ $sp1 -eq 0 ]
            then
                echo
            fi
        fi
        printf "\033[1m%-32s%s\033[\0m" $i-${ip}
        addressArray[$i]=${ip}
        i=$[$i+1]
    done
    echo
    print_default_minus
    nodes=''
    read  -p "请输入【IP地址列表】中的序号(如0 1 2): [${node[*]}] " ids
    check_empty ${ids}
    if [ $? -eq 0 ]
    then 
        indexArray=($ids)
        for index in "${indexArray[@]}"
        do
            if [ -n "${addressArray[index]}" ]
            then
                if [ -z "$nodes" ]
                then
                    nodes=${addressArray[index]}
                else
                    nodes="$nodes ${addressArray[index]}"
                fi
            fi
        done
        sed -i "s|^node=.*|node=($nodes)|g" $HOST_CONF
        print_green "已配置所有节点IP地址: " `cat $HOST_CONF | grep -e "^node="`
        reload_host_ini
    else
        print_yellow "输入不正确, 已忽略节点配置!"
    fi
    print_default_minus
}

## 设置所有节点IP地址
function config_nodes() {
    print_yellow '开始设置所有节点IP地址'
    print_default_minus
    nodes=''
    read  -p "请输入全部节点的IP地址(多个地址使用空格分隔):" nodes
    # 输入检查
    check_empty ${nodes}
    if [ $? -eq 1 ]
    then 
        print_yellow "输入不正确, 已忽略节点配置!"
        print_default_minus
        return
    fi
    sed -i "s|^node=.*|node=($nodes)|g" $HOST_CONF
    print_green "已配置所有节点IP地址: " `cat $HOST_CONF | grep -e "^node="`
    reload_host_ini
    print_default_minus
}

## 组件节点分配IP地址
function config_component() {
    print_yellow '开始分配组件节点IP地址'
    reload_host_ini
    print_default_minus
    declare -a node_batch_exec
    declare -a node_cluster_array_exec
    declare -a node_exec_remark
    check_empty "${node[@]}"
    if [ $? -eq 1 ]
    then
        print_yellow "服务器节点信息未配置, 已忽略组件配置!"
        print_default_minus
        return
    fi
    print_green 'IP地址列表:'
    print_default_minus
    for i in "${!node[@]}"
    do
        if [ $i -gt 0 ]
        then
            sp1=`expr ${i} % 3`
            if [ $sp1 -eq 0 ]
            then
                echo
            fi
        fi
        printf "\033[1m%-32s%s\033[\0m" $i-${node[i]}
    done
    echo
    # 循环设置组件节点IP地址
    print_default_minus
    # 所有软件集中在一起分配节点
    #script_component=(jdk zookeeper kafka elasticsearch mysql redis nacos minio sftp backend page_vuln nginx)
    #cluster_component=(JDK ZOOKEEPER KAFKA ELASTICSEARCH MYSQL REDIS NACOS MINIO SFTP BACKEND PAGE_VULN NGINX)
    for i in "${!script_component[@]}"
    do
        node_cluster="$(resolve_cluster_var_name "${cluster_component[i]}")"
        component=${script_component[i]}
        node_temp=node_${component}
        nodeField="$(array_var_to_string "${node_temp}")"
        read  -p "开始设置[${component}], 请输入【IP地址列表】中的序号(如0 1 2): [${nodeField}] " ids
        check_empty ${ids}
        if [ $? -eq 1 ]
        then 
            #print_yellow "输入不正确, 已忽略${component}配置!"
            continue
        fi
        ips=''
        idArray=($ids)
        # 循环输入的序号
        for id in "${idArray[@]}"
        do
            ip=${node[$id]}
            if [ -z "$ip" ]
            then
                print_red "已忽略不正确的输入项[$id]"
                continue
            fi
            if [ -z "$ips" ]
            then
                ips=$ip
            else
                ips="$ips $ip"
            fi
            ((c++))
        done
        if [ -n "$ips" ]
        then
            node_batch_exec[$c]="sed -i 's|^${node_temp}=.*|${node_temp}=($ips)|g' $HOST_CONF"
            node_cluster_array_exec[$c]="sed -i 's|^${node_cluster}=.*|${node_cluster}=($ips)|g' $PUBLIC_CONF"
            node_exec_remark[$c]="已设置${component}的节点IP地址: => $ips"
        fi
    done
    print_default_minus
    if [ ${#node_batch_exec[@]} -gt 0 ]
    then
        for i in "${!node_batch_exec[@]}"
        do
            eval ${node_batch_exec[$i]}
            eval ${node_cluster_array_exec[$i]}
            if [ $? -eq 0 ]
            then 
                print_green "${node_exec_remark[$i]}"
            else 
                print_red "${node_batch_exec[$i]}"
            fi
        done
        print_default_minus
    fi
    reload_all_ini
}

# 写入 component.conf 中的 MinIO 存储三要素
write_minio_storage_conf() {
  local erasure="$1" disk_num="$2" prefix="$3"
  sed_set_conf "${COMPONENT_CONF}" MINIO_ERASURE_CODE_ENABLE "${erasure}"
  sed_set_conf "${COMPONENT_CONF}" MINIO_DISK_MNT_NUM "${disk_num}"
  sed_set_conf "${COMPONENT_CONF}" MINIO_DISK_PREFIX "${prefix}"
  reload_component_conf
}

# 简单模式默认值：无纠删码、单目录
apply_minio_storage_simple_default() {
  local prefix="${MINIO_DISK_PREFIX:-node}"
  write_minio_storage_conf 0 1 "${prefix}"
  print_green "MinIO 简单模式: ERASURE=0 DISK_MNT_NUM=1 PREFIX=${prefix}"
  print_yellow "数据目录: \${MOUNTED_ON}/storage/minio/data/${prefix}1"
}

minio_storage_is_simple_default() {
  [ "${MINIO_ERASURE_CODE_ENABLE:-0}" -eq 0 ] \
    && [ "${MINIO_DISK_MNT_NUM:-4}" -eq 1 ]
}

# 根据 node_minio / CLUSTER_ARRAY_MINIO 引导 MinIO 存储配置
config_minio_storage() {
  reload_all_ini
  local minio_n minio_nodes
  minio_nodes="$(array_var_to_string node_minio)"
  minio_n=$(eval echo '${#node_minio[@]}')
  if [ "${minio_n}" -eq 0 ]; then
    minio_n=$(eval echo '${#CLUSTER_ARRAY_MINIO[@]}')
    minio_nodes="$(array_var_to_string CLUSTER_ARRAY_MINIO)"
  fi

  # 单节点：默认简单模式，无需交互（除非显式 MINIO_STORAGE_INTERACTIVE=1）
  if [ "${minio_n}" -le 1 ] && [ "${MINIO_STORAGE_INTERACTIVE:-0}" != "1" ]; then
    if minio_storage_is_simple_default; then
      print_green "MinIO 单节点: 已为简单模式 (ERASURE=0, DISK=1, PREFIX=${MINIO_DISK_PREFIX:-node})，跳过"
      print_default_minus
      return 0
    fi
    print_yellow "MinIO 单节点: 自动应用简单模式 (ERASURE=0, DISK=1，无纠删码/单目录)"
    apply_minio_storage_simple_default
    print_default_minus
    return 0
  fi

  print_yellow 'MinIO 存储布局配置（写入 component.conf，安装 MinIO 时生效）'
  print_green "MinIO 节点: ${minio_nodes:-未分配}（共 ${minio_n} 个）"
  print_green "当前: ERASURE=${MINIO_ERASURE_CODE_ENABLE:-0} DISK_NUM=${MINIO_DISK_MNT_NUM:-4} PREFIX=${MINIO_DISK_PREFIX:-node}"
  print_default_minus
  echo "说明:"
  echo "  - ERASURE=0：单目录模式（集群每节点 1 个目录），无独立挂载盘时选此项"
  echo "  - ERASURE=1：纠删码，需 ${MINIO_DISK_PREFIX:-node}1..N 多个数据目录（多盘或独立挂载）"
  echo "  - DISK_MNT_NUM：纠删码时每节点目录数，建议 4/8/16（关闭纠删码时填 1）"
  print_default_minus
  echo "推荐方案:"
  echo "  1. 集群简单（默认）: ERASURE=0, DISK=1 — 每节点单目录，最常见"
  echo "  2. 集群纠删码: ERASURE=1, DISK=4 — 每节点 ≥4 盘/目录"
  echo "  3. 手动输入三项"
  echo "  （直接回车 = 应用方案 1 简单模式）"
  print_default_minus
  read -r -p "请选择 [1-3，回车=简单模式]: " choice

  if [ -z "${choice}" ] || [ "${choice}" = "1" ]; then
    apply_minio_storage_simple_default
    print_default_minus
    return 0
  fi

  local erasure disk prefix
  prefix="${MINIO_DISK_PREFIX:-node}"

  case "${choice}" in
  2)
    erasure=1
    disk=4
    read -r -p "每节点数据目录数 [4-16，默认 4]: " disk_in
    if [ -n "${disk_in}" ]; then
      disk="${disk_in}"
    fi
    if [ "${disk}" -lt 4 ] 2>/dev/null || [ "${disk}" -gt 16 ] 2>/dev/null; then
      print_yellow "目录数应在 4~16，已使用 4"
      disk=4
    fi
    write_minio_storage_conf "${erasure}" "${disk}" "${prefix}"
    print_green "已设置 MinIO 存储: ERASURE=${erasure} DISK_MNT_NUM=${disk} PREFIX=${prefix}"
    print_yellow "数据目录示例: \${MOUNTED_ON}/storage/minio/data/${prefix}1 .. ${prefix}${disk}"
    ;;
  3)
    read -r -p "MINIO_ERASURE_CODE_ENABLE [0|1，当前 ${MINIO_ERASURE_CODE_ENABLE:-0}]: " erasure_in
    read -r -p "MINIO_DISK_MNT_NUM [1或4-16，当前 ${MINIO_DISK_MNT_NUM:-4}]: " disk_in
    read -r -p "MINIO_DISK_PREFIX [当前 ${MINIO_DISK_PREFIX:-node}]: " prefix_in
    erasure="${erasure_in:-${MINIO_ERASURE_CODE_ENABLE:-0}}"
    disk="${disk_in:-${MINIO_DISK_MNT_NUM:-4}}"
    prefix="${prefix_in:-${MINIO_DISK_PREFIX:-node}}"
    write_minio_storage_conf "${erasure}" "${disk}" "${prefix}"
    print_green "已设置 MinIO 存储: ERASURE=${erasure} DISK_MNT_NUM=${disk} PREFIX=${prefix}"
    print_yellow "数据目录示例: \${MOUNTED_ON}/storage/minio/data/${prefix}1 .. ${prefix}${disk}"
    ;;
  *)
    print_yellow "无效选择，已应用简单模式"
    apply_minio_storage_simple_default
    ;;
  esac
  print_default_minus
}

function config_variables() {
    apply_node_defaults_to_confs
    config_minio_storage

    configFile=(public mysql nacos frontend)
    content=`cat $CONFIGURABLE_INI`
    declare -a var_batch_exec
    declare -a var_exec_remark
    u=0
    for name in "${configFile[@]}"
    do
        path="${MANUAL_DIR}/variables/${name}.conf"
        print_yellow "开始设置[${path}]（节点地址已自动填充，仅询问其余属性）"
        print_default_minus
        properties=`parse_variables_all $path && echo`
        for i in $properties
        do
            left=${i%${fs}*}
            right=${i#*${fs}}
            if [[ "$content" != *$left* ]]
            then
                continue
            fi
            if var_is_auto_node_address "${left}"; then
                continue
            fi
            if var_is_minio_storage_var "${left}"; then
                continue
            fi
            u=$((u + 1))
            read  -p "设置${left}属性: [${right}] " value
            if [ -n "$value" ]
            then
                var_batch_exec[$u]="sed -i 's|^${left}=.*|${left}=$value|g' $path"
                var_exec_remark[$u]="已修改属性配置 => ${left} : $value"
            fi
        done
        print_default_minus
    done    
    if [ ${#var_batch_exec[@]} -gt 0 ]
    then
        for i in "${!var_batch_exec[@]}"
        do
            eval ${var_batch_exec[$i]}
            if [ $? -eq 0 ]
            then 
                print_green "${var_exec_remark[$i]}"
            else 
                print_red "${var_batch_exec[$i]}"
            fi
        done
        print_default_minus
    fi
}

## 扩展的配置
function config_backend_ext() {
    print_default_minus
    declare -a node_backend_exec
    declare -a node_backend_exec_remark
    declare -a script_backend_exec
    declare -a script_backend_exec_remark
    check_empty "${node[@]}"
    if [ $? -eq 1 ]
    then
        print_yellow "服务器节点信息未配置, 已忽略组件配置!"
        print_default_minus
        return
    fi
    print_green '软件列表:'
    print_default_minus
    for i in "${!script_backend[@]}"
    do
        if [ $i -gt 0 ]
        then
            sp1=`expr ${i} % 3`
            if [ $sp1 -eq 0 ]
            then
                echo
            fi
        fi
        printf "\033[1m%-32s%s\033[\0m" $i-${script_backend[i]}
    done
    echo
    # 循环设置组件节点IP地址
    echo
    print_green 'IP地址列表:'
    print_default_minus
    for i in "${!node[@]}"
    do
        if [ $i -gt 0 ]
        then
            sp1=`expr ${i} % 3`
            if [ $sp1 -eq 0 ]
            then
                echo
            fi
        fi
        printf "\033[1m%-32s%s\033[\0m" $i-${node[i]}
    done
    echo
    print_default_minus
    print_yellow '开始为后端服务分配服务器(可选设置)'
    print_yellow '第一步: 给服务分组'
    print_yellow '第二步: 给服务组分配服务器'
    print_yellow '第三步: 给服务组添加服务'
    print_default_minus
    read  -p "请输入分组名称(别名, 数字或者小写英文字母, 多个分组需空格隔开, 如g1 g2): " group
    if [ -z "$group" ]
    then
        print_yellow "输入不正确, 已忽略分组配置!"
        print_default_minus
        return
    fi 
    suffix=($group)
    for name in "${suffix[@]}"
    do
        node_temp=node_backend_$name
        nodeField="$(array_var_to_string "${node_temp}")"
        if [ -n "${nodeField}" ]
        then
            print_yellow "分组[$name]已存在节点的IP地址配置: ${nodeField}"
        fi
        read  -p "开始设置组[${name}]的IP地址, 请输入【IP地址列表】中的序号(如0 1 2): " ipIds
        if [ -z "$ipIds" ]
        then
            print_yellow "输入不正确, 已忽略分组配置!"
            print_default_minus
            return
        fi
        ips=''
        idArray=($ipIds)
        # 循环输入的序号
        for id in "${idArray[@]}"
        do
            ip=${node[$id]}
            if [ -z "$ip" ]
            then
                print_red "已忽略不正确的输入项[$id]"
                continue
            fi
            if [ -z "$ips" ]
            then
                ips=$ip
            else
                ips="$ips $ip"
            fi
            ((ic++))
        done
        if [ -n "$ips" ]
        then
            line=`cat $HOST_CONF | grep -E "^${node_temp}=.*"`
            if [ -n "$line" ]; then
                node_backend_exec[$ic]="sed -i 's|^${node_temp}=.*|${node_temp}=($ips)|g' $HOST_CONF"
            else
                node_backend_exec[$ic]="echo '${node_temp}=($ips)' >> $HOST_CONF"
            fi
            node_backend_exec_remark[$ic]="已设置分组[${name}]的节点IP地址: => $ips"
        fi

        script_temp=script_backend_$name
        scriptField="$(array_var_to_string "${script_temp}")"
        if [ -n "${scriptField}" ]
        then
            print_yellow "分组[$name]已存在节点的软件名称配置: ${scriptField}"
        fi
        read  -p "开始设置组[${name}]的软件名称, 请输入【软件列表】中的序号(如0 1 2): " scriptIds
        if [ -z "$scriptIds" ]
        then
            print_yellow "输入不正确, 已忽略分组配置!"
            print_default_minus
            return
        fi
        scripts=''
        scriptArray=($scriptIds)
        # 循环输入的序号
        for id in "${scriptArray[@]}"
        do
            script=${script_backend[$id]}
            if [ -z "$script" ]
            then
                print_red "已忽略不正确的输入项[$id]"
                continue
            fi
            if [ -z "$scripts" ]
            then
                scripts=$script
            else
                scripts="$scripts $script"
            fi
            ((sc++))
        done
        if [ -n "$scripts" ]
        then
            line=`cat $HOST_CONF | grep -E "^${script_temp}=.*"`
            if [ -n "$line" ]
            then                script_backend_exec[$sc]="sed -i 's|^${script_temp}=.*|${script_temp}=($scripts)|g' $HOST_CONF"
            else
                script_backend_exec[$sc]="echo '${script_temp}=($scripts)' >> $HOST_CONF"
            fi
            script_backend_exec_remark[$sc]="已设置分组[${name}]的软件名称: => $scripts"
        fi
    done
    print_default_minus
    if [ ${#script_backend_exec[@]} -gt 0 ]
    then
        for i in "${!script_backend_exec[@]}"
        do
            eval ${script_backend_exec[$i]}
            if [ $? -eq 0 ]
            then 
                print_green "${script_backend_exec_remark[$i]}"
            else 
                print_red "${script_backend_exec[$i]}"
            fi
        done
        print_default_minus
    fi
    if [ ${#node_backend_exec[@]} -gt 0 ]
    then
        for i in "${!node_backend_exec[@]}"
        do
            eval ${node_backend_exec[$i]}
            if [ $? -eq 0 ]
            then 
                print_green "${node_backend_exec_remark[$i]}"
            else 
                print_red "${node_backend_exec[$i]}"
            fi
        done
        print_default_minus
    fi
}

# Usage
print_help() {
    print_default_minus
	printf "\033[33mUSAGE : $0 [-hlncvbm]\033[0m\n"
    printf "\033[33m        [ h 帮助 ]\033[0m\n"
    printf "\033[33m        [ l 配置本机IP地址 ]\033[0m\n"
    printf "\033[33m        [ n 配置所有节点IP地址 ]\033[0m\n"
    printf "\033[33m        [ o 配置所有节点IP地址(基于/etc/hosts) ]\033[0m\n"
    printf "\033[33m        [ c 中间件、数据库节点分配IP地址 ]\033[0m\n"
    printf "\033[33m        [ v 变量初始设置 ]\033[0m\n"
    printf "\033[33m        [ m MinIO 存储布局(纠删码/磁盘) ]\033[0m\n"
    printf "\033[33m        [ 单节点 MinIO 默认自动 ERASURE=0；强制交互: MINIO_STORAGE_INTERACTIVE=1 ]\033[0m\n"
    printf "\033[33m        [ b 后端服务的节点分配 ]\033[0m\n"
    print_default_minus
}

# 截取参数
fun_shift() {
    str="$*"
    if [[ "${str}" == -* ]]; then
        str="${str:1}"
    fi
    while [ -n "$str" ]
    do
        i=${str:0:1}
        if [ "$i" == 'l' ]
        then
            config_local
        elif [ "$i" == 'n' ]
        then
            # 所有节点IP地址配置
            config_nodes
        elif [ "$i" == 'o' ]
        then
            # 所有节点IP地址配置(基于/etc/hosts)
            config_nodes_hosts
        elif [ "$i" == 'c' ]
        then
            # 给中间件、数据库节点分配IP地址
            config_component
        elif [ "$i" == 'v' ]
        then
            # 配置脚本运行的变量: 包括了: public.conf、nacos.conf、mysql.conf、frontend.conf等
            config_variables
        elif [ "$i" == 'm' ]
        then
            config_minio_storage
        elif [ "$i" == 'b' ]
        then
            # 配置后端服务的节点分配
            config_backend_ext
        elif [ "$i" == 'h' ]
        then
            print_help
            exit 0
        fi
        str="${str:1}"
    done
}

if [ $# -eq 0 ]
then
    print_help
    # 本机IP地址选择配置
    config_local
    # 所有节点IP地址配置
    config_nodes_hosts
    # 给中间件、数据库节点分配IP地址
    config_component
    # 配置脚本运行的变量: 包括了: public.conf、nacos.conf、mysql.conf、frontend.conf等
    config_variables
    # 配置后端服务的节点分配
    # config_backend_ext
else
    fun_shift $*
fi
print_green '配置已修改完成!'