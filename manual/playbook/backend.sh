#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
. $BIN/../variables/host-all.ini
. $BIN/../variables/public.conf
. $BIN/../public.sh
MANUAL_DIR=$(cd $BIN/.. && pwd)
PUBLIC_CONF=$MANUAL_DIR/variables/public.conf
SCRIPT_PARAMS="$*"
DYNAMAC_PARAMS=''
# 执行指令
function execute () {
    # 第一个参数是脚本名称
    script_param=$1
    declare -a com_array
    declare -a use_array
    # 操作目录
    operate_dir=$BIN/../backend
    if [ $# -gt 1 ]
    then
        node_backend_temp=node_backend_$2
        script_backend_temp=script_backend_$2
        # 如果有第二个参数, 作为节点的后缀名从, 例如node_backedn_1
        node_array=($(eval echo '${'"$node_backend_temp"'[*]}'))
        script_array=($(eval echo '${'"$script_backend_temp"'[*]}'))
        shift
    else
        # 默认, 直接使用node_backend
        node_array=(${node_backend[@]})
        script_array=(${script_backend[@]})
    fi
    if [ ${#node_array[@]} = 0 ]
    then
        print_red "服务器地址未配置"
        exit 1 
    fi
    if [ ${#script_array[@]} = 0 ]
    then
        print_red "java软件名称未配置"
        exit 1  
    fi
    if test "$script_param" = 'setup.sh' -o "$script_param" = 'update.sh'
    then
        DYNAMAC_PARAMS='-s  /tmp/resources/java-jars'
        for i in ${!script_array[@]}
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
            printf "\033[32m%-50s\033[0m" [${script_array[$i]}]
            #printf "\033[1;32m%-32s\033[0m" $u-${script_array[$i]}
            com_array[$u]=${script_array[$i]}
        done
        echo
        print_default_minus
        printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
        read service_id
        printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$service_id]"
        for i in $service_id
        do
        if [ $i -eq 0 ]; then
            for a in ${!com_array[@]}
            do
            # all
            use_array[$a]=${com_array[$a]}
            done
            break;
        elif [[ ${com_array[$i]} != "" ]]
        then
            # use
            #u=$(expr $i - 1)
            use_array[$i]=${com_array[$i]}
        fi
        done
        if [ ${#com_array[*]} = 0 ]
        then
            print_default_minus
            printf "\033[31m%-8s%-8s\033[\0m\n" ERROR "Not support operate!"
            exit 1
        fi
    fi
    # 执行已选择的组件
    for remote_host in "${node_array[@]}"
    do
        if [ "$remote_host" = "$LOCAL_SERVER_ADDRESS" ] || [ "localhost" = "$remote_host" ] || [ "127.0.0.1" = "$remote_host" ]
        then
            mkdir -p /tmp/resources/java-jars
            ## 遍历已选服务列表拷贝到远端服务器
            for prefix_package_name in "${use_array[@]}"
            do
                if test "$script_param" = 'setup.sh' -o "$script_param" = 'update.sh'
                then
                    # 拷贝到临时目录
                    cp -fv ${TEMPLATE_JAR_FILES_DIR}/${prefix_package_name}*.jar /tmp/resources/java-jars
                fi
            done
            eval ${CONTROL_MANUAL_DIR}/backend/$script_param $DYNAMAC_PARAMS
            ssh -q root@$remote_host "rm -rf /tmp/resources/{binary,java-jars,statics}"
            print_yellow_mark "FINISH" "LOCAL-HOST-${LOCAL_SERVER_ADDRESS}" "${CONTROL_MANUAL_DIR}/backend/$script_param"
        else
            print_yellow_mark "START" "REMOTE-HOST-${remote_host}" "${CONTROL_MANUAL_DIR}/backend/$script_param"
            ssh -q root@$remote_host "mkdir -p ${CONTROL_MANUAL_DIR}/{variables,backend}"
            # 拷贝install/manual/{variables,component,public.sh}文件夹到远程服务器
            # scp -pq ${CONTROL_MANUAL_DIR}/public.sh root@$remote_host:${CONTROL_MANUAL_DIR}
            scp -pqr ${CONTROL_MANUAL_DIR}/{variables,public.sh} root@$remote_host:${CONTROL_MANUAL_DIR}
            scp -pqr ${CONTROL_MANUAL_DIR}/backend/{script,$script_param} root@$remote_host:${CONTROL_MANUAL_DIR}/backend
            # scp -pr ${CONTROL_MANUAL_DIR}/backend/script root@$remote_host:${CONTROL_MANUAL_DIR}/backend
            # 创建临时目录
            ssh -q root@$remote_host "mkdir -p /tmp/resources/{binary,java-jars,statics}"
            # 修改本机地址
            ssh -q root@$remote_host "sed -i 's@^LOCAL_SERVER_ADDRESS=.*@LOCAL_SERVER_ADDRESS=$remote_host@g' ${PUBLIC_CONF}"
            # 修改资源目录配置
            ssh -q root@$remote_host "sed -i 's@^RESOURCES_DIR=.*@RESOURCES_DIR=/tmp@g' ${PUBLIC_CONF}"
            ## 遍历已选服务列表拷贝到远端服务器
            #for prefix_package_name in "${use_array[@]}"
            #do
                # 如果是安装、升级软件, 拷贝文件到远程服务器
                # scp -pr ${TEMPLATE_JAR_FILES_DIR}/${prefix_package_name}*.jar root@$remote_host:/tmp/resources/java-jars
            #done
            jar=''
            if test "$script_param" = 'setup.sh' -o "$script_param" = 'update.sh'
            then
                for i in ${!use_array[@]}
                do
                    jar="${use_array[i]}*.jar"
                    scp -pr ${TEMPLATE_JAR_FILES_DIR}/$jar root@$remote_host:/tmp/resources/java-jars
                    # if [ -z "$jar"]
                    # then
                    #     jar="${use_array[i]}*.jar"
                    # else
                    #     jar="${jar},${use_array[i]}*.jar"
                    # fi
                done
            fi
            # 执行脚本
            ssh -q root@$remote_host "export JAVA_HOME=$JAVA_HOME && eval ${CONTROL_MANUAL_DIR}/backend/$script_param"
            ssh -q root@$remote_host "rm -rf ${CONTROL_MANUAL_DIR}/{variables,backend,public.sh}"
            ssh -q root@$remote_host "rm -rf /tmp/resources/{binary,java-jars,statics}"
            print_yellow_mark "FINISH" "REMOTE-HOST-${remote_host}" "${CONTROL_MANUAL_DIR}/backend/$script_param"
        fi
    done
}

# Usage
fun_print_manage_usage() {
	printf "\033[33mUSAGE OPTION: $0 [-i install] [-t start] [-p stop] [-u update] [-l log cat] [-z log backup] [-s script] [-ds daemon-startup]\033[0m\n"
}

function setup() {
    execute setup.sh $*
}
# start（传统 startup.sh，直接调各服务 startup.sh）
function start() {
    execute startup.sh $*
}
# start（systemd 管理 java_app-*.service）
function daemon_start() {
    execute daemon-startup.sh $*
}
# disable
function update() {
    execute update.sh $*
}
# disable
function script() {
    execute script.sh $*
}
# log gz
function loggz() {
    execute loggz.sh $*
}
# disable
function log() {
    execute log.sh $*
}

# systemd 方式启停（daemon-startup.sh）
if [ $# -gt 0 ] && [ "$1" = '-ds' ]; then
  shift
  daemon_start $*
  exit $?
fi

fun_shift $*

