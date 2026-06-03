#!/bin/bash
# author: yc
# 服务名
SERVICE_NAME=elasticsearch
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
# 日志目录
# LOG_DIR_MAIN=${LOG_DIR}/${SERVICE_NAME}
# 数据文件
DATA_DIR=${ES_HTTP_PORT}/data
SNAPSHOT_DIR=${ES_HTTP_PORT}/snapshot
LOG_DIR=${ES_HTTP_PORT}

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_ELASTICSEARCH[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_ELASTICSEARCH[@]};do
        if [ "${CLUSTER_ARRAY_ELASTICSEARCH[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    #检查jdk
    verifyJava
    # 初始化目录
    init_lib_dir $SERVICE_NAME
    init_log_dir $SERVICE_NAME "${ES_HTTP_PORT}"
    init_var_dir $SERVICE_NAME "${ES_HTTP_PORT}"
    init_cfg_dir $SERVICE_NAME "${ES_HTTP_PORT}"
    # 配置文件
    ELASTICSEARCH_CONF=${CFG_DIR_MAIN}/${ES_HTTP_PORT}/elasticsearch.yml
    # JVM配置文件
    JVM_CONF=${CFG_DIR_MAIN}/${ES_HTTP_PORT}/jvm.options
    # 检查是否已安装
    inspect $LIB_DIR_MAIN
    # intercept process
    intercept $SERVICE_NAME config
    # 检查端口占用
    employ $ES_HTTP_PORT
    # 解压到软件目录
    uncompress $PACKAGE_NAME_ELASTICSEARCH
    # 移动配置
    mv ${LIB_DIR_MAIN}/config/* /${CFG_DIR_MAIN}/${ES_HTTP_PORT}
    match_cluster_id
}

# 扩展的配置
function cluster_conf() {
    for i in ${!CLUSTER_ARRAY_ELASTICSEARCH[@]};do
        if [ "x$unicast_hosts" = "x" ];then
            unicast_hosts="\"${CLUSTER_ARRAY_ELASTICSEARCH[i]}:$ES_TCP_PORT\""
        else
            unicast_hosts="${unicast_hosts},\"${CLUSTER_ARRAY_ELASTICSEARCH[i]}:$ES_TCP_PORT\""
        fi
    done
    # discovery.zen.ping.unicast.hosts:["172.16.3.38:2181","172.16.3.39:2181","172.16.3.36:2181"]
    sed -i "s@^#discovery.zen.ping.unicast.hosts:.*@discovery.zen.ping.unicast.hosts: \[${unicast_hosts}\]@g" $ELASTICSEARCH_CONF
}

# 配置文件
function server_conf() {
    # 锁住内存禁止swap设置  
    # bootstrap.mlockall: true
    # 集群中自动发现其他节点时ping连接的超时时间，默认为3秒
    # discovery.zen.ping.timeout: 3s
    sed -i "s@^#cluster.name:.*@#cluster.name: ${ES_CLUSTER_NAME}@g" $ELASTICSEARCH_CONF
    sed -i "s@^#node.name:.*@node.name: node-${CLUSTER_ID}@g" $ELASTICSEARCH_CONF
    sed -i "s@^#path.data:.*@path.data: ${VAR_DIR_MAIN}/${DATA_DIR}@g" $ELASTICSEARCH_CONF
    sed -i "s@^#path.logs:.*@path.logs: ${LOG_DIR_MAIN}/${LOG_DIR}@g" $ELASTICSEARCH_CONF
    sed -i "s@^#path.repo:.*@path.repo: \[\"${VAR_DIR_MAIN}/${SNAPSHOT_DIR}\"\]@g" $ELASTICSEARCH_CONF
    sed -i "s@^#bootstrap.memory_lock:.*@bootstrap.memory_lock: true@g" $ELASTICSEARCH_CONF
    sed -i "s@^#bootstrap.system_call_filter:.*@bootstrap.system_call_filter: false@g" $ELASTICSEARCH_CONF
    sed -i "s@^#network.host:.*@network.host: ${LOCAL_SERVER_ADDRESS}@g" $ELASTICSEARCH_CONF
    sed -i "s@^#http.port:.*@http.port: ${ES_HTTP_PORT}@g" $ELASTICSEARCH_CONF
    sed -i "s@^#transport.tcp.port:.*@transport.tcp.port: ${ES_TCP_PORT}@g" $ELASTICSEARCH_CONF
    sed -i "s@^#discovery.zen.minimum_master_nodes:.*@discovery.zen.minimum_master_nodes: 1@g" $ELASTICSEARCH_CONF
    sed -i "s@^#discovery.zen.ping_timeout:.*@discovery.zen.ping_timeout: 30s@g" $ELASTICSEARCH_CONF
    sed -i "s@^#http.cors.enabled:.*@http.cors.enabled: true@g" $ELASTICSEARCH_CONF
    sed -i "s@^#http.cors.allow-origin:.*@http.cors.allow-origin: \"\*\"@g" $ELASTICSEARCH_CONF
    sed -i "s@^-Xms.*@-Xms${ES_JVM_OPTIONS_XMS}@g" $JVM_CONF
    sed -i "s@^-Xmx.*@-Xmx${ES_JVM_OPTIONS_XMX}@g" $JVM_CONF

    tcp_port=`cat $ELASTICSEARCH_CONF | grep -E "^transport.tcp.port.*"`
    if [ -n "$tcp_port" ]; then
        sed -i "s@^transport.tcp.port:.*@transport.tcp.port: ${ES_TCP_PORT}@g" $ELASTICSEARCH_CONF
    else
        echo "transport.tcp.port: ${ES_TCP_PORT}" >> $ELASTICSEARCH_CONF
    fi
    path_repo=`cat $ELASTICSEARCH_CONF | grep -E "^path.repo*"`
    if [ -n "$path_repo" ]; then
        sed -i "s@^path.repo:.*@path.repo: \[\"${VAR_DIR_MAIN}/${SNAPSHOT_DIR}\"\]@g" $ELASTICSEARCH_CONF
    else
        echo "path.repo: [\"${VAR_DIR_MAIN}/${SNAPSHOT_DIR}\"]" >> $ELASTICSEARCH_CONF
    fi
    echo "http.cors.enabled: true" >> $ELASTICSEARCH_CONF
    echo 'http.cors.allow-origin: "*"' >> $ELASTICSEARCH_CONF
    echo "node.max_local_storage_nodes: ${#CLUSTER_ARRAY_ELASTICSEARCH[@]}" >> $ELASTICSEARCH_CONF

}

function setup() {
    init
    print_green "写入配置文件: $ELASTICSEARCH_CONF"
    # server configuration
    server_conf
    # cluster configuration
    cluster_conf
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
