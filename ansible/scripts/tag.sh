#!/bin/bash
declare -a tags_sn_array
declare -a tags_name_array
# 模块文件全目录
# 标签列表从模块文件中获取
module_file_dir=$bin/playbook/$depart/module/$module_id
OLD_IFS=$IFS
IFS=$'\n'
for i in `cat $module_file_dir`; do
    ((tt++))
    tags_sn_array[tt]=$tt
    tags_name_array[tt]=$i
done
IFS=$OLD_IFS
# 显示标签列表
fun_tags_list(){
  fun_print_title "tag list:"
  for i in ${!tags_name_array[@]}; do
    fun_print_list $i ${tags_name_array[$i]} 
  done
}

# 选择剧本标签
fun_spt(){
  fun_exit $read_tag
  for i in ${read_tag}; do
    if [[ ${tags_name_array[$i]} == "" ]];then
      continue
    fi
    if [[ ${tags_name_array[$i]} == "all" ]];then
      selected=''
      mark=all
      break;
    fi
    selected=backend-${tags_name_array[$i]},${selected}
  done
  if [[ ${selected} == "" && $mark == "" ]];then
    echo absent
    exit 1
  fi
  echo ${selected%*,}
}


