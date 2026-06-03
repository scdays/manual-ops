# Manual Ops Center

## 版本：V1.5.6

> **V1.5.6 主要变更**（详见 [manual/README.md](manual/README.md)）  
> - 中间件/数据库 **systemd 随机启动**（MySQL→Nacos 依赖、`wait-mysql.sh`）  
> - 后端 Java **`java_app-*.service`** + `daemon-startup.sh` / `daemon-service.sh`  
> - **`playbook/variables.sh`** 组件地址自动回填、MinIO 存储向导（`-m`）  
> - **`manual/incremental/`** 增量更新脚本（`build-bundle.sh` / `apply-update.sh`）  
> - **`manual/preflight.sh`** 部署前置 TUI（环境准备 → 一键部署 → 验收）

## 1、介绍

### 1.1 说明

本部署操作适用于所有服务器，系统均为纯净 mini 系统，系统要求见下一章节。

部署方式分为 **Shell 脚本** 与 **Ansible** 两种，选择其一即可。Shell 方式详见 [manual/README.md](manual/README.md)。

### 1.2 硬件要求

- [服务器资源配置评估表](helper/docs/guide/服务器资源配置评估表.xlsx)

（此手册以 CentOS 7.6 为例）

若现场服务器为其他版本，请联系研发制作对应版本的离线 yum 源。

- 被操作节点系统要求：首次安装时所有机器能够通过 **root** 帐号直连

---

## 2、安装目录

### 2.1 安装文件（示例）

```sh
/root
├── install.tar.gz
├── ansibletools1.0.tar.gz
├── local-repo-centos7.6mini-yyyymmdd.tar.gz
```

解压：

```bash
tar -zxf local-repo-centos7.6mini-yyyymmdd.tar.gz -C /root
tar -zxf install.tar.gz -C /root
```

### 2.2 解压后目录结构

```bash
/root
├── install
│   ├── ansible/          # Ansible 部署（见 ansible/README.md）
│   ├── manual/           # Shell 部署主目录 → 见 manual/README.md
│   │   ├── component/    # 中间件安装（02~09）
│   │   ├── backend/      # 后端 Java 部署与启停
│   │   ├── frontend/
│   │   ├── mysql/
│   │   ├── nacos/
│   │   ├── playbook/     # 一键入口（component/backend/frontend/variables）
│   │   ├── variables/    # public.conf、host-all.ini 等
│   │   ├── lib/          # 轻量公共库 lite.sh（探测/屏障脚本）
│   │   ├── incremental/  # 增量更新打包与应用
│   │   ├── preflight/    # 部署前置 TUI 模块
│   │   └── preflight.sh  # 部署前置入口（TUI）
│   ├── package/
│   └── templates/
│       └── backend_local/
│           ├── mysql/
│           └── nacos/
└── local-repo/yum/
```

### 2.3 Shell 部署路径约定

安装完成后，常见路径（`CONTROL_MANUAL_DIR` 可在 `variables/public.conf` 中配置，默认 `/opt/install/manual`）：

| 用途 | 路径 |
|------|------|
| 部署脚本 | `/opt/install/manual` |
| 模板与初始化数据 | `/opt/install/templates` |
| 中间件二进制包 | `/opt/resources/binary` |
| 后端 JAR | `/opt/resources/java-jars` |
| 前端静态资源 | `/opt/resources/statics` |

---

## 3、Shell 部署快速指引

完整步骤见 [manual/README.md](manual/README.md)。以下为 V1.5.6 常用入口摘要。

### 3.0 部署前置控制台（推荐首次安装）

```bash
/opt/install/manual/preflight.sh              # 主 TUI：环境准备 → 一键部署 → 验收
/opt/install/manual/preflight.sh deploy       # 快捷部署
/opt/install/manual/preflight.sh verify       # 快捷验收
/opt/install/manual/preflight.sh advanced     # 启停 / MySQL / Nacos / 巡检 / 增量
```

单机全栈可先选「环境准备 · 单机全栈」，再选标准套餐一键部署；多节点或复杂调参仍走 `playbook/variables.sh` 与高级菜单。

### 3.1 变量与节点配置

```bash
cd /opt/install/manual/playbook
./variables.sh              # 交互向导（本机 IP → 节点 → 组件分配 → 变量 → MinIO 存储）
./variables.sh -lncv        # 分步：本机 / 节点 / 组件 / 变量
./variables.sh -m             # 仅 MinIO 存储布局（纠删码/磁盘）
```

**变量向导要点：**

- 组件节点分配后，MySQL/Nacos/Redis 等地址会 **自动写入** 对应 `variables/*.conf`
- **MinIO 单节点** 默认自动 `ERASURE=0`（简单模式）；多节点集群回车即应用简单模式
- 强制 MinIO 交互：`MINIO_STORAGE_INTERACTIVE=1 ./variables.sh -m`

### 3.2 中间件与后端

```bash
# 中间件（component 目录序号脚本）
./playbook/component.sh -i

# 中间件日常启停（systemd，推荐）
./playbook/component.sh -ds              # 或 component/daemon-startup.sh
./component/daemon-service.sh            # 维护随机启动 unit

# 后端：部署 JAR + 生成 systemd unit（enable，不自动 start）
./playbook/backend.sh -i

# 日常启停（systemd，推荐）
./playbook/backend.sh -ds              # 或 backend/daemon-startup.sh

# 从 Nacos 拉取全部服务配置到本地
./nacos/04.pull.sh -i                   # 默认 /opt/storage/nacos/config

# 维护随机启动 unit
./backend/daemon-service.sh

# 传统 startup.sh 方式
./playbook/backend.sh -t
```

### 3.3 随机启动（systemd）

- 中间件：MySQL / Nacos 等已改为 **systemd** 管理，Nacos 依赖 MySQL 就绪后再启动
- 后端：`java_app-<服务名>.service`，启动前 `wait-middleware.sh`，支持 `RandomizedDelaySec` 错峰与 `java-apps.slice` CPU 限流
- 批量启动限流：`START_MODE=serial START_INTERVAL=15 ./backend/daemon-startup.sh -o 0 -s 0`

### 3.4 仅更新 preflight（小范围热修）

```bash
cd manual/incremental && ./build-preflight-bundle.sh
# 目标机解压后同样执行 apply-update.sh
```

首次安装步骤见 `manual/preflight/CHECKLIST.md` 或 `preflight.sh checklist`。

### 3.5 增量更新（不覆盖整包）

在构建机：

```bash
cd auto-forge/manual/incremental
./build-bundle.sh    # 生成 incremental-manual-update.tgz
```

在目标机：

```bash
# 解压后执行 apply-update.sh，或指定 public.conf 中的 CONTROL_MANUAL_DIR
PUB_CONF=/opt/install/manual/variables/public.conf ./apply-update.sh
systemctl daemon-reload
# 若更新了 java_app unit，需 backend/daemon-service.sh 重新生成
```

`files.list` 内路径以 **`manual/...`** 开头，与仓库顶级目录名无关。

**注意：** 增量包 **不会** 覆盖 `variables/public.conf`、`variables/component.conf` 等现场配置；若脚本版本需要新变量，请对照仓库模板手工追加到生产环境。

---

## 4、部署方式对照

| 方式 | 文档 | 说明 |
|------|------|------|
| Shell | [manual/README.md](manual/README.md) | 单机/小规模，脚本交互 |
| Ansible | [ansible/README.md](ansible/README.md) | 多节点批量 |

Ansible 依赖：`/root/install`、`ansibletools1.0.tar.gz`、本地 yum 源包等。

---

## 5、后端软件版本

| 软件名称 | 软件版本 | 说明 | 操作系统 |
| -------- | -------- | ---- | -------- |
| nacos | 1.4.7 | 注册/配置中心 | CentOS-7+ / BC-Linux 7+ |
| kafka | 2.12-3.4.0 | 消息中间件 | 同上 |
| zookeeper | 3.8.3 | 协调服务 | 同上 |
| elasticsearch | 6.8.23 | 检索存储 | 同上 |
| mysql | 8.0.36 | 关系库 | CentOS-7 / BC-Linux 7 |
| redis | 5.0.14 | 缓存 | 同上 |
| nginx | 1.22.1 | 反向代理 | 同上 |
| jdk/jre | 8u202 | 运行环境 | 同上 |
| minio | RELEASE.2023-04-13 | 对象存储 | 同上 |

| 组件名称 | 版本 |
| -------- | ---- |
| spring cloud | 2.2.2.RELEASE |
| spring-boot | 2.2.10.RELEASE |
| liquibase | 3.8.9 |
| lombok | 1.18.12 |
| mybatis-plus | 3.3.1 |
| mybatis | 3.5.3 |

---

## 6、下载地址（ARM 示例）

```
JDK:    https://www.oracle.com/java/technologies/javase/javase8-archive-downloads.html
MINIO:  wget https://dl.minio.org.cn/server/minio/release/linux-arm64/minio
REDIS:  wget https://download.redis.io/releases/redis-5.0.14.tar.gz
MYSQL:  wget https://dev.mysql.com/get/Downloads/MySQL-8.0/mysql-8.0.40-linux-glibc2.28-aarch64.tar.xz
```

---

## 7、相关文档

| 文档 | 路径 |
|------|------|
| Shell 部署详细手册 | [manual/README.md](manual/README.md) |
| Ansible 部署 | [ansible/README.md](ansible/README.md) |
| ES 迁移 | [helper/docs/guide/Elasticsearch 离线集群至单节点迁移操作手册.md](helper/docs/guide/Elasticsearch%20离线集群至单节点迁移操作手册.md) |
| Kafka + ZK | [helper/docs/guide/Kafka + ZooKeeper 部署文档（含 SASL 安全配置）.md](helper/docs/guide/Kafka%20+%20ZooKeeper%20部署文档（含%20SASL%20安全配置）.md) |
