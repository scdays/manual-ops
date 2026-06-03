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
# default dir
SOFTWARE_ROOT_DIR=$BACKEND_DIR
# 环境变量文件
VUL_ENV=${DIR}/ENV_BACKEND_$NACOS_NAMESPACE
# 动作 0-启动 1-重启 2-停止 3-状态
OPTION=0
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
        printf "\033[33mUSAGE OPTION: $0 [-o 0-start|1-restart:2-stop:3-status] [-d software directory] [-e nacos env] [-h nacos host] [-n nacos namespace] [-p nacos port] [-v software version]\033[0m\n"
}

# 截取参数
fun_shift() {
  while getopts ":o:r:s:t:d:e:h:n:p:v:" opt; do
    case $opt in
    o)
        # 0-启动 1-重启 2-停止 3-状态
        if [ -n $OPTARG ]; then
          if [[ $OPTARG =~ ^[0-4]$ ]]; then
            OPTION=$OPTARG
          else
            printf "\033[31m%-16s%s\033[0m\n" "无效操作选项" "-o $OPTARG" 
            exit 2
          fi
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
  pid=`ps -ef | grep -v grep | grep -w $2*.jar | awk '{print $2}'`
  if [ -n "$pid" ]
  then
    lsof_exec=`command -v lsof`
      if [ -n "$lsof_exec" ]
      then
        log_file=$(lsof -p ${pid} | grep  "logs/.*[0-9]*\.log" |  awk '{print $NF}')
        printf "\033[33m%-8s%-32s\033[\0m\n" 'LOG ' "$logs_dir/$log_file"
        tail -n 300 $log_file | grep by:
        return
      fi
  fi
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
  echo export NACOS_NAMESPACE="$NACOS_NAMESPACE"               > ${VUL_ENV}
  echo export NACOS_ENV="$NACOS_ENV"                                   >> ${VUL_ENV}
  echo export CLUSTER_NACOS_SERVER="$CLUSTER_NACOS_SERVER"				      >> ${VUL_ENV}
  echo export NACOS_HOST="$NACOS_HOST"                               >> ${VUL_ENV}
  echo export NACOS_PORT="$NACOS_PORT"                               >> ${VUL_ENV}
  echo export NACOS_USERNAME="$NACOS_USERNAME"                 >> ${VUL_ENV}
  echo export NACOS_PASSWORD="$NACOS_PASSWORD"                 >> ${VUL_ENV}
  echo # export CSP_CLIENT_IP=x.x.x.x                 >> ${VUL_ENV}
  echo '#!/bin/bash'                                    > ${startup_script}

  echo 'export JAVA_HOME="$JAVA_HOME"'      >> ${startup_script}
  echo 'export JAVA="$JAVA_HOME/bin/java"'  >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=/usr/java/default'  >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=/usr/java'      >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=$HOME/default'  >> ${startup_script}
  echo '[ -e   "$JAVA_HOME/bin/java" ] && JAVA="$JAVA_HOME/bin/java"'  >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && echo -e "\033[31m运行失败, 找不到JAVA HOME, 请检查JAVA环境配置或者重新安装JVM! \033[\0m"' >> ${startup_script}
  echo '[ ! -e "$JAVA_HOME/bin/java" ] && exit 1'  >> ${startup_script}
  
  echo "source ${VUL_ENV}"          >> ${startup_script}
  echo VERSION="$ver"            >> ${startup_script}
  echo NACOS_SERVICE_NAME="$service_name"                >> ${startup_script}
  echo FILE_FULL_NAME="${service_file_name}"    >> ${startup_script}
  echo DIR="${service_dirname}"           >> ${startup_script}
  echo JVM_ARGS="\"${JVM_ARGS}\""                               >> ${startup_script}
  echo PID_FILE="${DIR}/${service_name}/${service_name}-${ver}.pid"     >> ${startup_script}
  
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

function show_option() {
  if [ $1 -eq 0 ]
  then
    print_green 开始执行启动过程:
  elif [ $1 -eq 1 ]
  then
    print_green 开始执行重启过程:
  elif [ $1 -eq 2 ]
  then
    print_green 开始执行停止过程:
  elif [ $1 -eq 3 ]
  then
    print_green 开始执行状态检查:
  fi
}

#fun_print_usage

fun_shift $*

# 批量启动间隔（秒），减轻多服务连续启动时的 CPU/内存尖峰；0 表示不等待
START_INTERVAL=${START_INTERVAL:-0}

# === 等待中间件就绪（随机启动屏障） ===
# 仅在 start/restart 时等待，stop/status 不阻塞
if [ "${OPTION}" -eq 0 ] || [ "${OPTION}" -eq 1 ]; then
  WAIT_SCRIPT="${BIN}/wait-middleware.sh"
  if [ -f "${WAIT_SCRIPT}" ]; then
    bash "${WAIT_SCRIPT}" || { print_red "中间件未就绪，停止启动后端服务"; exit 1; }
  fi
fi

show_option $OPTION
print_default_minus

fun_print_var

fun_split_agent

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
  printf "\033[33m%s\033[\0m\n" "在目录${SOFTWARE_ROOT_DIR}中找不到可用的后端程序, 请检查是否安装!"
  exit 1
fi
print_default_minus
printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
read service_id
printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$service_id]"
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

function checkInstance() {
    while [ -z "$result" ]
    do
        ((exec_cc++))
        CATALOG_URL="$NACOS_HOST:$NACOS_PORT/nacos/v1/ns/catalog/services?hasIpCount=true&withInstances=false&pageNo=1&pageSize=10&serviceNameParam=${service_name}&groupNameParam=&namespaceId=${NACOS_NAMESPACE}&accessToken=$NACOS_TOKEN"
        curl $CATALOG_URL -o "$curr_catalog_file" > /dev/null 2>&1
        result=`cat $curr_catalog_file | grep $service_name`
        space="$space "
        printf "\033[1m%s\033[\0m" '#'
        if [ -z "$result" ];then
          if [ $exec_cc -lt 30 ]; then
            sleep 2
            if [ ! -x /proc/${pid} ]; then
              fun_bk $exec_cc
              printf "\033[31m%-32s\033[\0m\n" "启动失败, 获取不到服务进程${space}"
              # fun_log $service_dirname $service_name
              ((fail_count++))
              print_red_eq
              break
            fi
          else
            fun_bk $exec_cc
            printf "\033[33m%-32s\033[\0m\n" "获取服务状态超时, 请手动检查服务状态${space}"
            # fun_log $service_dirname $service_name
            ((not_sure_count++))
            print_yellow_eq
            break
          fi
        else
          fun_bk $exec_cc
          printf "\033[32m%s\033[\0m\n" "服务启动成功${space}"
          # fun_log $service_dirname $service_name
          ((succ_count++))
          print_green_eq
          break
        fi
    done
}

function doCheckService() {
  local n=0
  while [ -z "$(ps_pid "$1")" ]; do
    if [ $n -ge 60 ]; then
      break
    fi
    sleep 1
    ((n++))
  done
}
total_count=${#on_filename_array[@]}
# 空白符
space=' '
succ_count=0
not_sure_count=0
fail_count=0
s_pid_file=''
function doCheckNaocsServiceList() {
  # 登录获取AccessToken
  LOGIN_URL="http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/auth/login"
  LOGIN_DATA="username=${NACOS_USERNAME}&password=${NACOS_PASSWORD}"
  response=$(curl -s -X POST "${LOGIN_URL}" -d "${LOGIN_DATA}")
  accessToken=$(echo "${response}" | grep -oP '"accessToken":\s*"\K[^"]+')

  # 检查是否成功获取到accessToken
  if [[ -z "${accessToken}" ]]; then
      echo "获取accessToken失败,请检查Nacos服务状态及登录凭证。"
      exit 1
  fi

  # 获取服务列表的接口
  SERVICE_URL="http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/ns/catalog/services?namespaceId=${NACOS_NAMESPACE}&accessToken=${accessToken}"
  SERVICE_INSTANCE_URL="${SERVICE_URL}&pageNo=1&pageSize=100"
  # 使用curl获取服务列表,并附加accessToken
  response=$(curl -s "${SERVICE_INSTANCE_URL}")

  # 从响应中提取服务名称
  # services=$(echo "${response}" | grep -oP '"name":\s*"\K[^"]+')
  services=$1
  # 并发获取服务状态
  
  for service in $services; do
    (
      # 使用curl获取服务实例列表，并附加accessToken    
      # 使用curl获取服务实例列表,并附加accessToken
      INSTANCES_URL="http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/ns/instance/list?namespaceId=${NACOS_NAMESPACE}&groupName=${NACOS_ENV}&serviceName=${service}&accessToken=${accessToken}"
      instances_response=$(curl -s "${INSTANCES_URL}")
      ip=$(echo "${instances_response}" | grep -oP '"ip":\s*"\K[^"]+')
      port=$(echo "${instances_response}" | grep -oP '"port":\s*\K\d+')
      health=$(echo "${instances_response}" | grep -oP '"healthy":\s*\K\w+')
      # 使用grep检查服务实例是否存在
      if echo "${instances_response}" | grep -q '"instanceId"'; then
        printf "\033[32m%s\033[\0m\n" "服务已注册: [${ip}:${port} | ${service} | ${health}]"
      else
        printf "\033[31m%s\033[\0m\n" "服务未注册: ${service}"
        #tput reset
      fi
    ) &
  done
  # 等待所有后台进程完成
  wait
}
print_default_minus
# 开始启动服务
for i in ${!on_filename_array[@]};do
  exec_cc=0
  e=0
  result=''
  # jar包名称
  service_file_name=${on_filename_array[$i]}
  # 包含jar文件的文件夹名称
  service_name=${on_forder_array[$i]}
  # 服务目录
  service_dirname=$DIR/${service_name}
    # 软件版本号
  ver=${on_version_array[$i]}
  #printf "\033[34m%-16s%-32s\033[\0m\n" 当前文件 ${service_dirname}/$service_file_name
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
  ## 服务的生命周期控制0-启动 1-重启 2-停止 3-状态
  if [ $OPTION -eq 0 ]
  then
    # 启动
    # sudo -u ${USER_NAME} ${startup_script} start -q
    ${startup_script} start -q -s 9
    printf "\033[33m%s\033[\0m" "[/bin/bash ${startup_script} start -q -s 9]"
    doCheckService $service_file_name
    pid=`ps_pid $service_file_name`
    if [ -z "$pid" ]
    then
      printf "\033[33m%s\033[\0m\n" " --> [skip][$service_file_name]"
      ((fail_count++))
    else
      printf "\033[32m%s\033[\0m\n" " --> [$pid][$service_file_name]"
      ((succ_count++))
    fi
    if [ "${START_INTERVAL:-0}" -gt 0 ] 2>/dev/null; then
      sleep "${START_INTERVAL}"
    fi
  elif [ $OPTION -eq 1 ]
  then
    # 重启
    # su - ${USER_NAME} -c "${startup_script} start -q"
    # sudo -u ${USER_NAME} ${startup_script} start -q
    ${startup_script} restart -q -s 9
    printf "\033[33m%s\033[\0m" "[/bin/bash ${startup_script} restart -q -s 9]"
    doCheckService $service_file_name
    pid=`ps_pid $service_file_name`
    if [ -z "$pid" ]
    then
      printf "\033[31m%s\033[\0m\n" " --> [--][$service_file_name]"
      ((fail_count++))
    else
      printf "\033[32m%s\033[\0m\n" " --> [$pid][$service_file_name]"
      ((succ_count++))
    fi
    if [ "${START_INTERVAL:-0}" -gt 0 ] 2>/dev/null; then
      sleep "${START_INTERVAL}"
    fi
  elif [ $OPTION -eq 2 ]
  then
    pid=`ps_pid $service_file_name`
    if [ -z "$pid" ]
    then
      printf "\033[33m%s\033[\0m" "服务未运行, 无需停止"
      printf "\033[31m%s\033[\0m\n" " --> [--][$service_file_name]"
      ((fail_count++))
    else
      # 停止
      ${startup_script} stop -s 9
      ((succ_count++))
    fi
  elif [ $OPTION -eq 3 ]
  then
    printf "\033[33m%s\033[\0m" "[/bin/bash ${startup_script} status]"
    pid=`ps_pid $service_file_name`
    # 状态
    # ${startup_script} status >/dev/null 2>&1 &
    if [ -z "$pid" ]
    then
      printf "\033[31m%s\033[\0m\n" " --> [--][$service_file_name]"
      ((fail_count++))
    else
      printf "\033[32m%s\033[\0m\n" " --> [$pid][$service_file_name]"
      ((succ_count++))
    fi
  elif [ $OPTION -eq 4 ]
  then
    doCheckNaocsServiceList $service_name
  fi
done
if [ $OPTION -lt 4 ]
then
  print_default_minus
  printf "\033[1m%-16s\033[\0m" "总计:[$total_count]"
  printf "\033[32m%-16s\033[\0m" "已启动:[$succ_count]"
  printf "\033[31m%-16s\033[\0m" "未启动:[$fail_count]"
  echo
fi