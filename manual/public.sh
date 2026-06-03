#!bin/bash
# reference: https://blog.csdn.net/nt2145/article/details/82527282
# public.sh包含了一些重要的配置信息, 如果必需要修改配置信息,建议联系研发人员修改
#
# 注意：wait-mysql.sh / wait-middleware.sh / check-nacos-register.sh 等探测类脚本
# 请使用 lib/lite.sh，不要 source 本文件（本文件含安装态逻辑，与 set -u 及未定义 SERVICE_NAME 等易冲突）

# 颜色参照
#'0;30m' # 黑色
#'0;31m' # 红色
#'0;32m' # 绿色
#'0;33m' # 黄色
#'0;34m' # 蓝色
#'0;35m' # 紫色
#'0;36m' # 青色
#'0;37m' # 白色
#'1;30m' # 黑色 粗体
#'1;31m' # 红色 粗体
#'1;32m' # 绿色 粗体
#'1;33m' # 黄色 粗体
#'1;34m' # 蓝色 粗体
#'1;35m' # 紫色 粗体
#'1;36m' # 青色 粗体
#'1;37m' # 白色 粗体
#'4;30m' # 黑色 下划线
#'4;31m' # 红色 下划线
#'4;32m' # 绿色 下划线
#'4;33m' # 黄色 下划线
#'4;34m' # 蓝色 下划线
#'4;35m' # 紫色 下划线
#'4;36m' # 青色 下划线
#'4;37m' # 白色 下划线
#'40m' # 黑色 背景
#'41m' # 红色 背景
#'42m' # 绿色 背景
#'43m' # 黄色 背景
#'44m' # 蓝色 背景
#'45m' # 紫色 背景
#'46m' # 青色 背景
#'47m' # 白色 背景
#'0m' # 重置为默认值

# 兼容 set -u：未定义时不能用 "$CUT"，须用 ${CUT:-}
if [ -z "${CUT:-}" ]
then
    # 分割线长度（非 TTY 时 tput 可能失败）
    CUT=$(tput cols 2>/dev/null || true)
fi
if [ -z "${CUT:-}" ]
then
    CUT=130
fi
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
    PUBLIC_CONF=/opt/install/manual/variables/public.conf
fi
source $PUBLIC_CONF
# print for green
function print_green(){
    echo -e "\033[32m$*\033[\0m"
}

# print for red
function print_red(){
    echo -e "\033[31m$*\033[\0m"
}

# print for yellow
function print_yellow(){
    echo -e "\033[33m$*\033[\0m"
}

# 记录常规日志
function info(){
    echo "[$(date -d today +"%Y-%m-%d %H%M%S %:::z")] $1"
}

# 记录异常日志
function error(){
    echo -e "[$(date +"%Y-%m-%d %H%M%S %Z%:z")] [ERROR] $* \n"
    exit 1
}

function print_yellow_eq() {
    if [ $# -eq 0 ]
    then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length)
    do
        printf "\033[33m=\033[\0m"
    done
    echo
}

function print_green_eq() {
    if [ $# -eq 0 ]
    then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length)
    do
        printf "\033[32m=\033[\0m"
    done
    echo
}

function print_red_eq() {
    if [ $# -eq 0 ]
    then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length)
    do
        printf "\033[32m=\033[\0m"
    done
    echo
}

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

function print_red_mark() {
    print_default_minus $CUT
    #print_yellow "【$1】【$2】【$3】"
    if [ $# -gt 0 ]
    then
        place=''
        p_array=($*)
        for v in "${p_array[@]}"
        do
            if [ -e $place ]
            then
                place="【$v】"
            else
                place="$place【$v】"
            fi
        done
        print_red $place
        print_default_minus $CUT
    fi
}

function print_yellow_mark() {
    print_default_minus $CUT
    #print_yellow "【$1】【$2】【$3】"
    if [ $# -gt 0 ]
    then
        place=''
        p_array=($*)
        for v in "${p_array[@]}"
        do
            if [ -e $place ]
            then
                place="【$v】"
            else
                place="$place【$v】"
            fi
        done
        print_yellow $place
        print_default_minus $CUT
    fi
}
#check for root user
function check_root_user() {
    if [ "$(id -u)" -ne 0 ] ; then
        print_yellow "You must run this script as root. Sorry!"
        exit 1
    fi
}

# 检查用户是否存在
function check_register_user() {
    if [ $(id $USER_NAME -un) = $USER_NAME ]; then
        #print_green "当前用户: $USER_NAME"
        return 0
    fi
    print_yellow "创建用户组: ${GROUP_NAME}"
    print_yellow "创建用户: ${USER_NAME}"
    groupadd ${GROUP_NAME}
    useradd ${USER_NAME} -g ${GROUP_NAME}
    echo ${PASSWORD} | passwd --stdin ${USER_NAME}
}

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY[@]};do
        if [ "${CLUSTER_ARRAY[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

# 检查是否root用户
check_root_user
# 检查用户、用户组是否存在
check_register_user
# 自动计算集群序号
# match_cluster_id

# 软件目录
LIB_DIR=/opt/component
# 存储目录
VAR_DIR=/opt/storage
# 日志目录
LOG_DIR=/opt/logs
# 配置目录
CFG_DIR=/opt/config
SERVICE_NAME=${SERVICE_NAME:-}
# 软件二进制文件目录
LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}
# 缓存目录
VAR_DIR_MAIN=${VAR_DIR}/${SERVICE_NAME}
# 日志目录
LOG_DIR_MAIN=${LOG_DIR}/${SERVICE_NAME}
# 配置目录
CFG_DIR_MAIN=${CFG_DIR}/${SERVICE_NAME}

# nacos store
# nacos directory
NACOS_DIR=$VAR_DIR/nacos
# nacos config directory
NACOS_CONFIG_DIR=${NACOS_DIR}/config
# nacos publish log directory
NACOS_PUBLISH_LOG_DIR=${NACOS_DIR}/publish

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

# symbolic link
function create_symbolic_link() {
    if [ "/opt" = "${MOUNTED_ON}" ]; then
        return 0
    fi
    mkdir -vp ${MOUNTED_ON}/{component,storage,logs,config} -m 755
    # 安装包目录
    if [ ! -d ${DEFAULT_CONTROL_DIR} ]; then
        ln -sv ${MOUNTED_ON}/install ${DEFAULT_CONTROL_DIR}
    fi
}

# 创建符号链接
function func_init_symbolic_link() {
    # 判断是否创建软链接
    if [ "/opt" = "${MOUNTED_ON}" ]; then
        return 0
    fi
    if [ ! -d "${DEFAULT_CONTROL_DIR}" ]; then
        # 创建软连接
        ln -sv ${MOUNTED_ON}/install ${DEFAULT_CONTROL_DIR}
    fi
    if [ ! -d "/opt/$1" ]; then
        # 创建软连接
        ln -sv ${MOUNTED_ON}/$1 /opt/$1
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

# 变量目录创建
# arg1: multi dir
function init_var_dir() {
    init_dir_link 'storage' $*
}

# 日志目录创建
# arg1: multi dir
function init_log_dir() {
    init_dir_link 'logs' $*
}

# 配置目录创建
# arg1: multi dir
function init_cfg_dir() {
   init_dir_link 'config' $*
}

# 静态文件安装目录创建
# arg1: software name
function init_static_dirs() {
    if [ $# -gt 0 ]; then
        mkdir -vp $LIB_DIR/$1 -m 755
    fi
}

# 改变属主
function change_own() {
    # SBIT SET, SUID/SGID/SBIT
    chmod 1755 {$LIB_DIR,$VAR_DIR,$LOG_DIR,$CFG_DIR} > /dev/null 2>&1
    if [ $# -eq 0 ]; then
        return 0
    fi
    for dir in $* ;do
        # change own only symbolic link
        chown -h ${USER_NAME}:${GROUP_NAME} ${dir}
        # change own 
        chown -RL ${USER_NAME}:${GROUP_NAME} ${dir}
        chmod 0755 -R ${dir}
    done
}

function reload_profile() {
    . /etc/profile
}

# exit状态码
declare -A EXIT_STATUS_CODE
EXIT_STATUS_CODE[0]="命令成功结束"
EXIT_STATUS_CODE[1]="一般性未知错误"
EXIT_STATUS_CODE[2]="不适合的shell命令"
EXIT_STATUS_CODE[126]="命令不可执行"
EXIT_STATUS_CODE[127]="无效的退出"
EXIT_STATUS_CODE[130]="通过ctrl+c终止的命令"

# 检查上一步执行状态码
function check_status(){
    # The symbol "$?" To display the return value of the previous command execution, 0 or other num
    local status_code=$?
    local tip=$*
    if [[ ${status_code} -ne 0 ]]; then
        error_msg=${EXIT_STATUS_CODE[status_code]}
        if [ -n ${error_msg} ]; then
            print_red ${error_msg}
        fi
        print_red $tip
    fi
}

# 检查是否为root用户
if [[ "$UID" -ne 0 ]]; then
    echo "ERROR: 脚本必须以root身份运行"
    exit 3
fi

# inspect file
# One parameters are required
# $1 The complete directory
function inspect() {
    if [ ! $# -eq 1 ]; then
        return
    fi
    if [ -d $1 ];then
        file_count=`ls $1 | wc -l`
        if [ $file_count -gt 0 ];then
            print_red "检查: 发现已安装文件[$1], 如需重新安装, 请先删除[$1]"
            exit 1
        fi
    fi
}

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

# 生成/覆盖 systemd unit（与 daemon-service.sh 选项 1 / 各组件 -r 一致：备份 + 模板）
function regen_systemd_unit_file() {
    local backup_root backup_dir ts had_old=0
    SERVICE_FILE="/usr/lib/systemd/system/${SERVICE_NAME}.service"
    backup_root="/opt/backend_backend/daemon-service/${SERVICE_NAME}"
    ts=$(date "+%Y%m%d%H%M%S")
    backup_dir="${backup_root}/${ts}"
    mkdir -p "${backup_dir}"

    if [ -f "${SERVICE_FILE}" ]; then
        cp -pf "${SERVICE_FILE}" "${backup_dir}/"
        had_old=1
    fi
    if [ ! -f "${BIN}/service/${SERVICE_NAME}.service" ]; then
        print_red "缺少 unit 模板: ${BIN}/service/${SERVICE_NAME}.service"
        return 1
    fi
    # shellcheck disable=SC1090
    . "${BIN}/service/${SERVICE_NAME}.service"
    if command -v timeout >/dev/null 2>&1; then
        timeout 120 systemctl daemon-reload >/dev/null 2>&1 \
            || systemctl daemon-reload >/dev/null 2>&1 \
            || print_yellow "daemon-reload 超时或失败，请手动执行 systemctl daemon-reload"
    else
        systemctl daemon-reload >/dev/null 2>&1 || true
    fi
    if [ "${had_old}" -eq 1 ]; then
        print_green "已重新生成 systemd unit: ${SERVICE_FILE}（备份: ${backup_dir}）"
    else
        print_green "已生成 systemd unit: ${SERVICE_FILE}"
    fi
    return 0
}

# systemctl（安装 -i / component/setup.sh 与 daemon-service 使用同一 unit 生成逻辑）
function system_ctl() {
    regen_systemd_unit_file || return 1
    print_green "设置随机启动: systemctl enable ${SERVICE_NAME}.service"
    systemctl enable "${SERVICE_NAME}.service"
    print_green "启动服务: systemctl start ${SERVICE_NAME}.service"
    systemctl start "${SERVICE_NAME}.service"
    print_yellow "运维指令: systemctl start|stop|restart ${SERVICE_NAME}"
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

# Usage
fun_print_manage_usage() {
	printf "\033[33mUSAGE OPTION: $0 [-i install] [-e remove] [-t start] [-p stop] [-d disable] [-en enable] [-r reload-service-file] [-u update] [-l logs] [-s script]\033[0m\n"
}
# remove
function remove() {
    print_yellow 'Not support operation for remove!'
}
# start
function start() {
    print_yellow 'Not support operation for start!'
}
# stop
function stop() {
    print_yellow 'Not support operation for stop!'
}
# enable
function enable() {
    print_yellow 'Not support operation for enable!'
}
# disable
function disable() {
    print_yellow 'Not support operation for disable!'
}
# setup
function setup() {
    print_yellow 'Not support operation for setup!'
}
# update
function update() {
    print_yellow 'Not support operation for update!'
}
# log
function log() {
    print_yellow 'Not support operation for log cat!'
}
# log gz
function loggz() {
    print_yellow 'Not support operation for log backup!'
}
# script
function script() {
    print_yellow 'Not support operation for script!'
}
function reload() {
    print_yellow 'Not support operation for reload!'
}
# 根据参数选择执行方法
fun_shift() {
    if [ $# -eq 0 ]; then
        fun_print_manage_usage
        exit 1;
    fi
    opt=$1
    shift
    if [ $opt = '-i' ]; then
        setup $*
    fi
    if [ $opt = '-e' ]; then
        remove $*
    fi
    if [ $opt = '-t' ]; then
        start $*
    fi
    if [ $opt = '-p' ]; then
        stop $*
    fi
    if [ $opt = '-d' ]; then
        disable $*
    fi
    if [ $opt = '-en' ]; then
        enable $*
    fi
    if [ $opt = '-u' ]; then
        update $*
    fi
    if [ $opt = '-l' ]; then
        log $*
    fi
    if [ $opt = '-z' ]; then
        loggz $*
    fi
    if [ $opt = '-s' ]; then
        script $*
    fi
    if [ $opt = '-r' ]; then
        reload $*
    fi
}

# 运行
fun_run() {
    if [ $# -eq 0 ]; then
        printf "\033[33mUSAGE OPTION: $0 [-i install]\033[0m\n"
        exit 1;
    fi
    opt=$1
    if [ $opt = '-s' ]; then
        setup 
    elif [ $opt = '-i' ]; then
        setup 
    fi
}

# setup/remove/start/stop
function ops() {
    # 声明服务目录名称数组, 不包含版本号
    declare -a service_dir_array
    # 声明可执行的服务目录名称数组
    declare -a available_array
    # 准备服务
    c=0
    for i in `ls $BIN | grep '[0-9][0-9]'`; do
    if [[ ${i} == *.sh ]]; then
        if [ $c -gt 0 ]
        then
            sp1=`expr ${c} % 3`
            if [ $sp1 -eq 0 ]
            then
                echo
            fi
        fi
        u=$(expr $c + 1)
        printf "\033[1m%s\033[0m" "$u. "
        if [ -x "$BIN/$i" ]; then
            printf "\033[32m%-50s\033[0m" [$i]
        else 
            chmod 755 $BIN/$i
            printf "\033[0m%-50s\033[0m" [$i]
        fi
        service_dir_array[$u]=$i
        ((c++))
    fi
    done
    echo
    if [[ ${#service_dir_array[*]} == 0 ]]; then
        printf "\033[33m%s\033[\0m\n" "找不到可执行脚本!"
    exit  1
    fi
    print_default_minus
    printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
    read script_id
    printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$script_id]"
    for i in $script_id;do
    if [ $i -eq 0 ]; then
        for a in ${!service_dir_array[@]}; do
        available_array[$a]=${service_dir_array[$a]}
        done
        break;
    elif [[ ${service_dir_array[$i]} != "" ]];then
        ((cc++))
        available_array[$cc]=${service_dir_array[$i]}
    fi
    done

    total_count=${#available_array[@]}
    succ_count=0
    for i in ${available_array[@]};do
        if [ ! -f "$BIN/$i" ]; then
            print_red "$BIN/$i: No such file or directory"
            exit 1
        fi
        if [ ! -x "$BIN/$i" ]; then
            print_yellow "$BIN/$i: Permission denied"
            exit 1
        fi
        $BIN/$i $*
    done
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