# 首次安装 Checklist（一页纸）

> 入口：`preflight.sh` 或 `/opt/install/manual/preflight.sh`  
> 适用：CentOS 7 / BC-Linux / openEuler，单机全栈或已配置 `variables/` 的环境  
> **多节点**：主菜单 `[5]` 或 `preflight.sh cluster`（playbook 批量，实验特性）

---

## 安装前（一次性）

| # | 项 | 命令 / 说明 |
|---|----|-------------|
| 1 | 解压安装包 | `tar -zxvf install.tar.gz -C /opt`；`tar -zxvf resources.tar.gz -C /opt` |
| 2 | 确认目录 | `manual` → `/opt/install/manual`；二进制 → `/opt/resources/binary`；JAR → `/opt/resources/java-jars` |
| 3 | hosts（多节点） | 各节点 `/etc/hosts` 互解析 |
| 4 | 本机 IP 正确 | `grep LOCAL_SERVER_ADDRESS variables/public.conf` 须为 **真实 IP**（勿为菜单序号 `1`） |
| 5 | 可选软链 | `ln -sf /opt/install/manual/preflight.sh /usr/local/bin/preflight.sh` |

---

## TUI 三步（推荐）

| 步骤 | 菜单 | 做什么 |
|------|------|--------|
| **1** | 环境准备 | **单机全栈**：本机 IP 留空自动探测；或 **完整向导** `variables.sh` |
| **2** | 一键部署 | **标准套餐**（首次）；需要可先 **仅中间件**，再 **仅后端 JAR** |
| **3** | 部署验收 | 端口 + systemd + `wait-middleware`；失败看报告 `/opt/backend_backend/daemon-service/preflight-verify-*.txt` |

快捷：`preflight.sh deploy` → `preflight.sh verify`

---

## 验收通过标准（摘要）

- MySQL / Redis / Nacos / ZK / Kafka / MinIO 端口 OK（地址与 `nacos.conf`、`mysql.conf` 一致）
- 本机中间件 **systemd/init.d active**（ES 在远程节点时显示 `[SKIP]` 属正常）
- `wait-middleware` 通过
- 后端 `java_app-*.service` 已 **enabled**（未 start 也属预期，按需高级菜单启停）

---

## 安装后（按需）

| 项 | 命令 |
|----|------|
| 启动中间件 | `component/daemon-startup.sh -o 0 -s 0` 或 高级菜单 [1] |
| 启动后端 | `backend/daemon-startup.sh -o 0 -s 0` 或 高级菜单 [3] |
| 日常巡检 | `preflight.sh inspect` 或高级 [8] |
| **多节点集群** | `preflight.sh cluster`：SSH → variables → component/backend 批量 |
| 仅更新 preflight | 应用 `preflight-manual-update.tgz`（见 `incremental/build-preflight-bundle.sh`） |
| 全量脚本增量 | `incremental-manual-update.tgz` + `apply-update.sh`（**不覆盖** `variables/*`） |

---

## 常见坑

1. **`LOCAL_SERVER_ADDRESS=1`** → 运行 `playbook/variables.sh -l` 或环境准备单机全栈重写。  
2. **软链后找不到模块** → 使用已修复 symlink 的 `preflight.sh`（`readlink -f BASH_SOURCE`）。  
3. **ES inactive 但端口 OK** → ES 在其它节点，看 `[SKIP]` 即可。  
4. **多节点** → 仍用 `playbook/component.sh` 批量；preflight 偏单机向导。

---

打印：`preflight.sh checklist` 或 `cat /opt/install/manual/preflight/CHECKLIST.md`
