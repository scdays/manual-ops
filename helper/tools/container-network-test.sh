#!/bin/bash

# 脚本用于验证容器内IPv4和IPv6连通性
# 在容器内执行此脚本以测试与宿主机的连接

echo "===== 容器网络配置验证脚本 ====="
echo ""

# 显示容器内网络配置
echo "1. 容器内网络接口配置:"
ip addr show
echo ""

# 显示IPv6配置状态
echo "2. IPv6配置状态:"
sysctl -a | grep -E "net.ipv6.conf.(all|default).(disable_ipv6|forwarding)"
echo ""

# 显示路由表
echo "3. 路由表信息:"
echo "IPv4路由表:"
ip -4 route
echo ""
echo "IPv6路由表:"
ip -6 route
echo ""

# 测试与宿主机的连通性
echo "4. 与宿主机连通性测试:"

# 测试IPv4连通性
echo "测试IPv4连通性 (172.22.0.1):"
ping -c 3 172.22.0.1
echo ""

# 测试宿主机bond0 IPv4
echo "测试宿主机bond0 IPv4 (111.12.131.125):"
ping -c 3 111.12.131.125
echo ""

# 测试宿主机bond1 IPv4
echo "测试宿主机bond1 IPv4 (10.229.152.45):"
ping -c 3 10.229.152.45
echo ""

# 测试IPv6连通性
echo "测试IPv6连通性 (fd00:dead:beef::1):"
ping6 -c 3 fd00:dead:beef::1
echo ""

# 测试宿主机bond0 IPv6
echo "测试宿主机bond0 IPv6 (2409:8078:800::5):"
ping6 -c 3 2409:8078:800::5
echo ""

# 测试host-ipv6别名
echo "测试host-ipv6别名:"
ping6 -c 3 host-ipv6
echo ""

# 测试DNS解析
echo "5. DNS解析测试:"
echo "容器/etc/hosts文件内容:"
cat /etc/hosts
echo ""
echo "容器/etc/resolv.conf文件内容:"
cat /etc/resolv.conf
echo ""

# 测试网络工具是否可用
echo "6. 网络工具可用性测试:"
echo "netcat可用性:"
which nc && echo "netcat已安装" || echo "netcat未安装"
echo ""
echo "traceroute可用性:"
which traceroute && echo "traceroute已安装" || echo "traceroute未安装"
echo ""

# 如果traceroute可用，测试到宿主机的路由
if which traceroute > /dev/null; then
  echo "IPv4到宿主机的路由跟踪:"
  traceroute -n 172.22.0.1
  echo ""
  
  echo "IPv6到宿主机的路由跟踪:"
  traceroute6 -n fd00:dead:beef::1
  echo ""
fi

echo "===== 验证完成 ====="
