#!/bin/bash
# author: yc
# reference 
# [NVDB-CNVDB-2023674205] -> 
# https://github.com/alibaba/nacos/releases
# https://nacos.io/zh-cn/docs/v2/guide/user/auth.html
# 服务名
SERVICE_NAME=nacos
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. $BIN/../public.sh
# 加载组件配置
. ${BIN}/../variables/component.conf
# 加载mysql配置
. ${BIN}/../variables/mysql.conf
# 软件二进制文件目录
# LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}
# 缓存目录
# VAR_DIR_MAIN=${VAR_DIR}/${SERVICE_NAME}
# 配置文件
NACOS_CONF=${LIB_DIR_MAIN}/conf/application.properties
# 配置文件
CLUSTER_CONF=${LIB_DIR_MAIN}/conf/cluster.conf
NACOS_CONF_DIR=${CFG_DIR_MAIN}/${NACOS_PORT}

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_NACOS[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_NACOS[@]};do
        if [ "${CLUSTER_ARRAY_NACOS[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    #检查jdk
    verifyJava
    # 初始化目录
    init_lib_dir $SERVICE_NAME
    init_var_dir $SERVICE_NAME "${NACOS_PORT}"
    init_cfg_dir $SERVICE_NAME "${NACOS_PORT}"
    # 检查是否已安装
    inspect ${LIB_DIR_MAIN}
    # intercept process
    intercept nacos.nacos java
    # 检查端口占用
    employ $NACOS_PORT
    # 解压到软件目录
    uncompress $PACKAGE_NAME_NACOS
    # 复制集群文件
    cp ${LIB_DIR_MAIN}/conf/cluster.conf.example ${LIB_DIR_MAIN}/conf/cluster.conf
    match_cluster_id
}
# 集群配置
function cluster_conf() {
    if [ ${#CLUSTER_ARRAY_NACOS[@]} -le 1 ]; then
        return
    fi
    for i in ${!CLUSTER_ARRAY_NACOS[@]};do
        if [ $i = 0 ];then   
            echo ${CLUSTER_ARRAY_NACOS[i]}:$NACOS_PORT > $CLUSTER_CONF
        else 
            echo ${CLUSTER_ARRAY_NACOS[i]}:$NACOS_PORT >> $CLUSTER_CONF
        fi
    done
}

# 服务配置
function server_conf() {
    # 配置文件
    NACOS_CONF=${LIB_DIR_MAIN}/conf/application.properties
    sed -i "s@^export CUSTOM_SEARCH_LOCATIONS=file.*@export CUSTOM_SEARCH_LOCATIONS=file:${NACOS_CONF_DIR}/@g" ${LIB_DIR_MAIN}/bin/startup.sh
    sed -i "s@^server.port=.*@server.port=$NACOS_PORT@g" $NACOS_CONF
    sed -i "s@^# nacos.inetutils.ip-address.*@nacos.inetutils.ip-address=$LOCAL_SERVER_ADDRESS@g" $NACOS_CONF
    sed -i "s@^# spring.datasource.platform=.*@spring.datasource.platform=mysql@g" $NACOS_CONF
    sed -i "s@^# db.num=.*@db.num=1@g" $NACOS_CONF
    sed -i "s@^# db.url.0=jdbc:mysql://127.0.0.1:3306/nacos@db.url.0=jdbc:mysql://${MYSQL_MASTER_HOST}:${MYSQL_MASTER_PORT}/$DB_NACOS@g" $NACOS_CONF
    sed -i "s@^# db.user.0=nacos.*@db.user.0=${MYSQL_MASTER_USERNAME}@g" $NACOS_CONF
    sed -i "s@^# db.password.0=nacos.*@db.password.0=${MYSQL_MASTER_PASSWORD}@g" $NACOS_CONF
    sed -i "s@^nacos.core.auth.enabled=.*@nacos.core.auth.enabled=$NACOS_CORE_AUTH_ENABLED@g" $NACOS_CONF
    # sed -i "s@^nacos.core.auth.default.token.secret.key=.*@nacos.core.auth.default.token.secret.key=$NACOS_TOKEN_SECRET_KEY@g" $NACOS_CONF
    sed -i "s@^nacos.core.auth.server.identity.key.*@nacos.core.auth.server.identity.key=$NACOS_AUTH_SERVER_IDK@g" $NACOS_CONF
    sed -i "s@^nacos.core.auth.server.identity.value.*@nacos.core.auth.server.identity.value=$NACOS_AUTH_SERVER_IDV@g" $NACOS_CONF
    cp ${NACOS_CONF} ${NACOS_CONF_DIR}
}

function import_db() {
    if [ ${CLUSTER_ID} -gt 1 ]; then
        print_yellow "Nacos[$CLUSTER_ID]不是主节点, 跳过数据库初始化过程!"
        return 0
    fi
    # NACOS 初始化文件
    NACOS_MYSQL_FILE="${LIB_DIR_MAIN}/conf/nacos-mysql.sql"
    if [ ! -e $NACOS_MYSQL_FILE ]; then
        NACOS_MYSQL_FILE="${LIB_DIR_MAIN}/conf/mysql-schema.sql"
    fi
    #check the command for mysql
    MYSQ_EXEC=`command -v mysql`
    if [ -z "$MYSQ_EXEC" ] ; then
        # 
        MYSQ_EXEC=${CONTROL_PACKAGE_DIR}/mysql/bin/mysql
    fi
    MYSQ_EXEC=`command -v ${MYSQ_EXEC}`
    if [ -z "$MYSQ_EXEC" ] ; then
        print_red "mysql command not found, skip source ${NACOS_MYSQL_FILE}!"
        exit 1
    fi
    if [ -f $NACOS_MYSQL_FILE ]; then
        print_green "导入mysql初始化数据" $NACOS_MYSQL_FILE
        sed  -i '1i\CREATE DATABASE IF NOT EXISTS nacos default charset utf8mb4 COLLATE utf8mb4_general_ci;use nacos;' $NACOS_MYSQL_FILE
        ${MYSQ_EXEC} -P${MYSQL_MASTER_PORT} -u${MYSQL_MASTER_USERNAME} -p${MYSQL_MASTER_PASSWORD} -h${MYSQL_MASTER_HOST} -e "source $NACOS_MYSQL_FILE"
    fi
}

function setup() {
    init
    print_green "写入配置文件: $NACOS_CONF"
    # server configuration
    server_conf
    # import database
    import_db
    # cluster configuration
    cluster_conf
    # chwon
    change_own $LIB_DIR_MAIN $VAR_DIR_MAIN $CFG_DIR_MAIN
    # add service, on system start
    system_ctl
}
# remove
function remove() {
    print_yellow 'Not support operation for remvoe!'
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



