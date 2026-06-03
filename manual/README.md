# 1、Manual Ops Document

<!--请按照文档章节顺序依次阅读执行-->

## 版本：V1.5.6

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
- 配置 nacos 脚本：/opt/install/manual/nacos
- 增量更新脚本：/opt/install/manual/incremental（`build-bundle.sh` / `apply-update.sh`）
- **部署前置 TUI**：/opt/install/manual/preflight.sh（环境准备 → 一键部署 → 验收）
- 轻量公共库：/opt/install/manual/lib（`lite.sh`，供 wait/check 探测脚本使用）
安装文件：
- 中间件、数据库安装文件：/opt/resources/binary
- 后端java程序安装文件：/opt/resources/java-jars
- 前端静态文件：/opt/resources/statics
```

- shell脚本部署相关的目录结构预览(文件名称仅供参考，文件版本号会随着软件更新)

```sh
/opt/install/manual/
├── preflight.sh        # 部署前置 TUI 入口
├── preflight/          # TUI 模块（ui / deploy / verify / inspect / advanced）
├── component/          # 中间件 02~09，含 service 模板、wait-mysql.sh、reload.sh
├── backend/            # setup、startup、daemon-startup、daemon-service 等
├── frontend/
├── mysql/
├── nacos/
├── playbook/           # component/backend/frontend/variables 一键入口
├── variables/          # public.conf、host-all.ini、*.conf
├── lib/                # lite.sh
├── incremental/        # 增量更新清单与打包脚本
└── preflight/          # 部署前置 TUI 模块（由 preflight.sh 加载）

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

通过 **`/opt/install/manual/playbook/variables.sh`** 设置部署所需的全部变量：本机 IP、集群节点、各组件安装节点、程序环境变量、MinIO 存储布局等。

**V1.5.6 优化要点：**

| 能力 | 说明 |
|------|------|
| 组件 IP 自动回填 | `config_component` 完成后，MySQL/Nacos/Redis/Kafka/ES/MinIO 等地址 **自动写入** `variables/*.conf`，无需逐项手填 |
| 多 IP 展示 | 已配置多个节点时，提示 `[ip1 ip2 ...]` 完整展示 |
| MinIO 存储 | `-m` 或变量向导内配置；单节点默认 `ERASURE=0`（简单模式） |
| 路径 | 使用 `${CONTROL_MANUAL_DIR}`，支持 `/opt/install-v1.5.x/manual` 等非默认目录 |

- 【命令行执行】**/opt/install/manual/playbook/variables.sh**

```bash
[root@node195 playbook]# /opt/install/manual/playbook/variables.sh
--------------------------------------------------------------------------
USAGE : ./variables.sh [-hlncvbm]
        [ h 帮助 ]
        [ l 配置本机IP地址 ]
        [ n 配置所有节点IP地址（手动输入） ]
        [ o 配置所有节点IP地址（基于 /etc/hosts） ]
        [ c 中间件、数据库节点分配 IP 地址 ]
        [ v 变量初始设置（含 MinIO 存储、自动回填地址） ]
        [ m MinIO 存储布局（纠删码 / 磁盘数 / 前缀） ]
        [ b 后端服务的节点分配（扩展分组） ]
        [ 单节点 MinIO 默认自动 ERASURE=0；强制交互: MINIO_STORAGE_INTERACTIVE=1 ]
--------------------------------------------------------------------------
```
无参数执行时将依次完成：本机 IP → 节点列表 → 组件分配 → 变量（含 MinIO 存储）→ 结束。

**变量阶段说明：** 进入 `mysql.conf` 前会先 **自动填充** 中间件地址；交互仅询问密码、端口等非地址项。MinIO 存储三变量（`MINIO_ERASURE_CODE_ENABLE`、`MINIO_DISK_MNT_NUM`、`MINIO_DISK_PREFIX`）写入 `variables/component.conf`。

### 3.2.4、部署前置控制台（preflight.sh）

> **运维操作手册**：`docs/Preflight 操作手册.md`（预检、部署、验收、日常运维）

面向 **CentOS / BC-Linux / openEuler** 等，在 SSH 终端内运行的 **纯 Bash TUI**，将首次部署收敛为三步主路径；日常巡检、日志分析、全量 Nacos/MySQL 运维等放在 **高级功能** 菜单。

```bash
/opt/install/manual/preflight.sh              # 主菜单
/opt/install/manual/preflight.sh deploy     # 快捷：一键部署
/opt/install/manual/preflight.sh verify     # 快捷：部署验收
/opt/install/manual/preflight.sh inspect    # 快捷：日常巡检
/opt/install/manual/preflight.sh advanced   # 快捷：高级功能
/opt/install/manual/preflight.sh cluster    # 快捷：多节点集群
```

| 主菜单 | 说明 |
|--------|------|
| **1 环境准备** | 单机全栈；`variables.sh`；环境检测；**[4] 多节点向导** |
| **2 一键部署** | 标准/最小（**仅本机**；多节点时会提示转 [5]） |
| **3 部署验收** | 本机端口 + systemd + wait-middleware |
| **4 高级功能** | 启停、MySQL/Nacos、巡检、日志、增量、playbook |
| **5 多节点集群** | SSH 检查 → variables 分步 → component/backend/frontend 批量安装 → 多节点验收 |

**多节点（实验）：** 依赖 `playbook/*.sh` root SSH 免密；入口 `preflight.sh cluster`。详见 `preflight/CHECKLIST.md`。

**注意：** 增量包与 preflight **均不会覆盖** 生产环境 `variables/*.conf`。

**仅更新 preflight（独立包）：**

```bash
# 构建机
cd manual/incremental && ./build-preflight-bundle.sh   # → preflight-manual-update.tgz

# 目标机
tar -xzf preflight-manual-update.tgz -C /tmp/pf-up
PUB_CONF=/opt/install/manual/variables/public.conf /tmp/pf-up/apply-update.sh
ln -sf /opt/install/manual/preflight.sh /usr/local/bin/preflight.sh
```

**首次安装一页纸：** `preflight.sh checklist` 或见 `preflight/CHECKLIST.md`。

**以下为历史交互示例（部分地址现由脚本自动填充，仅供参考）：**

```properties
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

```properties
支持的软件: jdk、zookeeper、kafka、elastic search、mysql、redis、nacos、nginx、sftp、minio
```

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

### 4.1.8、Nacos 配置（编译 / 发布 / 拉取）

- 【命令行执行】**/opt/install/manual/nacos/setup.sh**

| 脚本 | 方向 | 说明 |
|------|------|------|
| `01.compile.sh` | 模板 → 本地 | 从 `templates/backend_local/nacos` 渲染到 `/opt/storage/nacos/config` |
| `02.namespace.sh` | — | 创建命名空间 |
| `03.publish.sh` | 本地 → Nacos | 将本地 yml 发布到 Nacos |
| `04.pull.sh` | **Nacos → 本地** | 拉取当前命名空间下全部（或指定分组）配置到本地磁盘 |

**从 Nacos 拉取全部服务配置（常用）：**

```bash
# 交互菜单选 04.pull.sh
/opt/install/manual/nacos/setup.sh

# 或直接执行（默认 group=PRODUCT，输出 /opt/storage/nacos/config）
/opt/install/manual/nacos/04.pull.sh -i

# 指定命名空间、分组、输出目录
/opt/install/manual/nacos/04.pull.sh -i \
  -h 172.16.3.33 -p 8848 -n VSMP -e PRODUCT \
  -d /opt/storage/nacos/config

# 拉取命名空间下全部分组（按 group 分子目录）
/opt/install/manual/nacos/04.pull.sh -i -a -d /opt/storage/nacos/backup/$(date +%Y%m%d)
```

拉取前请确认 `variables/nacos.conf` 中 `NACOS_HOST`、`NACOS_NAMESPACE`、`NACOS_ENV`、`NACOS_USERNAME`、`NACOS_PASSWORD` 与线上一致。

- 编译 / 发布示例：

```properties
[root@node01 nacos]# /opt/install/manual/nacos/setup.sh 
1. [01.compile.sh]		2. [02.namespace.sh]		3. [03.publish.sh]		4. [04.pull.sh]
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
1. [01.compile.sh]		2. [02.namespace.sh]		3. [03.publish.sh]		4. [04.pull.sh]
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
1. [01.compile.sh]		2. [02.namespace.sh]		3. [03.publish.sh]		4. [04.pull.sh]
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

### 4.1.14、微服务软件Nacos注册状态

- 【命令行执行】**/opt/install/manual/backend/startup.sh -o 4**
- 示例

```bash
[root@node195 ~]# /opt/install/manual/backend/startup.sh -o 4
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
INFO : [VERSION -> 3.0][DIR -> /opt/backend]
JAVA : [AGENT -> ][ARGS -> ]
NACOS: [172.16.4.195|8848|VSMP|PRODUCT]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
1. [vuln-model-3.7.0.jar]                  2. [vuln-report-center-3.7.0.jar]         
3. [vuln-service-1.0.1.jar]                4. [vuln-task-center-3.6.9.jar]            
5. [vuln-verification-vpt-3.7.0.jar]       6. [vul-pass-1.0.0.jar]               
-----------------------------------------------------------------------------------------
请输入序号 [0-选择全部]:0

已选择序号: [0]
-----------------------------------------------------------------------------------------
服务已注册: [172.16.4.195:8086 | vuln-model | true]
服务已注册: [172.16.4.195:30000 | vuln-report-center | true]
服务已注册: [172.16.4.195:35001 | vuln-service | true]
服务已注册: [172.16.4.195:46797 | vuln-task-center | true]
服务已注册: [172.16.4.195:30003 | vuln-verification-vpt | true]
服务已注册: [172.16.4.195:35678 | vul-pass | true]
[root@node195 ~]# 
```



### 4.1.15、微服务软件升级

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

### 4.1.16、前端软件安装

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

安装完成后可执行 **`-en`** 设置中间件随机启动；修改 service 模板后可用各组件脚本 **`-r`** 或 **`component/reload.sh`** 重生 unit。

```bash
## USAGE: component.sh [-i install] [-e remove] [-t start] [-p stop] [-d disable] [-en enable]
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

- 【命令行执行】**/opt/install/manual/playbook/backend.sh -i**

`setup.sh` 在部署 JAR 并生成各服务 `startup.sh` 后，会 **自动生成并 enable** `java_app-<服务名>.service`（**不会自动 start**）。unit 模板见 `backend/java-app-unit.sh`。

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

### 4.2.5、随机启动（systemd）

> **运维汇总文档**：[docs/运维-中间件与后端启停手册.md](docs/运维-中间件与后端启停手册.md)（component + backend + 遗留服务）  
> **tools-agent 专题**：[docs/tools-agent-升级运维手册.md](docs/tools-agent-升级运维手册.md)

V1.5.6 起，中间件、数据库与后端 Java 微服务均支持 **开机自启（systemd enable）**，并解决随机启动时的依赖与 CPU 风暴问题。

#### 中间件 / 数据库

| 组件 | unit | 要点 |
|------|------|------|
| MySQL | `mysql.service` | systemd 包装 `/etc/init.d/mysql` |
| Nacos | `nacos.service` | `After/Requires=mysql.service`，`ExecStartPre=wait-mysql.sh` |
| 其它 | `zookeeper/kafka/...` | 各 `0x.*.sh` 安装时 `systemctl enable`；可用 `component/reload.sh` 或 `0x.*.sh -r` 重生 unit |

组件安装后设置随机启动：

```bash
cd /opt/install/manual/playbook
./component.sh -en    # 或 component/daemon-service.sh 交互维护 unit
```

**中间件日常启停（推荐）：**

```bash
./component/daemon-startup.sh              # 交互
./playbook/component.sh -ds -o 0 -s 0      # 按依赖顺序启动本机全部中间件
START_INTERVAL=10 ./component/daemon-startup.sh -o 0 -s 0
```

| 脚本 | 用途 |
|------|------|
| `component/daemon-service.sh` | 维护 unit：重新生成 / enable / disable / daemon-reload |
| `component/daemon-startup.sh` | **日常启停**（systemd + Redis init.d） |
| `playbook/component.sh -ds` | 同 `daemon-startup.sh` |
| `component/reload.sh` / `0x.*.sh -r` | 单组件重生 unit |

#### 后端 Java 微服务

| 脚本 | 用途 |
|------|------|
| `backend/setup.sh` | 部署 JAR + 生成 unit + **enable**（不 start） |
| `backend/daemon-service.sh` | 交互维护 unit：重新生成 / enable / disable / daemon-reload |
| `backend/daemon-startup.sh` | **日常启停**（`systemctl` 管理 `java_app-*.service`） |
| `backend/startup.sh` | 传统方式（直连各服务 startup.sh） |
| `playbook/backend.sh -ds` | 同 `daemon-startup.sh` |

unit 名称格式：**`java_app-<服务名>.service`**（标准服务为目录名；遗留服务为 `legacy-services.ini` 中的服务 ID，如 `tools-agent`）。勿使用 `systemctl start <服务名>`。

启动前由 **`wait-middleware.sh`** 等待 MySQL/Nacos/Redis/Kafka/ES/MinIO 就绪；支持 **`RandomizedDelaySec`** 错峰、`java-apps.slice` CPU 限流。

```bash
# 批量启动（推荐串行，减轻 CPU）
cd /opt/install/manual/backend
START_MODE=serial START_INTERVAL=15 ./daemon-startup.sh -o 0 -s 0

# 或通过 playbook
./playbook/backend.sh -ds -o 0 -s 0
```

#### 遗留后端（start.sh，非 setup.sh 生成）

> **运维完整步骤**见：[docs/tools-agent-升级运维手册.md](docs/tools-agent-升级运维手册.md)

部分旧版服务（如 **tools-agent**）目录内只有 **`start.sh`**，没有标准 **`startup.sh`**，且可能依赖其它后端（如 **tools-admin**）。V1.5.6+ 通过遗留服务机制接入随机启动：

| 文件 | 用途 |
|------|------|
| `backend/legacy-services.ini` | 配置：服务ID、目录、JAR 匹配串、依赖服务 |
| `backend/legacy-enable.sh` | 安装 `startup.sh` 包装器，可选 `--unit` 生成并 enable unit |
| `backend/wait-backend-service.sh` | unit `ExecStartPre` 等待依赖进程就绪 |

**推荐落地方案（一键脚本，每步有回显）：**

```bash
cd /opt/install/manual/backend
chmod +x tools-agent-install.sh legacy/tools-agent-bootstrap.sh

# 傻瓜式一键（默认含随机启动 enable）
./tools-agent-install.sh

# 目标目录已存在、需整目录重拷时
./tools-agent-install.sh --force

# 编辑本地配置后重启
vi /opt/backend/tools-agent/config/application.yml
cd /opt/backend/tools-agent && ./start.sh restart -q

# 日常启停（列表显示 tools-agent [legacy]，自动跳过 Nacos 校验）
./daemon-startup.sh
```

| 步骤 | 说明 |
|------|------|
| 拷贝 | `/opt/backend/tools-agent-1.0-SNAPSHOT` → `/opt/backend/tools-agent` |
| JAR | `lib/tools-agent-1.0-SNAPSHOT.jar` 重命名为 `lib/tools-agent-1.0.jar` |
| 配置 | JAR 内 `application.yml` → `config/application.yml`，并自动将 `tools-agent-1.0-SNAPSHOT` 改为 `tools-agent` |
| 启动 | `start.sh` 使用 `--spring.config.additional-location=file:.../config/application.yml` |
| 随机启动 | `legacy-services.ini` 目录为 `tools-agent`；`legacy-enable.sh tools-agent --unit` |

脚本自动步骤：检查源 → 拷贝 → JAR 改名 → 提取 yml → 安装 start.sh → legacy-enable → enable `java_app-tools-agent.service`。

仅装目录、不要随机启动时：`./tools-agent-install.sh --no-unit`

unit 名称：**`java_app-tools-agent.service`**。  
依赖 **tools-admin**（`After/Wants` + `wait-backend-service.sh`）。**不注册 Nacos**（ini 中 `skip_nacos`）。

新增其它遗留服务：在 `legacy-services.ini` 追加一行后执行 `legacy-enable.sh <服务ID> --unit`。

环境变量见 `variables/backend.conf`（`JAVA_APP_RANDOMIZED_DELAY_SEC`、`JAVA_START_WAIT_MAX` 等）。

#### 依赖脚本（不拷贝到 /usr/local/bin）

路径以 **`variables/public.conf` 中 `CONTROL_MANUAL_DIR`** 为准，例如：

- `${CONTROL_MANUAL_DIR}/component/wait-mysql.sh`
- `${CONTROL_MANUAL_DIR}/backend/wait-middleware.sh`
- `${CONTROL_MANUAL_DIR}/lib/lite.sh`

### 4.2.6、部署脚本增量更新

> **运维发布包（manual-ops-update.tar.gz）** 操作步骤见：`docs/运维-manual-ops-update-发布操作手册.md`（单文档即可，无需翻阅其它手册）

适用于已上线环境 **只更新 manual 脚本**、不重装整包。

**构建机（仓库内）：**

```bash
cd auto-forge/manual/incremental
./build-bundle.sh
# 产物：incremental-manual-update.tgz（含 apply-update.sh 与 payload/）
```

**目标机：**

```bash
tar -xzf incremental-manual-update.tgz -C /tmp/manual-update
cd /tmp/manual-update
PUB_CONF=/opt/install/manual/variables/public.conf ./apply-update.sh
systemctl daemon-reload
# 若 files.list 含 java_app unit 模板，需 backend/daemon-service.sh 重新生成
```

- 清单文件：`incremental/files.list`（路径以 **`manual/...`** 开头）
- **preflight** 清单：`incremental/preflight.files.list`；`build-bundle.sh` 打全量包时会 **自动合并**，无需在 `files.list` 重复维护
- 仅更新 preflight：`./build-preflight-bundle.sh` → `preflight-manual-update.tgz`
- **默认不包含** 其它 `variables/*.conf`；**临时放开** `variables/backend.conf`（已写入 `files.list`，apply 默认覆盖）。关闭：`APPLY_INCLUDE_BACKEND_CONF=0` 或从 `files.list` 去掉该行
- 新版本若引入新变量项（如 `component.conf` 中 MinIO 存储三变量），请在目标机 **手工合并**，勿直接覆盖
- 覆盖前自动备份至：`/opt/backend_backend/daemon-service/manual-incremental-backup/<时间戳>/`
- Windows 打包后请在目标机对 `.sh`、`.conf`、`files.list` 执行 **`dos2unix`**

## 4.1x、常用工具软链接设置（可选）

V1.5.6 起 **推荐直接使用 playbook 或 `backend/daemon-startup.sh`**，无需再链到 `/usr/local/bin`。`wait-middleware.sh`、`wait-mysql.sh` 等由 systemd unit 引用 **`CONTROL_MANUAL_DIR`** 下的绝对路径。

```bash
## 后端脚本（传统方式，可选）
ln -s /opt/install/manual/backend/script.sh /usr/local/bin/backend-script
ln -s /opt/install/manual/backend/startup.sh /usr/local/bin/backend-start   # 传统 startup.sh 批量启停
ln -s /opt/install/manual/backend/setup.sh /usr/local/bin/backend-setup
ln -s /opt/install/manual/backend/update.sh /usr/local/bin/backend-upgrade

## 推荐：systemd 日常启停（可不建软链）
# /opt/install/manual/backend/daemon-startup.sh
# /opt/install/manual/playbook/backend.sh -ds

## mysql / nacos 脚本
ln -s /opt/install/manual/mysql/setup.sh /usr/local/bin/mysql-dump
ln -s /opt/install/manual/nacos/setup /usr/local/bin/nacos-manage

```

# 5、FAQ

## 5.1、组件随机启动问题

**现象：** 开机后 Nacos 先于 MySQL 启动导致失败；或大量 Java 服务同时拉起造成 CPU 飙高。

**V1.5.6 处理：**

1. **MySQL → Nacos 依赖**：`nacos.service` 配置 `After/Requires=mysql.service`，`ExecStartPre` 执行 `component/wait-mysql.sh` 等待 MySQL 端口就绪。
2. **中间件 enable**：安装完成后执行 `./playbook/component.sh -en`；修改 unit 后可用 `0x.*.sh -r` 或 `component/reload.sh` 重生并 `daemon-reload`。
3. **后端 Java**：使用 `java_app-<服务名>.service`；`ExecStartPre` 执行 `backend/wait-middleware.sh`；`RandomizedDelaySec` 错峰；`java-apps.slice` 限制 CPU。
4. **日常启停**：优先 `backend/daemon-startup.sh` 或 `playbook/backend.sh -ds`；慢机可调大 `JAVA_START_WAIT_MAX`、`NACOS_VERIFY_RETRIES`；多服务建议 `START_MODE=serial START_INTERVAL=15`。
5. **排查**：`systemctl status mysql nacos java_app-<服务名>`；`jps` / `netstat -nltp`；失败时先保证 MySQL 正常再 `systemctl restart nacos`。

**增量更新脚本后** 务必 `systemctl daemon-reload`，若更新了 unit 模板需运行 `backend/daemon-service.sh` 重新生成。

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
}R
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

【命令行执行】
```bash
find . -type f -name "*.sh" -exec dos2unix {} +
find . -type f -name "*.ini" -exec dos2unix {} +
find . -type f -name "*.conf" -exec dos2unix {} +
find . -type f -name "*.yml" -exec dos2unix {} +
find . -type f -name "*.sql" -exec dos2unix {} +
find . -type f -name "*.service" -exec dos2unix {} +
find . -type f -name "*.list" -exec dos2unix {} +
```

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
8、微服务和Nacos服务端心跳异常, 服务端Naocs标记微服务Dead
增加如下配置:
```java
-Dnacos.client.disableUDPForServer=true
```
微服务时间过旧
```java
2025-05-07 18:25:25.038 [vuln-model: N/A] [WARN] com.alibaba.nacos.client.naming - out of date data received, old-t: 1746613206508, new-t: 0
```
```java
2025-05-07 18:25:25.038 [vuln-model: N/A] [WARN] com.alibaba.nacos.client.naming - out of date data received, old-t: 1746613206508, new-t: 0
2025-05-07 18:25:25.041 [vuln-model: N/A] [INFO] com.netflix.loadbalancer.PollingServerListUpdater - Shutting down the Executor Pool for PollingServerListUpdater
2025-05-07 18:25:25.041 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - [REGISTER-SERVICE] VSMP registering service PRODUCT@@vuln-model with instance: Instance{instanceId='null', ip='10.228.199.27', port=8086, weight=1.0, healthy=true, enabled=true, ephemeral=true, clusterName='DEFAULT', serviceName='PRODUCT@@vuln-model', metadata={build.version=3.7.2, runtime.location=/opt/backend/vuln-model/vuln-model-3.7.2.jar, runtime.md5=178CE4FC36B33B38C5CE14DA0476097C, info.release.version=v3.7.1, runtime.startup=2025-05-07 17:53:49, preserved.register.source=SPRING_CLOUD, build.time=2025-05-07 16:19:15}}
2025-05-07 18:25:25.042 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - removed ips(1) service: PRODUCT@@vuln-model@@DEFAULT -> [{"instanceId":"10.228.199.27#8086#DEFAULT#PRODUCT@@vuln-model","ip":"10.228.199.27","port":8086,"weight":1.0,"healthy":true,"enabled":true,"ephemeral":true,"clusterName":"DEFAULT","serviceName":"PRODUCT@@vuln-model","metadata":{"build.version":"3.7.2","runtime.location":"/opt/backend/vuln-model/vuln-model-3.7.2.jar","runtime.md5":"178CE4FC36B33B38C5CE14DA0476097C","info.release.version":"v3.7.1","runtime.startup":"2025-05-07 17:53:49","preserved.register.source":"SPRING_CLOUD","build.time":"2025-05-07 16:19:15"},"ipDeleteTimeout":30000,"instanceHeartBeatTimeOut":15000,"instanceHeartBeatInterval":5000}]
2025-05-07 18:25:25.051 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - current ips:(0) service: PRODUCT@@vuln-model@@DEFAULT -> []
2025-05-07 18:25:25.082 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:25.083 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:25.115 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:25.117 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:25.118 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:25.118 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:28.155 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - received push data: {"type":"dom","data":"{\"hosts\":[{\"ip\":\"10.228.199.27\",\"port\":8086,\"valid\":true,\"healthy\":true,\"marked\":false,\"instanceId\":\"10.228.199.27#8086#DEFAULT#PRODUCT@@vuln-model\",\"metadata\":{\"build.version\":\"3.7.2\",\"runtime.location\":\"/opt/backend/vuln-model/vuln-model-3.7.2.jar\",\"runtime.md5\":\"178CE4FC36B33B38C5CE14DA0476097C\",\"info.release.version\":\"v3.7.1\",\"runtime.startup\":\"2025-05-07 17:53:49\",\"preserved.register.source\":\"SPRING_CLOUD\",\"build.time\":\"2025-05-07 16:19:15\"},\"enabled\":true,\"weight\":1.0,\"clusterName\":\"DEFAULT\",\"serviceName\":\"PRODUCT@@vuln-model\",\"ephemeral\":true}],\"dom\":\"PRODUCT@@vuln-model\",\"name\":\"PRODUCT@@vuln-model\",\"cacheMillis\":10000,\"lastRefTime\":1746613528184,\"checksum\":\"10ecf5e7f10c3325cacc3883d477e3f4\",\"useSpecifiedURL\":false,\"clusters\":\"DEFAULT\",\"env\":\"\",\"metadata\":{}}","lastRefTime":32498947114173683} from /10.228.199.28
2025-05-07 18:25:28.166 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - new ips(1) service: PRODUCT@@vuln-model@@DEFAULT -> [{"instanceId":"10.228.199.27#8086#DEFAULT#PRODUCT@@vuln-model","ip":"10.228.199.27","port":8086,"weight":1.0,"healthy":true,"enabled":true,"ephemeral":true,"clusterName":"DEFAULT","serviceName":"PRODUCT@@vuln-model","metadata":{"build.version":"3.7.2","runtime.location":"/opt/backend/vuln-model/vuln-model-3.7.2.jar","runtime.md5":"178CE4FC36B33B38C5CE14DA0476097C","info.release.version":"v3.7.1","runtime.startup":"2025-05-07 17:53:49","preserved.register.source":"SPRING_CLOUD","build.time":"2025-05-07 16:19:15"},"ipDeleteTimeout":30000,"instanceHeartBeatTimeOut":15000,"instanceHeartBeatInterval":5000}]
2025-05-07 18:25:28.167 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - current ips:(1) service: PRODUCT@@vuln-model@@DEFAULT -> [{"instanceId":"10.228.199.27#8086#DEFAULT#PRODUCT@@vuln-model","ip":"10.228.199.27","port":8086,"weight":1.0,"healthy":true,"enabled":true,"ephemeral":true,"clusterName":"DEFAULT","serviceName":"PRODUCT@@vuln-model","metadata":{"build.version":"3.7.2","runtime.location":"/opt/backend/vuln-model/vuln-model-3.7.2.jar","runtime.md5":"178CE4FC36B33B38C5CE14DA0476097C","info.release.version":"v3.7.1","runtime.startup":"2025-05-07 17:53:49","preserved.register.source":"SPRING_CLOUD","build.time":"2025-05-07 16:19:15"},"ipDeleteTimeout":30000,"instanceHeartBeatTimeOut":15000,"instanceHeartBeatInterval":5000}]
2025-05-07 18:25:31.033 [vuln-model: N/A] [DEBUG] c.m.s.s.v.d.v.v.s.queue.st.VulScanTaskResultQueue - start lstLen for redis broker: [vuln_model_listener_distributed_queue:vulscantaskresultqueue]
2025-05-07 18:25:31.036 [vuln-model: N/A] [DEBUG] c.m.s.s.v.d.v.v.s.queue.st.VulScanTaskResultQueue - end lstLen[-0] for redis broker: [vuln_model_listener_distributed_queue:vulscantaskresultqueue]
2025-05-07 18:25:31.367 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - [LISTENER] removing PRODUCT@@vuln-model with DEFAULT from listener map
2025-05-07 18:25:31.397 [vuln-model: N/A] [INFO] c.a.cloud.nacos.registry.NacosServiceRegistry - De-registering from Nacos Server now...
2025-05-07 18:25:31.397 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - [BEAT] removing beat: PRODUCT@@vuln-model:10.228.199.27:8086 from beat map.
2025-05-07 18:25:31.398 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - [DEREGISTER-SERVICE] VSMP deregistering service PRODUCT@@vuln-model with instance: Instance{instanceId='null', ip='10.228.199.27', port=8086, weight=1.0, healthy=true, enabled=true, ephemeral=true, clusterName='DEFAULT', serviceName='null', metadata={}}
2025-05-07 18:25:31.406 [vuln-model: N/A] [INFO] c.a.cloud.nacos.registry.NacosServiceRegistry - De-registration finished.
2025-05-07 18:25:31.409 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.beat.BeatReactor do shutdown begin
2025-05-07 18:25:34.415 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.beat.BeatReactor do shutdown stop
2025-05-07 18:25:34.415 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.EventDispatcher do shutdown begin
2025-05-07 18:25:34.482 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - received push data: {"type":"dom","data":"{\"dom\":\"PRODUCT@@vuln-model\",\"name\":\"PRODUCT@@vuln-model\",\"cacheMillis\":10000,\"lastRefTime\":1746613534512,\"checksum\":\"e3c4585c0a3269d4f6e34968c4dc02f8\",\"useSpecifiedURL\":false,\"clusters\":\"DEFAULT\",\"env\":\"\",\"hosts\":[],\"metadata\":{}}","lastRefTime":32498953441968676} from /10.228.199.28
2025-05-07 18:25:34.483 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - removed ips(1) service: PRODUCT@@vuln-model@@DEFAULT -> [{"instanceId":"10.228.199.27#8086#DEFAULT#PRODUCT@@vuln-model","ip":"10.228.199.27","port":8086,"weight":1.0,"healthy":true,"enabled":true,"ephemeral":true,"clusterName":"DEFAULT","serviceName":"PRODUCT@@vuln-model","metadata":{"build.version":"3.7.2","runtime.location":"/opt/backend/vuln-model/vuln-model-3.7.2.jar","runtime.md5":"178CE4FC36B33B38C5CE14DA0476097C","info.release.version":"v3.7.1","runtime.startup":"2025-05-07 17:53:49","preserved.register.source":"SPRING_CLOUD","build.time":"2025-05-07 16:19:15"},"ipDeleteTimeout":30000,"instanceHeartBeatTimeOut":15000,"instanceHeartBeatInterval":5000}]
2025-05-07 18:25:34.486 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - current ips:(0) service: PRODUCT@@vuln-model@@DEFAULT -> []
2025-05-07 18:25:37.036 [vuln-model: N/A] [DEBUG] c.m.s.s.v.d.v.v.s.queue.st.VulScanTaskResultQueue - start lstLen for redis broker: [vuln_model_listener_distributed_queue:vulscantaskresultqueue]
2025-05-07 18:25:37.040 [vuln-model: N/A] [DEBUG] c.m.s.s.v.d.v.v.s.queue.st.VulScanTaskResultQueue - end lstLen[-0] for redis broker: [vuln_model_listener_distributed_queue:vulscantaskresultqueue]
2025-05-07 18:25:37.416 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.EventDispatcher do shutdown stop
2025-05-07 18:25:37.417 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.HostReactor do shutdown begin
2025-05-07 18:25:40.421 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.PushReceiver do shutdown begin
2025-05-07 18:25:43.040 [vuln-model: N/A] [DEBUG] c.m.s.s.v.d.v.v.s.queue.st.VulScanTaskResultQueue - start lstLen for redis broker: [vuln_model_listener_distributed_queue:vulscantaskresultqueue]
2025-05-07 18:25:43.044 [vuln-model: N/A] [DEBUG] c.m.s.s.v.d.v.v.s.queue.st.VulScanTaskResultQueue - end lstLen[-0] for redis broker: [vuln_model_listener_distributed_queue:vulscantaskresultqueue]
2025-05-07 18:25:43.423 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.PushReceiver do shutdown stop
2025-05-07 18:25:43.424 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.backups.FailoverReactor do shutdown begin
2025-05-07 18:25:43.424 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.backups.FailoverReactor do shutdown stop
2025-05-07 18:25:43.424 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.HostReactor do shutdown stop
2025-05-07 18:25:43.424 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.net.NamingProxy do shutdown begin
2025-05-07 18:25:43.425 [vuln-model: N/A] [WARN] com.alibaba.nacos.client.naming - [NamingHttpClientManager] Start destroying NacosRestTemplate
2025-05-07 18:25:43.425 [vuln-model: N/A] [WARN] com.alibaba.nacos.client.naming - [NamingHttpClientManager] Destruction of the end
2025-05-07 18:25:43.425 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.net.NamingProxy do shutdown stop
2025-05-07 18:25:43.426 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.beat.BeatReactor do shutdown begin
2025-05-07 18:25:43.426 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.beat.BeatReactor do shutdown stop
2025-05-07 18:25:43.426 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.EventDispatcher do shutdown begin
2025-05-07 18:25:43.426 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.EventDispatcher do shutdown stop
2025-05-07 18:25:43.426 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.HostReactor do shutdown begin
2025-05-07 18:25:43.426 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.PushReceiver do shutdown begin
2025-05-07 18:25:43.448 [vuln-model: N/A] [ERROR] com.alibaba.nacos.client.naming - [NA] error while receiving push data
java.net.SocketException: Socket closed
	at java.net.PlainDatagramSocketImpl.receive0(Native Method)
	at java.net.AbstractPlainDatagramSocketImpl.receive(AbstractPlainDatagramSocketImpl.java:149)
	at java.net.DatagramSocket.receive(DatagramSocket.java:812)
	at com.alibaba.nacos.client.naming.core.PushReceiver.run(PushReceiver.java:83)
	at java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:511)
	at java.util.concurrent.FutureTask.run(FutureTask.java:266)
	at java.util.concurrent.ScheduledThreadPoolExecutor$ScheduledFutureTask.access$201(ScheduledThreadPoolExecutor.java:180)
	at java.util.concurrent.ScheduledThreadPoolExecutor$ScheduledFutureTask.run(ScheduledThreadPoolExecutor.java:293)
	at java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1149)
	at java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:624)
	at java.lang.Thread.run(Thread.java:750)
2025-05-07 18:25:43.450 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.PushReceiver do shutdown stop
2025-05-07 18:25:43.450 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.backups.FailoverReactor do shutdown begin
2025-05-07 18:25:43.450 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.backups.FailoverReactor do shutdown stop
2025-05-07 18:25:43.450 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.core.HostReactor do shutdown stop
2025-05-07 18:25:43.450 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.net.NamingProxy do shutdown begin
2025-05-07 18:25:43.450 [vuln-model: N/A] [WARN] com.alibaba.nacos.client.naming - [NamingHttpClientManager] Start destroying NacosRestTemplate
2025-05-07 18:25:43.450 [vuln-model: N/A] [WARN] com.alibaba.nacos.client.naming - [NamingHttpClientManager] Destruction of the end
2025-05-07 18:25:43.450 [vuln-model: N/A] [INFO] com.alibaba.nacos.client.naming - com.alibaba.nacos.client.naming.net.NamingProxy do shutdown stop
2025-05-07 18:25:43.643 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.643 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.643 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.646 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.646 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.646 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.650 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.651 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.651 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.657 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.657 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.657 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.664 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.664 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.664 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.670 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.670 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.670 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.677 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.678 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.679 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has started ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown has ended ...
2025-05-07 18:25:43.680 [vuln-model: N/A] [INFO] c.b.s.c.c.GracefulShutdownConfig$GracefulShutdown - shutdown successful ...
2025-05-07 18:25:43.687 [vuln-model: N/A] [INFO] c.b.dynamic.datasource.DynamicRoutingDataSource - dynamic-datasource start closing ....
2025-05-07 18:25:43.693 [vuln-model: N/A] [INFO] com.alibaba.druid.pool.DruidDataSource - {dataSource-1} closing ...
2025-05-07 18:25:43.698 [vuln-model: N/A] [INFO] com.alibaba.druid.pool.DruidDataSource - {dataSource-1} closed
2025-05-07 18:25:43.698 [vuln-model: N/A] [INFO] com.alibaba.druid.pool.DruidDataSource - {dataSource-2} closing ...
2025-05-07 18:25:43.700 [vuln-model: N/A] [INFO] com.alibaba.druid.pool.DruidDataSource - {dataSource-2} closed
2025-05-07 18:25:43.700 [vuln-model: N/A] [INFO] c.b.dynamic.datasource.DynamicRoutingDataSource - dynamic-datasource all closed success,bye

```

```
ffmpeg 下载、安装、配置、基本语法、避坑指南（覆盖 Windows、macOS、Linux 平台）
本文是一篇面向初学者的超详细 FFmpeg 教程，包括 FFmpeg 下载、安装、配置、基本语法 与 避坑指南。覆盖 Windows、macOS、Linux 平台的安装方式与 环境变量 设置，通过示例深入讲解 FFmpeg 常见参数（-i 输入、-c:v/libx264 视频编解码、-c:a/aac 音频编码、-b:v/-crf 码率控制、-s 分辨率、-r 帧率、-vf/-af 滤镜等），展示 格式转换、视频裁剪分割、合并拼接、截取缩略图、录制屏幕/摄像头 等核心操作。文章还详细讲解 版本兼容问题、编解码器授权、路径与权限、命令行拼写、输出质量与体积平衡、日志调试技巧 等常见坑与解决方案，帮助大家快速掌握 FFmpeg 视频转码、音频处理、流媒体推流与多媒体编辑的一劳永逸方法。

1. 前言
 作者✍️
 猫头虎技术团队。
 

在多媒体开发和处理领域，FFmpeg 几乎是一个“神器”级别的工具。无论你是需要进行格式转换、剪辑分割、流媒体推流，还是需要对视频做简单的裁剪、合并、提取音频等操作，FFmpeg 都能一站式满足。但对于初学者而言，FFmpeg 由于命令行参数众多、文档繁多，常常会造成许多困惑和“踩坑”。本教程将从“零基础”出发，用最通俗的语言讲解 FFmpeg 的下载、安装、配置、基本语法、以及使用过程中最容易遇到的坑与对应的避坑思路。全文尽可能使用 > 引用语法来突出关键点与小贴士，方便阅读与分享。

2. 什么是 FFmpeg？
 FFmpeg 是一个开源的音视频处理工具套件，包含丰富的多媒体处理库和命令行工具。
 

主程序 ffmpeg: 用于音视频转码、格式转换、剪辑、合并等操作。
ffprobe: 用于分析多媒体文件的编码信息、元数据。
ffplay: 简易媒体播放器，便于快速预览。
FFmpeg 支持几乎所有主流音视频格式、容器、编解码器，而且更新频繁，社区活跃。它的最大特点之一就是“一劳永逸”：一旦学会基本命令，几乎所有常见的音视频需求都可以在命令行里完成，非常适合开发者、运维以及需要批处理大量文件的场景。

3. 下载 FFmpeg
 在开始安装之前，我们需要先从官方网站（或其他可信镜像源）下载适合自己操作系统的版本。
 

3.1 官网下载
 访问官方网站：
 
Windows / macOS / Linux 可通过 https://ffmpeg.org/download.html 进入。
 选择对应平台：
 
Windows：通常会跳转到 Gyan 或 BtbN 提供的预编译版本。
macOS：可以直接使用 brew install ffmpeg（详见下文 macOS 安装）或下载 dmg 包。
Linux：一般建议使用包管理器安装（例如 apt、yum、dnf、pacman 等），也可以从源码编译。
 小贴士：
 

官方下载页面只提供下载入口，不包含中文说明，建议结合社区文档或本文进行对照。
为了保证稳定性，Windows 平台请尽量选择带有“release”字样且较近发布日期的 ZIP 包。
3.2 国内镜像源
 在国内访问国际站点，下载速度可能很慢。以下是几个常用的国内镜像：
 

清华大学开源软件镜像站： https://mirrors.tuna.tsinghua.edu.cn/ffmpeg/（仅包含源码）
网易 OSS：在部分开源社区可以找到镜像链接，但版本更新可能滞后。
也可借助 CDN 或第三方站点，比如：https://ffmpeg.zeranoe.com/builds/（已停止更新，作为历史参考）。
 小贴士：
 

国内镜像多为源码或历史版本，若需最新 Windows 预编译包，建议使用 Github Releases 或 Gyan。
下载完成后，请务必校验 MD5/ SHA 校验码，防止文件损坏或被篡改。
4. 安装 FFmpeg
 本节针对 Windows、macOS、Linux 三大平台做详细示例。请根据自身环境选择对应章节。
 

4.1 Windows 平台安装
下载 ZIP 压缩包

进入 Gyan 或 BtbN GitHub Releases。
找到“release full”或“release essentials”版本（“full” 包含更多编解码器，建议初学者直接下载“full”版）。
下载 ffmpeg-<version>-full_build.zip。
解压到指定目录

右键选择“解压到当前文件夹”或直接用 WinRAR、7-Zip 解压。

建议解压到 C:\ffmpeg\（方便后续配置），解压后目录结构类似：

代码语言：javascript代码运行次数：4
运行
AI代码解释
C:\ffmpeg\
  ├── bin\
  │   ├── ffmpeg.exe
  │   ├── ffprobe.exe
  │   └── ffplay.exe
  ├── doc\
  ├── presets\
  └── ...
配置环境变量（详见第 5 节）

将 C:\ffmpeg\bin 添加到系统 Path 环境变量中。
注意： 要配置到系统变量（对所有用户生效），而不是用户变量，否则 Windows 服务或者其他应用无法识别。
验证安装是否成功

打开命令提示符（Win+R，输入 cmd 回车）。

输入：

代码语言：javascript代码运行次数：1
运行
AI代码解释
ffmpeg -version
若输出 FFmpeg 版本信息（示例如下），即说明安装成功：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg version 4.4.1-full_build ...
configuration: --enable-gpl --enable-nonfree ...
libavutil      56. 70.100 / 56. 70.100
...
 常见问题：
 

若提示 'ffmpeg' 不是内部或外部命令，也不是可运行的程序，请检查是否将 C:\ffmpeg\bin 正确添加到 Path，并且当前 cmd 已重新打开。
如果同时安装了多个版本，注意冲突，可在 Path 中调整顺序或直接使用绝对路径调用 C:\ffmpeg\bin\ffmpeg.exe。
4.2 macOS 平台安装
macOS 上安装 FFmpeg 最简单的方法是使用 Homebrew：

安装 Homebrew（如已安装可跳过）

打开“终端”（Applications → Utilities → Terminal），执行：

代码语言：javascript代码运行次数：0
运行
AI代码解释
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
使用 Homebrew 安装 FFmpeg

终端执行：

代码语言：javascript代码运行次数：0
运行
AI代码解释
brew update        # 更新 Homebrew 本地索引
brew install ffmpeg
安装完成后，Homebrew 会自动将 FFmpeg 可执行文件放到 /usr/local/bin 或 /opt/homebrew/bin 下（具体取决于 Intel/Apple Silicon）。

验证安装

在终端执行：

代码语言：javascript代码运行次数：3
运行
AI代码解释
ffmpeg -version
能看到类似如下信息即表示安装成功：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg version 5.0.1 ...
configuration: --prefix=/usr/local/Cellar/ffmpeg/5.0.1 ...
libavutil      56. 70.100 / 56. 70.100
...
 小贴士：
 

如果你想自定义编译选项（打开更多编解码器支持），可以先 brew edit ffmpeg，在配方里添加 --enable-xxx，然后再 brew install ffmpeg。
若遇到依赖冲突，可以先执行 brew doctor，按照提示清理环境。
4.3 Linux 平台安装
Linux 发行版众多，这里列举几种常见的包管理器安装命令。若你需要最新版本或定制化编译，推荐自行编译，详见官网文档。

4.3.1 Debian / Ubuntu
代码语言：javascript代码运行次数：0
运行
AI代码解释
sudo apt update
sudo apt install -y ffmpeg
注意：

Ubuntu 官方源中的 FFmpeg 版本可能略旧，若需要最新，建议添加 PPA：

代码语言：javascript代码运行次数：0
运行
AI代码解释
sudo add-apt-repository ppa:jonathonf/ffmpeg-4
sudo apt update
sudo apt install -y ffmpeg
安装完成后执行 ffmpeg -version 查看版本信息。

4.3.2 CentOS / RHEL
CentOS 默认源通常没有 FFmpeg，需先安装 EPEL 源和 RPM Fusion 源：

代码语言：javascript代码运行次数：0
运行
AI代码解释
sudo yum install -y epel-release
sudo yum install -y https://download1.rpmfusion.org/free/el/rpmfusion-free-release-7.noarch.rpm
sudo yum install -y ffmpeg ffmpeg-devel
4.3.3 Fedora
代码语言：javascript代码运行次数：0
运行
AI代码解释
sudo dnf install -y @development-tools
sudo dnf install -y ffmpeg ffmpeg-devel
4.3.4 Arch Linux
代码语言：javascript代码运行次数：0
运行
AI代码解释
sudo pacman -Syu
sudo pacman -S ffmpeg
 小贴士：
 

如果你需要自行编译，先安装依赖工具链（如 yasm、nasm、pkg-config），然后下载源码，执行 ./configure ... && make && sudo make install。
自行编译时，常见选项有 --enable-gpl --enable-nonfree --enable-libx264 --enable-libvpx 等，具体可参考官网编译文档。
5. 环境变量配置
 即使安装成功，若不配置环境变量，终端或命令行中依然无法直接调用 ffmpeg。
 

5.1 为什么需要配置环境变量
方便 ：在任意目录下执行 ffmpeg，无需每次都输入完整路径。
工具链联动 ：在脚本、IDE、其他应用（如 Python 的 moviepy）中直接调用 ffmpeg。
 小贴士：
 

如果你只需要临时使用，可以直接在终端里切换到 bin 目录执行 .\ffmpeg.exe。
但为了日后维护和批量化操作，建议尽早（安装完成后立即）配置好环境变量。
5.2 Windows 下配置示例
打开“控制面板” → “系统和安全” → “系统” → “高级系统设置”。

点击“环境变量”。

在“系统变量”下，找到 Path，双击打开编辑窗口。

点击“新建”，输入 C:\ffmpeg\bin（根据你实际解压路径填写）。

点击“确定”保存。重启所有打开的命令提示符窗口。

在 CMD 中执行：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -version
若成功显示版本信息即配置完成。

 小贴士：
 

如果同时有其他应用使用 ffmpeg，确保不会出现路径冲突；可以执行 where ffmpeg 来查看系统中所有 ffmpeg.exe 的路径。
对于使用 PowerShell 的用户，可在 PowerShell 中执行 $Env:Path 查看环境变量设置，但更改依然需在“环境变量”界面完成。
5.3 macOS/Linux 下配置示例
在 macOS 或 Linux 上，如果通过包管理器安装，一般会自动把可执行文件放到 /usr/local/bin、/usr/bin、/opt/homebrew/bin 等目录，系统默认已在 PATH 中，因此无需手动配置。

如果你是 从源码编译 或 手动下载 并解压到自定义目录（如 ~/tools/ffmpeg），则需将其添加到环境变量。以 Bash 为例，编辑 ~/.bashrc 或 ~/.zshrc（使用 Zsh 时）：

代码语言：javascript代码运行次数：0
运行
AI代码解释
# 将以下内容追加到文件末尾
export FFMPEG_HOME="$HOME/tools/ffmpeg"
export PATH="$FFMPEG_HOME/bin:$PATH"
然后执行：

代码语言：javascript代码运行次数：0
运行
AI代码解释
source ~/.bashrc
# 或者
source ~/.zshrc
验证：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -version
若输出信息正常，则配置成功。

 小贴士：
 

如果使用 Fish Shell，则应编辑 ~/.config/fish/config.fish：
代码语言：javascript代码运行次数：0
运行
AI代码解释
set -Ux FFMPEG_HOME ~/tools/ffmpeg
set -Ux PATH $FFMPEG_HOME/bin $PATH
 

对于想同时安装多个版本的用户，可考虑使用容器（Docker）或版本管理工具（如 asdf）。
6. 基本语法详解
 理解命令行结构与常见参数是用好 FFmpeg 的关键。本节从最基础的 命令 + 参数 结构入手，逐步剖析常见参数的含义与用法。
 

6.1 命令行结构
一个完整的 FFmpeg 命令行大致分为以下几个部分：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg [全局选项] -i <输入文件/流> [针对输入的过滤与参数] [输出选项] <输出文件/流>
ffmpeg：可执行程序，直接调用。
[全局选项]：影响整个 FFmpeg 进程的参数，如日志级别（-loglevel）、线程数（-threads）等。
-i <输入>：指定输入文件、URL 或设备。 如果需要多个输入，可多次使用 -i。
[针对输入的过滤与参数]：可以对输入进行一些局部参数调整，比如输入裁剪、开始偏移、抓取帧率等。
[输出选项]：包括输出文件格式、编解码器、码率、分辨率、帧率等设置。
<输出>：输出到本地文件、管道、网络推流地址等。
示例框架：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -loglevel error -i input.mp4 -c:v libx264 -b:v 800k -s 1280x720 output.mp4
6.2 常见参数详解
下面从最常见的输入/输出、编解码器、质量控制、分辨率帧率等维度逐一说明。

6.2.1 输入与输出文件（-i、输出路径）
 -i <文件路径或 URL>：指定输入源。
 
本地文件：-i ./video.mp4
网络 URL：-i https://example.com/video.flv
摄像头/麦克风：如 Windows 下 -i video="Integrated Camera"。
 输出文件：直接在命令末尾指定。如果输出文件格式与文件后缀不一致，FFmpeg 会根据指定的格式标志（如 -f mp3）或输出文件后缀自动推断。
 
 小贴士：
 

如果需要处理多个输入，可多次使用 -i，但要留意输入顺序和对应的流映射。
当输出到管道（pipe）时，可以用 -f matroska - 将数据输出到标准输出，便于与其他进程联动。
6.2.2 编解码器参数（-c:v、-c:a）
 -c:v <视频编码器>：指定视频编码器。常见选项：
 
libx264：H.264 编码器，高效且兼容性好。
libx265：H.265 编码器，压缩效率高，但兼容性稍差。
mpeg4：旧版 MPEG-4 编码（.mp4 容器）。
copy：流复制（不重新编码）。
 -c:a <音频编码器>：指定音频编码器。常见选项：
 
aac：AAC 编码（内置或外部库）。
libmp3lame：MP3 编码。
copy：流复制。
示例：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i input.mkv -c:v libx264 -c:a aac output.mp4
该命令将输入视频转为 H.264 视频流、AAC 音频流，输出 MP4 容器。

6.2.3 码率与质量控制（-b:v、-crf）
 -b:v <视频码率>：设置输出视频的目标码率（比特率）。
 
例如 -b:v 800k 表示 800kbps。
适用于 CBR（恒定码率）场景，但可能导致画面忽大忽小。
 -crf <常量质量因子>：常量质量模式，仅适用于某些编码器（如 x264、x265）。
 
-crf 值范围通常是 0 ～ 51，值越小质量越高，文件越大；常见取值范围在 18 ～ 28。
推荐：H.264 使用 -crf 23 左右；H.265 使用 -crf 28 左右。
示例（使用常量质量模式）：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i input.mp4 -c:v libx264 -crf 23 -c:a copy output.mp4
该命令使用 CRF 模式转码视频，保留原始音频。

6.2.4 分辨率与帧率（-s、-r）
-s <width>x<height>：设置输出分辨率，如 -s 1280x720 或者标准符号 -s hd720、-s pal 等。
-r <fps>：设置帧率（帧/秒），如 -r 30、-r 24 等。
示例：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i input.mp4 -s 640x360 -r 25 -c:v libx264 -crf 25 output.mp4
该命令将视频分辨率改为 640×360，帧率改为 25fps，同时采用 CRF 编码。

6.2.5 其他常见参数（-ss、-t、-vf、-af）
 -ss <时间偏移>：跳转到指定时间位置再开始处理。可以放在输入前或输出参数前：
 
输入前：-ss 00:01:00 -i input.mp4 -c copy clip.mp4（先跳到 1 分钟处再读取）
输出前：-i input.mp4 -ss 00:01:00 -c copy clip.mp4（读取整个文件后再跳到 1 分钟位置输出）
区别：输入前更快，但对关键帧有依赖；输出前更精确，但相对慢。
 -t <持续时长>：指定持续时间，例如 -t 00:00:30 表示处理 30 秒。
 
 -vf <视频滤镜链>：一系列视频滤镜，例如缩放、裁剪、水印、水平翻转等。
 
语法：-vf "scale=1280:720,transpose=1"。
 -af <音频滤镜链>：音频滤镜，例如扬声器环绕、音量调整、降噪等。
 
语法：-af "volume=1.5,atempo=0.9"。
 小贴士：
 

滤镜链之间用逗号 , 分隔，滤镜参数使用 =。
可通过 ffmpeg -filters 查看所有内置滤镜列表及参数说明。
滤镜的处理顺序从左往右，与管道风格类似。
7. 常见使用场景示例
 本节通过实际案例逐步演示常见操作，方便初学者上手。
 

7.1 格式转换
7.1.1 将 MP4 转为 AVI
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i input.mp4 -c:v libx264 -c:a aac output.avi
input.mp4：源文件。
-c:v libx264：用 H.264 编码输出。
-c:a aac：用 AAC 编码输出。
output.avi：输出文件格式根据后缀自动推断为 AVI。
 注意：
 

如果输出不指定编解码器，FFmpeg 会使用默认编码。默认编码可能导致兼容性差或体积过大。
想要快速转换而不重新编码，可试试：
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i input.mp4 -c copy output.avi
 但仅在编解码器在两种容器均兼容时才有效。
 

7.2 裁剪与分割
7.2.1 裁剪视频（取中间 10 秒）
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -ss 00:00:30 -i input.mp4 -t 00:00:10 -c copy clip.mp4
-ss 00:00:30：从第 30 秒开始。
-t 00:00:10：持续 10 秒。
-c copy：直接复制流，无需重新编码，速度快，但只能在关键帧处截断。
7.2.2 精确裁剪（重新编码）
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -ss 00:00:30 -i input.mp4 -t 00:00:10 -c:v libx264 -c:a aac clip.mp4
在 -c:v libx264 下，能保证精确到帧级别地裁剪，但需要重新编码，耗时更长。
7.3 合并与拼接
7.3.1 同编码文件直接拼接
创建一个文本文件 filelist.txt，内容示例：

代码语言：javascript代码运行次数：0
运行
AI代码解释
file 'part1.mp4'
file 'part2.mp4'
file 'part3.mp4'
执行命令：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -f concat -safe 0 -i filelist.txt -c copy merged.mp4
-f concat: 使用 concat 模式。
-safe 0: 允许使用绝对路径。
-c copy: 直接复制流，无重新编码。
 小贴士：
 

拼接的文件需具备相同的编解码器、帧率、分辨率等属性，否则拼接出错。
若属性不同，则需要先转成统一参数，再拼接。
7.3.2 不同编码文件拼接（需要转码）
代码语言：javascript代码运行次数：0
运行
AI代码解释
# 先统一编码格式、分辨率等
ffmpeg -i input1.mp4 -c:v libx264 -c:a aac temp1.mp4
ffmpeg -i input2.mkv -c:v libx264 -c:a aac temp2.mp4

# 生成 filelist.txt
echo "file 'temp1.mp4'" > filelist.txt
echo "file 'temp2.mp4'" >> filelist.txt

# 拼接
ffmpeg -f concat -safe 0 -i filelist.txt -c copy merged.mp4
7.4 截取封面/缩略图
7.4.1 单帧截取缩略图
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -ss 00:00:05 -i input.mp4 -frames:v 1 -q:v 2 thumb.jpg
-ss 00:00:05：跳转到第 5 秒。
-frames:v 1：只截取一帧。
-q:v 2：图像质量控制，范围 2~31，数值越小质量越高，2 就是较高质量。
7.4.2 多帧缩略图序列
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i input.mp4 -vf fps=1/10 thumb_%03d.jpg
-vf fps=1/10：每 10 秒截取一帧，生成序列图像，文件名形如 thumb_001.jpg, thumb_002.jpg。
7.5 录制屏幕/摄像头
7.5.1 Windows 下录制屏幕
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -f gdigrab -framerate 30 -i desktop -c:v libx264 -crf 18 -pix_fmt yuv420p screen_record.mp4
-f gdigrab：使用 Windows GDI 视频抓取。
-framerate 30：以 30fps 抓取。
-i desktop：录制整个桌面。
-crf 18：高质量录制。
-pix_fmt yuv420p：保证大多数播放器兼容性。
7.5.2 macOS 下录制屏幕
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -f avfoundation -framerate 30 -i "1:none" -c:v libx264 -crf 18 -pix_fmt yuv420p screen.mp4
-f avfoundation：使用 AVFoundation 框架。
-i "1:none"：1 表示屏幕设备（可用 ffmpeg -f avfoundation -list_devices true -i "" 列出所有设备），none 表示不录制音频。
7.5.3 Linux 下录制屏幕（X11）
代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -f x11grab -framerate 25 -video_size 1280x720 -i :0.0+0,0 -c:v libx264 -crf 23 -pix_fmt yuv420p screen.mp4
-f x11grab：X11 屏幕抓取。
-video_size 1280x720：录制区域大小。
-i :0.0+0,0：屏幕显示编号 :0.0，从左上角 (0,0) 开始。
8. 常见坑与避坑指南
 初学者在使用 FFmpeg 过程中，最常见的“踩坑”往往不是命令无效，而是：参数写错、格式不兼容、路径问题、版本不匹配等。下面针对各种场景进行剖析并给出解决思路。
 

8.1 版本兼容问题
 坑点：
 

FFmpeg 发布频繁，不同版本对编解码器支持、参数语法可能存在差异。
通过包管理器安装时，往往安装的是“保守版”或“基础版”，缺少热门编解码器（如 libx265、libfdk_aac 等）。
避坑思路：

查看当前版本支持情况：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -encoders | grep libx265
ffmpeg -decoders | grep h264
如果未找到对应条目，说明该版本不支持。

自行编译：在源码编译时添加需要的参数，例如：

代码语言：javascript代码运行次数：0
运行
AI代码解释
./configure --enable-gpl --enable-nonfree --enable-libx264 --enable-libx265 --enable-libfdk-aac
make -j$(nproc)
sudo make install
使用静态编译包：如 Windows 用户可直接下载“full”版预编译包；Linux 用户可使用第三方仓库（如 RPM Fusion、Homebrew on Linux）等。

小贴士：

避免同时安装多个版本，以防 PATH 冲突。

如果要并存多个版本，可使用别名管理：

代码语言：javascript代码运行次数：0
运行
AI代码解释
alias ffmpeg_old="/usr/bin/ffmpeg"
alias ffmpeg_new="/usr/local/bin/ffmpeg"
8.2 编解码器授权问题
 坑点：
 

某些编解码器（如 H.264/H.265、AAC）存在专利授权，官方默认编译可能没有包含对应的“非自由”（non-free）库。
在一些商业场景下，非法使用编码器会导致侵权风险。
避坑思路：

 明确使用场景：如果只是个人学习或内部测试，一般不会有问题。但若要商用或分发，需要了解对应编解码器的专利许可情况。
 
 使用开源无专利编码器：
 
视频：libvpx（VP8/VP9）、AV1 编码（如使用 libaom-av1）。
音频：libopus。
 购买授权或使用系统自带编码器：Linux 平台可安装一些系统自带的商业编码库（如 Fedora 的 rpmfusion-free / rpmfusion-nonfree）。
 
 小贴士：
 

macOS 的 AVFoundation 框架自带 H.264、AAC 编码支持，可直接通过 -c:v h264、-c:a aac。
Windows 平台可使用 NVIDIA NVENC、Intel QuickSync 等硬件编码，但需配合相应驱动与 SDK。
8.3 路径与权限问题
 坑点：
 

Windows 下路径包含空格或中文时，FFmpeg 可能无法正常识别。
Linux/macOS 下文件或目录权限不够，导致无法读取或写入。
避坑思路：

尽量避免空格或中文路径，若必须使用，请确保使用双引号括住路径：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i "C:\我的 视频\example.mp4" "D:\输出 文件\out.mp4"
检查读写权限：在 Linux/macOS 上，使用 ls -l 查看权限，若无写权限可执行：

代码语言：javascript代码运行次数：0
运行
AI代码解释
chmod +rw output.mp4
使用绝对路径：可避免相对路径上下文不明确导致的找不到文件。

 小贴士：
 

如果提示 Permission denied，请首先检查父目录是否可写。
Windows 下尽量不要把 FFmpeg 解压在系统目录（如 C:\Program Files），否则需要管理员权限。
8.4 命令行拼写错误
 坑点：
 

字母大小写或短横（-）和长横（—）容易弄混。
参数顺序错误、少写空格或多写逗号，导致语法解析失败。
在 Windows PowerShell 下，某些字符（如 *、?）可能被 Shell 本身解析。
避坑思路：

仔细检查命令：确保所有短横 - 是 ASCII 45 号键（不要从网页复制后出现非 ASCII 字符）。

使用引号规范命令：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -i "input.mp4" -vf "scale=640:360,transpose=1" "output.mp4"
在出错时查看 FFmpeg 的日志级别：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -loglevel verbose -i input.mp4 ...
通过更高日志级别可以看到详细报错信息，定位问题。

 小贴士：
 

在 Linux/macOS 上，可先在终端输入 ffmpeg -h 或 ffmpeg -help 查看命令概览。
在 Windows 下，PowerShell 有时会把双引号内内容交给外部程序，若出现奇怪的问题，可尝试在 CMD 中运行同样的命令。
8.5 输出质量与体积平衡
 坑点：
 

许多初学者在转码时只关注减少体积而忽视质量，用过低码率导致画面模糊。
过高的 CRF 值或过低的分辨率，会导致视频无法满足观看需求。
避坑思路：

了解不同编码器下的质量与码率关系：

H.264 在 -crf 23（默认）时质量已较好，若想更清晰可尝试 -crf 18；如果希望更小体积可尝试 -crf 28。
H.265 同理，可从 -crf 28（清晰） 到 -crf 32（偏模糊）做调节。
两遍编码（2-pass）：对于要求码率更精确的场景可使用两遍编码：

代码语言：javascript代码运行次数：0
运行
AI代码解释
# 第一遍
ffmpeg -i input.mp4 -c:v libx264 -b:v 1000k -pass 1 -an -f null /dev/null
# 第二遍
ffmpeg -i input.mp4 -c:v libx264 -b:v 1000k -pass 2 -c:a aac output.mp4
可获得更稳定的码率控制与质量平衡。

先做小片段测试：用短片段（如 30 秒）测试不同参数，确定最佳取舍后再批量处理。

 小贴士：
 

对于网络直播，可考虑使用 -preset veryfast 或更快的预设，减少延迟。
对于存档，推荐使用较慢的预设（-preset slow、-preset veryslow）来获得更好压缩效率。
8.6 日志与调试技巧
 坑点：
 

当 FFmpeg 报错时，并不总是把错误信息显著地输出在屏幕上，如果只看到一行“Error while opening encoder”，排查起来会非常头疼。
避坑思路：

调整日志级别：

-loglevel quiet：安静模式，无任何输出。

-loglevel panic：只打印 panic 级别的信息。

-loglevel error：只打印错误信息。

-loglevel warning：打印警告及以上级别信息（默认）。

-loglevel info：打印常规信息。

-loglevel verbose：打印更详细的调试信息。

-loglevel debug：打印最详细的调试信息（包含内部调试帧信息）。

示例：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -loglevel verbose -i input.mp4 -c:v libx264 output.mp4
将日志输出到文件：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffmpeg -loglevel debug -i input.mp4 -c:v libx264 output.mp4 2> ffmpeg_debug.log
然后使用文本编辑器打开 ffmpeg_debug.log，查找具体报错原因。

使用 ffprobe 检查文件信息：

代码语言：javascript代码运行次数：0
运行
AI代码解释
ffprobe -v error -show_streams -show_format input.mp4
可获得输入文件的编解码信息、分辨率、时长、码率等，有助于判断为何输出失败。

 小贴士：
 

如果遇到“Unknown encoder”或“Unknown format”，说明目标编码器/格式未编译进当前版本 FFmpeg，需要更换版本或自行编译。
在 Windows 环境中，日志信息有时会被 “翻页” 挡住，可将输出重定向到文件或在 PowerShell 上设置 $OutputEncoding = [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new() 来保证中文不乱码。
9. 附录：常用参考链接
 以下链接可供进一步学习与查询，均为官方或社区常用文档、教程及工具。
 

 FFmpeg 官方文档（英文）：https://ffmpeg.org/documentation.html
 
 FFmpeg Filters 文档（详尽的滤镜说明）：https://ffmpeg.org/ffmpeg-filters.html
 
 FFmpeg Wiki（社区维护的中文文档与示例）：https://trac.ffmpeg.org/wiki
 
 常见命令案例汇总：
 
FFmpeg 中文官网教程
菜鸟教程 FFmpeg 指南
 视频编码授权与专利说明：
 
MPEG LA H.264 解码器授权（需付费）
 FFmpeg 编译指南（Linux/macOS from source）：https://trac.ffmpeg.org/wiki/CompilationGuide
 
10. 结语
 作者✍️
 猫头虎技术团队

本文从 FFmpeg 的下载、安装、环境配置，到基本语法、常见场景示例、以及常见坑与避坑思路，进行了超详细、逐步剖析，力求让初学者“零门槛”上手。在实际使用中，不同版本、不同平台、不同编解码器都会带来各类问题，最核心的理念是：“理解命令背后的原理”，而不是死搬硬套某个命令。只有理解了输入、输出、编解码、容器格式以及滤镜等核心概念，才能在遇到新需求时，灵活地组装命令并迅速定位问题。
```

# 8、源码编译

## 8.1、nginx编译

1、在不同的操作系统中，如bclinux、kylin、centos等，需要分别编译

- 编译准备

```
checking for OpenSSL library ... not found
checking for OpenSSL library in /usr/local/ ... not found
checking for OpenSSL library in /usr/pkg/ ... not found
checking for OpenSSL library in /opt/local/ ... not found

./configure: error: SSL modules require the OpenSSL library.
You can either do not enable the modules, or install the OpenSSL library
into the system, or build the OpenSSL library statically from the source
with nginx by using --with-openssl=<path> option.

[root@localhost service]# yum install openssl-devel 
[root@localhost service]# yum list installed |grep openssl-devel
openssl-devel.x86_64            1:1.0.2k-25.el7_9              @updates
[root@localhost service]#

 auto/configure \
>     --prefix=/opt/component/nginx
checking for OS
 + Linux 3.10.0-957.el7.x86_64 x86_64
checking for C compiler ... not found

auto/configure: error: C compiler cc is not found
问题描述：CentOS7，Nginx安装，使用./configure 命令时，报checking for C compiler … not found
./configure: error: C compiler cc is not found错误，但是确定已经安装了gcc，PCRE，zlib，openssl。

解决方法：执行命令yum -y install gcc和yum -y install make zlib-devel gcc-c++ libtool openssl openssl-devel
```

依赖准备

通过在线和离线两种不同方式分别进行安装pcre、openssl,具体如下

1、pcre-8.34安装

方法一、在线方式安装

```
`[root@raid2t soft]``# wget http://downloads.sourceforge.net/project/pcre/pcre/8.35/pcre-8.35.tar.gz``--2018-08-24 01:33:11-- http:``//downloads``.sourceforge.net``/project/pcre/pcre/8``.35``/pcre-8``.35.``tar``.gz``正在解析主机 downloads.sourceforge.net... 216.105.38.13``。。。``pcre-8.35``/pcre16_valid_utf16``.c``pcre-8.35``/pcre32_ucd``.c``pcre-8.35``/makevp_l``.txt` `[root@raid2t soft]``# tar zxvf pcre-8.35.tar.gz``pcre-8.35/``pcre-8.35``/pcre_scanner``.h``pcre-8.35``/LICENCE``pcre-8.35``/makevp_c``.txt``pcre-8.35``/PrepareRelease``pcre-8.35``/RunTest``.bat``。。。` `[root@raid2t soft]``# cd pcre-8.35` `[root@raid2t pcre-8.35]``# ./configure``checking ``for` `a BSD-compatible ``install``... ``/usr/bin/install` `-c``。。。``  ``Link pcretest with libreadline .. : no``  ``Valgrind support ................ : no``  ``Code coverage ................... : no` `[root@raid2t pcre-8.35]``# make && make install``rm` `-f pcre_chartables.c``ln` `-s .``/pcre_chartables``.c.dist pcre_chartables.c``make` `all-am  ``  ``。。。`` ``make``[2]: Leaving directory ``'/home/soft/pcre-8.35'``make``[1]: Leaving directory ``'/home/soft/pcre-8.35'`
```

方法二、离线安装,安装pcre-8.34.tar.gz脚本,先下载安装[pcre](http://www.pcre.org/)（[pcre-8.34.tar.gz](http://pan.baidu.com/s/1bKZCuE)），安装步骤脚本如下

```
`# tar zxvf pcre-8.34.tar.gz  ``  ` `# cd pcre-8.34  ``  ` `#./configure  ``  ` `# make && make install`
```

2.安装openssl 

```
`[root@raid2t nginx-1.6.3]``# yum -y install make zlib zlib-devel gcc-c++ libtool openssl openssl-devel``已加载插件：fastestmirror, refresh-packagekit``设置安装进程``Loading mirror speeds from cached hostfile``。。。``已安装:`` ``libtool.x86_64 0:2.2.6-15.5.el6                       `` ``openssl-devel.x86_64 0:1.0.1e-57.el6   `` ``zlib-devel.x86_64 0:1.2.3-29.el6                          ` `作为依赖被安装:`` ``autoconf.noarch 0:2.63-5.1.el6   `` ``。。。` `更新完毕:`` ``openssl.x86_64 0:1.0.1e-57.el6                                                                                                                ` `作为依赖被升级:`` ``e2fsprogs.x86_64 0:1.41.12-24.el6        ``  ``e2fsprogs-libs.x86_64 0:1.41.12-24.el6        ``  ``krb5-libs.x86_64 0:1.10.3-65.el6        ``   ``libcom_err.x86_64 0:1.41.12-24.el6        ``   ``libss.x86_64 0:1.41.12-24.el6`
```

3. 离线安装-安装openssl-1.0.0.e.tar.gz脚本，下载[openssl](http://www.openssl.org/)（[openssl-1.0.0e.tar.gz](http://pan.baidu.com/s/1qYL3oVM)）包

```
`# tar zxvf openssl-1.0.1j.tar.gz  ``  ` `# cd openssl-1.0.1j  ``  ` `#./config  ``  ` `# make && make install`
```



- nginx编译过程

  nginx http://nginx.org/en/docs/configure.html 

```
# 创建/opt/component/nginx文件夹
# 将pcre2-10.39、zlib-1.2.11、openssl-openssl-3.4.0拷贝到文件夹/opt/component/nginx中，然后执行编译命令
[root@localhost service]# ./configure \
    --prefix=/opt/component/nginx \
    --with-http_stub_status_module \
    --with-http_ssl_module \
    --modules-path=path=/opt/component/nginx/modules  \
    --http-log-path=/opt/component/nginx/logs/access.log  \
    --error-log-path=/opt/component/nginx/logs/error.log  \
    --sbin-path=/opt/component/nginx/sbin/nginx \
    --conf-path=/opt/component/nginx/conf/nginx.conf \
    --pid-path=/opt/component/nginx/logs/nginx.pid \
    --with-pcre=/opt/component/nginx/pcre2-10.39 \
    --with-zlib=/opt/component/nginx/zlib-1.2.11 \
     --with-openssl=/opt/component/nginx/openssl-openssl-3.4.0
[root@localhost service]# make && make install
```
# 9、源码编译
在 Linux 中，将 find 命令找到的结果传递给 ls -l 显示详细信息，主要有以下三种最常用且高效的方法：

方法一：使用 -exec 配合 {} +（⭐推荐）
这是最高效的方式。{} 是找到文件的占位符，结尾的 + 会将所有找到的文件一次性打包传给 ls -l，减少系统进程开销。
find /opt/backend -name "console.log" -exec ls -l {} +

方法二：使用 -exec 配合 {} ;
这种方式会对每一个找到的文件单独执行一次 ls -l 命令。虽然效率稍低，但适合需要对单个文件进行特殊处理的场景（例如重命名等操作）。注意分号前需要加反斜杠转义。
find /opt/backend -name "console.log" -exec ls -l {} ;

方法三：结合管道与 xargs
通过管道将 find 的结果输出给 xargs 处理。如果文件名中包含空格等特殊字符，建议加上 -print0 和 xargs -0 来确保准确传递路径。
基础用法
find /opt/backend -name "console.log" | xargs ls -l

进阶用法（防止文件名带空格报错）
find /opt/backend -name "console.log" -print0 | xargs -0 ls -l

💡 额外技巧：让文件大小更易读
如果你希望查看的文件大小以人类可读的格式展示（例如自动换算为 K、M、G），可以将上述命令中的 ls -l 替换为 ls -lh。例如：
find /opt/backend -name "console.log" -exec ls -lh {} +