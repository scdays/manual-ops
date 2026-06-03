#!/bin/bash
# author: yc
# reference: https://github.com/seata/seata/blob/develop/script/config-center/nacos/nacos-config.sh
# 参数
ARGS_HI=$*
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共变量
. $BIN/../public.sh
. $BIN/../variables/nacos.conf
. $BIN/../variables/component.conf
# 默认目录
DIR=$NACOS_CONFIG_DIR

fun_print_usage() {
  printf " \033[33mUSAGE OPTION: $0 [-d directory] [-e nacos env] [-h nacos host] [-n nacos namespace] [-p nacos port]\033[0m\n"
}

# 参数截取
arg_shift() {
  while getopts ":d:e:h:n:p:v:" opt; do
    case $opt in
    d)
        DIR=$OPTARG
        ;;
    e)
        NACOS_ENV=$OPTARG
        ;;
    h)
        NACOS_HOST=$OPTARG
        ;;
    n)
        NACOS_NAMESPACE=$OPTARG
        ;;
    p)
        NACOS_PORT=$OPTARG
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

# 输出变量
fun_print_var() {
  print_default_minus
  printf "\033[33m%-20s%s\033[0m\n" VERSION $VERSION
  printf "\033[33m%-20s%s\033[0m\n" DIR $DIR
  printf "\033[33m%-20s%s\033[0m\n" NACOS_HOST $NACOS_HOST
  printf "\033[33m%-20s%s\033[0m\n" NACOS_PORT $NACOS_PORT
  printf "\033[33m%-20s%s\033[0m\n" NACOS_NAMESPACE $NACOS_NAMESPACE
  printf "\033[33m%-20s%s\033[0m\n" NACOS_ENV $NACOS_ENV
}

urlencode() {
  length="${#1}"
  i=0
  while [ $length -gt $i ]; do
    char="${1:$i:1}"
    case $char in
    [a-zA-Z0-9.~_-]) printf $char ;;
    *) printf '%%%02X' "'$char" ;;
    esac
    i=`expr $i + 1`
  done
}

function urlencode_python() {
     echo $(python -c "import urllib, sys; print urllib.quote(sys.argv[1])"  "$1")
}

function init() {
    # 输出用例
    # fun_print_usage
    # 参数截取
    arg_shift $*
    # 变量输出
    fun_print_var
}

function setup() {
    init
    # 声明服务完整名称数组
    declare -a service_full_name
    # 声明可执行的服务目录名称数组
    declare -a available_array
    declare -a cache_logs
    # 准备服务
    print_default_minus
    c=0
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

    for i in $service_id; do
      if [ $i -eq 0 ]; then
        echo "service: $i"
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
    #tempLog=$(mktemp -u)
    tempLog=${NACOS_PUBLISH_LOG_DIR}/${TIME}
    mkdir -p $NACOS_PUBLISH_LOG_DIR
    touch $tempLog
    echo "TEMPLOG: $tempLog"

    function save_logs(){
      for i in "${!cache_logs[@]}";do
        echo -e "$[i+1].${cache_logs[i]}\n\n" >> ${tempLog}
      done
    }
    exec_cc=0
    # 开始启动服务
    print_default_minus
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
    for service in ${available_array[@]}
    do
      result=''
      # 文件/服务名称
      service_file_name="${service%.*}"
      # printf "\033[34m%-8s%s\033[\0m\n" ENCODE $DIR/$service
      content="$(cat $DIR/$service)"
      content=`urlencode "$content"`
      # API
      CATALOG_URL="http://$NACOS_HOST:$NACOS_PORT/nacos/v1/cs/configs?group=${NACOS_ENV}&tenant=${NACOS_NAMESPACE}&dataId=${service_file_name}&type=yaml&content=${content}&accessToken=${accessToken}"
      # COMMAND
      cmd="curl -X POST -H \"$CONTENT_TYPE\" \"$CATALOG_URL\"" 
      # EXEC
      eval "$cmd > ${tempLog} 2>/dev/null"
      cache_logs[exec_cc]="$cmd `cat ${tempLog}`"
      if [ -z "$(cat ${tempLog})" ]; then
        printf "\033[31m%-8s%s\033[\0m\n" PUBLISH $DIR/$service
        printf "\033[31mPlease check the cluster status. $NACOS_HOST:$NACOS_PORT\033[\0m\n"
        echo "TIME: $TIME" > $tempLog
        save_logs
        exit 1
      fi
      tempInfo=$(cat ${tempLog})
      if [ "${tempInfo}" == "true" ]; then
        printf "\033[32m%-8s%-64s%s\033[\0m\n" PUBLISH $DIR/$service ${tempInfo}
        ((succ_count++))
      else
        printf "\033[31m%-8s%-64s%s\033[\0m\n" PUBLISH $DIR/$service ${tempInfo}
        fail_count=`expr $fail_count + 1`
      fi
      ((exec_cc++))
    done
    echo "TIME: $TIME" > $tempLog
    save_logs
    print_default_minus
    printf "\033[1m%-16s\033[\0m" "TOTAL:[$total_count]"
    printf "\033[32m%-16s\033[\0m" "SUCCESS:[$succ_count]"
    printf "\033[31m%-16s\033[\0m\n" "FAILURE:[`expr ${total_count} - ${succ_count}`]"
}
# 开始运行
fun_run $*