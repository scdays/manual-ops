#!/bin/bash
# author: yc

# service name
SERVICE_NAME=go
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. ${BIN}/public.sh
# 变更软件安装目录
LIB_DIR=/usr/local/ns_kernal
LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}

reset_dir

function uncompress() {
    tar -zxf $CONTROL_PACKAGE_DIR/$PACKAGE_NAME_GO -C $LIB_DIR
    chmod 755 -R $LIB_DIR
    if [ ! -f "${LIB_DIR_MAIN}/bin/go" ]
    then
        error "GOLANG可执行文件不存在【FAILURE】"
        exit 1
    fi
    [ -L /usr/local/bin/go ] && info "删除符号链接[/usr/local/bin/go]【OK】" && rm -rf /usr/local/bin/go > /dev/null 2>&1
    ln -sf ${LIB_DIR_MAIN}/bin/go /usr/local/bin/go
}

function init_lib_dir() {
    if [ ! -d $LIB_DIR_MAIN ]
    then
        mkdir -p $LIB_DIR_MAIN
    fi
}

## 卸载
function uninstall() {
    verify=`command -v go`
    if [ -n "$verify" ] ; then
        info "开始卸载golang"
        rm -rf /usr/local/bin/go
        TEMP_DIR=$(mktemp -d /tmp/ns_kernal.XXXXX)
        mv -f $LIB_DIR_MAIN $TEMP_DIR
    fi
    verify=`command -v go`
    if [ -z "$verify" ]
    then
        info "GOLANG卸载成功【OK】"
    else
        error "GOLANG卸载不成功[$verify]【FAILURE】"
    fi
}

function install() {
    if [ $# -eq 0 ]
    then
        info "开始安装golang"
        # 初始化目录
        init_lib_dir
        #verifyCmd go
        verify=`command -v go`
        if [ -z "$verify" ]
        then
            # 解压到软件目录
            uncompress
        fi
        verify=`command -v go`
        if [ -n "$verify" ]
        then
            info "GOLANG安装成功[$verify]【OK】"
        else
            error "GOLANG安装不成功【FAILURE】"
            exit 1
        fi
    else
        if [ "$1"='-e' ]
        then
            uninstall
            exit 0
        else
            source_dir $1
        fi
    fi
}

function add_path() {
    home_golang=`cat /etc/profile | grep -E "^export\s+GODEBUG=cgocheck=0"`
    if [ -z "${home_golang}" ]; then
        info '设置变量GODEBUG -> export GODEBUG=cgocheck=0'
        echo 'export GODEBUG=cgocheck=0' >> /etc/profile
        . /etc/profile
        if [ $? -eq 0 ]; then
            info "变量GODEBUG设置[export GODEBUG=cgocheck=0]【OK】"
        else
            error "变量GODEBUG已设置不成功【FAILURE】"
        fi
    fi
}
init_symbolic_link
#usage
install $*
add_path
