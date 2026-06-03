#!/bin/bash
# author: yc
# 服务名
SERVICE_NAME=redis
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
# 初始化目录
init_lib_dir $SERVICE_NAME
init_log_dir $SERVICE_NAME
init_var_dir $SERVICE_NAME
init_cfg_dir $SERVICE_NAME
# 配置文件 for ${LIB_DIR_MAIN}/utils/install_server.sh
REDIS_CONFIG_FILE=${CFG_DIR}/${SERVICE_NAME}/${SERVICE_NAME}_${REDIS_PORT}.conf
# 缓存目录 for ${LIB_DIR_MAIN}/utils/install_server.sh
REDIS_DATA_DIR=${VAR_DIR}/${SERVICE_NAME}
# 日志目录 for ${LIB_DIR_MAIN}/utils/install_server.sh
REDIS_LOG_FILE=${LOG_DIR}/${SERVICE_NAME}/${SERVICE_NAME}_${REDIS_PORT}.log
# Redis service file: 
# redis-benchmark   
# redis-check-aof   
# redis-check-rdb   
# redis-cli         
# redis-sentinel    
# redis-server       
#REDIS_EXECUTABLE="${LIB_DIR_MAIN}/src/redis-server"
# In order to install Redis binaries into this path: ${LIB_DIR_MAIN}
REDIS_EXECUTABLE="${LIB_DIR_MAIN}/bin/redis-server"

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_REDIS[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_REDIS[@]};do
        if [ "${CLUSTER_ARRAY_REDIS[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    # 检查是否已安装
    inspect $LIB_DIR_MAIN
    # intercept process
    intercept $SERVICE_NAME $REDIS_PORT
    # 检查端口占用
    employ $REDIS_PORT
    # 解压到软件目录
    uncompress $PACKAGE_NAME_REDIS
    match_cluster_id
}
# 集群配置
function cluster_conf() {
    print_yellow "None Cluster configuration file"
}

# 服务配置
function server_conf() {
    sed -i "s#^bind .\+#bind $LOCAL_SERVER_ADDRESS#g" $REDIS_CONFIG_FILE
    sed -i "s#^port [0-9]{1,5}#port $REDIS_PORT#g" $REDIS_CONFIG_FILE
    sed -i "s#^daemonize no#daemonize yes#g" $REDIS_CONFIG_FILE
    sed -i "s@^# requirepass .\+@requirepass $REDIS_PASSWORD@g" $REDIS_CONFIG_FILE
    sed -i "s#^requirepass .\+#requirepass $REDIS_PASSWORD#g" $REDIS_CONFIG_FILE
}
function setup() {
    init
    verify=`command -v make`
    if [ -n "$verify" ] ; then
        cd ${LIB_DIR_MAIN} && make install PREFIX=${LIB_DIR_MAIN}
    else
        bin_src_dir=${LIB_DIR_MAIN}/src
        bin_dir=${LIB_DIR_MAIN}/bin
        mkdir -pv $bin_dir
        cp ${bin_src_dir}/redis-benchmark ${bin_dir}/redis-benchmark
        cp ${bin_src_dir}/redis-check-aof ${bin_dir}/redis-check-aof
        cp ${bin_src_dir}/redis-check-rdb ${bin_dir}/redis-check-rdb
        cp ${bin_src_dir}/redis-sentinel ${bin_dir}/redis-sentinel
        cp ${bin_src_dir}/redis-server ${bin_dir}/redis-server
        cp ${bin_src_dir}/redis-cli ${bin_dir}/redis-cli
    fi
    if [ ! -x "/etc/init.d/redis_${REDIS_PORT}" ]; then
        redis_run_install_server 0 || die "Failed generating redis init.d script..."
    fi
    print_green "写入配置文件: $REDIS_CONFIG_FILE"
    server_conf
    change_own $LIB_DIR_MAIN $VAR_DIR_MAIN $LOG_DIR_MAIN $CFG_DIR_MAIN
    regen_redis_init_file || die "Failed regenerating redis init.d script..."
    enable
    start
}

# stop
function stop() {
    service redis_$REDIS_PORT stop
}
# start
function start() {
    service redis_$REDIS_PORT start
}
# disable
function disable() {
    chkconfig --del redis_$REDIS_PORT
}
# remove
function remove() {
    stop
    if [[ $? -eq 0 ]]; then
        disable
    fi
    #if [[ $? -eq 0 ]]; then
        # rm -rf /etc/init.d/redis_$REDIS_PORT
        # # In order to uninstall Redis binaries into ${LIB_DIR_MAIN}
        # cd ${LIB_DIR_MAIN} && make uninstall PREFIX=${LIB_DIR_MAIN}
    #fi
}
# enable
function enable() {
    chkconfig --add redis_$REDIS_PORT
}

# 重新生成 /etc/init.d/redis_<port>（setup 显示向导；reload 静默）
# 参数：0=显示 install_server 输出，1=静默
redis_run_install_server() {
    local quiet="${1:-0}"
    local install_server_script="${LIB_DIR_MAIN}/utils/install_server.sh"
    local alt_script="/etc/init.d/${SERVICE_NAME}_${REDIS_PORT}"
    local log=""

    if [ ! -f "${install_server_script}" ]; then
        print_yellow "未找到 ${install_server_script}，跳过 init.d 脚本生成"
        return 1
    fi

    sed -ie 's|^/etc/init|#/etc/init|g' "${install_server_script}"
    sed -i 's|exit 0|#exit 0|g' "${install_server_script}"
    sed -i 's|^SCRIPT=$(readlink -f $0)'"|SCRIPT=${install_server_script}|g" "${install_server_script}"

    if [ "${quiet}" = "1" ]; then
        log="$(mktemp /tmp/redis-reload.XXXXXX 2>/dev/null || echo /tmp/redis-reload.$$)"
        if ! ( . "${install_server_script}" >"${log}" 2>&1 ); then
            print_red "重新生成 Redis init.d 脚本失败，详情:"
            sed -n '1,20p' "${log}" 2>/dev/null
            rm -f "${log}"
            return 1
        fi
        rm -f "${log}"
    else
        . "${install_server_script}"
    fi

    if [ -f "${alt_script}" ]; then
        sed -ie "s|shutdown\$|-a ${REDIS_PASSWORD} -h ${LOCAL_SERVER_ADDRESS} shutdown|g" "${alt_script}"
    fi
    return 0
}

# 与 daemon-service.sh -r 一致：备份 + 静默 install_server
function regen_redis_init_file() {
    local backup_root backup_dir ts init_script alt_script
    backup_root="/opt/backend_backend/daemon-service/${SERVICE_NAME}"
    ts=$(date "+%Y%m%d%H%M%S")
    backup_dir="${backup_root}/${ts}"
    mkdir -p "${backup_dir}"

    init_script="/etc/init.d/redis_${REDIS_PORT}"
    alt_script="/etc/init.d/${SERVICE_NAME}_${REDIS_PORT}"
    if [ -f "${init_script}" ]; then
        cp -pf "${init_script}" "${backup_dir}/"
    fi
    if [ -f "${alt_script}" ] && [ "${alt_script}" != "${init_script}" ]; then
        cp -pf "${alt_script}" "${backup_dir}/"
    fi

    if redis_run_install_server 1; then
        print_green "已重新生成 init.d 脚本: ${init_script}"
    else
        print_yellow "init.d 脚本未更新（可能 Redis 未安装或 install_server.sh 不可用）"
        return 1
    fi

    if [ -f "${alt_script}" ]; then
        sed -ie "s|shutdown\$|-a ${REDIS_PASSWORD} -h ${LOCAL_SERVER_ADDRESS} shutdown|g" "${alt_script}"
    fi
    chkconfig --add "redis_${REDIS_PORT}" >/dev/null 2>&1 || true
    systemctl daemon-reload >/dev/null 2>&1 || true
    print_green "已重新生成服务文件并生效（备份: ${backup_dir}）"
    return 0
}

function reload() {
    regen_redis_init_file
}
fun_shift $*