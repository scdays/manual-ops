# Preflight 操作手册（preflight.sh）

**脚本路径**：`/opt/install/manual/preflight.sh`（以下 manual 目录以 `/opt/install/manual` 为例）  
**作用**：在 SSH 终端里用菜单完成 **环境预检 → 部署指引 → 部署验收 → 日常运维**，无需记多条 playbook 命令。

**运行环境**：CentOS 7 / BC-Linux / openEuler 等，需 root 或具备 systemctl、写 `/opt` 的权限。

---

## 启动方式

```bash
cd /opt/install/manual
chmod +x preflight.sh
./preflight.sh
```

**命令行快捷入口**（不进主菜单）：

| 命令 | 作用 |
|------|------|
| `./preflight.sh` | 主菜单 |
| `./preflight.sh deploy` | 直接进入「一键部署」 |
| `./preflight.sh verify` | 直接进入「部署验收」 |
| `./preflight.sh inspect` | 直接进入「日常巡检」 |
| `./preflight.sh advanced` | 直接进入「高级功能」 |
| `./preflight.sh cluster` | 直接进入「多节点集群」 |
| `./preflight.sh checklist` | 查看首次安装一页纸清单 |

---

## 主菜单

| 选项 | 功能 |
|------|------|
| **1** | 环境准备（单机 / 多节点 / 环境检测） |
| **2** | 一键部署（本机中间件 + 后端 JAR） |
| **3** | 部署验收（本机端口、systemd、后端 unit） |
| **4** | 高级功能（启停、MySQL、Nacos、巡检、日志、增量更新） |
| **5** | 多节点集群（playbook 批量，实验功能） |
| **0** | 退出 |

推荐新环境顺序：**1 → 2 → 3**；已上线环境日常以 **4 → 8（巡检）** 为主。

---

## 1. 环境准备（预检）

主菜单选 **`1`**：

| 子选项 | 适用场景 | 说明 |
|--------|----------|------|
| **1** 单机全栈 | 一台机器装全部组件 | 自动把本机 IP 写入 `host-all.ini`、`public.conf` 的 `CLUSTER_ARRAY_*`；可改 MinIO 单机参数 |
| **2** 完整配置向导 | 多节点或自定义分配 | 调用 `playbook/variables.sh` 交互配置 |
| **3** 仅检测环境 | 安装前检查 | **操作系统名称、CPU 架构与核数**、内核版本、磁盘/内存、安装包目录、端口冲突（`preflight/env-check.sh`） |
| **4** 多节点集群向导 | 多机部署 | 进入主菜单 **5** 同等能力 |

**单机全栈操作示例**：

1. 主菜单 `1` → 子菜单 `1`  
2. 提示本机 IP 时直接回车（自动探测）或输入正确 IP  
3. 完成后按 Enter 返回  

密码、端口仍以 `variables/*.conf` 为准；复杂场景用子选项 **2**。

---

## 2. 一键部署

主菜单选 **`2`**，或执行 `./preflight.sh deploy`：

| 子选项 | 内容 |
|--------|------|
| **1** 标准套餐 | JDK、MySQL、Redis、ZK、Kafka、ES、Nacos、MinIO + 后端 JAR 全量 + 中间件 enable |
| **2** 最小套餐 | JDK、MySQL、Redis、Nacos + 后端 JAR |
| **3** 仅中间件 | 标准中间件，不含后端 JAR |
| **4** 仅后端 JAR | 只跑 `backend/setup.sh` |
| **5** 标准 + 立即启动 | 装完后按依赖启中间件、串行启后端 |

默认 **不自动启动业务**（选项 1～4）；需要装完即启选 **5**。

**注意**：

- 安装包需在 `CONTROL_PACKAGE_DIR`（常见 `/opt/resources/binary`）下存在对应 tar 包。  
- 若 `host-all.ini` 已是多节点分配，会提示「仅本机安装」；多机请用主菜单 **5**。  
- 耗时较长，确认提示输入 `y` 后继续。

---

## 3. 部署验收

主菜单选 **`3`**，或执行 `./preflight.sh verify`：

自动检查（本机）：

- MySQL / Redis / Nacos / ZK / Kafka / ES / MinIO 等 **端口**  
- 中间件 **systemd / Redis init.d** 状态  
- `wait-middleware.sh` 是否通过  
- 后端 **java_app-*.service** 是否已 enable（抽样）  

结束显示 OK / FAIL 统计，并生成报告：

`/opt/backend_backend/daemon-service/preflight-verify-<时间戳>.txt`

**建议**：部署完成、尚未业务验证前执行一次；FAIL 项可在高级菜单里启停或查日志排查。

---

## 4. 高级功能（日常运维）

主菜单选 **`4`**：

| 选项 | 功能 |
|------|------|
| **1** | 中间件日常启停 `component/daemon-startup.sh` |
| **2** | 中间件随机启动维护 `component/daemon-service.sh` |
| **3** | 后端日常启停 `backend/daemon-startup.sh` |
| **4** | 后端随机启动维护 `backend/daemon-service.sh` |
| **5** | MySQL 导入导出 `mysql/setup.sh` |
| **6** | Nacos 配置 `nacos/setup.sh` |
| **7** | 环境变量完整向导 `playbook/variables.sh` |
| **8** | **日常巡检**（磁盘、内存、组件与后端 unit 摘要、Nacos 就绪） |
| **9** | 后端日志 `backend/log.sh` |
| **10** | 增量脚本更新 `incremental/apply-update.sh` |
| **11** | playbook 批量组件 |
| **12** | playbook 批量后端 |
| **13** | playbook 批量前端 |
| **0** | 返回主菜单 |

### 日常巡检（最常用）

- 主菜单 **`4` → `8`**  
- 或：`./preflight.sh inspect`  

输出：磁盘/内存、中间件列表状态、后端各服务 active/enabled、Nacos readiness。

**升级脚本后、重启前**：建议执行两次巡检对比（与 Manual Ops Update 升级流程中「4→8」一致）。

### 启停与随机启动

| 场景 | 菜单路径 |
|------|----------|
| 启动全部中间件 | `4 → 1`，菜单里选 `0` 全选、`0` 启动 |
| 启动全部后端 | `4 → 3`，选 `0` 全选、`0` 启动 |
| 重生 unit 并 enable | `4 → 2` 或 `4 → 4`，选 `0` → `1` |

也可直接进入对应目录执行 `daemon-startup.sh` / `daemon-service.sh`。

### 增量更新脚本

`4 → 10`：调用 `apply-update.sh`（需已解压 `manual-ops-update` 的 payload 或本机已有 payload）。

---

## 5. 多节点集群（实验）

主菜单选 **`5`**，或 `./preflight.sh cluster`：

用于 **多台机器** 分配节点、SSH 检查、playbook 批量装中间件/后端/前端。  
单机全栈请优先用 **1 → 1**，避免与 **2 一键部署** 混用产生误解。

常用子项：节点分配总览、SSH 检查、批量 `component.sh -i`、批量 `backend.sh -i`、多节点端口验收等。

---

## 典型场景速查

### 新机器首次安装

```text
./preflight.sh
  1 → 1     # 单机环境
  2 → 1     # 标准部署（或 5 部署并启动）
  3         # 验收
```

### 只更新脚本、不重装业务

```text
./preflight.sh
  4 → 10    # apply-update（或按 Manual Ops Update 手册解压后执行）
  4 → 8     # 巡检
```

### 每日巡检

```bash
/opt/install/manual/preflight.sh inspect
# 或
cd /opt/install/manual && ./preflight.sh
# 4 → 8
```

### 业务起不来

```text
3           # 先看验收哪项 FAIL
4 → 1 / 3   # 按需启中间件或后端
4 → 9       # 看后端日志
```

---

## 命令一览

```bash
cd /opt/install/manual

./preflight.sh                    # 主菜单
./preflight.sh deploy             # 一键部署
./preflight.sh verify             # 部署验收
./preflight.sh inspect            # 日常巡检
./preflight.sh advanced           # 高级功能
./preflight.sh cluster            # 多节点
./preflight.sh checklist          # 安装清单
```

---

## 常见问题

| 现象 | 处理 |
|------|------|
| 菜单乱码/宽度异常 | 调大终端宽度；用 SSH 客户端 UTF-8 |
| 单机 IP 写成菜单序号 | 环境准备选 1 时 IP 留空或填真实 IP，勿填 1/2/3 |
| 一键部署缺安装包 | 检查 `/opt/resources/binary` 下是否有对应组件 tar 包 |
| 验收端口 FAIL | 服务未启动或 `variables` 中地址/端口不对；`4→1` 启动中间件 |
| 验收后端未 enable | `4→4`，选 `0` → `1` 重生并 enable |
| `LOCAL_SERVER_ADDRESS` 警告 | 运行 `playbook/variables.sh -l` 修正本机 IP |
| 多节点与菜单 2 冲突 | 多节点用菜单 **5** 批量部署，菜单 **2** 仅本机 |

---

*与 `/opt/install/manual/preflight/` 模块同步维护。*
