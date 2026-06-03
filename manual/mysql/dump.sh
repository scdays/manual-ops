#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}  
. $BIN/../public.sh
. ${BIN}/../variables/public.conf
. ${BIN}/../variables/component.conf
. ${BIN}/../variables/mysql.conf
SIZE=0
TOTAL=0
DIR=''
# OPT: 1-导出、10-导入、11-导入文件、12-导入文件夹下所有文件
# OPT=1
# import/export
OPTION=import
## Default info
# MYSQL HOST
MYSQL_HOST=$MYSQL_MASTER_HOST
# MYSQL PORT
MYSQL_PORT=$MYSQL_MASTER_PORT
# MYSQL USERNAME
MYSQL_USERNAME=$MYSQL_MASTER_USERNAME
# MYSQL PASSWORD
MYSQL_PASSWORD=$MYSQL_MASTER_PASSWORD
# Usage
print_usage() {
  printf "\033[33mUSAGE OPTION: $0 [-e export directory] [-h mysql host] [-i import directory] [-p mysql password] [-t mysql port] [-u mysql username] \033[0m\n"
}

# 截取参数
arg_shift() {
  while getopts ":e:h:i:p:u:t:" opt; do
    case $opt in
    h)
        MYSQL_HOST=$OPTARG
        ;;
    e)
        DIR=$OPTARG/$MYSQL_HOST/${TIME}
        OPT=1
        OPTION=export
        ;;
    i)
        DIR=$OPTARG
        OPT=10
        OPTION=import
        ;;
    p)
        MYSQL_PASSWORD=$OPTARG
        ;;
    t)
        MYSQL_PORT=$OPTARG
        ;;
    u)
        MYSQL_USERNAME=$OPTARG
        ;;
    ?)
        printf "\033[31m%-16s%s\033[0m\n" "无效的选项" "-$OPTARG" 
        exit 2
        ;;
    esac
  done

  if [ -z $OPT ]; then
    print_red "缺少运行时参数"
    exit 1
  fi
  # 导入设置复核
  if [ $OPT -eq 10 ]; then
    if [ -z $DIR ]; then
        DIR=$TEMPLATE_MYSQL_FILES_DIR
        OPT=12
    elif [ -f $DIR ]; then
        OPT=11
    elif [ -d $DIR ]; then
        OPT=12
    else
        print_red "No such file or directory: $DIR"
    fi
    OPTION=import
  fi
    # 导出设置复核
  if [ $OPT -eq 1 ]; then
    if [ "$DIR" = '' ]; then
        # mysql export directory
        DIR=$VAR_DIR/mysql/dump/$MYSQL_HOST/${TIME}
    fi
    OPTION=export
  fi
}

check_params() {
  if [ $# -eq 0 ]; then
    exit 1
  fi
}

print_split() {
  print_default_minus
}

# 输出变量
print_var() {
  print_default_minus
  print_yellow "INFO: [${MYSQL_HOST}|${MYSQL_PORT}|${MYSQL_USERNAME}][${OPTION} -> ${DIR}]"
}

function action_warn() {
  read -p "警告: 导入操作将会替换现有数据库的表和数据, [继续请输入:1|y|yes|true]" input
  if [ "$input" == '1' ]; then
      return
  elif [ "$input" == 'y' ]; then
      return
  elif [ "$input" == 'yes' ]; then
      return
  elif [ "$input" == 'true' ]; then
      return
  fi
  exit 0
}

function connect() {
  VERSION=`$MYSQL_EXEC $DB_LN_ARGS_NO_PWD -e "select version();"`
  check_status "The mysql database access was not successful!"
  if [ -z "${VERSION}" ]; then
    print_red $VERSION
    exit 1
  fi
}

# 数据结构、数据导出
function export_database() {
    if [ $# = 0 ]; then
      exit 1
    fi
    sql_file=${DIR}/$1.sql
    sql_file_gz=${sql_file}.gz
    # 每一个数据库转储一份文件
    # ref: https://dev.mysql.com/doc/refman/8.0/en/mysqldump.html#mysqldump-syntax
    $MYSQLDUMP_EXEC $DB_LN_ARGS --no-create-db --skip-add-drop-table -B $1 | gzip > ${sql_file_gz}
    SIZE=`du -k ${sql_file_gz} | awk '{print $1}'`
    TOTAL=`expr ${TOTAL} + ${SIZE}`
    printf "\033[1m%-8s%-8s%-16s\033[\0m\n" $OPTION ${SIZE}KB ${sql_file_gz}
}

function do_export() {
  if [ ! -d $1 ]; then
    exit 1
  fi
  # 可操作的数据库
  databases=`$MYSQL_EXEC $DB_LN_ARGS -e "show databases"|grep -Ev "Database|information_schema|mysql|sys|performance_schema|vuln_service|ke" | xargs echo`
  # 声明服务目录名称数组, 不包含版本号
  declare -a database_name_array
  # 声明可执行的服务目录名称数组
  declare -a available_array
  # 准备服务
  print_default_minus
  c=0
  for i in ${databases}; do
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
    printf "\033[32m%-50s\033[0m" [$i]
    database_name_array[$u]=$i
    ((c++))
  done
  echo
  if [[ ${#database_name_array[*]} == 0 ]]; then
    printf "\033[33m%s\033[\0m\n" "找不到数据库!"
    exit 1
  fi
  print_default_minus
  printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
  read db_id
  printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$db_id]"
  for i in ${db_id};do
    if [ $i -eq 0 ]; then
      # 所有服务
      for a in ${!database_name_array[@]}; do
        available_array[$a]=${database_name_array[$a]}
      done
      break;
    elif [[ ${database_name_array[$i]} != "" ]];then
      ((cc++))
      available_array[$cc]=${database_name_array[$i]}
    fi
  done
  # 创建转储目录
  mkdir -p ${DIR}
  for i in ${available_array[@]};do
      export_database $i
  done
  print_split ${OPTION}
  printf "\033[33m%-8s%-8s%-16s\033[\0m\n" FINISH ${TOTAL}KB
}

function import_database() {
  ((n++))
  if [ -f "$1" ]; then
    db_name=$(basename "$1" .sql)
    sql_file=$1
    $MYSQL_EXEC $DB_LN_ARGS << EOF 
    CREATE DATABASE IF NOT EXISTS ${db_name} default charset utf8mb4 COLLATE utf8mb4_general_ci;
    set names utf8mb4;
    use ${db_name};
    source $sql_file; 
EOF
    SIZE=`du -k $sql_file | awk '{print $1}'`
  else
    SIZE=0
  fi
  TOTAL=`expr ${TOTAL} + ${SIZE}`
  printf "\033[1m%-8s%-8s%-16s\033[\0m\n" $OPTION ${SIZE}KB $sql_file
}

function do_import() {
  if [ ! -d $1 ]; then
    exit 1
  fi
  # 声明服务目录名称数组, 不包含版本号
  declare -a database_dir_array
  # 声明可执行的服务目录名称数组
  declare -a available_array
  # 准备服务
  c=0
  for i in `ls $1`; do
    if [[ ${i} == *.sql ]]; then
      ntmp=${i%.sql*}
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
      printf "\033[32m%-50s\033[0m" [$i]
      database_dir_array[$u]=$i
      ((c++))
    fi
  done
  echo
  if [[ ${#database_dir_array[*]} == 0 ]]; then
    printf "\033[33m%s\033[\0m\n" "找不到数据库文件!"
    exit 1
  fi
  print_default_minus
  printf "\033[1m%s\033[\0m" "请输入序号 [0-选择全部]:"
  read sql_id
  printf "\033[1m\n%s\033[\0m\n" "已选择序号: [$sql_id]"
  for i in ${sql_id};do
    if [ $i -eq 0 ]; then
      # 所有服务
      for a in ${!database_dir_array[@]}; do
        available_array[$a]=${database_dir_array[$a]}
      done
      break;
    elif [[ ${database_dir_array[$i]} != "" ]];then
      ((cc++))
      available_array[$cc]=${database_dir_array[$i]}
    fi
  done
  # 数据库连接验证
  connect
  for i in ${available_array[@]};do
      import_database $1/$i
  done
}

# do
function option() {
  print_split ${OPTION}
  if [ $OPT -eq 1 ]; then
      do_export
  elif [ $OPT -eq 11 ]; then
      action_warn
      # 数据库连接验证
      connect
      import_database $DIR
      print_split ${OPTION}
      printf "\033[33m%-8s%-8s%-16s\033[\0m\n" FINISH ${TOTAL}KB
  elif [ $OPT -eq 12 ]; then
      action_warn
      do_import ${DIR}
      print_split ${OPTION}
      printf "\033[33m%-8s%-8s%-16s\033[\0m\n" FINISH ${TOTAL}KB
  else
      print_split ${OPTION}
      printf "\033[31m%-8s%-8s%-16s\033[\0m\n" ERROR 0 ${DIR}
  fi
}

function check_command() {
  #check the command for mysql
  MYSQL_EXEC=`command -v mysql`
  if [ -z "$MYSQL_EXEC" ] ; then
      MYSQL_EXEC=${CONTROL_PACKAGE_DIR}/mysql/bin/mysql
  fi
  MYSQL_EXEC=`command -v ${MYSQL_EXEC}`
  if [ -z "$MYSQL_EXEC" ] ; then
    print_red "mysql command not found!"
    exit 1
  fi
  #check the command for mysqldump
  MYSQLDUMP_EXEC=`command -v mysqldump`
  if [ -z "$MYSQLDUMP_EXEC" ] ; then
      MYSQLDUMP_EXEC=${CONTROL_PACKAGE_DIR}/mysql/bin/mysqldump
  fi
  MYSQLDUMP_EXEC=`command -v ${MYSQLDUMP_EXEC}`
  if [ -z "$MYSQLDUMP_EXEC" ] ; then
    print_red "mysqldump command not found!"
    exit 1
  fi
  print_green "available command $MYSQL_EXEC"
  print_green "available command $MYSQLDUMP_EXEC"
}

function init() {
    # 检查命令
    check_command
    # 参数截取
    arg_shift $*
    # 数据库连接参数
    DB_LN_ARGS="-P${MYSQL_PORT} -u${MYSQL_USERNAME} -p${MYSQL_PASSWORD} -h${MYSQL_HOST}"
    DB_LN_ARGS_NO_PWD="-P${MYSQL_PORT} -u${MYSQL_USERNAME} -p -h${MYSQL_HOST}"
    # 输出变量
    print_var
}

function setup() {
    init $*
    # 导入/导出
    option
}

setup $*