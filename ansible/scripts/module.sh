#!/bin/bash
declare -a module_id_array
declare -a module_sn_array
declare -a module_name_array

OLD_IFS=$IFS
IFS=$'\n'
aa=0
for i in `cat $bin/playbook/$depart/module/metadata`; do
    IFS=$OLD_IFS
    if [[ $aa == 0 ]];then
	    module_sn_array[$aa]=${i%% *}
    else
	    module_id_array[$aa]=${i%% *}
	    module_sn_array[$aa]=$aa
    fi
    module_name_array[$aa]=${i#* }
    ((aa++))
done
IFS=$OLD_IFS

