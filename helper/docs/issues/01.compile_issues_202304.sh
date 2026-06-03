#!/bin/bash
# author: yc
# 参数
ARGS_HI=$*
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载配置替换脚本
. $BIN/../replace.sh
# 加载公共变量
. $BIN/../public.sh
# nacos变量文件
NACOS_CONF=$BIN/../variables/nacos.conf
# frontend变量文件
FRONTEND_CONF=$BIN/../variables/frontend.conf
# mysql变量文件
MYSQL_CONF=$BIN/../variables/mysql.conf
# component变量文件
COMPONENT_CONF=$BIN/../variables/component.conf
# default dir
DIR=$TEMPLATE_NACOS_FILES_DIR

fun_print_usage() {
    printf " \033[33mUSAGE OPTION: $0 [-d directory] [-o output directory]\033[0m\n"
}

function init() {
    # 输出用例
    # fun_print_usage
    # 参数截取
    arg_shift $*
}
# 参数截取
arg_shift() {
  while getopts ":d:o:v:" opt; do
    case $opt in
    d)
        DIR=$OPTARG
        ;;
    o)
        NACOS_CONFIG_DIR=$OPTARG
        ;;
    v)
        VERSION=$OPTARG
        ;;
    ?)
        if [ ! $OPTARG = 'i' ]; then
          printf "\033[31m%-16s%s\033[0m\n" "无效的选项" "-$OPTARG" 
          exit 2
        fi
        ;;
    esac
  done
}

# 排除swagger
function issues_swagger() {
  if [ $# -eq 0 ]; then
    return 1;
  fi
  compile_config_file=$1
  sed -i '2i \ \ autoconfigure:\n\ \ \ \ exclude:\n\ \ \ \ \ \ - com.botany.spore.core.config.Swagger2Config' ${compile_config_file}
}

# 禁用spring-actuator, 禁止未授权访问
function issues_actuator() {
  if [ $# -eq 0 ]; then
    return 1;
  fi
  compile_config_file=$1
  echo "management:" >> ${compile_config_file}
  echo "  endpoints:" >> ${compile_config_file}
  echo "    web:" >> ${compile_config_file}
  echo "      exposure:" >> ${compile_config_file}
  echo "        exclude: env,heapdump,threaddump,mappings" >> ${compile_config_file}
  echo "server:" >> ${compile_config_file}
  echo "  port: -1" >> ${compile_config_file}
}

function setup() {
    init
    # 声明服务完整名称数组
    declare -a service_full_name
    # 声明可执行的服务目录名称数组
    declare -a available_array
    # 准备服务
    print_default_minus
    for i in `ls $DIR`; do
      if [[ "$i" == *.yml ]]; then
        ((c++))
        if [[ $c == 1 ]]; then
          printf "\033[0m%-8s%s\033[0m\n" ID NAME
          printf "\033[1m%-8s%-4s%-8s\033[0m\n" 0  all service
        fi
        printf "\033[1m%-8d%s\033[0m\n" $c $i
        service_full_name[$c]=$i
      fi
    done

    if [[ ${#service_full_name[*]} == 0 ]]; then
      printf "\033[31m%-8s%-32s%s\033[\0m\n" ERROR SERVICE_NOT_EXIST
      exit 1
    fi

    ### if [ $# -gt 0 ]; then
      print_default_minus
      read -p 'SERVICE ID:' service_id
    ### else
    ###   service_id=0
    ### fi

    for i in $service_id;do
      if [ $i -eq 0 ]; then
        # 所有服务
        for a in ${!service_full_name[@]}; do
          available_array[$a]=${service_full_name[$a]}
        done
        break;
      elif [[ ${service_full_name[$i]} != "" ]];then
        ((cc++))
        available_array[$cc]=${service_full_name[$i]}
      fi
    done

    total_count=${#available_array[@]}
    succ_count=0
    fail_count=0
    mkdir -vp $NACOS_CONFIG_DIR
    # 开始启动服务
    print_default_minus
    for service in ${available_array[@]};do
      ((exec_cc++))
      printf "\033[34m%-8s%-32s\033[\0m\n" INPUT $DIR/$service
      curr_catalog_file="$NACOS_CONFIG_DIR/${service}"
      if [ ! -e $curr_catalog_file ]; then
        touch $curr_catalog_file
      fi
      echo "`config_print $DIR/$service $NACOS_CONF $VARIABLES_CONF $FRONTEND_CONF $MYSQL_CONF $COMPONENT_CONF`" > $curr_catalog_file
      content=$(cat $curr_catalog_file | grep {{)
      if [[ $content == "" ]];then
        issues_actuator $curr_catalog_file
        issues_swagger $curr_catalog_file
        printf "\033[32m%-8s%s\033[\0m\n" OUTPUT $curr_catalog_file
        ((succ_count++))
      else
        printf "\033[31m%-8s%s\033[\0m\n" OUTPUT $curr_catalog_file
        echo $content
        ((fail_count++))
      fi
    done
    print_default_minus
    printf "\033[33m%-8s%-16s%-16s%-16s\033[\0m\n" RESULT TOTAL:$total_count SUCCESS:$succ_count FAILURE:$fail_count 
}

# 开始运行
# fun_run $*