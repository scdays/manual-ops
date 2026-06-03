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
# component变量文件
COMPONENT_CONF=$BIN/../variables/component.conf
# 加载公共方法、配置替换脚本、组件配置
. $BIN/../public.sh 
. $FRONTEND_CONF
. $PUBLIC_CONF
. $COMPONENT_CONF
# 软件二进制文件目录
LIB_DIR_MAIN=${LIB_DIR}/${SERVICE_NAME}
# nginx include files
NGINX_MINIO_CONF=${LIB_DIR_MAIN}/conf/http-conf-nginx/nginx-minio.conf

function cluster_server () {
  if [ -z ${TMP_CONF} ]; then
    touch $TMP_CONF
  fi
  for i in ${!CLUSTER_ARRAY[@]};do
    weight=`expr ${i} + 1`
    if [ -z "${MINIO_CLUSTER_SERVER}" ]; then
      MINIO_CLUSTER_SERVER="server ${CLUSTER_ARRAY[i]} ${MINIO_PORT} fail_timeout=10s max_fails=2 weight=${weight};"
    else
      MINIO_CLUSTER_SERVER="${MINIO_CLUSTER_SERVER} server ${CLUSTER_ARRAY[i]} ${MINIO_PORT} fail_timeout=10s max_fails=2 weight=${weight};"
    fi
  done
}
# server配置
function server_conf() {
    if [ ! -e "$NGINX_MINIO_CONF" ]; then
      touch $NGINX_MINIO_CONF
    fi
    tmp_content=`cat ${CONTROL_TEMPLATES_DIR}/frontend_local/nginx-ext/nginx-minio.conf`
eval "cat <<EOF
$tmp_content
EOF
"  > ${NGINX_MINIO_CONF}
}

function setup() {
    # minio集群配置
    cluster_server
    # minio配置文件
    server_conf
}

fun_shift $*