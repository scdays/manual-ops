#!/bin/bash
# NACOS CONFIG
NACOS_PRODUCT=VULN
NACOS_ENV=PRODUCT
NACOS_HOST=10.68.66.6:8848

# 声明服务目录名称数组
declare -a service_dir_array
declare -a available_array

# 脚本目录
bin=${BASH_SOURCE-$0}
# 脚本绝对目录
bin=$(cd -P -- $(dirname -- $bin) && pwd -P)

for i in `ls | grep -v ".jar" | grep -v "start.sh" | grep -v ".log"`;do
  ((c++))
  printf "\033[1m%-8d %s\033[0m\n" $c $i
  service_dir_array[$c]=$i
done

read -p 'SERVICE ID:' service_id

for i in $service_id;do
  if [[ ${service_dir_array[$i]} != "" ]];then
    ((cc++))
    available_array[$cc]=${service_dir_array[$i]}
  fi
done

for service in ${available_array[@]};do
  if [ -e $bin/$service/$service.jar ];then
    CMD_START="nohup java -jar \
        -Dspring.application.product=$NACOS_PRODUCT \
        -Dspring.application.name=${service%-*} \
        -Dspring.application.env=$NACOS_ENV \
        -Dspring.application.nacos=$NACOS_HOST \
        ${service}.jar \
        >/dev/null 2>&1 &"
        echo $CMD_START
        eval $CMD_START
        while [ -z $result ]
        do
             catalog=$(curl -X GET "$NACOS_HOST/nacos/v1/ns/catalog/services?hasIpCount=true \
                &withInstances=false&pageNo=1&pageSize=10&serviceNameParam=${service}&groupNameParam=&namespaceId=${product} \
                &accessToken=eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJuYWNvcyIsImV4cCI6MTYxNzI3NTgzNX0.qfvHX9_aZW4oXgRcN_v3x90n5ManQ-xUxTZ8zuPRZrA")
             echo "string: [${catalog}]" >> "$bin/nacos_catalog.log"
             result=$(cat "$bin/nacos_catalog.log" | grep $service)
             if [ -z $result ];then
               sleep 10
             fi
        done
  fi
done