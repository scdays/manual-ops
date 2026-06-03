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
# default backup dir
SOFTWARE_BACKUP_DIR=${BACKEND_DIR}_backup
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
  while getopts ":d:s:v:" opt; do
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
  
  echo '#!/bin/bash'				        > ${startup_script}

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
  echo JVM_ARGS="\"${JVM_ARGS}\""				>> ${startup_script}
  echo PID_FILE="${file_home_dirname}/${service_name}.pid"	>> ${startup_script}
  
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

fun_print_usage

fun_shift $*

fun_print_var

# 声明服务目录名称数组, 不包含版本号
declare -a service_dir_array
# 声明可执行的服务目录名称数组
declare -a available_array
# 准备服务
print_default_minus
c=0
for file in `ls $SOFTWARE_LOCAL_DIR | sort`; do
  if [[ ${file} == *.jar ]]; then
    ntmp=${filei%-*}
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
    printf "\033[32m%-40s\033[0m" "[${file}]"
    service_dir_array[$u]=$file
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
mkdir -vp ${SOFTWARE_ROOT_DIR} -m 755
chown -RL ${USER_NAME}:${GROUP_NAME} ${SOFTWARE_ROOT_DIR}
print_default_minus
printf "\033[1m%-8s%-64s%-16s\\033[\0m\n" ACTION SOURCE DESTINATION
for i in ${!available_array[@]};do
  filename=${available_array[i]}
  # 服务名称, 不包含版本号及后缀(适用于nacos服务名称、)
  service_name=${filename%-*}
  # 文件名称
  software_package_name=$filename
  # 软件安装目录(软件家目录)
  file_home_dirname=${SOFTWARE_ROOT_DIR}/$service_name
  file_backup_dirname=${SOFTWARE_BACKUP_DIR}/$service_name
  # 文件绝对路径
  file_absolute=${file_home_dirname}/$filename
  if [ -e "${file_absolute}" ]; then
    mkdir -p "${file_backup_dirname}" -m 755
    backup_file="${file_backup_dirname}/${filename%.jar*}-${TIME}.jar"
    mv ${file_absolute} ${backup_file}
    printf "\033[33m%-8s%-64s%-16s\033[\0m\n" BACKUP ${file_absolute} ${backup_file}
    printf "\033[33m%-8s%-64s%-16s\033[\0m\n" UPDATE ${SOFTWARE_LOCAL_DIR}/$filename ${file_absolute}
  else
    printf "\033[33m%-8s%-64s%-16s\033[\0m\n" INSTALL ${SOFTWARE_LOCAL_DIR}/$filename ${file_absolute}
  fi
  succ_count=`expr ${succ_count} + 1`
  mkdir -p "${file_home_dirname}" -m 755 && cp -rf ${SOFTWARE_LOCAL_DIR}/$filename "${file_home_dirname}/"
  # 生成运维脚本
  fun_generic_script
done
chown -RL ${USER_NAME}:${GROUP_NAME} ${SOFTWARE_ROOT_DIR}
print_default_minus
printf "\033[1m%-16s\033[\0m" "TOTAL:[$total_count]"
printf "\033[32m%-16s\033[\0m" "SUCCESS:[$succ_count]"
printf "\033[31m%-16s\033[\0m\n" "FAILURE:[`expr ${total_count} - ${succ_count}`]"