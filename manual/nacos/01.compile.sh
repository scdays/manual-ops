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
c=0
function setup() {
    init
    # 声明服务完整名称数组
    declare -a service_full_name
    # 声明可执行的服务目录名称数组
    declare -a available_array
    # 准备服务
    for i in `ls $DIR`; do
      if [[ "$i" == *.yml ]]; then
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
        printf "\033[32m%-50s\033[0m" [$i]
        service_full_name[$u]=$i
        ((c++))
      fi
    done
    echo
    if [[ ${#service_full_name[*]} == 0 ]]; then
      printf "\033[33m%s\033[\0m\n" "在目录${DIR}中找不到可用的配置文件!"
      exit 1
    fi

    print_default_minus
    printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
    read service_id
    printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$service_id]"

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
        printf "\033[32m%-8s%s\033[\0m\n" OUTPUT $curr_catalog_file
        ((succ_count++))
      else
        printf "\033[31m%-8s%s\033[\0m\n" OUTPUT $curr_catalog_file
        echo $content
        ((fail_count++))
      fi
    done
    print_default_minus
    printf "\033[1m%-16s\033[\0m" "TOTAL:[$total_count]"
    printf "\033[32m%-16s\033[\0m" "SUCCESS:[$succ_count]"
    printf "\033[31m%-16s\033[\0m\n" "FAILURE:[`expr ${total_count} - ${succ_count}`]"
}

# 开始运行
fun_run $*