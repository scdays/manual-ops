#!/bin/bash

# Reference: https://www.cnblogs.com/ywjhh/p/16457000.html
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 加载公共方法
. ${BIN}/../public.sh
. ${BIN}/../variables/component.conf
# 启动脚本时间
TIME=$(date "+%Y%m%d%H%M%S")
# sftp用户家目录
SFTP_HOME_DIR=${SFTP_ROOT_DIR}/${SFTP_USERNAME}
# 应用目录
SFTP_UPLOAD_DIR=${SFTP_HOME_DIR}/${UPLOAD_DIRS}

# 自动计算集群序号
function match_cluster_id() {
	curr_cluster_id=${#CLUSTER_ARRAY_SFTP[@]}
    if [ ${curr_cluster_id} -le 1 ]; then
        CLUSTER_ID=1
        return 0
    fi
    for i in ${!CLUSTER_ARRAY_SFTP[@]};do
        if [ "${CLUSTER_ARRAY_SFTP[i]}" = "${LOCAL_SERVER_ADDRESS}" ]; then
            CLUSTER_ID=$[i+1]
        fi
    done
}

function setup() {
    if [ -z "${SFTP_ROOT_DIR}" ]; then
        print_red "${SFTP_ROOT_DIR} not set"
        exit 1
    fi
    if [ -z "${SFTP_USERNAME}" ]; then
        print_red "${SFTP_USERNAME} not set"
        exit 1
    fi
    # 创建sftp用户组
    groupadd ${SFTP_GROUP}
    if [ ! -d "${SFTP_ROOT_DIR}" ]; then
        mkdir -pv ${SFTP_ROOT_DIR} -m 755
        # 设置sftp根目录属主
        chown root:${SFTP_GROUP} ${SFTP_ROOT_DIR}
        # 设置sftp根目录权限
        chmod 1755 ${SFTP_ROOT_DIR}
    fi
    # sftp用户家目录已存在
    if [ -d "${SFTP_HOME_DIR}" ]; then
        # 创建sftp用户, 不创建主目录
        useradd -g ${SFTP_GROUP} -s /sbin/false ${SFTP_USERNAME} 
        # 设置主目录
        usermod -d ${SFTP_HOME_DIR} ${SFTP_USERNAME} 
    else
        # sftp用户家目录不存在
        # 创建sftp用户并创建主目录
        useradd -d ${SFTP_HOME_DIR} -m -g ${SFTP_GROUP} -s /sbin/false ${SFTP_USERNAME}
    fi
    # 主目录开始一直往上到系统根目录为止的目录拥有者都只能是root
    chown -RL root:${SFTP_GROUP} ${SFTP_HOME_DIR}
    # 主目录开始一直往上到系统根目录为止都不可以具有群组写入权限
    chmod 1755 ${SFTP_HOME_DIR}
    # 创建应用目录
    eval mkdir -pv ${SFTP_UPLOAD_DIR} -m 1755
    # 应用目录设置所属主
    chown ${SFTP_USERNAME}:${SFTP_GROUP} ${SFTP_HOME_DIR}/*
    # 设置密码
    echo ${SFTP_PASSWORD} | passwd --stdin ${SFTP_USERNAME} 
    # 备份sshd_config文件
    SSHD_CONFIG_BAK=/etc/ssh/sshd_config_${TIME}
    cp -f /etc/ssh/sshd_config ${SSHD_CONFIG_BAK}

    ### Subsystem sftp internal-sftp
    ### Match Group sftp
    ### ChrootDirectory /opt/storage/sftp/%u
    ### ForceCommand internal-sftp
    ### AllowTcpForwarding no
    ### X11Forwarding no
    ### systemctl restart sshd
    ## 添加/修改内容:
    # 设置sftp服务使用系统自带的internal-sftp
    hit=`cat /etc/ssh/sshd_config | grep -E "^Subsystem\s*sftp.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^Subsystem\s*sftp\s*.*@Subsystem sftp internal-sftp@g" /etc/ssh/sshd_config
    else
        echo "Subsystem sftp internal-sftp" >> /etc/ssh/sshd_config
    fi
    # 匹配用户组
    hit=`cat /etc/ssh/sshd_config | grep -E "^Match Group\s*.*"`
    if [ -n "$hit" ]; then
        sed -i "s@^Match Group\s*.*@Match Group ${SFTP_GROUP}@g" /etc/ssh/sshd_config
    else
        echo "Match Group ${SFTP_GROUP}" >> /etc/ssh/sshd_config
    fi
    # 项目地址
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
        sed -i "s@^AllowTcpForwarding\s*.*@AllowTcpForwarding no@g" /etc/ssh/sshd_config
    else
        echo "AllowTcpForwarding no" >> /etc/ssh/sshd_config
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
        print_green "restart sshd.serice..."
        systemctl restart sshd
    else
        print_yellow $sshd_test_echo
        # TODO Restore /etc/ssh/sshd_config
        cp -f ${SSHD_CONFIG_BAK} /etc/ssh/sshd_config
        exit 1
    fi
}

# 重新生成随机启动相关文件（备份旧文件）
# SFTP 依赖系统 sshd 服务，本脚本主要修改 sshd_config；这里提供备份 + 触发 daemon-reload。
function reload() {
    backup_root="/opt/backend_backend/daemon-service/sftp"
    ts=$(date "+%Y%m%d%H%M%S")
    backup_dir="${backup_root}/${ts}"
    mkdir -p "${backup_dir}"

    if [ -f "/etc/ssh/sshd_config" ]; then
        cp -pf "/etc/ssh/sshd_config" "${backup_dir}/sshd_config"
    fi

    systemctl daemon-reload >/dev/null 2>&1 || true
    print_green "已备份 sshd_config（备份: ${backup_dir}）。如需重写规则请执行 setup 或手工重启 sshd。"
}
fun_shift $*
