#!/bin/bash
# author: yc
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
# 变量文件
FRONTEND_CONF=$BIN/../variables/frontend.conf
# public变量文件
PUBLIC_CONF=$BIN/../variables/public.conf
# 加载公共方法
. $BIN/../public.sh
# 加载配置替换脚本
. $BIN/../replace.sh
# 加载配置
. $PUBLIC_CONF
. $FRONTEND_CONF
# default dir
DIR=$FRONTEND_DIR
# default dir
SRC_DIR=$TEMPLATE_FRONTEND_FILES_DIR
# Usage
fun_print_usage() {
	printf "\033[33mUSAGE OPTION: $0 [-d install directory] [-s source directory]\033[0m\n"
}

# 截取参数
arg_shift() {
  while getopts ":d:s:" opt; do
    case $opt in
    d)
        if [ -n $OPTARG ]; then
          DIR=$OPTARG
        fi
        ;;
    s)
        if [ -n $OPTARG ]; then
          SRC_DIR=$OPTARG
        fi
        ;;
    ?)
        if [ ! $OPTARG = 'i' ]; then
          printf "\033[31m%-16s%s\033[0m\n" "无效的选项" "-$OPTARG" 
          exit 2
        fi
        ;;
    esac
  done
}

# 输出变量
fun_print_var() {
  print_default_minus
  printf "\033[33m%-20s%s\033[0m\n" VERSION $VERSION
  printf "\033[33m%-20s%s\033[0m\n" SRC_DIR $SRC_DIR
  printf "\033[33m%-20s%s\033[0m\n" DEST_DIR $DIR
}

# server配置
function server_conf() {
    if [ $# -lt 2 ]; then
      echo 'function arguments lengh must be ge 2'
      exit 1;
    fi
    real_template_dir=$1
    server_dir=$2
    if [ -d $real_template_dir ]; then
      for service in `ls $real_template_dir`; do
        if [ -n $3 ]; then
          curr_catalog_file="$server_dir/${service#*$3}"
        else
          curr_catalog_file="$server_dir/$service"
        fi
        if [ ! -e $curr_catalog_file ]; then
            touch $curr_catalog_file
        fi
        echo $curr_catalog_file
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

function init() {
    # 输出用例
    fun_print_usage
    # 截取有效参数, 忽略-i -t -p -e
    arg_shift $*
    # 输出变量
    fun_print_var
}

# nginx 固定访问 {{ FRONTEND_DIR }}/{{ FRONTEND_PACKAGE_NAME }}（默认 /opt/frontend/page_vuln）
# 解压包名可能带版本（如 page_vuln_1.2.0），需用软链 page_vuln 指向实际目录
frontend_refresh_page_vuln_link() {
    local service="$1"
    local link_name="${FRONTEND_PACKAGE_NAME:-page_vuln}"
    local link_path="${DIR}/${link_name}"
    local real_dir="${DIR}/${service}"

    if [ ! -d "${real_dir}" ]; then
        print_red "解压目录不存在: ${real_dir}"
        return 1
    fi

    if [ "${real_dir}" -ef "${link_path}" ] 2>/dev/null || [ "${real_dir}" = "${link_path}" ]; then
        print_green "静态目录已是 ${link_name}，无需更新软链"
        return 0
    fi

    if [ -L "${link_path}" ]; then
        print_yellow "删除旧软链: ${link_path} -> $(readlink "${link_path}" 2>/dev/null || true)"
        rm -f "${link_path}"
    elif [ -e "${link_path}" ]; then
        print_yellow "备份原路径（非软链）: ${link_path} -> ${link_path}_${TIME}"
        mv "${link_path}" "${link_path}_${TIME}"
    fi

    ln -sfn "${service}" "${link_path}"
    print_green "软链已更新: ${link_path} -> ${service}（nginx 仍使用 ${FRONTEND_DIR}/${link_name}）"
    return 0
}

function setup() {
    init
    total_count=$(ls $SRC_DIR | grep ".tar.gz" | wc -l)
    succ_count=0
    mkdir -vp $DIR -m 755
    chown -RL ${USER_NAME}:${GROUP_NAME} $DIR
    su - ${USER_NAME} -c "chmod +t $DIR"
    print_default_minus
    for i in `ls $SRC_DIR | grep ".tar.gz"`;do
      ((c++))
      if [ $c -eq 1 ]; then
        printf "\033[1m%-8s%-64s%-16s\\033[\0m\n" OPT SRC DST
      fi
      # 服务名称, 不包含版本号及后缀
      service=${i%.tar.gz*}
      if [ -d "$DIR/$service" ]; then
        printf "\033[33m%-8s%-64s%-16s\033[\0m\n" COPT "$DIR/$service" $DIR/${service}_${TIME}
        mv "$DIR/$service" $DIR/${service}_${TIME}
      fi
      printf "\033[33m%-8s%-64s%-16s\033[\0m\n" DP $SRC_DIR/$i "$DIR/$service"
      tar -zxf $SRC_DIR/$i -C $DIR
      frontend_refresh_page_vuln_link "${service}" || exit 1
      # nginx templates directory
      templates_dir="$BIN/conf/conf"
      # config master
      server_conf $templates_dir $DIR/$service/master/conf ${service}_
      ((succ_count++))
    done
    chown -RL ${USER_NAME}:${GROUP_NAME} $DIR
    print_default_minus
    printf "\033[33m%-8s%-16s%-16s%-16s\033[\0m\n" RESULT TOTAL:$total_count SUCCESS:$succ_count FAILURE:$[total_count-succ_count]
}
# 开始运行
fun_shift $*
