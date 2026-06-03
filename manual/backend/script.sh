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
  printf "\033[33mUSAGE OPTION: $0 [-d install directory] [-v software version]\033[0m\n"
}

# 截取参数
fun_shift() {
  while getopts ":a:d:i:v:" opt; do
    case $opt in
    a)
      if [ -n $OPTARG ]; then
        if [ -z $JAVA_AGENT ]; then
          JAVA_AGENT="-javaagent:${OPTARG}"
        else
          JAVA_AGENT="${JAVA_AGENT} -javaagent:${OPTARG}"
        fi
      fi
      ;;
    d)
      if [ -n $OPTARG ]; then
        SOFTWARE_ROOT_DIR=$OPTARG
      fi
      ;;
    i)
      if [ -n $OPTARG ]; then
        INPUT=$OPTARG
      fi
        ;;
    v)
      if [ -n $OPTARG ]; then
        VERSION=$OPTARG
      fi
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
  printf "\033[33m%-20s%s\033[0m\n" VERSION $VERSION
  printf "\033[33m%-20s%s\033[0m\n" INSTALL_DIR ${SOFTWARE_ROOT_DIR}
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
  echo VERSION="$ver"		 >> ${startup_script}
  echo NACOS_SERVICE_NAME="$service_name"		 >> ${startup_script}
  echo FILE_FULL_NAME="${software_package_name}"	>> ${startup_script}
  echo DIR="${file_home_dirname}"		  >> ${startup_script}
  echo JVM_ARGS="\"${JVM_ARGS}\""				>> ${startup_script}
  echo PID_FILE="${file_home_dirname}/${service_name}-${ver}.pid"	>> ${startup_script}
  echo JAVA_AGENT="\"${JAVA_AGENT}\""	>> ${startup_script}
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
print_default_minus
fun_print_var

# 声明jar文件的名称数组
declare -a filename_array
# 声明软件文件夹名称数组
declare -a forder_array
# 声明软件版本号数组
declare -a version_array

# 声明已选中jar文件的名称数组
declare -a on_filename_array
# 声明已选中软件文件夹名称数组
declare -a on_forder_array
# 声明已选中软件版本号数组
declare -a on_version_array
# 准备服务
print_default_minus
c=0
for i in `ls $SOFTWARE_ROOT_DIR | sort`; do
  ls $SOFTWARE_ROOT_DIR/$i/$i-*.jar > /dev/null 2>&1 
  if [ $? = 0 ]; then
    cd $SOFTWARE_ROOT_DIR/$i
    for file in `ls $i-*.jar | sort`; do
      if [ -e "${file}" ]; then
        left=${file%.jar}
        ver=${left#${i}-}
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
        printf "\033[32m%-40s\033[0m" "[$file]"
        filename_array[$u]=$file
        forder_array[$u]=$i
        version_array[$u]=$ver
        ((c++))
      fi
    done
  fi
done
echo
if [[ ${#filename_array[*]} == 0 ]]; then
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
    for a in ${!filename_array[@]}; do
      on_filename_array[$a]=${filename_array[$a]}
      on_forder_array[$a]=${forder_array[$a]}
      on_version_array[$a]=${version_array[$a]}
    done
    break;
  elif [[ ${filename_array[$i]} != "" ]];then
    on_filename_array[$i]=${filename_array[$i]}
    on_forder_array[$i]=${forder_array[$i]}
    on_version_array[$i]=${version_array[$i]}
  fi
done

total_count=${#on_filename_array[@]}
succ_count=0
mkdir -vp ${SOFTWARE_ROOT_DIR} -m 755
chown -RL ${USER_NAME}:${GROUP_NAME} ${SOFTWARE_ROOT_DIR}
print_default_minus
for i in ${!on_filename_array[@]};do
  if [ $succ_count -eq 0 ]; then
    printf "\033[1m%-8s%-64s%-16s\\033[\0m\n" ACTION  PATH
  fi
  # 包含jar文件的文件夹名称
  service_name=${on_forder_array[$i]}
  # 软件版本号
  ver=${on_version_array[$i]}
  # jar文件所在的文件夹名称
  software_package_name=${on_filename_array[$i]}
  # 软件安装目录(软件家目录)
  file_home_dirname=${SOFTWARE_ROOT_DIR}/$service_name
  # 软件脚本安装目录(软件家目录)
  printf "\033[33m%-8s%-64s%-16s\033[\0m\n" SCRIPT ${file_home_dirname}/startup.sh
  # 生成运维脚本
  fun_generic_script
  ((succ_count++))
done
chown -RL ${USER_NAME}:${GROUP_NAME} ${SOFTWARE_ROOT_DIR}
print_default_minus
printf "\033[1m%-16s\033[\0m" "TOTAL:[$total_count]"
printf "\033[32m%-16s\033[\0m" "SUCCESS:[$succ_count]"
printf "\033[31m%-16s\033[\0m\n" "FAILURE:[`expr ${total_count} - ${succ_count}`]"