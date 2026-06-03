#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. ${BIN}/public.sh

function remove_ns_kernal() {
    verify=`command -v netstat`
    if [ -n "$verify" ]
    then
        pid=$(netstat -tulnp | grep ':8099' | awk '{print $7}' | cut -d'/' -f1)
        if [ -n "${pid}" ]
        then
            sudo kill -9 $pid  > /dev/null 2>&1
            kpid=$(netstat -tulnp | grep ':8099' | awk '{print $7}' | cut -d'/' -f1)
            if [ -z "$kpid" ]
            then
                info "探针程序停止成功【$pid】"
            else
                error "探针程序停止未成功"
            fi
        fi
    fi
}

reset_dir
/bin/bash golang-install.sh -e
remove_ns_kernal

if [ -L ${DEFAULT_CONTROL_DIR} ]
then
    rm -rf $DEFAULT_CONTROL_DIR
fi

if [ -L "/opt/ns_kernal_build" ]
then
    rm -rf "/opt/ns_kernal_build"
fi
info "探针程序卸载完成【OK】"
exit 0