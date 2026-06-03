#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
. $BIN/../variables/host-all.ini
. $BIN/../variables/public.conf
. $BIN/../public.sh
. $BIN/conf/rpm-dependency.ini >/dev/null 2>&1
MANUAL_DIR=$(cd $BIN/.. && pwd)
PUBLIC_CONF=$MANUAL_DIR/variables/public.conf
SCRIPT_PARAMS="$*"
# 执行指令
function execute () {
    declare -a com_array
    declare -a use_array
    print_default_minus
    for i in ${!script_component[@]}
    do
        if [ $i -gt 0 ]
        then
            sp1=`expr ${i} % 3`
            if [ $sp1 -eq 0 ]
            then
                echo
            fi
        fi
        u=$(expr $i + 1)
        printf "\033[1m%s\033[0m" "$u. "
        printf "\033[32m%-50s\033[0m" [${script_component[i]}]
        #printf "\033[1;32m%-32s\033[0m" $u-${script_component[i]}
        com_array[$u]=${script_component[i]}
    done
    echo
    print_default_minus
    printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
    read script_id
    printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$script_id]"
    for i in $script_id
    do
    if [ $i -eq 0 ]
    then
        for a in ${!com_array[@]}
        do
        # all
            use_array[$a]=${com_array[$a]}
        done
        break;
    elif [[ ${com_array[$i]} != "" ]]
    then
        use_array[$i]=${com_array[$i]}
    fi
    done
    if [ ${#use_array[*]} = 0 ]
    then
        print_default_minus
        printf "\033[31m%-8s%-8s\033[\0m\n" ERROR "Not support operate!"
        exit 1
    fi
    # 执行已选择的组件
    for i in "${!use_array[@]}"
    do
        # 软件包前缀
        prefix_package_name=${use_array[i]}
        # 生成节点数组
        temp=node_${use_array[i]}
        # https://blog.csdn.net/mydriverc2/article/details/78930881
        # https://www.cnblogs.com/faberbeta/p/linuxshell_eval.html
        # 变量值换, 编译执行
        node_array=($(eval echo '${'"$temp"'[*]}'))
        number=$i
        if [ ${number} -lt 10 ]
        then
            number=0${number}
        fi
        # 遍历集群节点node_java
        # 安装软件, 需要使用root用户直连
        for remote_host in ${node_array[@]}
        do
            script="${number}.${prefix_package_name}.sh"
            if [ "$remote_host" = "$LOCAL_SERVER_ADDRESS" ] || [ "localhost" = "$remote_host" ] || [ "127.0.0.1" = "$remote_host" ]
            then
                print_yellow_mark "START" "LOCAL-HOST-${remote_host}" "${CONTROL_MANUAL_DIR}/component/${script} $SCRIPT_PARAMS"
                for rpm in ${RPM_PREFIX_NAME[@]}
                do
                    rpmd=$(rpm -qa | grep -E ^${rpm})
                    if [ -z "$rpmd" ]
                    then
                        name=$(ls ${RPM_PACKAGE_DIR}/${rpm}*.rpm)
                        if [ -n "$name" ]
                        then
                            print_yellow_mark "INSTALL-RPM" "LOCAL-HOST-${remote_host}" "$rpm"
                            rpm -ivh ${RPM_PACKAGE_DIR}/${rpm}*.rpm
                        fi
                    fi
                done
                tar_cmd=`command -v tar`
                if [ -z "$tar_cmd" ]
                then
                    print_red_mark "FAILRUE" "REMOTE-HOST-${remote_host}" "服务器$remote_host未找到tar命令!"
                    continue
                fi
                if [ "$SCRIPT_PARAMS" = '-i' ] && [ ! "$prefix_package_name" = "sftp" ]
                then
                    mkdir -p /tmp/resources/binary
                    # 拷贝到临时目录
                    cp -fv ${CONTROL_PACKAGE_DIR}/${prefix_package_name}*.tar.gz /tmp/resources/binary
                fi
                eval ${CONTROL_MANUAL_DIR}/component/${script} $SCRIPT_PARAMS
                print_yellow_mark "FINISH" "LOCAL-HOST-${LOCAL_SERVER_ADDRESS}" "${CONTROL_MANUAL_DIR}/component/${script} $SCRIPT_PARAMS"
            else
                print_yellow_mark "START" "REMOTE-HOST-${remote_host}" "${CONTROL_MANUAL_DIR}/component/${script} $SCRIPT_PARAMS"
                if [ "$SCRIPT_PARAMS" = '-i' ]
                then
                    # 检查必须的软件包
                    for rpm in ${RPM_PREFIX_NAME[@]}
                    do
                        rpmd=`ssh -q root@$remote_host "rpm -qa | grep -E ^${rpm}"`
                        if [ -z "$rpmd" ]
                        then
                            name=$(ls ${RPM_PACKAGE_DIR}/${rpm}*.rpm)
                            if [ -n "$name" ]
                            then
                                print_yellow_mark "INSTALL-RPM" "REMOTE-HOST-${remote_host}" "$rpm"
                                ssh -q root@$remote_host "mkdir -p /tmp/rpms"
                                scp -pr ${RPM_PACKAGE_DIR}/${rpm}*.rpm root@$remote_host:/tmp/rpms
                                ssh -q root@$remote_host "rpm -ivh /tmp/rpms/${rpm}*.rpm"
                                ssh -q root@$remote_host "rm -rf /tmp/rpms/${rpm}*"
                            fi
                        fi
                    done
                    # 检查tar
                    tar_cmd=`ssh -q root@$remote_host "command -v tar"`
                    if [ -z "$tar_cmd" ]
                    then
                        print_red_mark "FAILRUE" "REMOTE-HOST-${remote_host}" "服务器$remote_host未找到tar命令!"
                        exit 1
                    fi
                fi
                ssh -q root@$remote_host "mkdir -p ${CONTROL_MANUAL_DIR}/{variables,component}"
                # 拷贝install/manual/{variables,component,public.sh}文件夹到远程服务器
                scp -pqr ${CONTROL_MANUAL_DIR}/{variables,public.sh} root@$remote_host:${CONTROL_MANUAL_DIR}
                scp -pqr ${CONTROL_MANUAL_DIR}/component/{$script,service,init} root@$remote_host:${CONTROL_MANUAL_DIR}/component
                if [ "$SCRIPT_PARAMS" = '-i' ] && [ ! "$prefix_package_name" = "sftp" ]
                then
                    # 拷贝软件包到远程服务器
                    scp -pr ${CONTROL_PACKAGE_DIR}/${prefix_package_name}*.t*z root@$remote_host:/tmp
                fi
                ssh -q root@$remote_host << EOF
                    if [ "$SCRIPT_PARAMS" = '-i' ] && [ ! "$prefix_package_name" = "sftp" ]
                    then
                        # 创建临时目录
                        mkdir -p /tmp/resources/{binary,java-jars,statics}
                        # 移动文件
                        mv -f /tmp/${prefix_package_name}*.t*z /tmp/resources/binary
                    fi
                    sed -i 's@^LOCAL_SERVER_ADDRESS=.*@LOCAL_SERVER_ADDRESS=$remote_host@g' ${PUBLIC_CONF}
                    sed -i 's@^RESOURCES_DIR=.*@RESOURCES_DIR=/tmp@g' ${PUBLIC_CONF}
                    #sed -i 's@^CLUSTER_ARRAY=.*@CLUSTER_ARRAY=(${node_array[@]})@g' $PUBLIC_CONF
EOF
                # 执行脚本
                ssh -q root@$remote_host "${CONTROL_MANUAL_DIR}/component/${script} $SCRIPT_PARAMS"
                print_yellow_mark "FINISH" "REMOTE-HOST-${remote_host}" "${CONTROL_MANUAL_DIR}/component/${script} $SCRIPT_PARAMS"
                ssh -q root@$remote_host "rm -rf ${CONTROL_MANUAL_DIR}/{variables,component,public.sh}"
                ssh -q root@$remote_host "rm -rf /tmp/resources/{binary,java-jars,statics}"
            fi
        done
    done
}
# Usage
fun_print_manage_usage() {
	printf "\033[33mUSAGE OPTION: $0 [-i install] [-e remove] [-t start] [-p stop] [-d disable] [-en enable] [-ds daemon-startup]\033[0m\n"
}
function setup() {
    execute -s
}
# remove
function remove() {
    execute -e
}
# start
function start() {
    execute -t
}
# stop
function stop() {
    execute -p
}
# enable
function enable() {
    execute -en
}
# disable
function disable() {
    execute -d
}

function daemon_startup() {
    "${CONTROL_MANUAL_DIR}/component/daemon-startup.sh" "$@"
}

# systemd 方式启停中间件（daemon-startup.sh）
if [ $# -gt 0 ] && [ "$1" = '-ds' ]; then
  shift
  daemon_startup "$@"
  exit $?
fi

fun_shift $*
