#!/bin/bash
# author: yc
# Comments: create a script of startup, kill process and start java progress
# Precondition: 01.install-component.sh 02.install-software.sh and 03.prepare-software.sh have been executed successfully
# 参数
ARGS_HI=$*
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
# 加载组件配置
. ${BIN}/../variables/component.conf
# 加载公共脚本
. $BIN/../public.sh
# -a dionaea-policy-agent-3.0.jar
JAVA_AGENT=
# java args
JAVA_ARGS=
# 软件目录
DIR=$BACKEND_DIR
# 环境变量文件
VUL_ENV=${DIR}/ENV_BACKEND_$NACOS_NAMESPACE
# 设置nacos集群
CLUSTER_NACOS_SERVER=''
for NODE in "${CLUSTER_ARRAY_NACOS[@]}"; do
  if [ -z "$CLUSTER_NACOS_SERVER" ]; then
    CLUSTER_NACOS_SERVER+="${NODE}:${NACOS_PORT}"
  else
    CLUSTER_NACOS_SERVER+=",${NODE}:${NACOS_PORT}"
  fi
done
su - ${USER_NAME} -c "chmod +t $DIR"
# Usage
fun_print_usage() {
	printf "\033[33mUSAGE OPTION: $0 [-a javaaggent package] [-d software directory] [-e nacos env] [-h nacos host] [-n nacos namespace] [-p nacos port] [-v software version]\033[0m\n"
}

# 截取参数
fun_shift() {
  while getopts ":a:d:e:h:n:p:v:" opt; do
    case $opt in
    a)
        if [ -n $OPTARG ]; then
          JAVA_AGENT=$OPTARG
        fi
        ;;
    d)
        if [ -n $OPTARG ]; then
          DIR=$OPTARG
        fi
        ;;
    e)
        if [ -n $OPTARG ]; then
          NACOS_ENV=$OPTARG
        fi
        ;;
    h)
        if [ -n $OPTARG ]; then
          NACOS_HOST=$OPTARG
        fi
        ;;
    n)
        if [ -n $OPTARG ]; then
          NACOS_NAMESPACE=$OPTARG
        fi
        ;;
    p)
        if [ -n $OPTARG ]; then
          NACOS_PORT=$OPTARG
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
  print_yellow "INFO : [VERSION -> $VERSION][DIR -> ${DIR}]"
  print_yellow "JAVA : [AGENT -> $JAVA_AGENT][ARGS -> $JAVA_ARGS]"
  print_yellow "NACOS: [$NACOS_HOST|$NACOS_PORT|$NACOS_NAMESPACE|$NACOS_ENV]"
}

fun_bk(){
   for i in `seq $1`; do
     echo -e "\033[32m\b\c033[\0m"
   done
}

fun_log(){
  # $1 is the absolute path
  # $2 is the service name
  logs_dir="$1/logs"
  if [ -d "$logs_dir" ]; then
    cd $logs_dir
    log_file_count=`ls *.log | wc -l`
    if [ $log_file_count -gt 1 ]; then
      printf "\033[33m%-8s%-32s\033[\0m\n" 'LOGS ' "$logs_dir"
      return
    fi
    log_file=`ls *.log`
    if [[ "$log_file" == *${2%-*}* ]]; then
      printf "\033[33m%-8s%-32s\033[\0m\n" 'LOG ' "$logs_dir/$log_file"
      tail -n 300 $log_file | grep by:
    fi
  fi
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
  echo FILE_FULL_NAME="${service_file_name}"	>> ${startup_script}
  echo DIR="${service_dirname}"		  >> ${startup_script}
  echo JVM_ARGS="\"${JVM_ARGS}\""				>> ${startup_script}
  echo PID_FILE="${DIR}/${service_name}/${service_name}.pid"	>> ${startup_script}
  
  chmod 755 ${startup_script}
  # 启动脚本模板
  startup_script_tmp="${BIN}/script/startup.sh"
  # 启动脚本模板内容追加到启动脚本
  cat ${startup_script_tmp}  >> ${startup_script}
}
# 检查进程
ps_pid() {
  if [ -n $1 ]
  then
    pid=`ps -ef | grep -v grep | grep -w $1 | awk '{print $2}'`
    echo $pid
	fi
}
fun_print_usage

fun_shift $*

fun_print_var

fun_split_agent

# 声明服务目录名称数组, 不包含版本号
declare -a service_dir_array
# 声明可执行的服务目录名称数组
declare -a available_array
# 准备服务
print_default_minus
c=0
for i in `ls $DIR | sort`; do
  file="$DIR/$i/$i-$VERSION.jar"
  if [ ! -e "${file}" ]; then
    file="$DIR/$i/lib/$i-$VERSION.jar"
  fi
  if [ -e "${file}" ]; then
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
    printf "\033[32m%-40s\033[0m" "[$i-$VERSION.jar]"
    service_dir_array[$u]=$i
    ((c++))
  fi
done
echo
if [[ ${#service_dir_array[*]} == 0 ]]; then
  printf "\033[33m%s\033[\0m\n" "在目录${DIR}中找不到可用的后端程序, 请检查是否安装!"
  exit 1
fi
print_default_minus
printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
read service_id
printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$service_id]"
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
# 空白符
space=' '
total_count=${#available_array[@]}
succ_count=0
fail_count=0
not_sure_count=0
s_pid_file=''
# 开始启动服务
for service in ${available_array[@]};do
  print_default_minus
  exec_cc=0
  e=0
  result=''
  # jar包名称
  service_file_name="$service-$VERSION.jar"
  # 服务目录
  service_dirname=$DIR/${service}
  # 服务名称
  service_name=$service
  # 进程文件绝对路径
  s_pid_file=${DIR}/${service}/${service}.pid
  if [ ! -f ${s_pid_file} ]; then
      touch $s_pid_file
      # will chown to user
  fi
  printf "\033[34m%-8s%-32s\033[\0m\n" EXEC $DIR/$service/$service_file_name
  # nacos配置发布结果目录
  mkdir -p "$DIR/nacos_catalogs"
  curr_catalog_file="$DIR/nacos_catalogs/${service}.out"
  if [ ! -f "${curr_catalog_file}" ]; then
    touch $curr_catalog_file
  fi
  echo > $curr_catalog_file
  # 启动脚本
  startup_script="$service_dirname/startup.sh"
  if [ ! -e "$startup_script" ]
  then
    # 生成脚本
    fun_generic_script
  fi
  # 重启服务
  ${startup_script} restart -q
  sp1=`expr ${#service_name} / 2`
  # 查看服务进程ID
  pid=`ps_pid $service_file_name`
  printf "\033[1m%-8s%-${sp1}s\033[\0m" START [$pid]$service_file_name ""
  if [ -z "$pid" ]
  then
    printf "\033[31m%-32s\033[\0m\n" "PROCESS LOSS"
    ((fail_count++))
    continue
  fi
  while [ -z "$result" ]
  do
      CATALOG_URL="$NACOS_HOST:$NACOS_PORT/nacos/v1/ns/catalog/services?hasIpCount=true&withInstances=false&pageNo=1&pageSize=10&serviceNameParam=${service_name}&groupNameParam=&namespaceId=${NACOS_NAMESPACE}&accessToken=$NACOS_TOKEN"
      curl $CATALOG_URL -o "$curr_catalog_file" > /dev/null 2>&1
      result=`cat $curr_catalog_file | grep $service_name`
      ((exec_cc++))
      space="$space "
      printf "\033[1m%s\033[\0m" '#'
      if [ -z "$result" ];then
        if [ $exec_cc -lt 30 ]; then
          sleep 2
          if [ ! -x /proc/${pid} ]; then
            fun_bk $exec_cc
            printf "\033[31m%-32s\033[\0m\n" "PROCESS LOSS${space}"
            fun_log $service_dirname $service_name
            ((fail_count++))
            print_red_eq
            break
          fi
        else
          fun_bk $exec_cc
          printf "\033[33m%-32s\033[\0m\n" "NOT SURE${space}"
          fun_log $service_dirname $service_name
          ((not_sure_count++))
          print_yellow_eq
          break
        fi
      else
        fun_bk $exec_cc
        printf "\033[32m%s\033[\0m\n" "SUCCESS${space}"
        fun_log $service_dirname $service_name
        ((succ_count++))
        print_green_eq
        break
      fi
	done
done
printf "\033[1m%-16s\033[\0m" "TOTAL:[$total_count]"
printf "\033[32m%-16s\033[\0m" "SUCCESS:[$succ_count]"
printf "\033[31m%-16s\033[\0m" "FAILURE:[$fail_count]"
printf "\033[33m%-16s\033[\0m\n" "NOT-SURE:[$not_sure_count]"