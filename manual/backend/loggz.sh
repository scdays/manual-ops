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
# 加载公共脚本
. $BIN/../public.sh
# default dir
SOFTWARE_ROOT_DIR=$BACKEND_DIR
SOFTWARE_LOGS_BACKUP_DIR=${SOFTWARE_ROOT_DIR}_backup_logs
# default dir
SOFTWARE_LOCAL_DIR=$TEMPLATE_JAR_FILES_DIR
# 是否开启手动选择
INPUT=1
# 环境变量文件
VUL_ENV=${SOFTWARE_ROOT_DIR}/ENV_BACKEND_$NACOS_NAMESPACE
# Usage
fun_print_usage() {
  printf "\033[33mUSAGE OPTION: $0 [-d install directory] [-v software version]\033[0m\n"
}

# 截取参数
fun_shift() {
  while getopts ":d:i:v:" opt; do
    case $opt in
    d)
        SOFTWARE_ROOT_DIR=$OPTARG
        ;;
    i)
        INPUT=$OPTARG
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
  echo NACOS_HOST="$NACOS_HOST"				      >> ${VUL_ENV}
  echo NACOS_USERNAME="$NACOS_USERNAME"			>> ${VUL_ENV}
  echo NACOS_PASSWORD="$NACOS_PASSWORD"			>> ${VUL_ENV}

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
  
  chmod 755 ${startup_script}
  # 启动脚本模板
  startup_script_tmp="${BIN}/script/startup.sh"
  # 启动脚本模板内容追加到启动脚本
  cat ${startup_script_tmp}  >> ${startup_script}
}

#fun_print_usage

fun_shift $*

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
  ls $SOFTWARE_ROOT_DIR/$i/logs/*.gz > /dev/null 2>&1 
  if [ $? = 0 ]; then
    for file in `ls $SOFTWARE_ROOT_DIR/$i/logs/*.gz | sort`; do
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
        printf "\033[32m%-50s\033[0m" "[${file##*/}]"
        #printf "\033[1m%-8d%-32s%s\033[0m\n" $c $i $file
        filename_array[$u]=$i/logs/${file##*/}
        ((c++))
      fi
    done
  fi
done
echo
if [[ ${#filename_array[*]} == 0 ]]; then
  printf "\033[33m%s\033[\0m\n" "在目录${SOFTWARE_ROOT_DIR}中找不到需要备份的日志文件。"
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
    done
    break;
  elif [[ ${filename_array[$i]} != "" ]];then
    on_filename_array[$i]=${filename_array[$i]}
  fi
done
total_count=${#on_filename_array[@]}
succ_count=0
mkdir -vp ${SOFTWARE_LOGS_BACKUP_DIR} -m 755
print_default_minus
for i in ${on_filename_array[@]};do
  if [ $succ_count -eq 0 ]; then
    printf "\033[1m%-8s%-8s%-16s\\033[\0m\n" ACTION SOURCE DESTINATION
  fi
  service_name=${i%%/*}
  # 软件安装目录(软件家目录)
  file_absolute=${SOFTWARE_ROOT_DIR}/$i
  backup_file_dir=${SOFTWARE_LOGS_BACKUP_DIR}/$service_name
  mkdir -p "${backup_file_dir}" -m 755
  mv ${file_absolute} ${backup_file_dir}
  printf "\033[33m%-8s%-8s%-16s\033[\0m\n" DEL SOURCE ${file_absolute}
  printf "\033[32m%-8s%-8s%-16s\033[\0m\n" ADD TARGET ${backup_file_dir}/${i##*/}

  # 生成运维脚本
  # fun_generic_script
  # ${file_home_dirname}/startup.sh stop -q
  ((succ_count++))
done
chown -RL ${USER_NAME}:${GROUP_NAME} ${SOFTWARE_ROOT_DIR}
print_default_minus
printf "\033[1m%-16s\033[\0m" "TOTAL:[$total_count]"
printf "\033[32m%-16s\033[\0m" "SUCCESS:[$succ_count]"
printf "\033[31m%-16s\033[\0m\n" "FAILURE:[`expr ${total_count} - ${succ_count}`]"