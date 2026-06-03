#!/bin/bash
# author: yc
# nginx服务名
SERVICE_NAME=nginx
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 变量文件
FRONTEND_CONF=$BIN/../variables/frontend.conf
# public变量文件
PUBLIC_CONF=$BIN/../variables/public.conf
# 加载公共方法、配置替换脚本、组件配置
. $BIN/../public.sh 
. $BIN/../replace.sh 
. ${BIN}/../variables/component.conf
. $FRONTEND_CONF
. $PUBLIC_CONF
# 软件二进制文件目录
LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}
# nginx include files
NGINX_CONF_HTTP_DIR=${LIB_DIR_MAIN}/conf/http-conf-nginx
NGINX_CONF_HTTPS_DIR=${LIB_DIR_MAIN}/conf/https-conf-nginx

function init() {
    init_lib_dir $SERVICE_NAME
    # 检查是否已安装
    inspect $LIB_DIR_MAIN
    if [ ! -f ${CONTROL_PACKAGE_DIR}/${PACKAGE_NAME_NGINX} ]; then
      printf "\033[31m%-16s%-16s\033[\0m\n" ${CONTROL_PACKAGE_DIR}/${PACKAGE_NAME_NGINX} not_found
      exit 1
    fi
     # 解压到软件目录
    uncompress $PACKAGE_NAME_NGINX 
    # 解压到软件目录
    # tar -zxf ${CONTROL_PACKAGE_DIR}/${PACKAGE_NAME_NGINX} -C $LIB_DIR
    # if [ ! -f "${LIB_DIR_MAIN}/sbin/nginx" ]; then
    #   printf "\033[31m%-16s%-16s\033[\0m\n" ${LIB_DIR_MAIN}/sbin/nginx not_found
    #   exit 1
    # fi
    # 删除nginx软连接
    rm -rf /usr/local/bin/nginx > /dev/null 2>&1
    # 创建nginx软链接
    ln -s ${LIB_DIR_MAIN}/sbin/nginx /usr/local/bin/nginx
    # 尝试停止服务
    systemctl stop nginx.servvice > /dev/null 2>&1 
    nginx -s stop > /dev/null 2>&1 
}

# 拷贝nginx.conf配置文件、初始化目录
function copy_nginx_conf() {
    cp -rf $BIN/conf/nginx/nginx.conf ${LIB_DIR_MAIN}/conf
    mkdir -vp $NGINX_CONF_HTTP_DIR
    mkdir -vp $NGINX_CONF_HTTPS_DIR
}

# server配置
function server_conf() {
    if [ ! $# = 2 ]; then
      echo 'function arguments lengh must be 2'
      exit 1;
    fi
    real_template_dir=$1
    server_dir=$2
    if [ -d $real_template_dir ]; then
      for service in `ls $real_template_dir`; do
        curr_catalog_file="$server_dir/$service"
        if [ ! -e $curr_catalog_file ]; then
            touch $curr_catalog_file
        fi
        echo "`config_print $real_template_dir/$service $FRONTEND_CONF $PUBLIC_CONF`" > $curr_catalog_file
        content=$(cat $curr_catalog_file | grep {{)
        if [[ $content == "" ]];then
            printf "\033[32m%-8s%s\033[\0m\n" OUTPUT $curr_catalog_file
        else
            printf "\033[31m%-8s%s\033[\0m\n" OUTPUT $curr_catalog_file
            echo $content
        fi
      done
    fi
}

function setup() {
    init
    # copy nginx config file
    copy_nginx_conf
    # nginx templates directory
    templates_dir="$BIN/conf/nginx"
    # http server
    server_conf $templates_dir/http-conf-nginx $NGINX_CONF_HTTP_DIR
    # https server
    server_conf $templates_dir/https-conf-nginx $NGINX_CONF_HTTPS_DIR
    # change own
    chown -RL ${USER_NAME}:${GROUP_NAME} ${LIB_DIR_MAIN}
    # add service, on system start
    system_ctl
}

fun_shift $*
