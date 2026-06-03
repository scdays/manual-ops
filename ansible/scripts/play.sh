#!/bin/bash
### 编号数组元素数量与标题数组数量必须保持一致
# 角色编号数组
declare -a playbook_sn_array
# 文件列表
declare -a playbook_name_array
for i in `ls $playbook_file_directory`; do
    ((n++))
    playbook_name_array[n]=$i
    playbook_sn_array[n]=$n
done
#运行剧本
function fun_play(){
  fun_level
  if [[ ${playbook} != ${read_option} ]];then
    if [[ ${tag} != "" ]];then
      tags="--tags=$tag"
    fi
    # 主机清单
    inventory="$bin/my-service/${depart}/inventory.ini"
    # 变量文件
    extra_vars_yml="@$bin/my-service/${depart}/variables.yaml"
    # 命令行变量
    extra_vars_depart="depart=${depart}"
    # 完整命令
    command="-${level} -i ${inventory} -e ${extra_vars_yml} -e ${extra_vars_depart} ${playbook} ${tags}"
    echo -e "\033[1;44m[ansible-playbook] [$command]\033[0m"
    docker run -it --rm \
      -v $bin:/etc/ansible \
      -v $bin:$bin \
      -v $bin_parent/templates/backend_local:/opt/backend_local \
      -v $bin_parent/templates/frontend_local:/opt/frontend_local\
      tongsec/ansibletools:V1.0 \
      ansible-playbook $command
    fun_print_finish $playbook
  fi
}


