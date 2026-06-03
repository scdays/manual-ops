# 1、部署文档

<!--请按照文档章节顺序依次阅读执行-->

## 版本：V1.5.4

> **V1.5.6 更新**：Shell 部署最新说明见 [manual/README.md](../../../manual/README.md)、[auto-forge/README.md](../../../README.md)。  
> 含：中间件/后端 systemd 随机启动、`daemon-startup.sh`、`incremental` 增量更新、`variables.sh -m` 等。下文为 V1.5.4 历史记录。

## 1.1 、操作系统

已支持操作系统：

- x86_64

- CentOS Linux release 7.6
- OpenEuler release 22.03 (LTS-SP1),64-bit
- Bigcloud enterprise Linux For Euler 21.10
- BC-Linux 7.6、 BC-Linux 8.6 

## 1.2 、硬件要求

服务器配置:

- [服务器资源配置评估表](helper/docs/guide/服务器资源配置评估表.xlsx)

(此手册以CentOS 7.6版本为例)

- 被操作节点系统要求：首次安装所有机器能够通过**root**帐号直连

# 2 、安装包

## 2.1、当前版本程序安装包信息

文件以研发发布版本为准, 进攻参考

- 部署脚本：install.tar.gz
- 软件包：resources.tar.gz

## 2.2、文件解压

​	安装包目录：/opt

​	文件解压目录：/opt

- 【命令行】**tar -zxvf /opt/install.tar.gz -C /opt**
- 【命令行】**tar -zxvf /opt/resources.tar.gz -C /opt**

```
安装脚本及配置：
- 初始化数据及模板文件：/opt/install/templates
- 中间件数据库安装脚本：/opt/install/manual/component
- 后端java软件安装脚本：/opt/install/manual/backend
- 前端软件安装脚本：/opt/install/manual/frontend
- 一键安装脚本：/opt/install/manual/playbook
- 导入导出mysql脚本：/opt/install/manual/mysql
- 配置nacos脚本：/opt/install/manual/nacos
安装文件：
- 中间件、数据库安装文件：/opt/resources/binary
- 后端java程序安装文件：/opt/resources/java-jars
- 前端静态文件：/opt/resources/statics
```

- shell脚本部署相关的目录结构预览(文件名称仅供参考，文件版本号会随着软件更新)

```sh
/opt/install/manual/
├── component
├── mysql
├── nacos
├── frontend
├── backend
├── playbook
└── variables

/opt/install/templates
├── backend_local
│   ├── mysql
│   └── nacos

/opt/resources
├── binary
│   ├── AssetPolicy-v1.0.tar.gz
│   ├── elasticsearch-6.8.23.tar.gz
│   ├── jdk1.8.0_341.tar.gz
│   ├── kafka_2.12-3.4.0.tgz
│   ├── kibana-6.7.2-linux-x86_64.tar.gz
│   ├── minio-init-data.tar.gz
│   ├── minio-RELEASE.2021-07-27T06-46-19Z.tar.gz
│   ├── mysql
│   ├── mysql-8.0.36-linux-glibc2.12-x86_64.tar.xz
│   ├── nacos-server-1.4.7.tar.gz
│   ├── nginx-1.22.1.tar.gz
│   ├── nmap-7.92-1.x86_64.rpm
│   ├── Python-2.7.3.tar.xz
│   ├── python-sp-v2.7.1.tar.gz
│   ├── README.md
│   ├── redis-5.0.14.tar.gz
│   ├── sqlite-version-3.40.1.tar.gz
│   └── zookeeper-3.8.3.tar.gz
├── java-jars
│   ├── alarm-model-3.0.jar
│   ├── asset-atom-3.0.jar
│   ├── asset-brace-3.0.1.jar
│   ├── asset-brain-3.0.1.jar
│   ├── asset-detection-3.0.jar
│   ├── asset-pool-3.0.jar
│   ├── asset-view-3.0.jar
│   ├── asset-warn-3.0.jar
│   ├── chart-operation-model-3.0.jar
│   ├── clover-3.0.10.jar
│   ├── dionaea-service-3.0.4.jar
│   ├── dionaea-service-agent.tar.gz
│   ├── file-sharing-center-1.0.1.jar
│   ├── form-model-3.0.jar
│   ├── graph-editor-3.0.1.jar
│   ├── inbox-model-3.0.jar
│   ├── leak-interface.tar.gz
│   ├── mint-3.0.jar
│   ├── morningglory-3.0.3-3.1.7-lic.jar
│   ├── morningglory-3.0.jar
│   ├── pip-1.5.4.zip
│   ├── platform-model-3.0.jar
│   ├── report-service-1.0.jar
│   ├── search-model-3.0.jar
│   ├── service-monitor-3.0.jar
│   ├── threat-model-3.0.jar
│   ├── tools-admin-1.0.jar
│   ├── tools-agent-1.0.jar
│   ├── tools-agent.zip
│   ├── vuln-model-3.0.1.jar
│   ├── vuln-report-center-3.1.2.jar
│   ├── vuln-service-1.0.0.jar
│   ├── vuln-task-center-3.0.jar
│   └── vuln-verification-vpt-3.0.2.jar
├── rpm
│   ├── gpm-libs-1.20.7-25.oe2203.x86_64.rpm
│   ├── lsof-4.94.0-1.oe2203.x86_64.rpm
│   ├── net-tools-2.10-3.oe2203.x86_64.rpm
│   ├── nmap-7.90-1.x86_64.rpm
│   ├── nmap-7.92-1.x86_64.rpm
│   ├── rpm-i.sh
│   ├── unzip-6.0-50.oe2203.x86_64.rpm
│   ├── vim-common-9.0-23.oe2203.x86_64.rpm
│   ├── vim-enhanced-9.0-23.oe2203.x86_64.rpm
│   ├── vim-filesystem-9.0-23.oe2203.noarch.rpm
│   └── vim-minimal-9.0-23.oe2203.x86_64.rpm
└── statics
    └── page_vuln.tar.gz
```

# 3 、准备

## 3.1、系统环境配置(需要命令行自行设置)

- 【参考】常用软件列表

  ```bash
  - net-tools						  # 网络命令工具包如: ifconfig、netstat等
  - lsof				  			  # 
  - telnet			  			  # 
  - curl                            # 基础工具
  - vim                             # 文本工具
  - bash-completion                 # bash命令补全工具，需要重新登录服务器生效
  - gcc                  			  # C++程序编译工具
  - gcc-c++                         # C++程序编译工具
  - make	                          # 编译工具
  - lvm2                            # docker会用到
  - lvm2                            # docker会用到
  - ipset                           # ipvs 模式需要
  - socat                           # 用于port forwarding
  - ipvsadm                         # ipvs 模式需要
  - nmap-ncat                       # 使用lb时进行端口判断时会用到
  - conntrack-tools                 # ipvs 模式需要
  ```

- 【命令行执行】**chmod 755 /opt/install/manual/rpm-i.sh && /opt/install/manual/rpm-i.sh**

  <!--当前操作可按需安装，仅适用于服务器中没有安装gpm-libs、net-tools、vim、lsof、unzip等工具-->

  ```bash
  [root@localhost manual]# chmod 755 /opt/install/manual/rpm-i.sh && /opt/install/manual/rpm-i.sh
  默认RPM软件安装包目录: /opt/resources/rpm
  -----------------------------------------------------------------
  Verifying...                          ################################# [100%]
  Preparing...                          ################################# [100%]
  Updating / installing...
     1:vim-enhanced-2:9.0-23.oe2203     ################################# [100%]
  安装vim-enhanced-9.0-23.oe2203.x86_64.rpm成功!
  -----------------------------------------------------------------
  [root@localhost manual]# 
  ```

  【命令行执行】**systemctl stop firewalld ; service iptables stop**

  ```bash
  # 禁用防火墙
  [root@localhost ~]# systemctl stop firewalld; service iptables stop
  ```

- 【命令行执行】**setenforce 0**

  ```bash
  # 关闭 selinux, 执行命令, 立即生效
  [root@localhost ~]# setenforce 0
  ```

- 【命令行执行】**vi /etc/selinux/config**

  需要设置:  **SELINUX=disabled**

  ```bash
  # 关闭 selinux, 修改文件, 永久有效
  [root@localhost ~]# vi /etc/selinux/config
  # This file controls the state of SELinux on the system.
  # SELINUX= can take one of these three values:
  #     enforcing - SELinux security policy is enforced.
  #     permissive - SELinux prints warnings instead of enforcing.
  #     disabled - No SELinux policy is loaded.
  SELINUX=disabled
  # SELINUXTYPE= can take one of three values:
  #     targeted - Targeted processes are protected,
  #     minimum - Modification of targeted policy. Only selected processes are protected.
  #     mls - Multi Level Security protection.
  SELINUXTYPE=targeted
  ```

- 【命令行执行】**swapoff -a && sysctl -w vm.swappiness=0**

  ```bash
  # 禁用系统 swap
  [root@localhost ~]# swapoff -a && sysctl -w vm.swappiness=0
  ```

- 【命令行执行】**vi /etc/security/limits.conf**

  ```bash
  [root@localhost ~]# vi /etc/security/limits.conf
  * soft nofile 65536
  * hard nofile 65536
  * soft nproc 65536
  * hard nproc 65536
  * soft memlock unlimited
  * hard memlock unlimited
  ```

- 【命令行执行】**ulimit -Sn; ulimit -Hn**

  上一步vi /etc/security/limits.conf修改成功后, 需退出当前ssh登录的用户，重新登录执行当前命令

  ```bash
    [root@localhost ~]# ulimit -Sn
   65536
   [root@localhost ~]# ulimit -Hn
   65536
  
  ```

- 【命令行执行】 **vi /etc/sysctl.conf**

  ```bash
  [root@localhost ~]# vi /etc/sysctl.conf
  vm.max_map_count = 262144
  
  [root@localhost ~]# sysctl -p
  vm.max_map_count = 262144
  
  ```

## 3.2、主机名称及配置文件设置

### 3.2.1、设置所有节点主机名称

下面两种方式选择其一进行设置即可

- 【命令行执行】**sudo hostnamectl set-hostname {newhostname}**

```bash
例如：设置本机主机名称为node001命令:
sudo hostnamectl set-hostname node001

```

- 快速批量设置所有节点主机名称方法, 需先执行《4.2.1、免密登录设置》
  - 【命令行执行】 /opt/install/manual/playbook/ssh.sh -n [IP地址列表]
  - 【命令行执行】 /opt/install/manual/playbook/hostname.sh -n [IP地址列表]

```bash
[root@localhost ~]# cd /opt/install/manual/playbook
[root@localhost ~]# ./ssh.sh -n 172.16.4.195 172.16.4.196 172.16.4.197

[root@node195 playbook]# ./hostname.sh -n 172.16.4.195 172.16.4.196 172.16.4.197
开始设置[172.16.4.195]主机名称
当前地址[172.16.4.195]主机名称: node195
请输入需要设置的主机名称:node01
当前主机[172.16.4.195]名称已设置为: node01

```

### 3.2.2、配置所有节点/etc/hosts

- 【命令行执行】**vi /etc/hosts**

  把所有服务器IP地址与其主机名称添加到/etc/hosts文件内

```bash
127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
::1         localhost localhost.localdomain localhost6 localhost6.localdomain6
# 漏洞管理平台IP与主机名称映射开始
172.16.4.195    node001
172.16.4.196    node002
172.16.4.197    node003
# 漏洞管理平台IP与主机名称映射结束

```

### 3.2.3、配置文件初始化

通过 **`/opt/install/manual/playbook/variables.sh`** 设置部署变量（V1.5.6 起支持组件地址自动回填、`-m` MinIO 存储；完整说明见 [manual/README.md](../../../manual/README.md) §3.2.3）。

- 【命令行执行】**/opt/install/manual/playbook/variables.sh**

```bash
[root@node195 playbook]# /opt/install/manual/playbook/variables.sh
--------------------------------------------------------------------------
USAGE : ./variables.sh [-hlncvbm]
        [ h 帮助 ] [ l 本机IP ] [ n/o 节点IP ] [ c 组件分配 ]
        [ v 变量（含自动回填） ] [ m MinIO存储 ] [ b 后端节点分配 ]
--------------------------------------------------------------------------
开始设置本机IP地址
--------------------------------------------------------------------------
0-172.16.4.195                  1-127.0.0.1                     2-192.168.122.1                 
--------------------------------------------------------------------------
请选择使用的本机IP地址: [172.16.4.195] 0
已设置本机IP地址为: 172.16.4.195
--------------------------------------------------------------------------
开始设置所有节点IP地址
--------------------------------------------------------------------------
0-127.0.0.1                     1-172.16.4.195                  2-172.16.4.163                  
3-172.16.4.29                   4-172.16.4.192                  
--------------------------------------------------------------------------
请输入【IP地址列表】中的序号(如0 1 2): [172.16.4.195] 1 2 3 4  
已配置所有节点IP地址:  node=(172.16.4.195 172.16.4.163 172.16.4.29 172.16.4.192)
--------------------------------------------------------------------------
开始分配组件节点IP地址
--------------------------------------------------------------------------
IP地址列表:
--------------------------------------------------------------------------
0-172.16.4.195                  1-172.16.4.163                  2-172.16.4.29                   
3-172.16.4.192                  
---------------------------------------------------------------------------
开始设置[jdk], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[zookeeper], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[kafka], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[elasticsearch], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[mysql], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[redis], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[nacos], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[minio], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[sftp], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 0
开始设置[backend], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 1 2
开始设置[frontend], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 3
开始设置[nginx], 请输入【IP地址列表】中的序号(如0 1 2): [127.0.0.1] 3
----------------------------------------------------------------------------
已设置jdk的节点IP地址: => 172.16.4.195
已设置zookeeper的节点IP地址: => 172.16.4.195
已设置kafka的节点IP地址: => 172.16.4.195
已设置elasticsearch的节点IP地址: => 172.16.4.195
已设置mysql的节点IP地址: => 172.16.4.195
已设置redis的节点IP地址: => 172.16.4.195
已设置nacos的节点IP地址: => 172.16.4.195
已设置minio的节点IP地址: => 172.16.4.195
已设置sftp的节点IP地址: => 172.16.4.195
已设置backend的节点IP地址: => 172.16.4.163 172.16.4.29
已设置frontend的节点IP地址: => 172.16.4.192
已设置nginx的节点IP地址: => 172.16.4.192
----------------------------------------------------------------------------
开始设置[/opt/install/manual/variables/public.conf]
----------------------------------------------------------------------------
设置PLATFORM属性: [vsmp] 
设置VERSION属性: [3.0] 
设置USER_NAME属性: [secure] 
设置GROUP_NAME属性: [secure] 
设置PASSWORD属性: [8STRYXLCtn8] 
设置MOUNTED_ON属性: [/home/secure/software] /opt
----------------------------------------------------------------------------
开始设置[/opt/install/manual/variables/mysql.conf]
----------------------------------------------------------------------------
设置MYSQL_MASTER_HOST属性: [127.0.0.1] 172.16.4.195
设置MYSQL_MASTER_PORT属性: [3306] 
设置MYSQL_MASTER_USERNAME属性: [secure] 
设置MYSQL_MASTER_PASSWORD属性: [8STRYXLCtn8] 
设置MYSQL_SLAVE_HOST属性: [127.0.0.1] 172.16.4.163
设置MYSQL_SLAVE_PORT属性: [3306] 
设置MYSQL_SLAVE_USERNAME属性: [secure] 
设置MYSQL_SLAVE_PASSWORD属性: [8STRYXLCtn8] 
----------------------------------------------------------------------------
开始设置[/opt/install/manual/variables/nacos.conf]
----------------------------------------------------------------------------
设置NACOS_HOST属性: [127.0.0.1] 172.16.4.195
设置NACOS_NAMESPACE属性: [VSMP] 
设置NACOS_ENV属性: [PRODUCT] 
设置DB_NACOS属性: [nacos] 
设置NACOS_USERNAME属性: [nacos] 
设置NACOS_PASSWORD属性: [nacos] 
设置NACOS_TOKEN属性: [1] 
设置PREFERRED_NETWORKS属性: [7,172.16.2,172.16.3,172.16.4] 
设置IGORED_INTERFACES属性: [virbr0,lo] 
设置LOG_LEVEL属性: [info] 
设置KAFKA_HOSTS属性: [127.0.0.1:9092] 172.16.4.195:9092
设置ES_HOST属性: [127.0.0.1] 172.16.4.195 
设置REDIS_HOST属性: [127.0.0.1] 172.16.4.195
设置REDIS_ENCODE_PASSWORD属性: [Mmh2eU9YVnpkME5Pek1mMjdvYXg4dz09] 
设置MINIO_HOSTS属性: [127.0.0.1] 172.16.4.195
设置MINIO_PORT属性: [9000] 
设置MINIO_BUCKET_PREFIX属性: [vtc] 
设置MINIO_ACCESS_CONTROL属性: [read-write] 
设置SFTP_HOST属性: [127.0.0.1] 172.16.4.195
----------------------------------------------------------------------------
开始设置[/opt/install/manual/variables/frontend.conf]
----------------------------------------------------------------------------
设置FRONTEND_DIR属性: [/opt/frontend] 
设置APP_TITLE属性: [漏洞安全管理平台] 
设置APP_PROVINCE属性: [local] 
设置GATEWAY_PORT属性: [7000] 
设置FRONTEND_MAIN_HTTP_PORT属性: [80] 
设置FRONTEND_MAIN_HTTPS_PORT属性: [443] 
设置GATEWAY_HOST属性: [127.0.0.1] 172.16.4.163
----------------------------------------------------------------------------
已修改属性配置 => MOUNTED_ON : /opt
已修改属性配置 => MYSQL_MASTER_HOST : 172.16.4.195
已修改属性配置 => MYSQL_SLAVE_HOST : 172.16.4.163
已修改属性配置 => NACOS_HOST : 172.16.4.195
已修改属性配置 => KAFKA_HOSTS : 172.16.4.195:9092
已修改属性配置 => ES_HOST : 172.16.4.195
已修改属性配置 => REDIS_HOST : 172.16.4.195
已修改属性配置 => MINIO_HOSTS : 172.16.4.195
已修改属性配置 => SFTP_HOST : 172.16.4.195
已修改属性配置 => GATEWAY_HOST : 172.16.4.163
----------------------------------------------------------------------------
配置已修改完成!

```



# 4、程序安装

<u>**请根据实际资源服务器情况选择《4.1-单机安装》或者《4.2-集群安装》的方式进行部署，二选一**</u>

- 单机安装：一般用于演示环境，所有程序在一台服务器上安装部署时首选（章节：4.1、单机安装）
- 集群安装：存在至少2台服务器安装部署时首选，需要一台控制节点上传安装脚本、程序安装包，并设置对其他所有节点SSH免密登录（章节：4.2、集群安装）

## 4.1、单机安装

- 初次部署时：必须按顺序执行**4.1.1、4.1.6、4.1.8、4.1.9、4.1.10、4.1.15**章节命令
- 日常运维请参考：**4.1.2、4.1.3、4.1.4、4.1.5、4.1.7、4.1.11、4.1.12、4.1.13、4.1.14**章节命令

### 4.1.1、中间件、数据库安装

​	支持的软件: jdk、zookeeper、kafka、elastic search、mysql、redis、nacos、nginx、sftp、minio

- 【命令行执行】**/opt/install/manual/component/setup.sh**

- 示例

```properties
# 如分布式部署, 需要把安装文件及脚本分发到每一台服务器然后分别运行
# 如果遇到安装失败，排除问题后，参考独立安装脚本重新安装：/opt/install/manual/components/*.sh
# 安装成功后默认即启动成功
# 检查安装成功、启动成功，可根据安装的日志是否异常、执行netstat -nltp查看端口占用情况
[root@node01 ~]# /opt/install/manual/component/setup.sh
1. [01.jdk.sh]   			2. [02.zookeeper.sh]	3. [03.kafka.sh]     
4. [04.elasticsearch.sh]  	5. [05.mysql.sh]    	6. [06.redis.sh]
7. [07.nacos.sh]          	8. [08.minio.sh]    	9. [09.sftp.sh]  
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1 2 3 4

# 安装SFTP
[root@node195 component]# /opt/install/manual/component/setup.sh 
1. [01.jdk.sh]				2. [02.zookeeper.sh]	3. [03.kafka.sh]
4. [04.elasticsearch.sh]    5. [05.mysql.sh]        6. [06.redis.sh]
7. [07.nacos.sh]            8. [08.minio.sh]        9. [09.sftp.sh]
-----------------------------------------------------------------------------
请输入序号 [0-选择全部]:9

已选择序号: [9]
创建用户组: sftp
创建用户: sylrmpxd:x:1004:1004::/opt/storage/sftp/sylrmpxd:/sbin/nologin
设置用户家目录: /opt/storage/sftp/sylrmpxd
创建SFTP目录: /opt/storage/sftp/sylrmpxd/vulnerability /opt/storage/sftp/sylrmpxd/asset
备份sshd配置文件: ‘/etc/ssh/sshd_config’ -> ‘/etc/ssh/sshd_config_20240314234935’
检测配置文件正常: /etc/ssh/sshd_config
● sshd.service - OpenSSH server daemon
   Loaded: loaded (/usr/lib/systemd/system/sshd.service; enabled; vendor preset: enabled)
   Active: active (running) since Thu 2024-03-14 23:49:35 CST; 9ms ago
     Docs: man:sshd(8)
           man:sshd_config(5)
 Main PID: 4763 (sshd)
    Tasks: 1
   CGroup: /system.slice/sshd.service
           └─4763 /usr/sbin/sshd -D

Mar 14 23:49:35 node195 systemd[1]: Starting OpenSSH server daemon...
Mar 14 23:49:35 node195 sshd[4763]: Server listening on 0.0.0.0 port 22.
Mar 14 23:49:35 node195 sshd[4763]: Server listening on :: port 22.
Mar 14 23:49:35 node195 systemd[1]: Started OpenSSH server daemon.
重启sshd服务正常: systemctl restart sshd.service
SFTP连接方式: sftp sylrmpxd@172.16.4.195
账号: sylrmpxd 密码: xxxxxxxx
注意: 请勿关闭当前会话, 并尝试重新打一个新的客户端, 确认是否可远程访问, 如遇到拒绝访问, 请及时检查并查看/etc/ssh/sshd_config
[root@node195 component]# sftp sylrmpxd@172.16.4.195
sylrmpxd@172.16.4.195's password: 
Connected to 172.16.4.195.
sftp> ls /
/asset          /vulnerability  
sftp>  ^D
[root@node195 component]#
```

- 检查是否安装成功、启动成功
  - 【命令行执行】**netstat -nltp**

```bash
[root@node01 component]# netstat -nltp
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       
tcp        0      0 172.16.3.28:9000        0.0.0.0:*               LISTEN        
tcp        0      0 172.16.3.28:9001        0.0.0.0:*               LISTEN     
tcp        0      0 172.16.3.28:6379        0.0.0.0:*               LISTEN     
tcp6       0      0 :::3306                 :::*                    LISTEN           
tcp6       0      0 172.16.3.28:9200        :::*                    LISTEN           
tcp6       0      0 172.16.3.28:9300        :::*                    LISTEN    
tcp6       0      0 172.16.3.28:9092        :::*                    LISTEN
tcp6       0      0 :::2181                 :::*                    LISTEN      

```

- 服务端口及目录

| 服务名称      | 端口      | 配置文件目录                                                 | 日志文件目录                                                 | 数据目录                        |
| ------------- | --------- | ------------------------------------------------------------ | ------------------------------------------------------------ | ------------------------------- |
| zookeeper     | 2181      | /opt/component/zookeeper/conf/zoo.cfg                        | /opt/logs/zookeeper/zookeeper.out                            | /opt/storage/zookeeper/data     |
| kafka         | 9092      | /opt/component/kafka/config/server.properties                | /opt/logs/kafka/9092/server.log                              | /opt/storage/kafka/9092         |
| minio         | 9000/9001 | /opt/config/minio/minio                                      | /opt/logs/minio/minio.log                                    | /opt/storage/minio/data         |
| nacos         | 8848      | /opt/config/nacos/8848/application.properties                | /opt/component/nacos/logs/start.log                          |                                 |
| mysql         | 3306      | /etc/my.cnf                                                  | /opt/storage/mysql/data/33.6.err                             | /opt/storage/mysql              |
| redis         | 6379      | /opt/config/redis/redis_6379.conf                            | /opt/logs/redis/redis_6379.log                               | /opt/storage/redis              |
| elasticsearch | 9200/9300 | /opt/config/elasticsearch/9200/elasticsearch.yml /opt/config/elasticsearch/9200/jvm.options | /opt/logs/elasticsearch/9200/elasticsearch.log               | /opt/storage/elasticsearch/9200 |
| nginx         | 80/443    | /opt/component/nginx/http-conf-nginx/nginx-master.conf       | /opt/component/nginx/logs/access.log /opt/component/nginx/logs/error.log |                                 |

- 故障排除

​        在安装、日常运行过程中，如遇到服务启动不成功、运行故障等需要对服务进行排查时，可结合上述配置信息进行综合排查，例如检查端口是否正常 `netstat -nltp`; 检查执行日志、检查软件配置文件等

- 重新安装

​        如遇到特殊原因需要重复执行安装操作, 例如安装后启动失败, 配置文件配置错误等，需要检查服务是否在运行，如正在运行需要先停止服务，然后删除安装目录`/opt/component`/下对应的软件符号链接及相关目录, 然后重新执行`/opt/install/manual/component/setup.sh`进行重新安装

- SFTP安装

  在安装SFTP时请仔细查看安装日志并执行, 安装完毕后, 无论是否提示安装成功或者不成功, 请勿关闭当前会话, 并尝试重新打一个新的客户端, 确认是否可远程访问, 如遇到拒绝访问, 请及时检查并查

### 4.1.2、中间件、数据库状态

| 服务名称      | 启动命令                       |
| ------------- | ------------------------------ |
| zookeeper     | systemctl status zookeeper     |
| kafka         | systemctl status kafka         |
| minio         | systemctl status minio         |
| nacos         | systemctl status nacos         |
| mysql         | service mysql status           |
| redis         | service redis_6379 status      |
| elasticsearch | systemctl status elasticsearch |
| nginx         | systemctl status nginx         |

### 4.1.3、中间件、数据库启动

| 服务名称      | 启动命令                      |
| ------------- | ----------------------------- |
| zookeeper     | systemctl start zookeeper     |
| kafka         | systemctl start kafka         |
| minio         | systemctl start minio         |
| nacos         | systemctl start nacos         |
| mysql         | service mysql start           |
| redis         | service redis_6379 start      |
| elasticsearch | systemctl start elasticsearch |
| nginx         | systemctl start nginx         |

### 4.1.4、中间件、数据库停止

| 服务名称      | 启动命令                     |
| ------------- | ---------------------------- |
| zookeeper     | systemctl stop zookeeper     |
| kafka         | systemctl stop kafka         |
| minio         | systemctl stop minio         |
| nacos         | systemctl stop nacos         |
| mysql         | service mysql stop           |
| redis         | service redis_6379 stop      |
| elasticsearch | systemctl stop elasticsearch |
| nginx         | systemctl stop nginx         |

### 4.1.5、中间件、数据库重启

| 服务名称      | 启动命令                        |
| ------------- | ------------------------------- |
| zookeeper     | systemctl restart zookeeper     |
| kafka         | systemctl restart kafka         |
| minio         | systemctl restart minio         |
| nacos         | systemctl restart nacos         |
| mysql         | service mysql restart           |
| redis         | service redis_6379 restart      |
| elasticsearch | systemctl restart elasticsearch |
| nginx         | systemctl restart nginx         |

### 4.1.6、mysql数据导入

- 【命令行执行】**/opt/install/manual/mysql/setup.sh**

- 示例

```bash
[root@node195 ~]# /opt/install/manual/mysql/setup.sh
1. [01.import.sh]			2. [02.export.sh]		3. [03.export-data.sh]
4. [04.export-table.sh]   
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
available command /usr/local/bin/mysql
available command /usr/local/bin/mysqldump
----------------------------------------------------------------------------
INFO: [172.16.4.195|3306|secure][import -> /opt/install/templates/backend_local/mysql]
----------------------------------------------------------------------------
警告: 导入操作将会替换现有数据库的表和数据, [继续请输入:1|y|yes|true]1
1. [alarm_model]		2. [asset_atom]		3. [asset_brace]            
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]

```



### 4.1.7、mysql数据导出

- 【命令行执行】**/opt/install/manual/mysql/setup.sh**

- 示例

```properties
[root@node195 ~]# /opt/install/manual/mysql/setup.sh
1. [01.import.sh]			2. [02.export.sh]		3. [03.export-data.sh]
4. [04.export-table.sh]                              
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:2
available command /usr/local/bin/mysql
available command /usr/local/bin/mysqldump
----------------------------------------------------------------------------
INFO: [172.16.3.28|3306|secure][export -> /opt/storage/mysql/dump/172.16.3.28/20240302110034]
----------------------------------------------------------------------------
mysql: [Warning] Using a password on the command line interface can be insecure.
----------------------------------------------------------------------------
1. [alarm_model]		2. [asset_atom]		3. [asset_brace]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
mysqldump: [Warning] Using a password on the command line interface can be insecure.
export  8KB     /opt/storage/mysql/dump/172.16.3.28/20240302110034/asset_atom.sql.gz
----------------------------------------------------------------------------
FINISH  8KB                     
[root@node01 ~]# 

```

### 4.1.8、发布nacos配置

- 【命令行执行】**/opt/install/manual/nacos/setup.sh**

- 示例：

```properties
[root@node01 nacos]# /opt/install/manual/nacos/setup.sh 
1. [01.compile.sh]		2. [02.namespace.sh]		3. [03.publish.sh]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
1. [alarm-model.yml]     2. [asset-atom.yml]     	3. [asset-brace.yml]                 
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1
----------------------------------------------------------------------------
INPUT   /opt/install/templates/backend_local/nacos/asset-atom.yml
OUTPUT  /opt/storage/nacos/config/asset-atom.yml
----------------------------------------------------------------------------
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0] 

[root@node01 nacos]# /opt/install/manual/nacos/setup.sh 
1. [01.compile.sh]		2. [02.namespace.sh]		3. [03.publish.sh]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:2

已选择序号: [2]
选项  				值
----------------------------------------------------------------------------
VERSION             3.0
NACOS_HOST          172.16.3.33
NACOS_PORT          8848
NACOS_NAMESPACE     ESMP
tempLog: /opt/storage/nacos/publish/20240301175659
----------------------------------------------------------------------------
NAMESPACE   ESMP    true
----------------------------------------------------------------------------
RESULT  TOTAL:1         SUCCESS:1       FAILURE:0       
[root@node01 nacos]# 

[root@node01 nacos]# /opt/install/manual/nacos/setup.sh 
1. [01.compile.sh]		2. [02.namespace.sh]		3. [03.publish.sh]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:3

已选择序号: [3]
1. [alarm-model.yml]     2. [asset-atom.yml]     	3. [asset-brace.yml]                 
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1
TEMPLOG: /opt/storage/nacos/publish/20240301180011
----------------------------------------------------------------------------
ENCODE  /opt/storage/nacos/config/alarm-model.yml
PUBLISH /opt/storage/nacos/config/alarm-model.yml                true
----------------------------------------------------------------------------
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0]     
[root@node01 nacos]# 

```

### 4.1.9、微服务软件安装

- 【命令行执行】**/opt/install/manual/backend/setup.sh**

- 示例

```properties
[root@node01 backend]# /opt/install/manual/backend/setup.sh
开始执行安装过程:
----------------------------------------------------------------------------
VERSION             3.0
SOFTWARE_LOCAL_DIR  /opt/resources/java-jars
INSTALL_DIR         /opt/backend
----------------------------------------------------------------------------
1. [alarm-model-3.0.1.jar]	2. [asset-atom-3.0.jar]			3. [asset-brace-3.0.1.jar]
4. [asset-brain-3.0.1.jar]	5. [asset-detection-3.0.jar]	6. [asset-pool-3.0.jar]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
----------------------------------------------------------------------------
ACTION  SOURCE                                                          DESTINATION     
INSTALL /opt/resources/java-jars/alarm-model-3.0.1.jar                  /opt/backend/alarm-model/alarm-model-3.0.1.jar
----------------------------------------------------------------------------
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0]     
[root@node01 ~]# 

```

### 4.1.10、微服务软件启动

- 【命令行执行】**/opt/install/manual/backend/startup.sh**

- 示例

```properties
[root@node01 backend]# /opt/install/manual/backend/startup.sh
开始执行启动过程:
----------------------------------------------------------------------------
INFO : [VERSION -> 3.0][DIR -> /opt/backend]
JAVA : [AGENT -> ][ARGS -> ]
NACOS: [172.16.3.33|8848|ESMP|DEV]
----------------------------------------------------------------------------
1. [alarm-model-3.0.1.jar]	2. [asset-atom-3.0.jar]			3. [asset-brace-3.0.1.jar]
4. [asset-brain-3.0.1.jar]	5. [asset-detection-3.0.jar]	6. [asset-pool-3.0.jar]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
----------------------------------------------------------------------------
当前文件    /opt/backend/alarm-model/alarm-model-3.0.1.jar
----------------------------------------------------------------------------
启动服务    [54370]alarm-model-3.0.1.jar                     SUCCESS                    
=========================================================================================
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0]     NOT-SURE:[0]    
您在 /var/spool/mail/root 中有邮件
[root@node01 backend]# 

```

### 4.1.11、微服务软件重启

- 【命令行执行】**/opt/install/manual/backend/startup.sh -o 1**
- 示例

```bash
[root@node01 backend]# /opt/install/manual/backend/startup.sh -o 1
开始执行重启过程:
----------------------------------------------------------------------------
INFO : [VERSION -> 3.0][DIR -> /opt/backend]
JAVA : [AGENT -> ][ARGS -> ]
NACOS: [172.16.3.33|8848|ESMP|DEV]
----------------------------------------------------------------------------
1. [alarm-model-3.0.1.jar]	2. [asset-atom-3.0.jar]			3. [asset-brace-3.0.1.jar]
4. [asset-brain-3.0.1.jar]	5. [asset-detection-3.0.jar]	6. [asset-pool-3.0.jar]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
----------------------------------------------------------------------------
当前文件    /opt/backend/alarm-model/alarm-model-3.0.1.jar
----------------------------------------------------------------------------
重启服务    [54370]alarm-model-3.0.1.jar                     SUCCESS                    
=========================================================================================
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0]     NOT-SURE:[0]    
您在 /var/spool/mail/root 中有邮件
[root@node01 backend]# 
```

### 4.1.12、微服务软件停止

- 【命令行执行】**/opt/install/manual/backend/startup.sh -o 2**
- 示例

```bash
[root@node01 backend]# /opt/install/manual/backend/startup.sh -o 2
开始执行停止过程:
----------------------------------------------------------------------------
INFO : [VERSION -> 3.0][DIR -> /opt/backend]
JAVA : [AGENT -> ][ARGS -> ]
NACOS: [172.16.3.33|8848|ESMP|DEV]
----------------------------------------------------------------------------
1. [alarm-model-3.0.1.jar]	2. [asset-atom-3.0.jar]			3. [asset-brace-3.0.1.jar]
4. [asset-brain-3.0.1.jar]	5. [asset-detection-3.0.jar]	6. [asset-pool-3.0.jar]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
----------------------------------------------------------------------------
当前文件    /opt/backend/alarm-model/alarm-model-3.0.1.jar
发送终止信号 [kill 23598]
等待资源释放 [23598 alarm-model-3.0.1.jar]                     SUCCESS                    
=========================================================================================
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0]     NOT-SURE:[0]    
您在 /var/spool/mail/root 中有邮件
[root@node01 backend]# 
```

### 4.1.13、微服务软件状态

- 【命令行执行】**/opt/install/manual/backend/startup.sh -o 3**
- 示例

```bash
[root@node01 backend]# /opt/install/manual/backend/startup.sh -o 3
开始执行停止过程:
----------------------------------------------------------------------------
INFO : [VERSION -> 3.0][DIR -> /opt/backend]
JAVA : [AGENT -> ][ARGS -> ]
NACOS: [172.16.3.33|8848|ESMP|DEV]
----------------------------------------------------------------------------
1. [alarm-model-3.0.1.jar]	2. [asset-atom-3.0.jar]			3. [asset-brace-3.0.1.jar]
4. [asset-brain-3.0.1.jar]	5. [asset-detection-3.0.jar]	6. [asset-pool-3.0.jar]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1 2

已选择序号: [1]
----------------------------------------------------------------------------
当前文件    /opt/backend/alarm-model/alarm-model-3.0.1.jar
当前状态    没有正在运行的服务: [alarm-model]
----------------------------------------------------------------------------
当前文件    /opt/backend/clover/clover-3.0.11.jar
当前状态    正在运行: [ 18329 root     /usr/java/default/bin/java -server -Xms256m -Xmx256m -Xmn128m -XX:MetaspaceSize=128m -XX:MaxMetaspaceSize=340m -XX:-OmitStackTraceInFastThrow -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=/opt/backend/clover/logs/java-heapdump.hprof -XX:-UseLargePages -XX:LargePageSizeInBytes=2m -Xloggc:/opt/backend/clover/logs/server-gc.log -verbose:gc -XX:+PrintGCDetails -XX:+PrintGCDateStamps -XX:+PrintGCTimeStamps -XX:+UseGCLogFileRotation -XX:NumberOfGCLogFiles=10 -XX:GCLogFileSize=100M -Dspring.application.product=ESMP -Dspring.application.name=clover -Dspring.application.env=DEV -Dspring.application.nacos=172.16.3.33:8848 -jar /opt/backend/asset-atom/asset-atom-3.0.jar]
----------------------------------------------------------------------------
TOTAL:[2]       SUCCESS:[2]     FAILURE:[0]     NOT-SURE:[0] 
[root@node01 backend]# 
```



### 4.1.14、微服务软件升级

- 【命令行执行】**/opt/install/manual/backend/update.sh**
- 前置条件：把升级jar文件上传到/opt/resources/java-jars中, 如已存在，可直接覆盖
- 支持自定义升级jar包文件目录(以/tmp为例)：
  - 【命令行执行】**/opt/install/manual/backend/update.sh -s /tmp** 
  - 前置条件：把升级jar文件上传到/tmp目录中
- 示例

```properties
[root@node01 backend]# ls /tmp/*.jar
/tmp/alarm-model-3.0.jar
[root@node01 backend]# /opt/install/manual/backend/update.sh
USAGE OPTION: ./update.sh [-d install directory] [-s source directory] [-v software version]
----------------------------------------------------------------------------
VERSION             3.0
SOFTWARE_LOCAL_DIR  /opt/resources/java-jars
INSTALL_DIR         /opt/backend
----------------------------------------------------------------------------
1. [alarm-model-3.0.1.jar]	2. [asset-atom-3.0.jar]			3. [asset-brace-3.0.1.jar]
4. [asset-brain-3.0.1.jar]	5. [asset-detection-3.0.jar]	6. [asset-pool-3.0.jar]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
----------------------------------------------------------------------------
ACTION  SOURCE                                                          DESTINATION     
BACKUP  /opt/backend/alarm-model/alarm-model-3.0.1.jar                  /opt/backend_backup/alarm-model/alarm-model-3.0.1-20240302110710.jar
UPDATE  /opt/resources/java-jars/alarm-model-3.0.1.jar                  /opt/backend/alarm-model/alarm-model-3.0.1.jar
----------------------------------------------------------------------------
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0]     
[root@node01 backend]# 

```

### 4.1.15、前端软件安装

- 【命令行执行】**/opt/install/manual/frontend/setup.sh**

- 示例

```properties
[root@node4163 ~]# /opt/install/manual/frontend/setup.sh 
1. [01.statics.sh]		2. [02.nginx.sh]		3. [03.nginx-minio.sh]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1 2

已选择序号: [1 2]
USAGE OPTION: /opt/install/manual/frontend/01.statics.sh [-d install directory] [-s source directory]
----------------------------------------------------------------------------
VERSION             3.0
SRC_DIR             /opt/resources/statics
DEST_DIR            /opt/frontend
mkdir: 已创建目录 "/opt/frontend"
----------------------------------------------------------------------------
OPT     SRC                                                             DST             
DP      /opt/resources/statics/page_vuln.tar.gz                         /opt/frontend/page_vuln
/opt/frontend/page_vuln/master/conf/index-online.js
OUTPUT  /opt/frontend/page_vuln/master/conf/index-online.js
/opt/frontend/page_vuln/master/conf/index-online-qualify.js
OUTPUT  /opt/frontend/page_vuln/master/conf/index-online-qualify.js
----------------------------------------------------------------------------
RESULT  TOTAL:1         SUCCESS:1       FAILURE:0       
"/opt/component/nginx" -> "/opt/component/nginx-1.22.1"
解压安装文件: nginx-1.22.1.tar.gz -> /opt/component/nginx
OUTPUT  /opt/component/nginx/conf/http-conf-nginx/nginx-master.conf
OUTPUT  /opt/component/nginx/conf/https-conf-nginx/nginx-master.conf
设置启动脚本: /usr/lib/systemd/system/nginx.service
设置随机启动: systemctl enable nginx.service
启动服务: systemctl start nginx.service
运维指令: systemctl start|stop|restart nginx
[root@node4163 ~]# 

```

## 4.2、集群安装

### 4.2.1、免密登录设置

- 【命令行执行】**/opt/install/manual/playbook/ssh.sh -h**
- 【命令行执行】**/opt/install/manual/playbook/ssh.sh** 

```bash
[root@node195 playbook]# /opt/install/manual/playbook/ssh.sh -h
-----------------------------------------------------------------------------
USAGE : ./ssh.sh [-h | -n]
        [ h 帮助 ]
        [ n 自定义免密登录的IP地址列表, 多个地址使用空格隔开 ]
-----------------------------------------------------------------------------
[root@node01 playbook]# /opt/install/manual/playbook/ssh.sh 
正在设置主机[172.16.3.33]免密码登录
Generating public/private rsa key pair.
id_rsa already exists.
Overwrite (y/n)? y
Your identification has been saved in id_rsa.
Your public key has been saved in id_rsa.pub.
The key fingerprint is:
SHA256:9kPQczssXl16Ffelwzreg96zN3NO22jo9EQKOZcgaqw root@node01
The key's randomart image is:
+---[RSA 2048]----+
|               .o|
|         .   . .=|
|        o + . + +|
|     . . o * = +.|
|      + S * X + .|
|     o . + B B . |
|    E     + =.+ .|
|           +.+o*=|
|           .o.=**|
+----[SHA256]-----+
请输入主机登录账号[root]:
The authenticity of host '172.16.3.33 (172.16.3.33)' can't be established.
ECDSA key fingerprint is SHA256:3NFm1e8UBon+bLGHecy52a9xOxs5bp4IzUSuM8hxG94.
ECDSA key fingerprint is MD5:91:f1:d1:38:9a:99:23:30:b4:24:f8:d2:df:24:d8:e0.
Are you sure you want to continue connecting (yes/no)? yes
Warning: Permanently added '172.16.3.33' (ECDSA) to the list of known hosts.
root@172.16.3.33's password: 
[root@node01 playbook]# ssh 172.16.3.33
Last login: Mon Sep  4 10:13:28 2023 from 172.18.0.3
[root@localhost ~]# 

```

### 4.2.2、公共组件安装

- 【命令行执行】**/opt/install/manual/playbook/component.sh -i**

```bash
## USAGE OPTION: /opt/install/manual/playbook/component.sh [-i install] [-e remove] [-t start] [-p stop] [-d disable] [-en enable]
[root@node01 playbook]# /opt/install/manual/playbook/component.sh -i
----------------------------------------------------------------------------
1. [jdk]			2. [zookeeper]			3. [kafka]
4. [elasticsearch]	5. [mysql]				6. [redis]
7. [nacos]			8. [minio]				9. [sftp]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
----------------------------------------------------------------------------
【START】【LOCAL-HOST-172.16.3.28】【/opt/install/manual/component/01.jdk.sh】【-i】
----------------------------------------------------------------------------
"/opt/resources/binary/jdk1.8.0_341.tar.gz" -> "/tmp/resources/binary/jdk1.8.0_341.tar.gz"
"/opt/component/jdk" -> "/opt/component/jdk1.8.0_341"
解压安装文件: jdk1.8.0_341.tar.gz -> /opt/component/jdk
安装JDK
"/usr/java/latest/jdk" -> "/opt/component/jdk"
"/usr/java/default/latest" -> "/usr/java/latest"
修改JAVA_HOME -> export JAVA_HOME=/usr/java/default
安装JDK完成
----------------------------------------------------------------------------
【FINISH】【LOCAL-HOST-172.16.3.28】【/opt/install/manual/component/01.jdk.sh】【-i】
----------------------------------------------------------------------------
----------------------------------------------------------------------------
【START】【REMOTE-HOST-172.16.3.29】【/opt/install/manual/component/01.jdk.sh】【-i】
----------------------------------------------------------------------------

[root@node01 ~]# 

```

### 4.2.3、java程序安装

- 【命令行执行】**/opt/install/manual/playbook/bakcend.sh  -i**

```bash
[root@node4163 ~]# /opt/install/manual/playbook/backend.sh -i
1. [clover]				2. [asset-brace]		3. [mint]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:2

已选择序号: [5]
"/opt/resources/java-jars/asset-brace-3.0.1.jar" -> "/tmp/resources/java-jars/asset-brace-3.0.1.jar"
----------------------------------------------------------------------------
VERSION             3.0
SOFTWARE_LOCAL_DIR  /tmp/resources/java-jars
INSTALL_DIR         /opt/backend
----------------------------------------------------------------------------
1. [asset-brace-3.0.1.jar]                 
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:0

已选择序号: [0]
----------------------------------------------------------------------------
ACTION  SOURCE                                                          DESTINATION     
BACKUP  /opt/backend/asset-brace/asset-brace-3.0.1.jar                  /opt/backend/asset-brace/asset-brace-3.0.1-20240302113317.jar
UPDATE  /tmp/resources/java-jars/asset-brace-3.0.1.jar                  /opt/backend/asset-brace/asset-brace-3.0.1.jar
----------------------------------------------------------------------------
TOTAL:[1]       SUCCESS:[1]     FAILURE:[0]     
----------------------------------------------------------------------------
【FINISH】【LOCAL-HOST-172.16.3.28】【/opt/install/manual/backend/setup.sh】
----------------------------------------------------------------------------
您在 /var/spool/mail/root 中有新邮件
[root@node01 ~]# 

```

### 4.2.4、前端程序安装

- 【命令行执行】**/opt/install/manual/playbook/frontend.sh -i**

```bash
[root@node01 ~]# /opt/install/manual/playbook/frontend.sh -i
----------------------------------------------------------------------------
1. [page_vuln]					2. [nginx]
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:1

已选择序号: [1]
----------------------------------------------------------------------------
【START】【LOCAL-HOST-172.16.3.28】【/opt/install/manual/frontend/01.page_vuln.sh】【-i】
----------------------------------------------------------------------------
"/opt/resources/statics/page_vuln_1.1.0.tar.gz" -> "/tmp/resources/statics/page_vuln_1.1.0.tar.gz"
/opt/install/manual/playbook/frontend.sh:行110: /opt/install/manual/frontend/01.page_vuln.sh: 没有那个文件或目录
----------------------------------------------------------------------------
【FINISH】【LOCAL-HOST-172.16.3.28】【/opt/install/manual/frontend/01.page_vuln.sh】【-i】
----------------------------------------------------------------------------
您在 /var/spool/mail/root 中有邮件
[root@node01 ~]# 

[root@node01 ~]# /opt/install/manual/playbook/frontend.sh -i
----------------------------------------------------------------------------
1. [page_vuln]					2. [nginx]                                           
----------------------------------------------------------------------------
请输入序号 [0-选择全部]:2

已选择序号: [2]
----------------------------------------------------------------------------
【START】【LOCAL-HOST-172.16.3.28】【/opt/install/manual/frontend/02.nginx.sh】【-i】
----------------------------------------------------------------------------
cp: 无法获取"/opt/resources/statics/nginx*.tar.gz" 的文件状态(stat): 没有那个文件或目录
"/opt/component/nginx" -> "/opt/component/nginx-1.22.1"
解压安装文件: nginx-1.22.1.tar.gz -> /opt/component/nginx
mkdir: 已创建目录 "/opt/component/nginx/conf/http-conf-nginx"
mkdir: 已创建目录 "/opt/component/nginx/conf/https-conf-nginx"
OUTPUT  /opt/component/nginx/conf/http-conf-nginx/nginx-master.conf
OUTPUT  /opt/component/nginx/conf/https-conf-nginx/nginx-master.conf
设置启动脚本: /usr/lib/systemd/system/nginx.service
设置随机启动: systemctl enable nginx.service
启动服务: systemctl start nginx.service
运维指令: systemctl start|stop|restart nginx
【FINISH】【LOCAL-HOST-172.16.3.28】【/opt/install/manual/frontend/02.nginx.sh】【-i】
----------------------------------------------------------------------------
[root@node01 ~]# 

```



## 4.1x、常用工具软链接设置（可选）

V1.5.6 推荐 `./playbook/backend.sh -ds` 或 `backend/daemon-startup.sh` 做日常启停；以下为可选软链。

```bash
ln -s /opt/install/manual/backend/startup.sh /usr/local/bin/backend-start   # 传统方式
ln -s /opt/install/manual/backend/setup.sh /usr/local/bin/backend-setup
# systemd 启停见 backend/daemon-startup.sh，无需软链
```

# 5、FAQ

## 5.1、组件随机启动问题

V1.5.6 已通过 `mysql.service` → `wait-mysql.sh` → `nacos.service` 依赖链、后端 `java_app-*.service` + `wait-middleware.sh` 及错峰启动解决。完整说明见 [manual/README.md](../../../manual/README.md) §4.2.5、§5.1。

**简要排查：** `systemctl status mysql nacos java_app-<服务名>`；保证 MySQL 正常后 `systemctl restart nacos`；日常启停用 `backend/daemon-startup.sh` 或 `playbook/backend.sh -ds`。

## 5.2、minio集群部署问题

  河北省集群服务器磁盘挂载到网络文件夹, 属共享云盘类型, minio会识别为同一个存储硬件, 不允许

## 5.3、minio配置集群, 使用nginx反向代理集群

```nginx
    upstream minio {
        server 10.228.199.11:9000 fail_timeout=10s max_fails=2 weight=1;
        server 10.228.199.12:9000 fail_timeout=10s max_fails=2 weight=1;
        server 10.228.199.13:9000 fail_timeout=10s max_fails=2 weight=1;
    }

    upstream minio-console {
        server 10.228.199.11:9001 fail_timeout=10s max_fails=2 weight=1;
        server 10.228.199.12:9001 fail_timeout=10s max_fails=2 weight=1;
        server 10.228.199.13:9001 fail_timeout=10s max_fails=2 weight=1;
    }

    server {
        listen       59001;
        server_name  _;
        location / {
                proxy_pass http://minio-console;
                proxy_set_header X-Real-IP $remote_addr;
                proxy_set_header X-Forwarded-for $proxy_add_x_forwarded_for;
                proxy_set_header X-Forwarded-Proto $remote_addr;
        }
    }

```

## 5.4、漏洞对外接口程序nginx反向代理

- 外部请求漏洞平台接口反向代理配置

```nginx
    upstream micro-service-leak-inter {
        server 10.228.199.9:9443 fail_timeout=10s max_fails=2 weight=1;
    }

   server {
        listen	9443;
        server_name  _;
        location / {
                proxy_pass http://micro-service-leak-inter;
                proxy_set_header X-Real-IP $remote_addr;
                proxy_set_header X-Forwarded-for $proxy_add_x_forwarded_for;
                proxy_set_header X-Forwarded-Proto $remote_addr;
        }
   }

```

- 外部请求反向代理(策略不允许的情况), 不成熟, 未验证

```nginx
    upstream mit-vuln-report-api {
        server 10.186.108.31:9443 fail_timeout=10s max_fails=2 weight=1;
    }
   
   server {
        listen	59443;
        server_name  _;
        location / {
                proxy_pass https://mit-vuln-report;
                proxy_set_header X-Real-IP $remote_addr;
                proxy_set_header X-Forwarded-for $proxy_add_x_forwarded_for;
                proxy_set_header X-Forwarded-Proto $remote_addr;
        }
   }

```

## 5.5、nacos代理

```nginx
    upstream nacos_server {
        server 10.228.199.11:8848 fail_timeout=10s max_fails=1 weight=1;
        server 10.228.199.12:8848 fail_timeout=10s max_fails=1 weight=1;
        server 10.228.199.13:8848 fail_timeout=10s max_fails=1 weight=1;
    }

    server {
        listen       58848;
        server_name  _;
        location / {
                proxy_pass http://nacos_server;
                proxy_set_header X-Real-IP $remote_addr;
                proxy_set_header X-Forwarded-for $proxy_add_x_forwarded_for;
                proxy_set_header X-Forwarded-Proto $remote_addr;
                proxy_set_header Host $http_host;
        }
    }
```

## 5.6、too many files open

- 后端java服务网络连接异常, 查看日志后发现报错too many open files，这个问题的复现需要周期

  > 设置的前提, 参考本文档 `优化 /etc/security/limits.conf`, 检查文件的设置, 如果未设置, 需要正确设置
  >
  > 在线问题排查: 针对某个进程进行检查 `Max open files`参数, 找到进程pid, cat /proc/pid/limits查看状态

## 5.7、nmap安装

- 在openeuler-22.03操作系统安装nmap遇到的问题

```shell
[root@localhost rpm]# rpm -ivh nmap-7.92-1.x86_64.rpm
error: Failed dependencies:
        python >= 2.4 is needed by nmap-2:7.92-1.x86_64
```

- 问题排查及解决方案

  以确定是RPM包管理器在安装Nmap时做依赖检查时报错,它检测到系统没有满足Nmap要求的Python 2.4或更高版本。
  但是系统中已经安装了Python 2.7,所以这里明显是RPM的依赖检测逻辑出了问题。
  可以尝试以下方法解决:

```shell
1、使用--nodeps选项强制安装,忽略依赖检测:
rpm -ivh --nodeps nmap-7.92-1.x86_64.rpm
2、指定RPM使用特定的Python版本来满足依赖:
rpm -ivh --define 'pyver python2.7' nmap-7.92-1.x86_64.rpm
3、尝试用yum而不是rpm来安装,它的依赖处理逻辑可能会更好
```

- 解决方式, 第一种方式

```shell
[root@localhost rpm]# rpm -ivh --nodeps nmap-7.92-1.x86_64.rpm
Verifying...                          ################################# [100%]
Preparing...                          ################################# [100%]
Updating / installing...
   1:nmap-2:7.92-1                    ################################# [100%]
[root@localhost rpm]#
```

## 5.8、OpenEuler22.03升级OpenSSH

第一次

```bash
[root@localhost ~]#cd /tmp
[root@localhost tmp]#wget https://mirrors.aliyun.com/pub/OpenBSD/OpenSSH/portable/openssh-9.7p1.tar.gz
[root@localhost tmp]#tar -zxvf openssh-9.7p1.tar.gz
[root@localhost tmp]# cd openssh-9.7p1
[root@localhost openssh-9.7p1]# ./configure  --prefix=/usr --sysconfdir=/etc/ssh --with-ssl-dir=/usr/local/ssl --with-pam && make && make install
checking for openssl... /usr/local/bin/openssl
checking for openssl/opensslv.h... yes
checking OpenSSL header version... 30200000 (OpenSSL 3.2.0 23 Nov 2023)
checking for OpenSSL_version... yes
checking whether OpenSSL's headers match the library... no
configure: error: zlib library not found
```

下载依赖包

```bash
mkdir -p /tmp/rpm
yum install --downloadonly --downloaddir=/tmp/rpm zlib-devel pam-devel openssl-devel -y
rpm -ivh zlib*.rpm
```

第二次

```bash
[root@localhost ~]#cd /tmp
[root@localhost tmp]#wget https://mirrors.aliyun.com/pub/OpenBSD/OpenSSH/portable/openssh-9.7p1.tar.gz
[root@localhost tmp]#tar -zxvf openssh-9.7p1.tar.gz
[root@localhost tmp]# cd openssh-9.7p1
[root@localhost openssh-9.7p1]# ./configure  --prefix=/usr --sysconfdir=/etc/ssh --with-ssl-dir=/usr/local/ssl --with-pam && make && make install
checking for openssl... /usr/local/bin/openssl
checking for openssl/opensslv.h... yes
checking OpenSSL header version... 30200000 (OpenSSL 3.2.0 23 Nov 2023)
checking for OpenSSL_version... yes
checking whether OpenSSL's headers match the library... no
configure: error: OpenSSL version test program failed
```

安装依赖

```
yum localinstall /tmp/rpm/*.rpm
```

第三次

```
[root@localhost openssh-9.7p1]# ./configure  --prefix=/usr --sysconfdir=/etc/ssh --with-ssl-dir=/usr/local/ssl --with-pam && make && make install
checking for openssl... /usr/local/bin/openssl
checking for openssl/opensslv.h... yes
checking OpenSSL header version... 30200000 (OpenSSL 3.2.0 23 Nov 2023)
checking for OpenSSL_version... yes
checking for OpenSSL_version_num... yes
checking OpenSSL library version... 101010df (OpenSSL 1.1.1m  14 Dec 2021)
checking whether OpenSSL's headers match the library... no
configure: error: Your OpenSSL headers do not match your
        library. Check config.log for details.
        If you are sure your installation is consistent, you can disable the check
        by running "./configure --without-openssl-header-check".
        Also see contrib/findssl.sh for help identifying header/library mismatches.
```

第四次

```
[root@localhost openssh-9.7p1]# ./configure --prefix=/usr --sysconfdir=/etc/ssh --with-ssl-dir=/usr/local/ssl --with-pam --without-openssl-header-check
configure: creating ./config.status
config.status: creating Makefile
config.status: creating buildpkg.sh
config.status: creating opensshd.init
config.status: creating openssh.xml
config.status: creating openbsd-compat/Makefile
config.status: creating openbsd-compat/regress/Makefile
config.status: creating survey.sh
config.status: creating config.h

OpenSSH has been configured with the following options:
                     User binaries: /usr/bin
                   System binaries: /usr/sbin
               Configuration files: /etc/ssh
                   Askpass program: /usr/libexec/ssh-askpass
                      Manual pages: /usr/share/man/manX
                          PID file: /var/run
  Privilege separation chroot path: /var/empty
            sshd default user PATH: /usr/bin:/bin:/usr/sbin:/sbin
                    Manpage format: doc
                       PAM support: yes
                   OSF SIA support: no
                 KerberosV support: no
                   SELinux support: no
                   libedit support: no
                   libldns support: no
  Solaris process contract support: no
           Solaris project support: no
         Solaris privilege support: no
       IP address in $DISPLAY hack: no
           Translate v4 in v6 hack: yes
                  BSD Auth support: no
              Random number source: OpenSSL internal ONLY
             Privsep sandbox style: seccomp_filter
                   PKCS#11 support: yes
                  U2F/FIDO support: yes

              Host: x86_64-pc-linux-gnu
          Compiler: cc
    Compiler flags: -g -O2 -pipe -Wno-error=format-truncation -Wall -Wextra -Wpointer-arith -Wuninitialized -Wsign-compare -Wformat-security -Wsizeof-pointer-memaccess -Wno-pointer-sign -Wno-unused-parameter -Wno-unused-result -Wimplicit-fallthrough -Wmisleading-indentation -fno-strict-aliasing -D_FORTIFY_SOURCE=2 -ftrapv -fno-builtin-memset -fstack-protector-strong -fPIE  
Preprocessor flags: -I/usr/local/ssl  -D_XOPEN_SOURCE=600 -D_BSD_SOURCE -D_DEFAULT_SOURCE -D_GNU_SOURCE
      Linker flags: -L/usr/local/ssl  -Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack -fstack-protector-strong -pie 
         Libraries: 
     +for channels: -lcrypto  -lz
         +for sshd: -lcrypt  -lpam -ldl

PAM is enabled. You may need to install a PAM control file 
for sshd, otherwise password authentication may fail. 
Example PAM control files can be found in the contrib/ 
subdirectory

[root@localhost openssh-9.7p1]# 
make
make install 
```

## 5.9 Elasticsearch快照 仓库和快照查询、删除
curl -X GET "http://172.16.3.28:9200/_snapshot/_all?pretty"

```json
[root@node01 data]# curl -X GET "http://172.16.3.28:9200/_snapshot/repo_backup_vuln/_all?pretty"
{
  "snapshots" : [
    {
      "snapshot" : "snapshot_1",
      "uuid" : "NeIqUaHPTFeOM6sP_W9lFg",
      "version_id" : 6070099,
      "version" : "6.7.0",
      "indices" : [
        "vuln_plugin_group",
        "vuln_patch",
        "vuln_plugin",
        "vuln_knowledge"
      ],
      "include_global_state" : true,
      "state" : "SUCCESS",
      "start_time" : "2022-08-15T08:46:57.666Z",
      "start_time_in_millis" : 1660553217666,
      "end_time" : "2022-08-15T08:52:10.266Z",
      "end_time_in_millis" : 1660553530266,
      "duration_in_millis" : 312600,
      "failures" : [ ],
      "shards" : {
        "total" : 20,
        "failed" : 0,
        "successful" : 20
      }
    },
    {
      "snapshot" : "snapshot_2",
      "uuid" : "XAFxFZrMSqiM1jYlNs-3Ug",
      "version_id" : 6070099,
      "version" : "6.7.0",
      "indices" : [
        "vuln_plugin_group",
        "vuln_patch",
        "vuln_plugin",
        "vuln_knowledge"
      ],
      "include_global_state" : true,
      "state" : "SUCCESS",
      "start_time" : "2022-08-16T02:43:29.644Z",
      "start_time_in_millis" : 1660617809644,
      "end_time" : "2022-08-16T02:44:00.426Z",
      "end_time_in_millis" : 1660617840426,
      "duration_in_millis" : 30782,
      "failures" : [ ],
      "shards" : {
        "total" : 20,
        "failed" : 0,
        "successful" : 20
      }
    }
  ]
}
```

curl -X DELETE "http://172.16.3.28:9200/_snapshot/repo_backup_vuln/snapshot_1"

curl -X DELETE "http://172.16.3.28:9200/_snapshot/repo_backup_vuln/snapshot_2"

```json
curl -X DELETE "http://172.16.3.28:9200/_snapshot/repo_backup_vuln/snapshot_1"
{"acknowledged":true}
curl -X DELETE "http://172.16.3.28:9200/_snapshot/repo_backup_vuln/snapshot_2"
{"acknowledged":true}
root@node01 data]# curl -X GET "http://172.16.3.28:9200/_snapshot/repo_backup_vuln/_all?pretty"
{
  "snapshots" : [ ]
}

```

curl -X DELETE "http://172.16.3.28:9200/_snapshot/repo_backup_vuln"

```json
[root@node01 data]# curl -X DELETE "http://172.16.3.28:9200/_snapshot/repo_backup_vuln"
{"acknowledged":true}
[root@node01 data]# curl -X GET "http://172.16.3.28:9200/_snapshot/_all?pretty"
{ }
```
## 5.10、Ealsticsearch语句
- 根据多个IP条件修改

```json
POST /vuln_sys/_update_by_query
{
  "query": {
    "terms": {
      "target": ["10.228.199.11", "10.228.199.12", "10.228.199.123"]
    }
  },
  "script": {
    "source": """
      ctx._source.updateTime = params.new_update_time;
      ctx._source.createTime = params.new_create_time;
    """,
    "params": {
      "new_update_time": "2024-01-19 13:43:44",
      "new_create_time": "2024-01-20 10:23:01"
    }
  }
}

```

- 无条件修改

```json
POST /vuln_sys/_update_by_query
{
  "script": {
    "source": """
      ctx._source.updateTime = params.new_update_time;
      ctx._source.createTime = params.new_create_time;
    """,
    "params": {
      "new_update_time": "2024-01-19 13:43:44",
      "new_create_time": "2024-01-20 10:23:01"
    }
  }
}
```

- 根据时间范围条件修改

```json
POST /vuln_sys/_update_by_query
{
   "query": {
        "bool": {
            "must": [
                {
                   "wildcard": {
                      "target": "10.*"
                    }
                },
                {
                    "range": {
                        "updateTime": {
                            "gte": "2024-04-01T00:00:00Z",
                            "lt": "2024-04-30T23:59:59Z"
                        }
                    
                }
            }]
        }
    }
}
{
  "query": {
    "wildcard": {
      "target": "*:*"
    }
  },
  "script": {
    "source": """
      ctx._source.updateTime = params.new_update_time;
      ctx._source.createTime = params.new_create_time;
    """,
    "params": {
      "new_update_time": "2024-01-19 13:43:44",
      "new_create_time": "2024-01-20 10:23:01"
    }
  }
}
```

## 5.11、/bin/bash^M

当执行脚本出现`/bin/bash^M: bad interpreter: No such file or directory`错误时修复方式：

【命令行执行】**find . -type f -exec sed -i 's/\r//' {} +**

# 6、Docker

- 1、安装`docker`、`docker-compose`

- 2、准备安装包

  - 2.1、上传镜像包`vuln-platform.tar.gz`，并通过`docker load -i vuln-platform.tar.gz`导入镜像包
  - 2.2、上传`compose.tar.gz`包，并通过`tar -zxf compose.tar.gz`解压，cd compose切换至docker-compose.yml文件所在目录下

- 4、修改`docker-compose.yml`中`KAFKA_CFG_ADVERTISED_LISTENERS`的IP地址修改为物理机IP

- 5、执行`docker-compose up -d`安装所有服务，通过docker-compose ps查看服务状态

- 6、其他命令：

  ```
  docker-compose logs -f xxxx	查看某个服务日志
  docker-compose stop/start xxxx	停止/启动某个服务
  docker-compose down	卸载所有服务
  ```

- 7、待所有服务都Up(healthy)后，访问：http://物理机IP/user/login

- 8、实验室版本: 

  - `Docker version 26.1.4, build 5650f9b`
  - `docker-compose version 1.29.2, build 5becea4c`

# 7、配置yum源

以下是针对不同Linux发行版配置阿里云Yum源的步骤。我们将以CentOS 7为例，介绍如何配置阿里云Yum源。

1. 备份原有Yum源配置文件
    在修改任何配置之前，建议先备份原有的Yum源配置文件，以防出现问题时可以恢复。

  ```bash
  sudo cp -a /etc/yum.repos.d/CentOS-Base.repo /etc/yum.repos.d/CentOS-Base.repo.bak
  ```

2. 下载阿里云Yum源配置文件
    你可以直接从阿里云的官方镜像站下载适用于你操作系统的Yum源配置文件。对于CentOS 7，可以使用以下命令：

  ```bash
  sudo wget -O /etc/yum.repos.d/CentOS-Base.repo http://mirrors.aliyun.com/repo/Centos-7.repo
  ```

  如果未安装wget，可将如何内容上传或写入/etc/yum.repos.d/CentOS-Base.repo文件中

  ```bash
  # CentOS-Base.repo
  #
  # The mirror system uses the connecting IP address of the client and the
  # update status of each mirror to pick mirrors that are updated to and
  # geographically close to the client.  You should use this for CentOS updates
  # unless you are manually picking other mirrors.
  #
  # If the mirrorlist= does not work for you, as a fall back you can try the 
  # remarked out baseurl= line instead.
  #
  #
   
  [base]
  name=CentOS-$releasever - Base - mirrors.aliyun.com
  failovermethod=priority
  baseurl=http://mirrors.aliyun.com/centos/$releasever/os/$basearch/
          http://mirrors.aliyuncs.com/centos/$releasever/os/$basearch/
          http://mirrors.cloud.aliyuncs.com/centos/$releasever/os/$basearch/
  gpgcheck=1
  gpgkey=http://mirrors.aliyun.com/centos/RPM-GPG-KEY-CentOS-7
   
  #released updates 
  [updates]
  name=CentOS-$releasever - Updates - mirrors.aliyun.com
  failovermethod=priority
  baseurl=http://mirrors.aliyun.com/centos/$releasever/updates/$basearch/
          http://mirrors.aliyuncs.com/centos/$releasever/updates/$basearch/
          http://mirrors.cloud.aliyuncs.com/centos/$releasever/updates/$basearch/
  gpgcheck=1
  gpgkey=http://mirrors.aliyun.com/centos/RPM-GPG-KEY-CentOS-7
   
  #additional packages that may be useful
  [extras]
  name=CentOS-$releasever - Extras - mirrors.aliyun.com
  failovermethod=priority
  baseurl=http://mirrors.aliyun.com/centos/$releasever/extras/$basearch/
          http://mirrors.aliyuncs.com/centos/$releasever/extras/$basearch/
          http://mirrors.cloud.aliyuncs.com/centos/$releasever/extras/$basearch/
  gpgcheck=1
  gpgkey=http://mirrors.aliyun.com/centos/RPM-GPG-KEY-CentOS-7
   
  #additional packages that extend functionality of existing packages
  [centosplus]
  name=CentOS-$releasever - Plus - mirrors.aliyun.com
  failovermethod=priority
  baseurl=http://mirrors.aliyun.com/centos/$releasever/centosplus/$basearch/
          http://mirrors.aliyuncs.com/centos/$releasever/centosplus/$basearch/
          http://mirrors.cloud.aliyuncs.com/centos/$releasever/centosplus/$basearch/
  gpgcheck=1
  enabled=0
  gpgkey=http://mirrors.aliyun.com/centos/RPM-GPG-KEY-CentOS-7
   
  #contrib - packages by Centos Users
  [contrib]
  name=CentOS-$releasever - Contrib - mirrors.aliyun.com
  failovermethod=priority
  baseurl=http://mirrors.aliyun.com/centos/$releasever/contrib/$basearch/
          http://mirrors.aliyuncs.com/centos/$releasever/contrib/$basearch/
          http://mirrors.cloud.aliyuncs.com/centos/$releasever/contrib/$basearch/
  gpgcheck=1
  enabled=0
  gpgkey=http://mirrors.aliyun.com/centos/RPM-GPG-KEY-CentOS-7
  ```

3. 清除Yum缓存并生成新的缓存
    为了确保系统能够正确识别新的Yum源，需要清除旧的缓存并生成新的缓存。


  ```bash
  sudo yum clean all
  sudo yum makecache
  ```

4. 验证阿里云Yum源是否配置成功
    可以通过更新系统或安装一个软件包来验证阿里云Yum源是否配置成功。

  ```bash
  sudo yum update -y
  ```

5. 配置EPEL（可选）
    EPEL（Extra Packages for Enterprise Linux）是一个为RHEL及其衍生发行版（如CentOS）提供额外软件包的仓库。如果你想使用EPEL仓库，也可以将其配置为阿里云镜像。

  5.1 备份原有EPEL源配置文件

  ```bash
  sudo cp -a /etc/yum.repos.d/epel.repo /etc/yum.repos.d/epel.repo.bak
  sudo cp -a /etc/yum.repos.d/epel-testing.repo /etc/yum.repos.d/epel-testing.repo.bak
  ```

  5.2 下载阿里云EPEL源配置文件

  ```bash
  sudo wget -O /etc/yum.repos.d/epel.repo http://mirrors.aliyun.com/repo/epel-7.repo
  ```

  如果未安装wget，可将如何内容上传或写入/etc/yum.repos.d/epel.repo文件中

  ```bash
  [epel]
  name=Extra Packages for Enterprise Linux 7 - $basearch
  baseurl=http://mirrors.aliyun.com/epel/7/$basearch
  failovermethod=priority
  enabled=1
  gpgcheck=0
  gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-EPEL-7
   
  [epel-debuginfo]
  name=Extra Packages for Enterprise Linux 7 - $basearch - Debug
  baseurl=http://mirrors.aliyun.com/epel/7/$basearch/debug
  failovermethod=priority
  enabled=0
  gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-EPEL-7
  gpgcheck=0
   
  [epel-source]
  name=Extra Packages for Enterprise Linux 7 - $basearch - Source
  baseurl=http://mirrors.aliyun.com/epel/7/SRPMS
  failovermethod=priority
  enabled=0
  gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-EPEL-7
  gpgcheck=0
  ```

  5.3 清除Yum缓存并生成新的缓存

  ```bash
  sudo yum clean all
  sudo yum makecache
  ```

6. 配置其他第三方仓库（可选）
    如果你使用了其他第三方仓库（如Remi、RPM Fusion等），也可以将它们的源配置为阿里云镜像。具体步骤与上述类似，只需下载相应的阿里云镜像配置文件并替换原文件即可。

7. 注意事项
    无