#!/bin/bash
# author: yc
# reference 
# Installing MySQL on Unix/Linux Using Generic Binaries
# https://dev.mysql.com/doc/refman/8.0/en/binary-installation.html

# Server and Status Variables and Options Added, Deprecated, or Removed in MySQL 8.0
# https://dev.mysql.com/doc/refman/8.0/en/added-deprecated-removed.html

# Configuring the Server
# https://dev.mysql.com/doc/refman/8.0/en/mysqld-server.html
# https://dev.mysql.com/doc/refman/8.0/en/server-configuration.html

# mysqld --verbose --help
# Server Configuration Validation
# https://dev.mysql.com/doc/refman/8.0/en/server-configuration-validation.html

# mysqld --validate-config
# Server Option, System Variable, and Status Variable Reference
# https://dev.mysql.com/doc/refman/8.0/en/server-option-variable-reference.html

# Server SQL Modes
# https://dev.mysql.com/doc/refman/8.0/en/sql-mode.html

# Data Types
# https://dev.mysql.com/doc/refman/8.0/en/data-types.html

# mysqld_safe — MySQL Server Startup Script
# https://dev.mysql.com/doc/refman/8.0/en/mysqld-safe.html

# mysql --print_defaults
# ${LIB_DIR_MAIN}/mysql/bin/mysql --print-defaults

# 根据binlog恢复数据
# mysql> show master logs;
# +-----------------------+------------+-----------+
# | Log_name              | File_size  | Encrypted |
# +-----------------------+------------+-----------+
# | mysql-bin-vsmp.000008 |        180 | No        |
# | mysql-bin-vsmp.000009 | 1073833465 | No        |
# | mysql-bin-vsmp.000010 | 1074425083 | No        |
# | mysql-bin-vsmp.000011 | 1074287170 | No        |
# | mysql-bin-vsmp.000012 | 1074030596 | No        |
# | mysql-bin-vsmp.000013 |  173242513 | No        |
# | mysql-bin-vsmp.000014 |        180 | No        |
# | mysql-bin-vsmp.000015 |        180 | No        |
# | mysql-bin-vsmp.000016 |     443607 | No        |
# | mysql-bin-vsmp.000017 |      16879 | No        |
# +-----------------------+------------+-----------+
# 10 rows in set (0.32 sec)
# 
# mysql> show binlog events;
# +-----------------------+-----+----------------+-----------+-------------+-----------------------------------+
# | Log_name              | Pos | Event_type     | Server_id | End_log_pos | Info                              |
# +-----------------------+-----+----------------+-----------+-------------+-----------------------------------+
# | mysql-bin-vsmp.000008 |   4 | Format_desc    |         1 |         126 | Server ver: 8.0.33, Binlog ver: 4 |
# | mysql-bin-vsmp.000008 | 126 | Previous_gtids |         1 |         157 |                                   |
# | mysql-bin-vsmp.000008 | 157 | Stop           |         1 |         180 |                                   |
# +-----------------------+-----+----------------+-----------+-------------+-----------------------------------+
# 3 rows in set (0.34 sec)
#  mysql> ctrl + D
# root~# mysqlbinlog --no-defaults --start-position=157 --stop-position=180 mysql-bin-vsmp.000008 > /tmp/000008.sql
# root~# mysqlbinlog --no-defaults mysql-bin-vsmp.000008 > /tmp/000008.sql

# 服务名
SERVICE_NAME=mysql
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. $BIN/../public.sh
# 加载组件配置
. ${BIN}/../variables/component.conf
# 软件二进制文件目录
# LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}
# 缓存目录
# VAR_DIR_MAIN=${VAR_DIR}/${SERVICE_NAME}
# 日志目录
# LOG_DIR_MAIN=${LOG_DIR}/${SERVICE_NAME}
# -defaults-file
# CFG_DIR_MAIN=${CFG_DIR}/${SERVICE_NAME}
# 数据目录
VAR_DIR_DATA=${VAR_DIR_MAIN}/data
# MySQL binlogs dir
VAR_DIR_BINLOG=${VAR_DIR_MAIN}/binary

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_MYSQL[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_MYSQL[@]};do
        if [ "${CLUSTER_ARRAY_MYSQL[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function init() {
    # 初始化目录
    init_lib_dir $SERVICE_NAME
    init_log_dir $SERVICE_NAME
    init_cfg_dir $SERVICE_NAME
    init_var_dir $SERVICE_NAME 'data'
    init_var_dir $SERVICE_NAME 'binary'
    # 配置文件
    MYSQL_CONF=/etc/my.cnf
    # 检查是否已安装
    inspect ${LIB_DIR_MAIN}
    # intercept process
    intercept mysqld mysql.sock
    # 检查端口占用
    employ $MYSQL_PORT
    # 解压到软件目录
    uncompress $PACKAGE_NAME_MYSQL
    match_cluster_id
}

function binary_symbolc_link() {
    ln -svf ${LIB_DIR_MAIN}/bin/mysql /usr/local/bin/mysql
    ln -svf ${LIB_DIR_MAIN}/bin/mysqld /usr/local/bin/mysqld
    ln -svf ${LIB_DIR_MAIN}/bin/mysqld_safe /usr/local/bin/mysqld_safe
    ln -svf ${LIB_DIR_MAIN}/bin/mysqldump /usr/local/bin/mysqldump
    ln -svf ${LIB_DIR_MAIN}/bin/mysqladmin /usr/local/bin/mysqladmin
    ln -svf ${LIB_DIR_MAIN}/bin/mysqlimport /usr/local/bin/mysqlimport
    ln -svf ${LIB_DIR_MAIN}/bin/mysqlshow /usr/local/bin/mysqlshow
}
# 集群配置
function cluster_conf() {
if [ $CLUSTER_ID -eq 1 ]; then
cat >> $MYSQL_CONF <<-EOF
log_bin=${VAR_DIR_BINLOG}/mysql-bin-$PLATFORM
binlog-format=ROW
# server-id
server-id=$CLUSTER_ID
# Disk synchronization period, 1-Once a second
sync-binlog=1
# Ignore binlog
binlog-ignore-db=performance_schema,mysql,sys,test
EOF
else
cat >> $MYSQL_CONF <<-EOF
# server-id
server-id=$CLUSTER_ID
# relay-log name
relay_log=mysql-relay-bin-$PLATFORM
# readonly
read_only=1
EOF
fi
}

# 服务配置
function server_conf() {
cat > $MYSQL_CONF <<-EOF
[mysql]
default-character-set=UTF8MB4
socket=${VAR_DIR_DATA}/mysql.sock

[client]
port=$MYSQL_PORT
default-character-set = UTF8MB4
socket=${VAR_DIR_DATA}/mysql.sock

[mysqld]
port=$MYSQL_PORT
user=$USER_NAME

log_bin_trust_function_creators=1
innodb_strict_mode=0
lower_case_table_names=1
character_set_server=UTF8MB4
init-connect='SET NAMES UTF8MB4'

basedir=${LIB_DIR_MAIN}
datadir=${VAR_DIR_DATA}
socket=${VAR_DIR_DATA}/mysql.sock
log-error=${VAR_DIR_DATA}/$MYSQL_PORT.err
pid-file=${VAR_DIR_DATA}/$MYSQL_PORT.pid

max_connections=1000
wait_timeout=36000
interactive_timeout=36000

mysqlx=0
mysqlx_interactive_timeout=36000
mysqlx_wait_timeout=36000

default-storage-engine=INNODB
sql_mode=STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION

default_authentication_plugin=mysql_native_password
EOF
vcr=`${LIB_DIR_MAIN}/bin/mysqld --validate-config`
if [ -e "$vcr" ]; then
    print_red $vcr
    exit 1
fi
}

### 数据库初始化, 自动新建data文件夹

## 自动生成无密码的root用户
# mysqld --initialize-insecure

## 使用mysql用户初始化, 无密码
# mysqld --initialize-insecure --user=mysql

## 自动生成带随机密码的root用户
# mysqld --initialize

## 生成随机密码并显示在控制台窗口
# mysqld --initialize --user=mysql --console
function initialize() {
    init_cmd="${LIB_DIR_MAIN}/bin/mysqld --initialize-insecure --user=$USER_NAME  --lower-case-table-names=1 --basedir=${LIB_DIR_MAIN} --datadir=${VAR_DIR_DATA}"
    print_green "Initializing database with $init_cmd" 
    eval $init_cmd
    if [ $? -eq 0 ]; then
        print_green "Database initialized successfully"
        if [ -x "${LIB_DIR_MAIN}/bin/mysql_ssl_rsa_setup" ]; then
            ${LIB_DIR_MAIN}/bin/mysql_ssl_rsa_setup 2>/dev/null || true
        fi
    else
        return 1
    fi
}

mysql_install_init_script() {
    local init_script="/etc/init.d/${SERVICE_NAME}"
    if [ -x "${init_script}" ]; then
        return 0
    fi
    if [ ! -f "${LIB_DIR_MAIN}/support-files/mysql.server" ]; then
        print_red "缺少 ${LIB_DIR_MAIN}/support-files/mysql.server"
        return 1
    fi
    cp -pf "${LIB_DIR_MAIN}/support-files/mysql.server" "${init_script}"
    chmod 755 "${init_script}"
    chkconfig --add "${SERVICE_NAME}" >/dev/null 2>&1 || true
    print_green "已安装 init.d 脚本: ${init_script}"
    return 0
}

mysql_wait_ready() {
    local sock="${VAR_DIR_DATA}/mysql.sock"
    local i=0
    local max_wait=120
    print_yellow "等待 MySQL 就绪: ${sock}"
    while [ "${i}" -lt "${max_wait}" ]; do
        if [ -S "${sock}" ]; then
            if ${LIB_DIR_MAIN}/bin/mysqladmin --defaults-file="${MYSQL_CONF}" ping >/dev/null 2>&1; then
                print_green "MySQL 已就绪"
                return 0
            fi
        fi
        sleep 2
        i=$((i + 2))
    done
    print_red "MySQL 在 ${max_wait}s 内未就绪（无 socket 或 ping 失败）"
    print_yellow "可检查: journalctl -u mysql.service -n 50 --no-pager ; tail ${VAR_DIR_DATA}/${MYSQL_PORT}.err"
    return 1
}

# 安装路径专用：init.d + regen unit + reload 后再 start，避免 unit changed on disk
mysql_bootstrap_and_start() {
    mysql_install_init_script || return 1
    regen_systemd_unit_file || return 1
    systemctl daemon-reload >/dev/null 2>&1 || true
    print_green "设置随机启动: systemctl enable ${SERVICE_NAME}.service"
    systemctl enable "${SERVICE_NAME}.service" || return 1
    print_green "启动服务: systemctl start ${SERVICE_NAME}.service"
    if ! systemctl start "${SERVICE_NAME}.service"; then
        print_yellow "systemctl start 失败，尝试 /etc/init.d/mysql start"
        /etc/init.d/mysql start || return 1
        systemctl daemon-reload >/dev/null 2>&1 || true
    fi
    mysql_wait_ready || return 1
    print_yellow "运维指令: systemctl start|stop|restart ${SERVICE_NAME}"
    return 0
}

# 修改MySQL用户密码
function modify_password() {
    # libtinfo=$(ls /usr/lib64/libtinfo.so.5)
    lib5=/usr/lib64/libtinfo.so.5
    [ -e "$lib5" ] && libtinfo=$lib5
    [ ! -e "$libtinfo" ] && libtinfo=/usr/lib64/libtinfo.so.6
    [ ! -e "$libtinfo" ] && unset libtinfo
    if [ -z "$libtinfo" ]
    then
        print_red "找不到/usr/lib64/libtinfo.so.5, mysql用户初始化失败, 请手动设置"
        exit 1
    elif [ ! "$lib5" = "$libtinfo" ]
    then
         ln -s $libtinfo $lib5
    fi
    # 修改初始密码
    # mysql version < 8
    # ALTER USER '$MYSQL_USER_NAME'@'localhost' IDENTIFIED BY '${MYSQL_PASSWORD}'; 
    # GRANT ALL PRIVILEGES ON *.* TO '${MYSQL_USER_NAME}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}' WITH GRANT OPTION;
    # FLUSH PRIVILEGES;
    # mysql version >= 8

    ### ALTER USER 'root'@'localhost' IDENTIFIED BY 'gqjgVjZgZa1SyDbC'
    ### ALTER USER 'secure'@'localhost' IDENTIFIED BY 'gqjgVjZgZa1SyDbC'
    ### GRANT ALL PRIVILEGES ON *.* TO secure@'%' WITH GRANT OPTION;
    ### 
    ### CREATE USER local@'%' IDENTIFIED BY '123456';
    ### 
    ### https://dev.mysql.com/doc/refman/8.0/en/privileges-provided.html
    ### GRANT PROCESS,CREATE,DROP,REFERENCES,SELECT,INSERT,DELETE,UPDATE ON *.* TO secure@'%';
    ### REVOKE ALL PRIVILEGES ON *.* FROM secure@'%';
    ### DROP USER 'secure'@'%';

    ### MySQL中的普通用户权限可以根据具体需求和安全性考虑进行配置。一般情况下，普通用户的权限可以限制在以下范围内: 
    ### SELECT: 允许用户查询（读取）数据库中的数据。
    ### INSERT: 允许用户向数据库中插入新的数据。
    ### UPDATE: 允许用户修改数据库中的数据。
    ### DELETE: 允许用户删除数据库中的数据。
    ### 这些权限可以针对具体的数据库或表进行授予，也可以使用通配符 * 授予在所有数据库或特定数据库的所有表上具有该权限。
    ### 除了上述常见的基本权限外，还有一些其他的权限和功能，可以根据需要进行适当的配置，例如: 
    ### CREATE: 允许用户创建新的数据库、表、视图等对象。
    ### DROP: 允许用户删除数据库、表、视图等对象。
    ### ALTER: 允许用户修改表结构。
    ### GRANT: 允许用户授予或撤销其他用户的权限。
    ### REFERENCES: 允许用户创建外键约束。
    ### 这些权限根据实际情况和安全需求进行灵活配置，以确保普通用户具有所需的最低权限，并防止滥用和未授权的操作。同时，管理员用户应该保留更高级的权限，用于管理和维护数据库。
    ### RENAME USER root@'%' TO root@'localhost';
    ### 修改user表中的host字段，需要使用UPDATE或RENAME USER语句
    if ! ${LIB_DIR_MAIN}/bin/mysql --defaults-file="${MYSQL_CONF}" -uroot --socket="${VAR_DIR_DATA}/mysql.sock" << EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
CREATE USER ${MYSQL_MASTER_USERNAME}@'%' IDENTIFIED BY '${MYSQL_MASTER_PASSWORD}';
GRANT ALTER,CREATE ROUTINE,ALTER ROUTINE,PROCESS,CREATE,DROP,REFERENCES,SELECT,INSERT,DELETE,UPDATE,LOCK TABLES,INDEX,SHOW DATABASES,SHOW VIEW,SHOW_ROUTINE ON *.* TO ${MYSQL_MASTER_USERNAME}@'%' WITH GRANT OPTION;
CREATE USER ${MYSQL_SLAVE_USERNAME}@'%' IDENTIFIED WITH MYSQL_NATIVE_PASSWORD BY '${MYSQL_SLAVE_PASSWORD}';
GRANT REPLICATION SLAVE ON *.* TO ${MYSQL_SLAVE_USERNAME};
FLUSH PRIVILEGES;
SHOW MASTER STATUS;
EOF
    then
        print_red "MySQL 密码/账号初始化失败"
        return 1
    fi
    return 0
    # https://dev.mysql.com/doc/refman/8.0/en/replication-options-reference.html
    # 增加从库复制账号并授权
    # 如果主库已在使用, 避免数据写操作, 增加锁表操作, 如是初次部署, 可忽略
    # 主: FLUSH TABLES WITH READ LOCK;
    # 主: RESET MASTER;
    # 主: SHOW MASTER STATUS;
    # # 切换到从库执行
    # 从: SHOW SLAVE STATUS;
    # 从: RESET SLAVE;
    # 从: STOP SLAVE;
    # 从: CHANGE MASTER TO MASTER_HOST='10.231.92.15', MASTER_PORT=3306, MASTER_USER='${MYSQL_SLAVE_USERNAME}', MASTER_PASSWORD='${MYSQL_SLAVE_PASSWORD}', MASTER_LOG_FILE='mysql-bin-${PLATFORM}.000001',MASTER_LOG_POS=157;
    # 从: show slave status \G;
    # 从: start slave;
    # 从: show slave status \G;
    # # 切换到主库执行
    # 主: UNLOCK TABLES;
    # 主: SHOW MASTER STATUS;
    # 主: FLUSH PRIVILEGES;
}

# 卸载MySQL
function uninstall() {
    # 尝试停止服务
    systemctl stop ${SERVICE_NAME}.service > /dev/null 2>&1
    # 检查服务
    pid=`ps -ef | grep " mysql.sock" | grep "mysqld" | awk '{print $2}'`
    if [ -n "$pid" ];then
        # 客户端发送关闭服务指令
        ${LIB_DIR_MAIN}/bin/mysqladmin shutdown > /dev/null 2>&1
    fi
    # 检查服务
    pid=`netstat -nltp| grep $MYSQL_PORT | awk '{print $7}'`
    if [ -n "$pid" ];then
        for i in "$pid";do
            spid=${pid%%/*}
            if [ -n $spid ];then
                # 强制杀掉mysqld_safe和mysqld进程
                print_yellow "存活进程: $spid"
                kill -9 $pid > /dev/null 2>&1
            fi
        done
    fi
        
    # 删除创建的文件
    chkconfig --del mysql
    rm -rf /etc/my.cnf
    rm -rf /tmp/mysql.sock*
    print_green "Finished uninstalled"
}

function setup() {
    init
    print_green "写入配置文件: $MYSQL_CONF"
    # server configuration
    server_conf
    # copy config fron /etc/my.cof
    cp $MYSQL_CONF $CFG_DIR_MAIN
    # cluster configuration
    cluster_conf
    # chwon
    change_own $LIB_DIR_MAIN $VAR_DIR_MAIN $LOG_DIR_MAIN $CFG_DIR_MAIN

    print_green "初始化MySQL服务"
    initialize
    if [ $? -ne 0 ]; then
        print_red "install mysql failure!"
        return 1
    fi
    if ! mysql_bootstrap_and_start; then
        print_red "install mysql failure!"
        return 1
    fi
    print_green "修改MySQL服务${MYSQL_USER_NAME}密码"
    if ! modify_password; then
        print_red "install mysql failure!"
        return 1
    fi
    binary_symbolc_link
    print_green "install mysql ok!"
}
# remove
function remove() {
    print_yellow 'Not support operation!'
}
# start
function start() {
    systemctl start ${SERVICE_NAME}.service > /dev/null 2>&1 || service $SERVICE_NAME start
}

# MySQL 是否已在运行（用于 reload/enable 友好提示）
function mysql_running_hint() {
    if [ -x /etc/init.d/mysql ] && /etc/init.d/mysql status >/dev/null 2>&1; then
        print_green "MySQL 已在运行：本次仅更新 systemd unit / 随机启动，不会重启数据库"
        return 0
    fi
    if pgrep -x mysqld >/dev/null 2>&1 || pgrep -x mysqld_safe >/dev/null 2>&1; then
        print_green "MySQL 进程已存在：本次仅更新 systemd unit / 随机启动，不会重启数据库"
        return 0
    fi
    return 1
}

# stop
function stop() {
    systemctl stop ${SERVICE_NAME}.service > /dev/null 2>&1 || service $SERVICE_NAME stop
}
# enable
function enable() {
    mysql_running_hint || true
    systemctl daemon-reload >/dev/null 2>&1 || true
    if command -v timeout >/dev/null 2>&1; then
        if timeout 60 systemctl enable "${SERVICE_NAME}.service" >/dev/null 2>&1; then
            print_green "已设置 MySQL 随机启动: systemctl enable ${SERVICE_NAME}.service"
            return 0
        fi
    elif systemctl enable "${SERVICE_NAME}.service" >/dev/null 2>&1; then
        print_green "已设置 MySQL 随机启动: systemctl enable ${SERVICE_NAME}.service"
        return 0
    fi
    if chkconfig --add "${SERVICE_NAME}" >/dev/null 2>&1; then
        print_green "已设置 MySQL 随机启动: chkconfig ${SERVICE_NAME}"
        return 0
    fi
    print_red "设置 MySQL 随机启动失败"
    return 1
}
# disable
function disable() {
    systemctl disable ${SERVICE_NAME}.service > /dev/null 2>&1 || chkconfig --del $SERVICE_NAME
}

function reload() {
    mysql_running_hint || true
    regen_systemd_unit_file
}
fun_shift $*

