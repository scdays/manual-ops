#!/bin/bash
# author: yc
# 服务名
SERVICE_NAME=zookeeper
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
VAR_DIR_DATA=${VAR_DIR_MAIN}/data

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_ZOOKEEPER[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_ZOOKEEPER[@]};do
        if [ "${CLUSTER_ARRAY_ZOOKEEPER[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    #检查jdk
    verifyJava
    # 初始化目录
    init_lib_dir $SERVICE_NAME
    init_log_dir $SERVICE_NAME
    init_var_dir $SERVICE_NAME 'data'
    # 配置文件
    ZOO_CONF=$LIB_DIR_MAIN/conf/zoo.cfg
    # 检查是否已安装
    inspect $LIB_DIR_MAIN
    # intercept process
    intercept $SERVICE_NAME zoo.cfg
    # 检查端口占用
    employ $ZOOKEEPER_PORT
    # 解压到软件目录
    uncompress $PACKAGE_NAME_ZOOKEEPER 
    # remove the previous zookeeper pid file
    rm -rf ${VAR_DIR_DATA}/zookeeper_server.pid
    match_cluster_id
}
# 服务配置方法1, 拷贝配置文件模板
function copy_zoo_conf() {
    # copy conf/zoo.cfg
    #cp $LIB_DIR_MAIN/conf/zoo_sample.cfg $ZOO_CONF
    # sed -i "s@^clientPort.*@clientPort=$ZOOKEEPER_PORT@g" $ZOO_CONF
    # sed -i "s@^dataDir.*@dataDir=${VAR_DIR_DATA}@g" $ZOO_CONF
    # cluster node
    echo ${CLUSTER_ID} > ${VAR_DIR_DATA}/myid
}
# 服务配置方法2, 创建配置文件模板
function server_conf() {
    # The number of milliseconds of each tick
    echo "tickTime=2000" > $ZOO_CONF
    # The number of ticks that the initial
    # synchronization phase can take
    echo "initLimit=10" >> $ZOO_CONF
    # The number of ticks that can pass between
    # sending a request and getting an acknowledgement
    echo "syncLimit=5" >> $ZOO_CONF
    # the directory where the snapshot is stored.
    # do not use /tmp for storage, /tmp here is just
    # example sakes.
    echo "dataDir=${VAR_DIR_DATA}" >> $ZOO_CONF
    # the port at which the clients will connect
    echo "clientPort=${ZOOKEEPER_PORT}" >> $ZOO_CONF
    # the maximum number of client connections.
    # increase this if you need to handle more clients
    #maxClientCnxns=60
    #
    # Be sure to read the maintenance section of the
    # administrator guide before turning on autopurge.
    #
    # http://zookeeper.apache.org/doc/current/zookeeperAdmin.html#sc_maintenance
    #
    # The number of snapshots to retain in dataDir
    #autopurge.snapRetainCount=3
    # Purge task interval in hours
    # Set to "0" to disable auto purge feature
    #autopurge.purgeInterval=1
}

# 集群配置
function cluster_conf() {
    echo ${CLUSTER_ID} > ${VAR_DIR_DATA}/myid
    if [ ${#CLUSTER_ARRAY_ZOOKEEPER[@]} -le 1 ]; then
        return
    fi
    # L=`expr ${ZOOKEEPER_PORT} + 1`
    # R=`expr ${L} + 1`
    # for i in ${!CLUSTER_ARRAY_ZOOKEEPER[@]};do
    #     # 11.1.1.1:32182:32183
    #     echo "server.$[i+1]=${CLUSTER_ARRAY_ZOOKEEPER[i]}:${L}:${R}" >> $ZOO_CONF
    # done
    for i in ${!CLUSTER_ARRAY_ZOOKEEPER[@]};do
        # 11.1.1.1:32182:32183
        echo "server.$[i+1]=${CLUSTER_ARRAY_ZOOKEEPER[i]}:${ZOOKEEPER_COM_PORT}:${ZOOKEEPER_VOTE_PORT}" >> $ZOO_CONF
    done
}

function setup() {
    init
    print_green "写入配置文件: ${ZOO_CONF}"
    # server configuration
    server_conf
    # cluster configuration
    cluster_conf
    # chwon
    change_own $LIB_DIR_MAIN $VAR_DIR_MAIN $LOG_DIR_MAIN
    # add service, on system start
    system_ctl
}
# remove
function remove() {
    print_yellow 'Not support operation for remove!'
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