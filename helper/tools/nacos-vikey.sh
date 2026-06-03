#!/bin/bash

# Nacos的地址和端口
NACOS_HOST="172.16.4.195"
NACOS_PORT="8848"
NACOS_NAMESPACE="VSMP"
NACOS_GROUP_NAME='PRODUCT'
# Nacos账户凭证
NACOS_USERNAME="nacos"
NACOS_PASSWORD="nacos"
MY_IP='172.16.4.195'
# 登录获取AccessToken
LOGIN_URL="http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/auth/login"
LOGIN_DATA="username=${NACOS_USERNAME}&password=${NACOS_PASSWORD}"
response=$(curl -s -X POST "${LOGIN_URL}" -d "${LOGIN_DATA}")
accessToken=$(echo "${response}" | grep -oP '"accessToken":\s*"\K[^"]+')

# 检查是否成功获取到accessToken
if [[ -z "${accessToken}" ]]; then
    echo "获取accessToken失败，请检查Nacos服务状态及登录凭证。"
    exit 1
fi

# 获取服务列表的接口
SERVICE_URL="http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/ns/catalog/services?namespaceId=${NACOS_NAMESPACE}&accessToken=${accessToken}"
SERVICE_INSTANCE_URL="${SERVICE_URL}&pageNo=1&pageSize=100"
# 使用curl获取服务列表，并附加accessToken
response=$(curl -s "${SERVICE_INSTANCE_URL}")

# 从响应中提取服务名称
services=$(echo "${response}" | grep -oP '"name":\s*"\K[^"]+')

# 并发获取服务状态
for service in $services; do
  (
    success=0
    success_count=count_$service
    sc_var=($(eval echo '${'"$success_count"'}'))
    sc_var=1
    # echo "Checking service: $service"
    while [ "$success" -eq 0 ] && [ "$sc_var" -le 5 ]
    do
      # 使用curl获取服务实例列表，并附加accessToken
      INSTANCES_URL="http://${NACOS_HOST}:${NACOS_PORT}/nacos/v1/ns/instance/list?namespaceId=${NACOS_NAMESPACE}&groupName=${NACOS_GROUP_NAME}&serviceName=${service}&accessToken=$NACOS_TOKEN"
      instances_response=$(curl -s "${INSTANCES_URL}")
      # 使用grep检查服务实例是否存在
      if echo "${instances_response}" | grep -q '"instanceId"'; then
        echo "服务已启动: ${service}"
        success=1
        ((sc_var++))
        sleep 1
        # 检查本机IP是否注册了该服务
        # if echo "${instances_response}" | grep -q "$MY_IP"; then
        #   echo "本机IP已注册服务: ${service}"
        # else
        #   echo "本机IP未注册服务: ${service}"
        # fi
      #else
      # echo "服务未启动: ${service}"
      fi
    done
  ) &
done

# 等待所有后台进程完成
wait