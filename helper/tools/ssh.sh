#!/bin/bash
# 生成无密码SSH密钥对
ssh-keygen -t rsa -P '' -f ~/.ssh/id_rsa
# 公钥设置
cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys
# 修改权限
chmod 0600 ~/.ssh/authorized_keys
# 获取远程主机的IP地址或主机名
read -p 'REMOTE HOST:' REMOTE_HOST
# 在远程主机上创建.ssh目录（如果不存在）
ssh $REMOTE_HOST mkdir -p ~/.ssh
# 将本地主机的公钥复制到远程主机的authorized_keys文件中
cat ~/.ssh/id_rsa.pub | ssh $REMOTE_HOST 'cat >> ~/.ssh/authorized_keys'
# 确保远程主机上的.ssh目录和authorized_keys文件的权限设置正确
ssh $REMOTE_HOST "chmod 700 ~/.ssh; chmod 600 ~/.ssh/authorized_keys"

