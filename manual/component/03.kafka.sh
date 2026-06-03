#!/bin/bash
# author: yc
# 服务名
SERVICE_NAME=kafka
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. $BIN/../public.sh
# 加载组件配置
. ${BIN}/../variables/component.conf
# 软件二进制文件目录
# LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}
# 缓存目录
# VAR_DIR_MAIN=${VAR_DIR}/${SERVICE_NAME}
# 数据目录
VAR_DIR_DATA=${VAR_DIR_MAIN}/${KAFKA_PORT}

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_KAFKA[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_KAFKA[@]};do
        if [ "${CLUSTER_ARRAY_KAFKA[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    #检查jdk
    verifyJava
    # 初始化目录
    init_lib_dir $SERVICE_NAME
    init_log_dir $SERVICE_NAME "${KAFKA_PORT}"
    init_var_dir $SERVICE_NAME "${KAFKA_PORT}"
    init_cfg_dir $SERVICE_NAME "${KAFKA_PORT}"
    # 配置文件
    KAFKA_CONF=${LIB_DIR_MAIN}/config/server.properties
    # 检查是否已安装
    inspect $LIB_DIR_MAIN
    # intercept process
    intercept $SERVICE_NAME server.properties
    # 检查端口占用
    employ $KAFKA_PORT
    # 解压到软件目录
    uncompress $PACKAGE_NAME_KAFKA
    match_cluster_id
}

# 扩展的配置
function cluster_conf() {
    for i in ${!CLUSTER_ARRAY_KAFKA[@]};do
        if [ "x$zookeeper_connect" = "x" ];then
            zookeeper_connect="${CLUSTER_ARRAY_KAFKA[i]}:$ZOOKEEPER_PORT"
        else
            zookeeper_connect="${zookeeper_connect},${CLUSTER_ARRAY_KAFKA[i]}:$ZOOKEEPER_PORT"
        fi
    done
    # zookeeper.connect=172.16.3.38:2181,172.16.3.39:2181,172.16.3.36:2181
    sed -i "s@^zookeeper.connect=.*@zookeeper.connect=${zookeeper_connect}@g" $KAFKA_CONF
}

# 服务配置
function server_conf() {
    sed -i "s@^broker.id=.*@broker.id=${CLUSTER_ID}@g" $KAFKA_CONF
    sed -i "s@^log.dirs=.*@log.dirs=${VAR_DIR_DATA}@g" $KAFKA_CONF
    sed -i "s@^#listeners=PLAINTEXT.*@listeners=PLAINTEXT://${LOCAL_SERVER_ADDRESS}:${KAFKA_PORT}@g" $KAFKA_CONF
    sed -i "s@^#advertised.listeners.*@advertised.listeners=PLAINTEXT://${LOCAL_SERVER_ADDRESS}:${KAFKA_PORT}@g" $KAFKA_CONF
    echo -e "\n" >> $KAFKA_CONF
    echo "request.timeout.ms=10000" >> $KAFKA_CONF
    echo "max.request.size=10485760" >> $KAFKA_CONF
    echo "message.max.bytes=10485760" >> $KAFKA_CONF
    echo "replica.fetch.max.bytes=11534336" >> $KAFKA_CONF
    cp ${KAFKA_CONF} ${CFG_DIR_MAIN}/${KAFKA_PORT}
}

function setup() {
    init
    print_green "写入配置文件: $KAFKA_CONF"
    # cluster configuration
    cluster_conf
    # server configuration
    server_conf
    # chwon
    change_own $LIB_DIR_MAIN $VAR_DIR_MAIN $LOG_DIR_MAIN $CFG_DIR_MAIN
    # add service, on system start
    system_ctl
}
# remove
function remove() {
    print_yellow 'Not support operation!'
}
# start
function start() {
    systemctl start $SERVICE_NAME
}
# stop
function stop() {
    systemctl stop $SERVICE_NAME
}
# enable
function enable() {
    systemctl enable $SERVICE_NAME
}
# disable
function disable() {
    systemctl disable $SERVICE_NAME
}

function reload() {
    regen_systemd_unit_file
}
fun_shift $*
