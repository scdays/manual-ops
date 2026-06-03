#!/bin/bash

# service name
SERVICE_NAME=ns_kernal
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. ${BIN}/public.sh

reset_dir

## 卸载
function uninstall() {
    if [ -d "/opt/ns_kernal_build" ] ; then
        info "开始移除历史安装【/opt/ns_kernal_build】"
        TEMP_DIR=$(mktemp -d /tmp/ns_kernal_build.XXXXX)
        mv -f /opt/ns_kernal_build $TEMP_DIR
        info "历史移除卸载完成【/opt/ns_kernal_build】"
    fi
}

function chagneLib() {
    # 变更软件安装目录
    LIB_DIR=${DEFAULT_CONTROL_DIR}
    LIB_DIR_MAIN=${LIB_DIR}/bin
    LIB_DIR_CFG=${LIB_DIR}/bin/config
    uninstall
    ln -sf $LIB_DIR_MAIN /opt/ns_kernal_build
}

function local_address() {
    if_cmd=`command -v ifconfig`
    if [ -z "$if_cmd" ]
    then
        localAddressArray=($(hostname -i))
    else
        localAddressArray=($(ifconfig | grep -E 'inet [0-9]' | awk '{print $2}'))
    fi
    for i in "${!localAddressArray[@]}"
    do
        info http://${localAddressArray[i]}:8099
    done
}

function install() {
    chagneLib
    chmod 755 -R $LIB_DIR_MAIN
    cd $LIB_DIR_MAIN
    nohup ./licenseMag >/dev/null 2>&1 &
    # system_ctl
    verify=`command -v netstat`
    if [ -n "$verify" ]
    then
        pid=$(netstat -tulnp | grep ':8099' | awk '{print $7}')
        if [ -n "$pid" ]
        then
            info "探针程序启动成功【$pid】"
            info "访问地址:"
            local_address
        else
            error "探针程序启动未成功"
        fi
    fi
}

function config_kafka () {
    info "请配置KAFKA的IP地址和端口信息: "
    kafka_host=`cat $LIB_DIR_CFG/kafka_config.ini | grep -e kafka_host | awk '{print $3}'`
    kafka_port=`cat $LIB_DIR_CFG/kafka_config.ini | grep -e kafka_port | awk '{print $3}'`
    read  -p "  请输入KAFKA IP地址(${kafka_host}):" kafka_host 
    read  -p "  请输入KAFKA PORT(${kafka_port}): " kafka_port
    if [ -n "$kafka_host" ]
    then
        sed -i "s|^kafka_host.*|kafka_host = ${kafka_host}|g" $LIB_DIR_CFG/kafka_config.ini
    fi
    if [ -n "$kafka_port" ]
    then
        sed -i "s|^kafka_port.*|kafka_port = ${kafka_port}|g" $LIB_DIR_CFG/kafka_config.ini
    fi
    info "KAFKA BROKER配置预览: "
    info "`cat $LIB_DIR_CFG/kafka_config.ini | grep -e kafka_host`"
    info "`cat $LIB_DIR_CFG/kafka_config.ini | grep -e kafka_port`"
}

/bin/bash golang-install.sh
chagneLib
config_kafka
source $BIN/startup.sh