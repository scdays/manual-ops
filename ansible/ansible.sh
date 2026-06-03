#!/bin/bash

bin=${BASH_SOURCE-$0}
bin=$(cd -P -- $(dirname -- $bin) && pwd -P)
bin_parent=$(cd -P -- $bin/../ && pwd -P)
. $bin/scripts/tools.sh
fun_case $*
# 部门03
depart=03
# 动作
option=$1
# 日志级别
level=$2
level=${level:-v}
fun_level $level

# 模块
fun_module (){
  . $bin/scripts/module.sh
  for i in ${!module_name_array[@]}; do
    fun_print_list_tttt ${module_sn_array[$i]} ${module_name_array[$i]}
  done
  read -p "MODULE ID:" read_module
  fun_exit $read_module
  # 检查输入
  let sn_value=10#$read_module
  module_id=${module_id_array[$sn_value]}
  if [[ $module_id == "" ]];then
    fun_print_error "模块不匹配"
    exit 1
  fi
  playbook_file_directory="$bin/playbook/$depart/$option/$module_id*"
  . $bin/scripts/play.sh
  fun_playbook $read_module
}

# 剧本
fun_print_playbook() {
  fun_print_header "playbook list:"
  for i in ${!playbook_sn_array[@]}; do
    fun_print_list ${playbook_sn_array[$i]} ${playbook_name_array[$i]}
    ((playbook_available++))
  done
}
# 角色
fun_playbook (){
  fun_print_playbook
  if [[ ${playbook_available} == "" ]]; then
    fun_print_error "角色列表不存在"
    exit 1
  else
    read -p "PLAYBOOK ID:" read_option
    fun_exit $read_option
  fi
  let sn_value=10#$read_option
  if [[ ${playbook_name_array[$sn_value]} == "" ]]; then
    fun_print_error "角色不匹配"
    exit 1
  fi
  . $bin/scripts/start.sh
  fun_spexec $depart $read_option $read_module $level $option
}

if [[ $1 != "import" && $1 != "upgrade" ]];then
  fun_first_page
  read -p "MAIN ID: " read_manage
else
  read_module=2
  read_manage=2
fi

if [[ $read_manage == 1 ]];then
  playbook_file_directory="$bin/playbook/$option/*"
  # 系统定义脚本
  . $bin/scripts/play.sh
  # 选择角色
  fun_playbook
elif [[ $read_manage == 2 ]];then
  fun_print_title "platform module list:"
  # 选择模块
  fun_module $*
else
  fun_print_quit "输入错误"
  exit 1
fi


