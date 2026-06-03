#!/bin/bash
# author: yc
# 启动脚本时间
TIME=$(date "+%Y%m%d%H%M%S")
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共变量
. $BIN/../variables/public.conf
# 加载后端变量
. $BIN/../variables/backend.conf
# 加载nacos变量
. $BIN/../variables/nacos.conf
# 加载component变量
. $BIN/../variables/component.conf
# 加载公共脚本
. $BIN/../public.sh
# default dir
SOFTWARE_ROOT_DIR=$BACKEND_DIR
# default dir
SOFTWARE_LOCAL_DIR=$TEMPLATE_JAR_FILES_DIR
# 是否开启手动选择
INPUT=1
# 环境变量文件
VUL_ENV=${SOFTWARE_ROOT_DIR}/ENV_BACKEND_$NACOS_NAMESPACE
# 设置nacos集群
CLUSTER_NACOS_SERVER=''
for NODE in "${CLUSTER_ARRAY_NACOS[@]}"; do
  if [ -z "$CLUSTER_NACOS_SERVER" ]; then
    CLUSTER_NACOS_SERVER+="${NODE}:${NACOS_PORT}"
  else
    CLUSTER_NACOS_SERVER+=",${NODE}:${NACOS_PORT}"
  fi
done
# Usage
fun_print_usage() {
	printf "\033[33mUSAGE OPTION: $0 [-d install directory] [-s source directory] [-v software version]\033[0m\n"
}

# 截取参数
fun_shift() {
  while getopts ":d:s:v:i:" opt; do
    case $opt in
    d)
        SOFTWARE_ROOT_DIR=$OPTARG
        ;;
    i)
        INPUT=$OPTARG
        ;;
    s)
        SOFTWARE_LOCAL_DIR=$OPTARG
        ;;
    v)
        VERSION=$OPTARG
        ;;
    ?)
        printf "\033[31m%-16s%s\033[0m\n" "无效的选项" "-$OPTARG" 
        exit 2
        ;;
    esac
  done
}

# 输出变量
fun_print_var() {
  print_default_minus
  printf "\033[33m%-20s%s\033[0m\n" VERSION $VERSION
  printf "\033[33m%-20s%s\033[0m\n" SOFTWARE_LOCAL_DIR $SOFTWARE_LOCAL_DIR
  printf "\033[33m%-20s%s\033[0m\n" INSTALL_DIR ${SOFTWARE_ROOT_DIR}
}

fun_split_agent() {
  if [ -z $JAVA_AGENT ]; then
    return
  fi
  JAVA_AGENT="-javaagent:$JAVA_AGENT"
}

# 生成java服务启动脚本
fun_generic_script() {
  ### 环境变量配置
  echo NACOS_NAMESPACE="$NACOS_NAMESPACE"		> ${VUL_ENV}
  echo NACOS_ENV="$NACOS_ENV"				        >> ${VUL_ENV}
  echo CLUSTER_NACOS_SERVER="$CLUSTER_NACOS_SERVER"				      >> ${VUL_ENV}
  echo NACOS_HOST="$NACOS_HOST"				      >> ${VUL_ENV}
  echo NACOS_PORT="$NACOS_PORT"				      >> ${VUL_ENV}
  echo NACOS_USERNAME="$NACOS_USERNAME"			>> ${VUL_ENV}
  echo NACOS_PASSWORD="$NACOS_PASSWORD"			>> ${VUL_ENV}
  echo NACOS_CORE_AUTH_ENABLED="$NACOS_CORE_AUTH_ENABLED" >> ${VUL_ENV}
  # 启动脚本
  startup_script="$file_home_dirname/startup.sh"
  echo '#!/bin/bash'				                > ${startup_script}
  
  echo 'export JAVA_HOME="$JAVA_HOME"'      >> ${startup_script}
  echo 'export JAVA="$JAVA_HOME/bin/java"'  >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=/usr/java/default'  >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=/usr/java'      >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=$HOME/default'  >> ${startup_script}
  echo '[ -e   "$JAVA_HOME/bin/java" ] && JAVA="$JAVA_HOME/bin/java"'  >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && echo -e "\033[31m运行失败, 找不到JAVA HOME, 请检查JAVA环境配置或者重新安装JVM! \033[\0m"' >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && exit 1'  >> ${startup_script}

  echo "source ${VUL_ENV}"          >> ${startup_script}
  echo VERSION="$VERSION"		 >> ${startup_script}
  echo NACOS_SERVICE_NAME="$service_name"		 >> ${startup_script}
  echo FILE_FULL_NAME="${software_package_name}"	>> ${startup_script}
  echo DIR="${file_home_dirname}"		  >> ${startup_script}
  echo PID_FILE="${file_home_dirname}/${service_name}.pid"	>> ${startup_script}
  echo JVM_ARGS="\"${JVM_ARGS}\""				>> ${startup_script}
  service_name_v="${service_name//-/_}"
  server_port_s=server_port_${service_name_v}
  server_port=($(eval echo '${'"$server_port_s"'}'))
  if [ -n "${server_port}" ]
  then
    echo SERVER_PORT="\"${server_port}\""				>> ${startup_script}
  fi
  chmod 755 ${startup_script}
  # 启动脚本模板
  startup_script_tmp="${BIN}/script/startup.sh"
  # 启动脚本模板内容追加到启动脚本
  cat ${startup_script_tmp}  >> ${startup_script}
}

#fun_print_usage

fun_shift $*

fun_print_var

# 说明：不再拷贝脚本到 /usr/local/bin，systemd unit 直接引用 /opt/install/manual 下真实路径
. "${BIN}/java-app-unit.sh"

# 为指定后端服务生成 systemd 随机启动 unit 并 enable（不执行 start）
# 参数：服务名列表（与目录名一致，如 vuln-service）
function enable_backend_systemd_units_for() {
  local unit_dir="/usr/lib/systemd/system"
  local ts
  ts=$(date "+%Y%m%d%H%M%S")
  local backup_root="/opt/backend_backend/daemon-service/java-units/${ts}"
  mkdir -p "${backup_root}"

  if [ $# -eq 0 ]; then
    print_yellow "无成功部署的服务，跳过随机启动配置"
    return 0
  fi

  install_java_apps_slice

  local svc svc_dir unit_file enabled_count=0
  for svc in "$@"; do
    unit_file="${unit_dir}/java_app-${svc}.service"

    if [ -f "${unit_file}" ]; then
      cp -pf "${unit_file}" "${backup_root}/"
    fi

    if ! write_java_app_unit_file "${svc}" "${unit_file}"; then
      print_yellow "跳过随机启动配置（未找到 startup.sh）: ${BACKEND_DIR}/${svc}"
      continue
    fi
    systemctl enable "java_app-${svc}.service" >/dev/null 2>&1 || true
    enabled_count=$((enabled_count + 1))
    print_green "已配置随机启动: java_app-${svc}.service"
  done

  systemctl daemon-reload >/dev/null 2>&1 || true
  print_green "随机启动配置完成：${enabled_count} 个服务（仅 enable，未自动 start；备份: ${backup_root}）"
}

# 声明服务目录名称数组, 不包含版本号
declare -a service_dir_array
# 声明可执行的服务目录名称数组
declare -a available_array
# 准备服务
print_default_minus
c=0
for i in `ls $SOFTWARE_LOCAL_DIR | sort`; do
  if [[ ${i} == *.jar ]]; then
    ntmp=${i%-*}
    if [ $c -gt 0 ]
    then
        sp1=`expr ${c} % 3`
        if [ $sp1 -eq 0 ]
        then
            echo
        fi
    fi
    u=$(expr $c + 1)
    printf "\033[1m%s\033[0m" "$u. "
    printf "\033[32m%-40s\033[0m" "[$i]"
    service_dir_array[$u]=$i
    ((c++))
  fi
done
echo
if [[ ${#service_dir_array[*]} == 0 ]]; then
  printf "\033[33m%s\033[\0m\n" "在目录${SOFTWARE_LOCAL_DIR}中找不到可用的后端程序, 请检查是否安装!"
  exit 1
fi
if [ $INPUT -gt 0 ]; then
  print_default_minus
  printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
  read service_id
  printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$service_id]"
else
  service_id=0
fi

for i in $service_id;do
  if [ $i -eq 0 ]; then
    # 所有服务
    for a in ${!service_dir_array[@]}; do
      available_array[$a]=${service_dir_array[$a]}
    done
    break;
  elif [[ ${service_dir_array[$i]} != "" ]];then
    ((cc++))
    available_array[$cc]=${service_dir_array[$i]}
  fi
done

total_count=${#available_array[@]}
succ_count=0
fail_count=0
# 记录本次成功部署的服务名（用于后续仅对这些服务配置随机启动）
declare -a deployed_services=()
mkdir -vp ${SOFTWARE_ROOT_DIR} -m 755
chown -RL ${USER_NAME}:${GROUP_NAME} ${SOFTWARE_ROOT_DIR}
print_default_minus
for i in ${available_array[@]};do
  if [ $succ_count -eq 0 ]; then
    printf "\033[1m%-8s%-64s%-16s\\033[\0m\n" ACTION SOURCE DESTINATION
  fi
  # 服务名称, 不包含版本号及后缀(适用于nacos服务名称、)
  service_name=${i%-*}
  # 文件名称
  software_package_name=$i
  # 软件安装目录(软件家目录)
  file_home_dirname=${SOFTWARE_ROOT_DIR}/$service_name
  # 文件绝对路径
  file_absolute=${file_home_dirname}/$i
  if [ -e "${file_absolute}" ]; then
    backup_file="${file_home_dirname}/${i%.jar*}-${TIME}.jar"
    mv ${file_absolute} ${backup_file}
    printf "\033[33m%-8s%-64s%-16s\033[\0m\n" BACKUP ${file_absolute} ${backup_file}
    printf "\033[33m%-8s%-64s%-16s\033[\0m\n" UPDATE ${SOFTWARE_LOCAL_DIR}/$i ${file_absolute}
  else
    printf "\033[33m%-8s%-64s%-16s\033[\0m\n" INSTALL ${SOFTWARE_LOCAL_DIR}/$i ${file_absolute}
  fi
  if mkdir -p "${file_home_dirname}" -m 755 && cp -rf ${SOFTWARE_LOCAL_DIR}/$i "${file_home_dirname}/"; then
    # 生成运维脚本
    fun_generic_script
    if [ -x "${file_home_dirname}/startup.sh" ]; then
      deployed_services+=("${service_name}")
      succ_count=`expr ${succ_count} + 1`
    else
      print_red "部署失败: 未生成 startup.sh -> ${file_home_dirname}"
      fail_count=`expr ${fail_count} + 1`
    fi
  else
    print_red "部署失败: 拷贝 jar 失败 -> ${file_home_dirname}"
    fail_count=`expr ${fail_count} + 1`
  fi
done
chown -RL ${USER_NAME}:${GROUP_NAME} ${SOFTWARE_ROOT_DIR}
print_default_minus
printf "\033[1m%-16s\033[\0m" "TOTAL:[$total_count]"
printf "\033[32m%-16s\033[\0m" "SUCCESS:[$succ_count]"
printf "\033[31m%-16s\033[\0m\n" "FAILURE:[$fail_count]"

# 部署完成后：仅对成功部署的服务配置随机启动（enable），不自动 start
if [ ${succ_count} -gt 0 ]; then
  print_default_minus
  print_yellow "开始为已成功部署的服务配置随机启动（systemctl enable，不自动启动）..."
  enable_backend_systemd_units_for "${deployed_services[@]}"
  print_yellow "如需启动服务: systemctl start java_app-<服务名>.service  或执行 backend/startup.sh"
  _pf_state_dir="${CONTROL_MANUAL_DIR:-${BIN}/..}/.state"
  mkdir -p "${_pf_state_dir}"
  : > "${_pf_state_dir}/last-backend-deployed.list"
  for _pf_svc in "${deployed_services[@]}"; do
    echo "${_pf_svc}" >> "${_pf_state_dir}/last-backend-deployed.list"
  done
else
  print_yellow "无成功部署的服务，跳过随机启动配置"
fi

