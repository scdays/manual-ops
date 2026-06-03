#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
. $BIN/../public.sh

# Usage
print_help() {
    print_default_minus
	printf "\033[33mUSAGE : $0 [-h | -n]\033[0m\n"
    printf "\033[33m        [ h 帮助 ]\033[0m\n"
    printf "\033[33m        [ n IP地址列表, 多个地址使用空格隔开 ]\033[0m\n"
    print_default_minus
}

## 设置所有节点IP地址
function config_hostnmae() {
    node=($*)
    for remote_host in ${node[@]}
    do
        printf "\033[0m开始设置\033[0m"
        printf "\033[33m[${remote_host}]\033[0m"
        printf "\033[0m主机名称\033[0m\n"
        printf "\033[0m当前地址\033[0m"
        printf "\033[33m[${remote_host}]\033[0m"
        printf "\033[0m主机名称: `ssh root@${remote_host} hostname`\n"
        read  -p "请输入需要设置的主机名称:" hostname
        # 输入检查
        check_empty ${hostname}
        if [ $? -eq 1 ]
        then 
            print_yellow "输入不正确, 已忽略[${remote_host}]主机名称配置!"
            print_default_minus
            return
        fi
        ssh root@${remote_host} "hostnamectl set-hostname $hostname"
        print_green "当前主机[${remote_host}]名称已设置为: `ssh root@${remote_host} hostname`"
        print_default_minus
    done
    print_green "已配置所有节点IP地址: " `cat $HOST_CONF | grep -e "^node="`
    print_default_minus
}

# 截取参数
next() {
    str="$*"
    str="${str:1}"
    while [ -n "$str" ]
    do
        i=${str:0:1}
        if [ "$i" == 'n' ]
        then
            shift
            config_hostnmae $*
            break
        else
            # 退出
            print_help
            exit 0
        fi
        str="${str:1}"
    done
}

next $*
print_green '配置已修改完成!'