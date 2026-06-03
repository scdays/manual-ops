#!bin/bash

# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
P_BIN=${SCRIPT_AB_PATH%/*}
# 加载公共变量, 同级或者上一级
PUBLIC_CONF=${P_BIN}/variables/public.conf
if [ ! -f "$PUBLIC_CONF" ]
then
    PUBLIC_CONF=${P_BIN}/../variables/public.conf
fi
if [ ! -f "$PUBLIC_CONF" ]
then
    PUBLIC_CONF=/opt/ns_build_kernal/variables/public.conf
fi
source $PUBLIC_CONF

# 软件目录
LIB_DIR=/opt/component
# 存储目录
VAR_DIR=/opt/storage
# 日志目录
LOG_DIR=/opt/logs
# 配置目录
CFG_DIR=/opt/config

# 软件二进制文件目录
LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}
# 缓存目录
VAR_DIR_MAIN=${VAR_DIR}/${SERVICE_NAME}
# 日志目录
LOG_DIR_MAIN=${LOG_DIR}/${SERVICE_NAME}
# 配置目录
CFG_DIR_MAIN=${CFG_DIR}/${SERVICE_NAME}

## 设置光标长度
function set_cut() {
    if [ -z "$CUT" ]
    then
        # 分割线长度
        CUT=$(tput cols)
    fi
    # 分割线长度
    if [ -z "$CUT" ]
    then
        CUT=100
    fi
}

function print_green(){
    echo -e "\033[32m$*\033[\0m"
}

# 记录常规日志
function info(){
    print_green "[$(date -d today +"%Y-%m-%d %H%M%S %Z%:z")] $1"
}

function print_red(){
    echo -e "\033[31m$*\033[\0m"
}

# 记录异常日志
function error(){
    print_red "[$(date +"%Y-%m-%d %H%M%S %Z%:z")] [ERROR] $*"
    exit 1
}

# 记录异常日志不退出
function error_noe(){
    print_red "[$(date +"%Y-%m-%d %H%M%S %Z%:z")] [ERROR] $*"
}

## 分割线
set_cut
function print_default_minus() {
    if [ $# -eq 0 ]
    then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length)
    do
        printf "\033[2m-\033[\0m"
    done
    echo
}

# exit状态码
declare -A EXIT_STATUS_CODE
EXIT_STATUS_CODE[0]="命令成功结束"
EXIT_STATUS_CODE[1]="一般性未知错误"
EXIT_STATUS_CODE[2]="不适合的shell命令"
EXIT_STATUS_CODE[126]="命令不可执行"
EXIT_STATUS_CODE[127]="无效的退出"
EXIT_STATUS_CODE[130]="通过ctrl+c终止的命令"

# exit状态码
declare -A CONTAINUE_STATUS_CODE
CONTAINUE_STATUS_CODE[0]="命令成功结束"
CONTAINUE_STATUS_CODE[7034]="程序自动退出"

# 检查上一步执行状态码
function check_status(){
    # The symbol "$?" To display the return value of the previous command execution, 0 or other num
    local status_code=$?
    local tip=$*
    msg=${CONTAINUE_STATUS_CODE[status_code]}
    if [ -n "${msg}" ]; then
        info "${msg}【OK】"
        return 0;
    fi
    error_msg=${EXIT_STATUS_CODE[status_code]}
    if [ -n "$error_msg" ]; then
        error "${error_msg}[FAILURE]"
    fi
    info $*
}

#check for root user
function check_root_user() {
    if [ "$(id -u)" -ne 0 ] ; then
        print_yellow "You must run this script as root. Sorry!"
        exit 1
    fi
}

# 检查是否root用户
check_root_user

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

# 创建符号链接
function init_symbolic_link() {
    # 判断是否创建软链接
    if [ "${DEFAULT_CONTROL_DIR}" = "${MOUNTED_ON}" ]; then
        return 0
    fi
    if [ ! -d "${DEFAULT_CONTROL_DIR}" ]; then
        # 创建软连接
        ln -s ${MOUNTED_ON} ${DEFAULT_CONTROL_DIR}
    fi
}

# 创建目录
# arg1 first dir
# arg2 last dir
function init_dir_link() {
    if [ $# -eq 0 ]; then
        print_red "init_dir_link 参数缺失"
        exit 1
    fi
    first=$1
    shift
    # 创建软件目录
    mkdir -vp ${MOUNTED_ON}/${first}/$1/$2 -m 755
    func_init_symbolic_link ${first}
}

# 资源目录创建
# arg1: multi dir
function init_lib_dir() {
    init_dir_link 'component'
}

# 检查是否为root用户
if [[ "$UID" -ne 0 ]]; then
    echo "ERROR: 脚本必须以root身份运行"
    exit 3
fi

# intercept process
# Two parameters are required
# $1 Filter conditions
# $2 Filter conditions
function intercept() {
    if [ $# -eq 1 ]; then
        ps -ef | grep -v grep | grep -v "pts" | grep -w "$1"
        pid=`ps -ef | grep -v grep | grep -v "pts" | grep -v "/bin/bash" | grep -w "$1" | awk '{print $2}'`
    elif [ $# -eq 2 ]; then
        ps -ef | grep -v grep | grep -v "pts" | grep -w "$1" | grep -w "$2"
        pid=`ps -ef | grep -v grep | grep -v "pts" | grep -v "/bin/bash" | grep -w "$1" | grep -w "$2" | awk '{print $2}'`
    else 
        service $1 stop > /dev/null 2>&1
        systemctl stop $1.service > /dev/null 2>&1
    fi
    if [ -n "$pid" ];then
        print_yellow "存活进程: $pid"
        kill -9 $pid
    fi
    return 0;
}

## 源目录设置, 如果第一个参数不为空且为目录, 则变更默认目录
function source_dir () {
    if [ $# -ge 1 ]
    then
        if [ -d $1 ]
        then
            PKG_DIR=$1   
        fi
    fi
    info "检查安装文件提取目录: [$PKG_DIR]【OK】" 
}
## 目标目录设置, 如果第一个参数不为空且为目录, 则变更默认目录
function dest_dir() {
    if [ $# -ge 1 ]
    then
        if [ -d $1 ]
        then
            INS_DIR=$1   
        fi
    fi
    info "检查安装文件目录: [$INS_DIR]【OK】" 
}
# Usage
function usage() {
    print_default_minus
	printf "\033[33mUSAGE OPTION: 安装: $0  卸载: $0 -e\033[0m\n"
    print_default_minus
}
# inspect file
# One parameters are required
# $1 The complete directory
function inspect() {
    if [ ! $# -eq 1 ]; then
        error '参数错误!'
    fi
    if [ ! -f "$1" ];then
        error '二进制文件缺失: ' $* 
    fi
}

# 端口占用检查
# One parameters are required
# $1 Service port [1001-65535]
function employ() {
    if [ ! $# -eq 1 ]; then
        return 127
    fi
    # 检查端口占用
    live_pid=`netstat -nltp | grep -v grep | grep -v "*.sh" | grep -w $1`
    if [ -n "$live_pid" ]
    then
        print_red "检查: 发现端口[$1]已被线程[$live_pid]占用, 检查[netstat -nltp | grep $live_pid], 或修改配置文件变更服务端口"
        exit 127
    fi
}

# uncompress zip tar tar.gz xz
# One parameters are required
# $1 Package name
function uncompress() {
    if [ ! $# -eq 1 ]; then
        return 127
    fi
    PACKAGE=$CONTROL_PACKAGE_DIR/$1
    if [ ! -f $PACKAGE ]; then
        print_yellow "文件不存在: $PACKAGE"
        exit 126
    fi
    # 解压目录
    DEST_DERICTORY="${MOUNTED_ON}/component"
    if [[ $1 == *.tar.gz ]]; then
        tar -zxf $PACKAGE -C $DEST_DERICTORY
        ln -sv ${DEST_DERICTORY}/${1%.tar.gz} $LIB_DIR_MAIN
    elif  [[ $1 == *.tar.xz ]]; then
        xz -dc $PACKAGE | tar -xv -C ${DEST_DERICTORY}
        ln -sv ${DEST_DERICTORY}/${1%.tar.xz} $LIB_DIR_MAIN
    elif  [[ $1 == *.tgz ]]; then
        tar -zxf $PACKAGE -C ${DEST_DERICTORY}
        ln -sv ${DEST_DERICTORY}/${1%.tgz} $LIB_DIR_MAIN
    elif  [[ $1 == *.zip ]]; then
        unzip -d ${DEST_DERICTORY} $PACKAGE
    elif  [[ $1 == *.rpm ]]; then
        rpm -ivh $PACKAGE
    else
        return 127
    fi
    # 解压到软件目录
    print_green "解压安装文件: $1 -> $LIB_DIR_MAIN"
}

# usage
fun_print_usage() {
    printf "\033[33mUSAGE OPTION: $0 [-v version] [-p port] [-d directory] [-c cluster id]\033[0m\n"
}

# systemctl
function system_ctl() {
    # 服务文件
    SERVICE_FILE="/usr/lib/systemd/system/${SERVICE_NAME}.service"
    # 加载服务文件并创建服务
    . $BIN/service/${SERVICE_NAME}.service
    systemctl daemon-reload
    #print_green "设置随机启动: systemctl enable ${SERVICE_NAME}.service"
    systemctl enable ${SERVICE_NAME}.service
    info "启动服务: systemctl start ${SERVICE_NAME}.service"
    systemctl start ${SERVICE_NAME}.service
    info "运维指令: systemctl start|stop|restart ${SERVICE_NAME}"
}

# chkconfig
function chkconfig_ctl() {
    SERVICE_FILE="/etc/rc.d/init.d/${SERVICE_NAME}"
    # 加载服务文件并创建服务
    . $BIN/init/${SERVICE_NAME}.rc
    chown -RL ${USER_NAME}:${GROUP_NAME} $SERVICE_FILE
    chmod 777 $SERVICE_FILE
    print_green "设置随机启动: chkconfig ${SERVICE_NAME} on"
    chkconfig --add ${SERVICE_NAME}
    chkconfig ${SERVICE_NAME} on
    print_green "启动服务: service ${SERVICE_NAME} start"
    service ${SERVICE_NAME} start
    print_yellow "运维指令: service ${SERVICE_NAME} start|stop|restart"
}

function check_empty() {
    if [ $# -eq 0 ]
    then
        return 1
    else
        return 0
    fi
}

function verifyJava() {
    verify=`command -v /usr/java/default/bin/java`
    if [ -z "$verify" ] ; then
        print_red "命令/usr/java/default/bin/java无效, 请检查JDK/JRE权限或是否已安装!"
        exit 1
    else
        eval /usr/java/default/bin/java -version
    fi
}

function reset_dir() {
    MOUNTED_ON=$BIN
    # resources dir
    RESOURCES_DIR=${DEFAULT_CONTROL_DIR}/bin
    # package directory
    CONTROL_PACKAGE_DIR=${DEFAULT_CONTROL_DIR}/resources/binary
    cd $MOUNTED_ON
}

function remove_ctl() {
    sudo systemctl stop $1
    sudo systemctl disable $1
    sudo systemctl daemon-reload   
    rm /usr/lib/systemd/system/$1.service           
    #sudo systemctl reset-failed $1
    #sudo rm /etc/systemd/system/$1.service
    #sudo systemctl daemon-reload  
}