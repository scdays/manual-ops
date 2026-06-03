#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载配置
. $BIN/../variables/public.conf
. $BIN/../variables/host-all.ini
. $BIN/../public.sh
# output_keyfile
KEY_FILE=id_rsa

# Usage
print_help() {
    print_default_minus
	printf "\033[33mUSAGE : $0 [-h | -n]\033[0m\n"
    printf "\033[33m        [ h 帮助 ]\033[0m\n"
    printf "\033[33m        [ n 自定义免密登录的IP地址列表, 多个地址使用空格隔开 ]\033[0m\n"
    print_default_minus
}

function set_nodes() {
    for remote_host in ${node[@]}; do
        if [ "$remote_host" = "$LOCAL_SERVER_ADDRESS" ] || [ "localhost" = "$remote_host" ] || [ "127.0.0.1" = "$remote_host" ]
        then
            continue
        fi
        printf "\033[0m正在设置主机\033[0m"
        printf "\033[33m[${remote_host}]\033[0m"
        printf "\033[0m免密码登录\033[0m\n"
        cd ~/.ssh
        if test ! -f "${KEY_FILE}" -o ! -f "${KEY_FILE}.pub"d
        then
            # 生成无密码SSH密钥对
            ssh-keygen -t rsa -P '' -f ${KEY_FILE}
            if [ ! -f authorized_keys ]
            then
                touch authorized_keys
            fi
            PUB_KEY=`cat ${KEY_FILE}.pub`
            AUTH_KEYS=`cat authorized_keys`
            # 公钥设置
            if [[ ! "${AUTH_KEYS}" = *${PUB_KEY}* ]]
            then
                cat ${KEY_FILE}.pub >> authorized_keys
                # 修改权限
                chmod 0600 authorized_keys
            fi
        else
            PUB_KEY=`cat ${KEY_FILE}.pub`
        fi
        # 用户输入账号
        read -p '请输入主机登录账号[root]:' INPUT_ACCOUNT
        if [ -z "${INPUT_ACCOUNT}" ]
        then
            INPUT_ACCOUNT=root
        fi
        # eval sed -i '"s|${PUB_KEY}||g"' authorized_keys
        ssh ${INPUT_ACCOUNT}@${remote_host} 'bash -s' < /opt/install/manual/playbook/ssh/ssh-copy-id.sh ${PUB_KEY}
    done
}

function set_nodes_input() {
    node=($*)
    for remote_host in ${node[@]}; do
        if [ "$remote_host" = "$LOCAL_SERVER_ADDRESS" ] || [ "localhost" = "$remote_host" ] || [ "127.0.0.1" = "$remote_host" ]
        then
            continue
        fi
        printf "\033[0m正在设置主机\033[0m"
        printf "\033[33m[${remote_host}]\033[0m"
        printf "\033[0m免密码登录\033[0m\n"
        cd ~/.ssh
        if test ! -f "${KEY_FILE}" -o ! -f "${KEY_FILE}.pub"d
        then
            # 生成无密码SSH密钥对
            ssh-keygen -t rsa -P '' -f ${KEY_FILE}
            if [ ! -f authorized_keys ]
            then
                touch authorized_keys
            fi
            PUB_KEY=`cat ${KEY_FILE}.pub`
            AUTH_KEYS=`cat authorized_keys`
            # 公钥设置
            if [[ ! "${AUTH_KEYS}" = *${PUB_KEY}* ]]
            then
                cat ${KEY_FILE}.pub >> authorized_keys
                # 修改权限
                chmod 0600 authorized_keys
            fi
        else
            PUB_KEY=`cat ${KEY_FILE}.pub`
        fi
        # 用户输入账号
        read -p '请输入主机登录账号[root]:' INPUT_ACCOUNT
        if [ -z "${INPUT_ACCOUNT}" ]
        then
            INPUT_ACCOUNT=root
        fi
        # eval sed -i '"s|${PUB_KEY}||g"' authorized_keys
        ssh ${INPUT_ACCOUNT}@${remote_host} 'bash -s' < /opt/install/manual/playbook/ssh/ssh-copy-id.sh ${PUB_KEY}
    done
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
            set_nodes_input $*
            break
        else
            # 退出
            print_help
            exit 0
        fi
        str="${str:1}"
    done
}

if [ $# -eq 0 ]
then
    set_nodes
else
    next $*
fi
print_green '配置已修改完成!'