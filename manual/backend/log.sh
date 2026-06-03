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
# -a  --java_agent=dionaea-policy-agent-3.0.jar
JAVA_AGENT=
# java args
JAVA_ARGS=
# 软件目录
DIR=$BACKEND_DIR
# default dir
SOFTWARE_ROOT_DIR=$BACKEND_DIR
# 环境变量文件
VUL_ENV=${DIR}/ENV_BACKEND_$NACOS_NAMESPACE
su - ${USER_NAME} -c "chmod +t $DIR"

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
  echo NACOS_NAMESPACE="$NACOS_NAMESPACE"		> ${VUL_ENV}
  echo NACOS_ENV="$NACOS_ENV"				        >> ${VUL_ENV}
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
  echo VERSION="$ver"		 >> ${startup_script}
  echo NACOS_SERVICE_NAME="$service_name"		 >> ${startup_script}
  echo FILE_FULL_NAME="${service_file_name}"	>> ${startup_script}
  echo DIR="${service_dirname}"		  >> ${startup_script}
  echo JVM_ARGS="\"${JVM_ARGS}\""				>> ${startup_script}
  echo PID_FILE="${DIR}/${service_name}/${service_name}-${ver}.pid"	>> ${startup_script}
  
  chmod 755 ${startup_script}
  # 启动脚本模板
  startup_script_tmp="${BIN}/script/startup.sh"
  # 启动脚本模板内容追加到启动脚本
  cat ${startup_script_tmp}  >> ${startup_script}
}

fun_shift $*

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
        printf "\033[32m%-50s\033[0m" "[$file]"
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

total_count=${#on_filename_array[@]}
# 空白符
space=' '
succ_count=0
fail_count=0
s_pid_file=''
for i in ${!on_filename_array[@]};do
  print_yellow ${on_filename_array[i]}
done
print_default_minus
# 开始启动服务
for i in ${!on_filename_array[@]}
do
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
  # 进程文件绝对路径
  s_pid_file=${service_dirname}/${service_name}-${ver}.pid
  if [ ! -f ${s_pid_file} ]; then
      touch $s_pid_file
      # will chown to user
  fi
  printf "\033[34m%-8s%-32s\033[\0m\n" EXEC ${service_dirname}/$service_file_name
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
  # su - ${USER_NAME} -c "${startup_script} restart -q"
  # sudo -u ${USER_NAME} ${startup_script} restart -q
  ${startup_script} log
done


