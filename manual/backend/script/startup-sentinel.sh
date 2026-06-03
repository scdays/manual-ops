#!/bin/bash
export JAVA_HOME="$JAVA_HOME"
export JAVA="$JAVA_HOME/bin/java"
[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=/usr/java/default
[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=/usr/java
[ ! -e "$JAVA_HOME/bin/java" ] && JAVA_HOME=$HOME/default
[ -e   "$JAVA_HOME/bin/java" ] && JAVA="$JAVA_HOME/bin/java"
[ ! -e "$JAVA_HOME/bin/java" ] && echo -e "\033[31m运行失败, 找不到JAVA HOME, 请检查JAVA环境配置或者重新安装JVM! \033[\0m"
[ ! -e "$JAVA_HOME/bin/java" ] && exit 1
source /opt/backend/ENV_BACKEND_VSMP
source /opt/backend/ENV_BACKEND_SENTINEL
VERSION=dashboard
NACOS_SERVICE_NAME=sentinel
FILE_FULL_NAME=sentinel-dashboard.jar
DIR=/opt/backend/sentinel
JVM_ARGS=" -server -Xms128m -Xmx256m -Xmn128m -XX:MetaspaceSize=128m -XX:MaxMetaspaceSize=340m -XX:-OmitStackTraceInFastThrow -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=${DIR}/logs/java-heapdump.hprof -XX:-UseLargePages -XX:LargePageSizeInBytes=2m -Xloggc:${DIR}/logs/server-gc.log -verbose:gc -XX:+PrintGCDetails -XX:+PrintGCDateStamps -XX:+PrintGCTimeStamps -XX:+UseGCLogFileRotation -XX:NumberOfGCLogFiles=10 -XX:GCLogFileSize=100M"
PID_FILE=/opt/backend/sentinel/sentinel-dashboard.pid
JAVA_AGENT=""
# 1-守护进程
DAEMON=0
# 进程运行参数
JAVA_ARGS=''
# 运行目标方法
ACTION=''
# 1-静默启动
QUIET=0
# 更多, 支持对历史版本jar的管理
MORE=''
#日志行
LINE=1

SIGTERM=''
# 当前脚本目录
BIN=$(cd `dirname $0` ; pwd)
TIME=$(date "+%Y-%m-%d-%H%M%S")
LOGFILE=${DIR}/logs/console.log

if [ -z "$CUT" ]
then
    CUT=$(tput cols)
fi
if [ -z "$CUT" ]
then
    CUT=130
fi

function print_default_minus() {
    if [ $# -eq 0 ]
    then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length)
    do
        printf "\033[33m-\033[\0m"
    done
    echo
}

function print_green_eq() {
    if [ $# -eq 0 ]
    then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length)
    do
        printf "\033[32m=\033[\0m"
    done
    echo
}

# 检查进程文件
pid_inspect() {
        if [ ! -f ${PID_FILE} ]; then
                touch $PID_FILE
        fi
}

# 保存进程PID
pid_redirect() {
        pid_inspect
        if [ -n "$1" ]
        then
                pid=$1
        fi
        if [ -z "${pid}" ]
        then
                return 1
        fi
        if [ ! -x "/proc/${pid}" ]
        then
                return 2
        fi
        echo ${pid} > ${PID_FILE}
}

# 删除进程PID
pid_remove() {
        if [ -f ${PID_FILE} ]; then
                echo "" > ${PID_FILE}
        fi
}
# 检查进程
ps_pid() {
        pid=`ps -ef | grep -v grep | grep -w $FILE_FULL_NAME | awk '{print $2}'`
        echo $pid
}
ps_pids() {
        pids=`ps -eo pid,uname,args | grep -v grep |  grep .jar | grep -w "$NACOS_SERVICE_NAME*" | awk '{print $1}'| xargs echo`
        echo $pids
}

# print for green
function print_green(){
    echo -e "\033[32m$*\033[\0m"
}

# print for red
function print_red(){
    echo -e "\033[31m$*\033[\0m"
}

# print for yellow
function print_yellow(){
    echo -e "\033[33m$*\033[\0m"
}

# 输出变量
fun_print_var() {
  print_yellow "INFO : [VERSION -> $VERSION][DIR -> ${DIR}]"
  print_yellow "NACOS: [$NACOS_HOST|$NACOS_PORT|$NACOS_NAMESPACE|$NACOS_ENV]"
  if [ -n "$JAVA_AGENT" ];then
        print_yellow "JAVA : [AGENT -> $JAVA_AGENT]"
  fi
  if [ -n "$JVM_ARGS" ];then
        print_yellow "JAVA : [COMMAND -> $JAVA $JVM_ARGS]"
  fi
}

start() {
        # ========== 新增：动态生成 application.properties 开始 ==========
        # 定义 application.properties 路径
        APP_PROP_FILE="${DIR}/application.properties"
        # 清空旧配置（避免残留）
        > ${APP_PROP_FILE}
        # 写入动态配置（引用脚本中的变量）
        cat << EOF > ${APP_PROP_FILE}
# 应用基础配置
spring.application.name=${NACOS_SERVICE_NAME:-sentinel}
server.port=${SERVER_PORT:-8729}

# 编码配置
server.servlet.encoding.force=true
server.servlet.encoding.charset=UTF-8
server.servlet.encoding.enabled=true

# Cookie 配置
server.servlet.session.cookie.name=sentinel_dashboard_cookie

# 日志配置
logging.level.org.springframework.web=INFO
logging.file.name=\${user.home}/logs/csp/sentinel-dashboard.log
logging.pattern.file= %d{yyyy-MM-dd HH:mm:ss} [%thread] %-5level %logger{36} - %msg%n

# 认证配置
auth.filter.exclude-urls=/,/auth/login,/auth/logout,/registry/machine,/version
auth.filter.exclude-url-suffixes=htm,html,js,css,map,ico,ttf,woff,png
auth.enabled=${AUTH_ENABLED:-true}
auth.username=${AUTH_USERNAME:-sentinel}
auth.password=${AUTH_PASSWORD:-sentinel}

# Sentinel 版本
sentinel.dashboard.version=1.8.7

# Nacos 基础配置（从脚本变量注入）
nacos.address=${NACOS_HOST}:${NACOS_PORT}
nacos.namespace=${NACOS_NAMESPACE}
nacos.username=${NACOS_USERNAME:-nacos}
nacos.password=${NACOS_PASSWORD:-nacos}

# Nacos 服务注册配置
spring.cloud.nacos.discovery.server-addr=${NACOS_HOST}:${NACOS_PORT}
spring.cloud.nacos.discovery.namespace=${NACOS_NAMESPACE}
spring.cloud.nacos.discovery.service=${NACOS_SERVICE_NAME}
spring.cloud.nacos.discovery.group=${NACOS_ENV:-PRODUCT}
spring.cloud.nacos.discovery.register-enabled=true

# Nacos 配置中心配置
spring.cloud.nacos.config.server-addr=${NACOS_HOST}:${NACOS_PORT}
spring.cloud.nacos.config.namespace=${NACOS_NAMESPACE}
spring.cloud.nacos.config.group=${NACOS_ENV:-PRODUCT}

# Sentinel 控制台配置
csp.sentinel.dashboard.server=${NACOS_HOST}:8721
project.name=${NACOS_SERVICE_NAME}
spring.main.web-application-type=servlet

# 兜底配置
spring.cloud.nacos.discovery.register-enabled=true
EOF
        # 仅当 Nacos 开启认证时追加账号密码
        if [ "true" = "$NACOS_CORE_AUTH_ENABLED" ]; then
                cat << EOF >> ${APP_PROP_FILE}
spring.cloud.nacos.discovery.username=${NACOS_USERNAME}
spring.cloud.nacos.discovery.password=${NACOS_PASSWORD}
spring.cloud.nacos.config.username=${NACOS_USERNAME}
spring.cloud.nacos.config.password=${NACOS_PASSWORD}
EOF
        fi
        # ========== 动态生成 application.properties 结束 ==========

        # Check if it is already running
        # echo -e "\033[1mSTART: the $FILE_FULL_NAME is starting...`date`\033[\0m"
        pid=`ps_pids`
        if [ -n "${pid}" ]; then
                pid_redirect ${pid}
                printf "\033[32m%-16s%s\033[\0m\n" "当前状态" "正在运行[${pid}}-[${FILE_FULL_NAME}], 参考【${DIR}/startup.sh restart -m】"
            return 1
        fi
        cd ${DIR}
        if [ -f "${DIR}/$FILE_FULL_NAME" ]; then
                LIB_DIR=${DIR}
        elif [ -f "${DIR}/lib/$FILE_FULL_NAME" ]; then
                LIB_DIR=${DIR}/lib
        else
                echo -e "\033[33mSTART: ${DIR}/$FILE_FULL_NAME or ${DIR}/lib/$FILE_FULL_NAME not exist\033[\0m"
                exit 1
        fi
        JAVA_OPT=$JAVA_ARGS
        if [ -n "$JAVA_AGENT" ];then
                JAVA_OPT="${JAVA_OPT} $JAVA_AGENT"
        fi
        if [ -n "$JVM_ARGS" ];then
                JAVA_OPT="${JAVA_OPT} $JVM_ARGS"
        fi
        # ========== 新增：引用动态生成的 application.properties ==========
        JAVA_OPT="${JAVA_OPT} -Dspring.config.location=${APP_PROP_FILE}"
        # ========== 新增结束 ==========
        if [[ "${SERVER_PORT}" =~ ^[0-9]+$ ]]; then
        JAVA_OPT="${JAVA_OPT} -Dserver.port=$SERVER_PORT"
        fi

        #JAVA_OPT="${JAVA_OPT} -Djaxp.debug=1"
        JAVA_OPT="${JAVA_OPT} -Dspring.application.product=$NACOS_NAMESPACE"
        JAVA_OPT="${JAVA_OPT} -Dspring.application.name=${NACOS_SERVICE_NAME}"
        JAVA_OPT="${JAVA_OPT} -Dspring.application.env=${NACOS_ENV}"
        JAVA_OPT="${JAVA_OPT} -Dspring.application.nacos=${NACOS_HOST}:${NACOS_PORT}"
        if [ "true" = "$NACOS_CORE_AUTH_ENABLED" ]
        then
                JAVA_OPT="${JAVA_OPT} -Dspring.cloud.nacos.discovery.username=${NACOS_USERNAME}"
                JAVA_OPT="${JAVA_OPT} -Dspring.cloud.nacos.discovery.password=${NACOS_PASSWORD}"
                JAVA_OPT="${JAVA_OPT} -Dspring.cloud.nacos.config.username=${NACOS_USERNAME}"
                JAVA_OPT="${JAVA_OPT} -Dspring.cloud.nacos.config.password=${NACOS_PASSWORD}"
        fi
        JAVA_OPT="${JAVA_OPT} -jar ${LIB_DIR}/${FILE_FULL_NAME}"
        if [ ! -d "${DIR}/logs" ]
        then
                sudo mkdir ${DIR}/logs
                sudo touch ${LOGFILE}
        fi
        if [ -f "${LOGFILE}" ]
        then
                cat ${LOGFILE} > ${DIR}/logs/console-${TIME}.log;
        fi
        nohup $JAVA $JAVA_OPT >"${LOGFILE}" 2>&1 &
        if [ -n "$!" ]; then
                pid_redirect $!
        fi
        if [ $DAEMON -eq 1 ]; then
            # TODO 
                echo -e "\033[1mSTART: $FILE_FULL_NAME will start as a daemon\033[\0m"
        fi
        if [ $QUIET -eq 0 ]; then
                log 100
        fi
}

fun_bk(){
   for i in `seq $1`; do
     echo -e "\033[1m\b\c033[\0m"
   done
}
function waiting() {
        # tput civis
        # printf "\033[?25l"
        # tput cnorm
        # printf "\033[?25h"
        echo -en "\\"
        sleep 0.1
        echo -en  "\b|"
        sleep 0.1
        echo -en  "\b/"
        sleep 0.1
        echo -en  "\b-"
        sleep 0.1
        echo -en  "\b"
}

stop() {
        e=0
        space=''
        pid=`ps -eo pid,uname,args | grep -v grep |  grep .jar | grep -w "${FILE_FULL_NAME}" | awk '{print $1}'| xargs echo`
        if [ -z "$pid" ]; then
                return 0
        fi
        if [ -n "$SIGTERM" ]
        then
                sign="kill -$SIGTERM $pid"
        else
                sign="kill $pid"
        fi
        eval $sign
        printf "\033[33m%s\033[\0m\n" "发送终止信号 [$sign]"
        printf "\033[33m%-64s\033[\0m" "等待资源释放 [${pid} ${FILE_FULL_NAME}]"
        printf "\033[?25l"
        while [ -x /proc/${pid} ]
        do
                ((e++))
                if [ "$e" -gt 120 ]
                then
                        echo
                        printf "\033[33m%s\033[\0m" "等待释放超时[${pid} ${FILE_FULL_NAME}], 请查看服务日志及进程状态或重试."
                        printf "\033[?25h"
                        return 1
                fi
                waiting
        done
        fun_bk 1
        printf "\033[32m%-8s\033[\0m\n" "进程已结束[${pid}]${space}"
        print_default_minus
        printf "\033[?25h"
}

status() {
        pid=`ps_pid`
        if [ ! -z "${pid}" ]
        then
                progress=`ps -A -o pid,uname,args | grep -v grep | grep -w $FILE_FULL_NAME`
                if [ -n "$progress" ]
                then
                        printf "\033[32m%-16s%s\033[\0m\n" 当前状态 "正在运行: [${progress}]"
                        print_default_minus
                        return 0
                fi
        fi
        printf "\033[33m%-16s%s\033[\0m\n" 当前状态 "没有正在运行的服务: [${NACOS_SERVICE_NAME}]"
        print_default_minus
        return 1
}

restart() {
        stop
        start
}

log_run() {
   if [ $# -eq 1 ]
   then
          LINE=$1
   fi
   status
   if [ ! -z "${pid}" ]
   then
        printf "\033[33m%-64s%s\033[\0m" "获取日志文件" ""
        space=''
        e=0
        while [ -z "$log" ]
        do
                log=`lsof -p $pid | grep -v "server-gc*" | grep "logs/.*[0-9]*\.log"| awk '{print $NF}'`
                if [ -n "$log" ]
                then
                        fun_bk $e
                        printf "\033[1m%s\033[\0m" "${space}"
                        fun_bk $e
                        printf "\033[1m%s\033[\0m\n" "$log"
                        print_default_minus
                        break;
                fi
                ((e++))
                printf "\033[1m%s\033[\0m" '#'
                space="$space "
                sleep 0.1
                if [ $e -gt 60 ]
                then
                        break;
                fi
        done
        if [ -z "$log" ]
        then
                printf "\033[31m%-8s%s\033[\0m\n" STATE "查看日志失败: 找不到${NACOS_SERVICE_NAME}的日志文件"
                print_default_minus
        else
                tail -fn $LINE $log
        fi
   fi
}

log() {
        status
    if [ $# -eq 1 ]
    then
           LINE=$1
    fi
    if [ -f "$LOGFILE" ]
    then
                printf "\033[33m%-64s%s\033[\0m\n" "查看日志文件" "${LOGFILE}"
                tail -fn $LINE $LOGFILE
        else 
                log_run $*
    fi
}

quite_c() {
        if [ "${MORE}" = 1 ]; then
                # 声明可执行的服务目录名称数组
                declare -a available_array
                cd $DIR
                c=0
                for i in `ls ${NACOS_SERVICE_NAME}*.jar | sort`; do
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
                        available_array[$u]=$i
                        ((c++))
                done
                echo
                if [[ ${#available_array[*]} == 0 ]]; then
                        print_default_minus
                        printf "\033[33m%s\033[\0m\n" "在目录${DIR}中找不到可用的后端程序, 请检查是否安装!"
                        exit 1
                fi
                if [ $c -gt 1 ]; then
                        print_default_minus
                        printf "\033[1m%s\033[\0m" "请输入序号 [不支持多选]:"
                        read service_id
                        printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$service_id]"
                        FILE_FULL_NAME=${available_array[$service_id]}
                fi
        fi
}

gc(){
   SPID=`ps_pid`
   if [ "$SPID" != "" ];then
    ${JAVA_HOME}/bin/jstat -gcutil $SPID 1000
   fi
}

# 截取运行参数
while [ $# -gt 0 ]; do
    if [ $1 = "-d" ]; then
        DAEMON=1
        shift
    elif [ $1 = "start" ]; then
        ACTION=$1
        shift
    elif [ $1 = "stop" ]; then
        ACTION=$1
        shift
    elif [ $1 = "restart" ]; then
        ACTION=$1
        shift
    elif [ $1 = "status" ]; then
        ACTION=$1
        shift
    elif [ $1 = "log" ]; then
        ACTION=$1
        shift
    elif [ $1 = "-gc" ]; then
        ACTION=gc
        shift
    elif [ $1 = "-q" ]; then
        QUIET=1
        shift
    elif [ $1 = "-m" ]; then
        MORE=1
        shift
    elif [ $1 = "-line" ]; then
                if [ -n $2 ]
                then
                        LINE=$2
                shift
                fi
                shift
    elif [ $1 = "-s" ]; then
                number=$2
                if [ "$number" -ge 0 ] && [ "$number" -le 15 ]; then
                        SIGTERM=$number
                        shift
                fi
                shift
    else
      JAVA_ARGS="$JAVA_ARGS $1"
    fi
done
# 运行方式
if [ -n "$ACTION" ]; then
        quite_c
        if [ "$ACTION" = 'log' ]
        then
                $ACTION $LINE
        else
                $ACTION
        fi
else
    printf "\033[33mUSAGE: $0 (start|stop|restart|status|log) [-d daemon] [...jar args]\033[0m\n"
fi
exit 0