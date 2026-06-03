#!/bin/bash

# banner
content='............................................................'

# 打印帮助
# $1 must be is (import|install|upgrade|restart|reset)
# $2 maybe is [v|vv|vvvv|vvvv]
fun_print_usage() {
    echo "Usage:"
    echo "  $bin/ansible.sh [--help|-h]"
    echo "  $bin/ansible.sh {import|install|upgrade|restart|reset} [v|vv|vvvv|vvvv]"
    echo "Definitions:"
    echo "  import         	import the file of nacos or database"
    echo "  install        	install the middleware、database and software packages"
    echo "  restart        	restart the middleware、database and software packages"
    echo "  reset          	reset the middleware、database and software packages"
    echo "  upgrade        	upgrade the software packages"
    echo "  v|vv|vvvv|vvvv 	the level of output to log for ansible"
}

# print 36m
fun_print_title() {
    echo -e "\033[36m$*\033[0m"
}

# print header
fun_print_header() {
    fun_print_title $*
    fun_print_list ID NAME
}

# level
fun_level (){
  if [[ $level == "v" ]];then
    level='v'
  elif [[ ${level} == "vv" ]];then
    level='vv'
  elif [[ ${level} == "vvv" ]];then
    level='vvv'
  elif [[ ${level} == "vvvv" ]];then
    level='vvvv'
  else
    level='v'
  fi
}

# 退出 
fun_exit (){
  if [[ $1 == "exit" || $1 == "quit" ]];then
    #echo -e "\033[33m[QUIT]${content}[${1}]\033[0m"
    fun_print_quit $* 
    exit
  fi
}

fun_case (){
  case $1 in
  import) ;;
  install) ;;
  upgrade) ;;
  restart) ;;
  reset) ;;
  *)
    fun_print_usage 
    exit 1
  esac
}

fun_print_list () {
  fun_print_color 1 $* 
}

# 首页
fun_first_page (){
  fun_print_header "manage list:"
  fun_print_list 1 中间件、数据库及环境初始化
  fun_print_list 2 前后端应用软件管理
}

fun_print_error () {
  fun_print_color 31 [ERROR]$content[$*]
}

fun_print_finish () {
  fun_print_color 32 [FINISH]$content[$*]
}

fun_print_log() {
  fun_print_color 33 [LOG-LEVEL]$content[$*]
}

fun_print_quit () {
  fun_print_color 33 [QUIT]$content[$*]
}

fun_print_start () {
  fun_print_color 36 [START]$content[$*]
}

fun_print_list_tttt () {
  fun_print_color 1 $* 
}

fun_print_color() {
  if [ $# -gt 1 ]; then
    place=''
    color=$1
    shift
    for i in `seq $#`;do
      place=$place%-16s
    done
    printf "\033[${color}m  $place\033[0m\n" $*
  fi
}

