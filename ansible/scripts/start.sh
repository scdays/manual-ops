#!/bin/bash
#选择剧本
function fun_spexec(){
  playbook=${playbook_name_array[$((10#${read_option}))]}
  if [[ $playbook == "" ]];then
    fun_print_error 剧本不匹配
    exit 1
  fi
  if [[ $module_id != "" ]];then
    . $bin/scripts/tag.sh
    if test -e $module_file_dir -a -s $module_file_dir;then
      fun_tags_list
      # read -p "输入标签编号：" read_tag
      read -p "TAGS ID: " read_tag
      tag=$(fun_spt $read_tag)
      if [[ $tag == *$content* ]];then
	      echo $tag
        exit 1
      fi
      if [[ $tag == absent ]];then
        fun_print_error "标签不匹配"
        exit 1
      fi
      fun_print_start $tag
    fi
  fi
  fun_play $*
}
