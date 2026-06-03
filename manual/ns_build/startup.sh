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
function chagneLib() {
    # 变更软件安装目录
    LIB_DIR=${DEFAULT_CONTROL_DIR}
    LIB_DIR_MAIN=${LIB_DIR}/bin
    LIB_DIR_CFG=${LIB_DIR}/bin/config
}

function stop() {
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
                info "服务停止成功【$pid】"
            else
                error "服务停止未成功"
            fi
        fi
    fi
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

function lookup() {
	e=0
	#pid=`ps -eo pid,uname,args | grep -v grep |  grep -w ":8099" | awk '{print $1}'| xargs echo`
    pid=$(netstat -tulnp | grep ':8099' | awk '{print $7}' | cut -d'/' -f1)
	if [ -z "$pid" ]; then
		return 0
	fi
	info "正在启动服务【nohup $LIB_DIR_MAIN/licenseMag >/dev/null 2>&1 &】"
	printf "\033[?25l"
	while [ ! -x /proc/${pid} ]
	do
		((e++))
		if [ "$e" -gt 20 ]
		then
			echo
			error "服务启动超时【${pid} $LIB_DIR_MAIN/licenseMag】"
			printf "\033[?25h"
			return 1
		fi
		waiting
	done
	fun_bk 1
	info "服务启动成功【${pid}】"
	print_default_minus
	printf "\033[?25h"
    local_address
}

function verify() {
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

function start() {
    chagneLib
    cd $LIB_DIR_MAIN
    nohup ./licenseMag >/dev/null 2>&1 &
    #verify
    lookup
}

chagneLib
stop
start