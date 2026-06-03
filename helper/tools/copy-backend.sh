#!/bin/bash
[ -z $1 ] && echo -e "\033[33m第一个参数【查找目录】不存在\033[\0m" && exit 1
[ -z $2 ] && echo -e "\033[33m第二个参数【目标目标】不存在\033[\0m" && exit 1
cd $1 
allJar=`find $1 -name *.jar`
for i in $allJar
do
  eval "cp -rfv $i $2"
done