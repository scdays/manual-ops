# 1 、介绍

 

## 1.1 、说明

本部署操作，适用于所有服务器，系统均为纯净mini系统，系统要求见下一章节。

## 1.2 、硬件要求

- 内存：32G

- 硬盘：500GB+

- CPU：96 Cores

- 操作系统：Centos 7.6. 1810

(此手册以7.6版本为例)

如果现场服务器是其他版本请联系研发制作与版本对应的离线yum源

- 被操作节点系统要求：首次安装所有机器能够通过**root**帐号直连

 

## 1.3 、服务器规划(请参考样式)

| ip           | hostname | role     |
| ------------ | -------- | -------- |
| 172.16.3.101 | node01   | 控制节点 |
| 172.16.3.102 | node02   | 部署节点 |
| 172.16.3.103 | node03   | 部署节点 |
| …            | …        | …        |

# 2 、工作空间
- /root/install/ansible目录结构预览

```sh
/root/install/ansible
├── ansible.cfg
├── ansible.sh
├── my-service
│   ├── 01
│   │   ├── inventory.ini
│   │   └── variables.yaml
│   └── 03
│       ├── inventory.ini
│       └── variables.yaml
├── playbook
├── roles
└── scripts

/root/install/templates
├── backend_local
│   ├── jar
│   ├── mysql
│   └── nacos
└── frontend_local
│   ├── conf
│   ├── nginx
│   └── package
```

# 3 、准备

- 需要修改所有主机节点名称

  命令：

  **sudo hostnamectl set-hostname {newhostname}**

## 3.1 、离线yum源安装

- 准备docker环境(如有docker环境则略过)

```bash
# 添加本地源
cat << EOF | tee /etc/yum.repos.d/docker-ce.repo
[docker-ce-stable]
name=Docker CE Stable - \$basearch
baseurl=file:///root/local-repo/yum/
enabled=1
gpgcheck=0
repo_gpgcheck=0
EOF

# 安装 docker
yum install -y --disablerepo=\* --enablerepo=docker-ce-stable \
  lvm2 \
  device-mapper-persistent-data
yum install -y --disablerepo=\* --enablerepo=docker-ce-stable \
  docker-ce-19.03.13 \
  docker-ce-cli-19.03.13 \
  containerd.io-1.4.3

# 启动 docker服务
systemctl start docker
systemctl enable docker
```

- 运行 ansibletools镜像

```bash
# 加载 ansibletools 镜像
docker load -i /root/ansibletools1.0.tar.gz
# 或者导入的方式 cat /root/ansibletools1.0.tar.gz | docker import - tongsec/ansibletools:V1.0

docker run -d --restart=always --name=kubeadm-ha \
	-p 12480:80 \
	-v /root/local-repo/:/kubernetes \
	tongsec/ansibletools:V1.0
```

- 验证

  访问http://本机IP:12480/

## 3.2 、主机清单文件

- 修改文件: /root/ansible/my-service/03/inventory.ini

​	ansible_host:	服务器IP地址

​	ansible_ssh_pass:	用户口令

​	ansible_ssh_user:	用户名

![img](ipic\wps3.jpg) 

​		所有规划内的linux主机服务器都在此清单内，节点顺延。

- 主机ping测试

```bash
在ansible控制节点所在服务器执行，查看所有节点是否均为SUCCESS
docker run -it --rm \
  -v /root/install/ansible:/etc/ansible \
  tongsec/ansibletools:V1.0 \
  ansible -i my-service/03/inventory.ini -m ping
```

## 3.3 、环境变量文件

- 修改文件：/root/ansible/my-service/03/variables.yaml

  具体配置项说明见该文件内的注释说明，其他默认为出厂调优。

- custom_hosts：对应IP为本机IP

![img](ipic\wps4.jpg) 

- redis信息配置---只需要配置现场密码即可

![img](ipic\wps5.jpg) 

- sftp 配置信息

![img](ipic\wps6.jpg) 

- nacos使用的mysql信息配置，如果mysql和nacos分开部署，需要指定mysql_host的主机名称

![img](ipic\wps7.jpg) 

- 前后端安装目录

![img](ipic\wps8.jpg) 

![img](ipic\wps9.jpg) 

- 网关负载地址&页面负载地址

![img](ipic\wps10.jpg) 

![img](ipic\wps11.jpg) 

- 前端业务配置

![img](ipic\wps12.jpg) 

- 平台配置

![img](ipic\wps13.jpg) 

# 4 、部署

- 切换到**/root/ansible**文件夹

- 命令：**./ansible.sh** **{import|install|upgrade|restart|reset}** **[v|vv|vvvv|vvvv]**

- 脚本参数：

| 参数              | 说明                               | 参数位置 |
| ----------------- | ---------------------------------- | -------- |
| import            | 导入nacos、mysql等                 | 1        |
| install          | 安装中间件、数据库、前端、后端     | 1        |
| upgrade           | 升级前端、后端                     | 1        |
| restart           | 重启中间件、数据库、前端、后端     | 1        |
| reset             | 卸载安装中间件、数据库、前端、后端 | 1        |
| v\|vv\|vvvv\|vvvv |ansible输出日志级别 |2 |

- 第一个参数必须提供

  例如：

  ```bash
  cd /root/ansible
  ./ansible.sh import
  ./ansible.sh import vv
  ```

## 4.1 、环境安装

​	执行命令：**./ansible.sh install**，从**2**开始按顺序**选择安装**平台所需要的组件，仅支持单选

​	2为系统环境检测、时间同步等设置

![img](ipic\wps14.jpg) 

## 4.2 、nacos配置、数据库初始化

执行命令：**./ansible.sh import**，按顺序执行所需要导入的nacos配置、mysql数据文件

标签选择支持多选，使用空白符隔开

![img](ipic\wps15.jpg) 

 

## 4.3 、平台应用安装

*确认4.1成功安装之后进行：*

执行命令：**./ansible.sh install**，按顺序执行所需要安装的应用

标签选择支持多选，使用空白符隔开

![img](ipic\wps16.jpg) 

## 4.4 、卸载

执行命令：**./ansible.sh reset**，按顺序执行所需要卸载的组件或应用

标签选择支持多选，使用空白符隔开

![img](ipic\wps17.jpg) 

 

## 4.5 、重启

执行命令：**./ansible.sh restart**，按顺序执行所需要卸载的组件或应用

标签选择支持多选，使用空白符隔开

![img](ipic\wps18.jpg) 

 

## 4.6 、后端服务升级（备份升级）

执行命令：**./ansible.sh upgrade**，按顺序执行所需要升级的应用

标签选择支持多选，使用空白符隔开

![img](ipic\wps19.jpg) 

# 5 、附录

 

# 6、FAQ
