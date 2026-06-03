#!/bin/bash
# author: yc
# 空白符(0-n个)
s='[[:space:]]*'
# 非空白符
w='[a-zA-Z0-9_.-]*'
# 分隔符
fs="$(echo @ | tr @ '\034')"
# reference: http://www.manongjc.com/detail/18-agkyryejcjygblk.html
# 解析属性变量
# 输出以分割符组合的键值对属性集合
function parse_variables() {
    local yaml_file=$1
    local prefix=$2
    (
        sed -ne '/^--/s|--||g; s|\"|\\\"|g; s/\s*$//g;' \
            -e "/#.*[\"\']/!s| #.*||g; /^#/s|#.*||g;" \
            -e  "s|^\($s\)\($w\)$s[:-=]$s\"\(.*\)\"$s\$|\1$fs\2$fs\3|p" \
            -e  "s|^\($s\)\($w\)$s[:-=]$s\(.*\)$s\$|\1$fs\2$fs\3|p" |
        awk -F"$fs" '{
            indent = length($1)/2;
            if (length($2) == 0) { conj[indent]="+";} else {conj[indent]="";}
            vname[indent] = $2;
            for (i in vname) {if (i > indent) {delete vname[i]}}
                if (length($3) > 0) {
                    vn=""; for (i=0; i<indent; i++) {vn=(vn)(vname[i])("_")}
                    #printf("%s%s%s%s=(\"%s\")\n", "'"$prefix"'",vn, $2, conj[indent-1],$3);
                    printf("%s%s%s%s'$fs'%s\n", "'"$prefix"'",vn, $2, conj[indent-1],$3);
                }
            }'
    ) < "$yaml_file"
}

function parse_variables_all() {
    if [ $# -gt 0 ]; then
        for i in $*; do
            parse_variables $i
        done
    fi
}

# 变量转换
# 输出转换后的配置内容
# $1 配置文件
# $2+ 变量文件
function config_print() {
    # 读取预置配置
    preset_config=$(cat $1)
    shift
    # 获取变量键值对集合
    # properties=`parse_variables $1 && echo`
    properties=`parse_variables_all $* && echo`
    for i in $properties
    do
        left=${i%${fs}*}
        right=${i#*${fs}}
	    preset_config=`echo "$preset_config" | sed -e "s|\({{$s\)\($left\)\($s}}\)|$right|g"`
    done
    preset_config=`echo "$preset_config" | sed -s "s/#.*//g" | tr -s '\n'`
    echo "$preset_config"
}


