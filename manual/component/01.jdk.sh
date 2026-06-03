#!/bin/bash
# author: yc
# service name
SERVICE_NAME=jdk
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. ${BIN}/../public.sh
# 加载组件配置
. ${BIN}/../variables/component.conf
# 软件二进制文件目录
# LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_JDK[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_JDK[@]};do
        if [ "${CLUSTER_ARRAY_JDK[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    # 初始化目录
    init_lib_dir $SERVICE_NAME
    # 检查是否已安装
    inspect $LIB_DIR_MAIN
    # 解压到软件目录
    uncompress $PACKAGE_NAME_JAVA
    match_cluster_id
}

function setup() {
    init
    openjdk=`rpm -qa | grep openjdk`
    if [ -n "$openjdk" ]; then
        # 卸载openjdk
        print_green "卸载openjdk"
        rpm -ev $openjdk --nodeps
    fi
    jdk=`rpm -qa | grep jdk`
    if [ -n "$jdk" ]; then
        # 卸载jdk
        print_green "卸载已安装JDK"
        rpm -ev $jdk --nodeps
    fi
    print_green "安装JDK"
    if [ ! -d "$/usr/java" ]
    then
        mkdir -pv /usr/java -m 755
    else
        chmod 755 /usr/java
    fi
    rm -rf /usr/java/latest
    rm -rf /usr/java/default
    ln -svf $LIB_DIR_MAIN /usr/java/latest
    ln -svf /usr/java/latest /usr/java/default

    home_java=`cat /etc/profile | grep -E "^export\s+JAVA_HOME=.*"`
    if [ -n "${home_java}" ]; then
        print_green "修改JAVA_HOME -> export JAVA_HOME=/usr/java/default"
        sed -i "s@^${home_java}@export JAVA_HOME=/usr/java/default@g" /etc/profile
    else
        print_green '添加JAVA_HOME -> export JAVA_HOME=/usr/java/default'
        echo 'export JAVA_HOME=/usr/java/default' >> /etc/profile
    fi
    reload_profile
    home_java=`cat /etc/profile | grep -E "^export\s+JAVA_HOME=.*"`
    home_path=`cat /etc/profile | grep -E "^export\s+PATH=.*JAVA_HOME.*"`
    if [[ "x${home_java}" != "x" && "x${home_path}" == "x" ]]; then
        print_green '添加JAVA_HOME到PATH -> export PATH=$JAVA_HOME/bin:$PATH'
        echo 'export PATH=$JAVA_HOME/bin:$PATH' >> /etc/profile
        reload_profile
    fi
    if [ $? -eq 0 ]; then
        print_green "安装JDK完成"
    else
        print_green "安装JDK失败"
    fi
    chmod 755 $LIB_DIR_MAIN
    chmod 755 -R $LIB_DIR_MAIN/bin
    chmod 755 /usr/java
    verifyJava
}
fun_shift $*