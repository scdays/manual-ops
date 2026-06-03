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
fun_print_usage() {
  printf " \033[33mUSAGE OPTION: $0 [-h nacos host] [-n nacos namespace] [-p nacos port]\033[0m\n"
}

# 参数截取
arg_shift() {
  printf "\033[32m%-8s%s\033[0m\n" "选项" "值"
  while getopts ":d:e:h:n:p:v:" opt; do
    case $opt in
    h)
        NACOS_HOST=$OPTARG
        ;;
    n)
        NACOS_NAMESPACE=$OPTARG
        ;;
    p)
        NACOS_PORT=$OPTARG
        ;;
    ?)
        if [ ! $OPTARG = 'i' ]; then
          printf "\033[31m%-16s%s\033[0m\n" "无效的选项" "-$OPTARG" 
          exit 2
        fi
        ;;
    esac
    printf "\033[33m%-8s%s\033[0m\n" -$opt $OPTARG
  done
}

# 输出变量
fun_print_var() {
  print_default_minus
  printf "\033[33m%-20s%s\033[0m\n" VERSION $VERSION
  printf "\033[33m%-20s%s\033[0m\n" NACOS_HOST $NACOS_HOST
  printf "\033[33m%-20s%s\033[0m\n" NACOS_PORT $NACOS_PORT
  printf "\033[33m%-20s%s\033[0m\n" NACOS_NAMESPACE $NACOS_NAMESPACE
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
    total_count=1
    succ_count=0
    fail_count=0
    declare -a cache_logs
    #tempLog=$(mktemp -u)
    tempLog=${NACOS_PUBLISH_LOG_DIR}/${TIME}
    mkdir -p $NACOS_PUBLISH_LOG_DIR
    touch $tempLog
    echo "tempLog: $tempLog"

    function save_logs(){
      for i in "${!cache_logs[@]}";do
        echo -e "$[i+1].${cache_logs[i]}\n\n" >> ${tempLog}
      done
    }
    exec_cc=0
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
    # API
    CATALOG_URL="http://$NACOS_HOST:$NACOS_PORT/nacos/v1/console/namespaces?customNamespaceId=${NACOS_NAMESPACE}&namespaceName=${NACOS_NAMESPACE}&namespaceDesc=${NACOS_NAMESPACE}&accessToken=${accessToken}"
    # COMMAND
    cmd="curl -X POST -H \"$CONTENT_TYPE\" \"$CATALOG_URL\"" 
    # EXEC
    eval "$cmd > ${tempLog} 2>/dev/null"
    cache_logs[exec_cc]="$cmd `cat ${tempLog}`"
    if [ -z "$(cat ${tempLog})" ]; then
      printf "\033[31m%-12s%-8s%s\033[\0m\n" CREATE ${NACOS_NAMESPACE_NAME}
      printf "\033[31mPlease check the cluster status. $NACOS_HOST:$NACOS_PORT\033[\0m\n"
      echo "TIME: $TIME" > $tempLog
      save_logs
      exit 1
    fi
    if [ "$(cat ${tempLog})" == "true" ]; then
      printf "\033[32m%-12s%-8s%s\033[\0m\n" NAMESPACE ${NACOS_NAMESPACE} true
      ((succ_count++))
    else
      printf "\033[31m%-12s%-8s%s\033[\0m\n" NAMESPACE ${NACOS_NAMESPACE} `cat $tempLog`
      fail_count=`expr $fail_count + 1`
    fi
    ((exec_cc++))
    echo "TIME: $TIME" > $tempLog
    save_logs
    print_default_minus
    printf "\033[33m%-8s%-16s%-16s%-16s\033[\0m\n" RESULT TOTAL:$total_count SUCCESS:$succ_count FAILURE:$fail_count 
}

# 开始运行
fun_run $*