#!/bin/bash
### ref
# https://min.io/docs/minio/kubernetes/upstream/administration/minio-console.html
# Try out the Console using MinIO’s Play testing environment
# You can explore the Console using https://play.min.io:9443. Log in with the following credentials:
# Username: Q3AM3UQ867SPQQA43P2F
# Password: zuf+tfteSlswRu7BJ86wekitnifILbZam1KYY3TG
# The Play Console connects to the MinIO Play deployment at https://play.min.io. You can also access this deployment using mc and using the play alias.
# author: yc
# 服务名
SERVICE_NAME=minio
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
# 配置目录
# CFG_DIR_MAIN=${CFG_DIR}/${SERVICE_NAME}

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_MINIO[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_MINIO[@]};do
        if [ "${CLUSTER_ARRAY_MINIO[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    # 初始化目录
    init_lib_dir $SERVICE_NAME
    init_log_dir $SERVICE_NAME
    init_var_dir $SERVICE_NAME
    init_cfg_dir $SERVICE_NAME
    # 配置文件
    CFG_DIR_MINIO=${CFG_DIR_MAIN}/minio
    # 检查是否已安装
    inspect $LIB_DIR_MAIN
    # intercept process
    intercept $SERVICE_NAME
    # 检查端口占用
    employ $MINIO_PORT
    # 解压到软件目录
    uncompress $PACKAGE_NAME_MINIO
    match_cluster_id
}
# 集群配置
function cluster_conf() {
    data_dir=${VAR_DIR_MAIN}/data
    seqNum=0
    if [ ${#CLUSTER_ARRAY_MINIO[@]} -le 1 ]; then
        # 单机模式
        if [ ${MINIO_ERASURE_CODE_ENABLE} -eq 0 ]
        then
            seqNum=1
        else
            seqNum=${MINIO_DISK_MNT_NUM:-4}
            if [ "${seqNum}" -lt 4 ] 2>/dev/null; then
                seqNum=4
            fi
        fi
        for n in `seq ${seqNum}`; do
            # standalone erasure code mode
            if [ -z "${valumes}" ]
            then
                valumes="${data_dir}/${MINIO_DISK_PREFIX}${n}"
            else
                valumes="${data_dir}/${MINIO_DISK_PREFIX}${n} ${valumes}"
            fi
        done
    else
        # 集群模式 
        for i in ${!CLUSTER_ARRAY_MINIO[@]}; do
            seqNum=0
            if [ ${MINIO_ERASURE_CODE_ENABLE} -eq 0 ]; then
                # non-erasure code mode
                seqNum=1
            elif [ ${MINIO_DISK_MNT_NUM} -le 1 ]; then
                seqNum=2
            else
                seqNum=${MINIO_DISK_MNT_NUM}
            fi
            for n in `seq ${seqNum}`; do
                # erasure code mode
                if [ -z "${valumes}" ]
                then
                    valumes="http://${CLUSTER_ARRAY_MINIO[i]}:${MINIO_PORT}${data_dir}/${MINIO_DISK_PREFIX}${n}"
                else
                    valumes="http://${CLUSTER_ARRAY_MINIO[i]}:${MINIO_PORT}${data_dir}/${MINIO_DISK_PREFIX}${n} ${valumes}"
                fi
                
            done
        done
    fi
}

# 服务配置
function server_conf() {

cat <<EOT > "${CFG_DIR_MINIO}"
#Volume to be used for Minio server.
export MINIO_VOLUMES="${valumes}"

# Use if you want to run Minio on a custom port.
export MINIO_OPTS="--address ${LOCAL_SERVER_ADDRESS}:${MINIO_PORT} --console-address ${LOCAL_SERVER_ADDRESS}:${MINIO_CONSOLE_PORT}"

export MINIO_ROOT_USER=${MINIO_ROOT_USER}

export MINIO_ROOT_PASSWORD=${MINIO_ROOT_PASSWORD}

#Access Key of the server.
export MINIO_ACCESS_KEY=${MINIO_ACCESS_KEY}

#Access Key of the server.
export MINIO_SECRET_KEY=${MINIO_SECRET_KEY}

#export MINIO_API_ADDRESS=${LOCAL_SERVER_ADDRESS}:${MINIO_PORT}
EOT
}

function init_conf() {
    if [ ! -f "${CFG_DIR_MINIO}" ]; then
        touch ${CFG_DIR_MINIO}
    fi
    if [ ! -f "${LOG_DIR_MAIN}/minio.log" ]; then
        touch ${LOG_DIR_MAIN}/minio.log
    fi
    if [ ! -f "${LIB_DIR_MAIN}/start.sh" ]; then
        touch ${LIB_DIR_MAIN}/start.sh
    fi
    echo "#/bin/bash" > ${LIB_DIR_MAIN}/start.sh
    echo ". ${CFG_DIR_MINIO}" >> ${LIB_DIR_MAIN}/start.sh
    echo "${LIB_DIR_MAIN}/minio server "'$MINIO_OPTS $MINIO_VOLUMES'" > ${LOG_DIR_MAIN}/minio.log 2>&1 &" >> ${LIB_DIR_MAIN}/start.sh
}

function setup() {
    init
    # cluster configuration
    cluster_conf
    print_green "写入配置文件: ${CFG_DIR_MINIO}"
    # server configuration
    server_conf
    print_green "创建启动脚本: ${LIB_DIR_MAIN}/start.sh"
    # init
    init_conf
    # chwon
    change_own $LIB_DIR_MAIN $VAR_DIR_MAIN $LOG_DIR_MAIN $CFG_DIR_MAIN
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

