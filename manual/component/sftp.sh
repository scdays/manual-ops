#!/bin/bash

# Reference: https://www.cnblogs.com/ywjhh/p/16457000.html
# 当前脚本单次执行只能安装一个用户的SFTP, 如果希望多用户使用, 当前脚本执行成功后, 请自行创建新用户并加入sftp组中
# 命令参考: 
# useradd -d ${SFTP_HOME_DIR} -g ${SFTP_GROUP} -s /sbin/nologin ${SFTP_USERNAME} 
# chown -R root:${SFTP_GROUP} ${SFTP_HOME_DIR}
# passwd ${SFTP_USERNAME} 
SERVICE_NAME=sftp
# 当前目录
BIN=$(cd `dirname $0` ; pwd)
# 加载公共方法
. $BIN/../public.sh
# 加载组件配置
. ${BIN}/../variables/component.conf
# 启动脚本时间
TIME=$(date "+%Y%m%d%H%M%S")
# SFTP用户的目录
SFTP_ROOT_DIR=$VAR_DIR_MAIN
# 当前SFTP用户的家目录
SFTP_HOME_DIR=${SFTP_ROOT_DIR}/${SFTP_USERNAME}
if [ ! $? -eq 0 ]; then
    print_yellow "sftp安装中断, 发生未知错误, 请检查!"
    exit 1
fi
# SFTP公共目录
SFTP_PUBLIC_DIR=${SFTP_HOME_DIR}/${UPLOAD_DIRS}
# #
SFTP_PUBLIC_DIR=$(eval echo "$SFTP_PUBLIC_DIR")

function init() {
    init_var_dir $SERVICE_NAME >/dev/null 2>&1
    chmod 755 -R $SFTP_ROOT_DIR
}

function setup() {
    init
    if ! id -g "${SFTP_GROUP}" >/dev/null 2>&1; then
        # 创建sftp用户组
        groupadd ${SFTP_GROUP} >/dev/null 2>&1
        if [ $? -eq 0 ]; then
            print_green "创建用户组: ${SFTP_GROUP}"
        fi
    fi
    if ! id -u "${SFTP_USERNAME}" >/dev/null 2>&1; then
        # 创建sftp用户, 不创建主目录
        useradd -d ${SFTP_HOME_DIR} -g ${SFTP_GROUP} -s /sbin/nologin ${SFTP_USERNAME} >/dev/null 2>&1
        if [ $? -eq 0 ]; then
            print_green "创建用户: `getent passwd ${SFTP_USERNAME}`"
        fi
        # 设置密码
        echo ${SFTP_PASSWORD} | passwd --stdin ${SFTP_USERNAME}  >/dev/null 2>&1
    fi
    if [ ! $? -eq 0 ]; then
        print_yellow "sftp安装中断, 创建用户/用户组, 或者相关目录时发生错误"
        exit 1
    fi
    # 设置主目录, 可能尚未创建主目录
    usermod -d ${SFTP_HOME_DIR} ${SFTP_USERNAME} >/dev/null 2>&1
    if [ $? -eq 0 ]; then
        print_green "设置用户家目录: ${SFTP_HOME_DIR}"
    fi
    if [ ! -d "${SFTP_PUBLIC_DIR}" ]; then
        # 创建公共目录
        print_green "创建SFTP目录: ${SFTP_PUBLIC_DIR}"
        mkdir -p ${SFTP_PUBLIC_DIR} -m 755
    fi
    if [ ! $? -eq 0 ]; then
        print_yellow "sftp安装中断, 创建用户/用户组, 或者相关目录时发生错误"
        exit 1
    fi
    # 主目录开始一直往上到系统根目录为止的目录拥有者都只能是root
    # 主目录开始一直往上到系统根目录为止都不可以具有群组写入权限
    chown -RL root:${SFTP_GROUP} ${SFTP_ROOT_DIR}
    # 设置主目录权限其他用户不可操作
    chmod 750 ${SFTP_ROOT_DIR}
    chmod +t  ${SFTP_ROOT_DIR}
    chmod 755 ${SFTP_HOME_DIR}
    # 备份文件
    printf "\033[32m备份sshd配置文件: \033[\0m"
    cp -fv /etc/ssh/sshd_config /etc/ssh/sshd_config_${TIME}

    
    echo "## ## " >> /etc/ssh/sshd_config
    ## 添加/修改内容:
    # 匹配用户组(需要先匹配用户组)
    hit=`cat /etc/ssh/sshd_config | grep -E "^Match Group\s*.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^Match Group\s*.*@Match Group ${SFTP_GROUP}@g" /etc/ssh/sshd_config
    else
        echo "Match Group ${SFTP_GROUP}" >> /etc/ssh/sshd_config
    fi
    # 匹配用户
    hit=`cat /etc/ssh/sshd_config | grep -E "^Match User\s*.*"`
    if [ -n "$hit" ]; then
        # 默认不匹配用户, 只匹配用户组
        # sed -i "s@^Match User\s*.*@Match User ${SFTP_USERNAME}@g" /etc/ssh/sshd_config
        sed -i "s@^Match User\s*.*@#Match User ${SFTP_USERNAME}@g" /etc/ssh/sshd_config
    #else
        #echo "Match User ${SFTP_USERNAME}" >> /etc/ssh/sshd_config
    fi
    # 设置sftp服务使用系统自带的internal-sftp
    hit=`cat /etc/ssh/sshd_config | grep -E "^Subsystem\s*sftp.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^Subsystem\s*sftp\s*.*@Subsystem sftp internal-sftp@g" /etc/ssh/sshd_config
    else
        echo "Subsystem sftp internal-sftp" >> /etc/ssh/sshd_config
    fi
    # sftp目录设置
    hit=`cat /etc/ssh/sshd_config | grep -E "^ChrootDirectory\s*.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^ChrootDirectory\s*.*@ChrootDirectory ${SFTP_ROOT_DIR}/%u@g" /etc/ssh/sshd_config
    else
        echo "ChrootDirectory ${SFTP_ROOT_DIR}/%u" >> /etc/ssh/sshd_config
    fi
    # 指定sftp命令
    hit=`cat /etc/ssh/sshd_config | grep -E "^ForceCommand\s*.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^ForceCommand\s*.*@ForceCommand internal-sftp@g" /etc/ssh/sshd_config
    else
        echo "ForceCommand internal-sftp" >> /etc/ssh/sshd_config
    fi
    # 用户是否使用端口转发, 非必须不要设置成no
    hit=`cat /etc/ssh/sshd_config | grep -E "^AllowTcpForwarding\s*.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^AllowTcpForwarding\s*.*@AllowTcpForwarding yes@g" /etc/ssh/sshd_config
    else
        echo "AllowTcpForwarding yes" >> /etc/ssh/sshd_config
    fi
    # 是不允许做X的ssh转发
    hit=`cat /etc/ssh/sshd_config | grep -E "^X11Forwarding\s*.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^X11Forwarding\s*.*@X11Forwarding no@g" /etc/ssh/sshd_config
    else
        echo "X11Forwarding no" >> /etc/ssh/sshd_config
    fi
    # Test mode.  Only check the validity of the configuration file and sanity of the keys.  This is useful for updating sshd reliably as configuration options may change.
    sshd_test_echo=$(/usr/sbin/sshd -t)
    if [ -z "$sshd_test_echo" ]; then
        print_green "检测配置文件正常: /etc/ssh/sshd_config"
        systemctl restart sshd
        if [ ! $? -eq 0 ]
        then
            print_red "重启sshd服务失败, 尝试还原配置文件/etc/ssh/sshd_config"
            rm -rfv /etc/ssh/sshd_config
            cp -fv /etc/ssh/sshd_config_${TIME} /etc/ssh/sshd_config
            systemctl restart sshd
            print_yellow "已还原到修改前的配置: /etc/ssh/sshd_config"
            print_yellow "注意: 请勿关闭当前会话, 并尝试重新打一个新的客户端, 确认是否可远程访问, 如遇到拒绝访问, 请及时检查并查看/etc/ssh/sshd_config"
            exit 1
        else
            systemctl status sshd.service
            print_green "重启sshd服务正常: systemctl restart sshd.service"
            print_yellow "SFTP连接方式: sftp ${SFTP_USERNAME}@${LOCAL_SERVER_ADDRESS}"
            echo "账号: ${SFTP_USERNAME} 密码: ${SFTP_PASSWORD}"
            print_yellow "注意: 请勿关闭当前会话, 并尝试重新打一个新的客户端, 确认是否可远程访问, 如遇到拒绝访问, 请及时检查并查看/etc/ssh/sshd_config"
        fi
    else
        print_yellow $sshd_test_echo
        print_red "安装sftp失败, 尝试还原配置文件/etc/ssh/sshd_config"
        rm -rfv /etc/ssh/sshd_config
        cp -fv /etc/ssh/sshd_config_${TIME} /etc/ssh/sshd_config
        systemctl restart sshd
        print_yellow "已还原到修改前的配置: /etc/ssh/sshd_config"
        print_yellow "注意: 请勿关闭当前会话, 并尝试重新打一个新的客户端, 确认是否可远程访问, 如遇到拒绝访问, 请及时检查并查看/etc/ssh/sshd_config"
        exit 1
    fi
}
fun_shift $*