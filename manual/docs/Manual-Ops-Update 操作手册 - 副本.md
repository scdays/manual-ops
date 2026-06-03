# Manual Ops Update 升级手册

**发布物**：`manual-ops-update.tar.gz`（已含增量脚本 `payload`，无需再解压其它 tgz）  
**manual 目录**：以下以 `/opt/install/manual` 为例，现场若为 `/opt/install-v1.5.5/manual` 请替换路径。

**说明**：步骤 5、6 仅重生 systemd 并设置开机自启，**不重启业务**；全部做完后做步骤 8 巡检（仍未重启前）。

---

## 操作步骤

### 1. 解压发布包

```bash
tar -zxvf manual-ops-update.tar.gz -C /opt
```

确认：

```bash
ls /opt/manual-ops-update/incremental/apply-update.sh
ls /opt/manual-ops-update/incremental/payload/manual
```

---

### 2. 更新 incremental 脚本

```bash
PUB_CONF=/opt/install/manual/variables/public.conf \
  bash /opt/manual-ops-update/incremental/apply-update.sh
```

看到 `[apply] done. daemon-reload ok.` 即完成。旧文件备份在：

`/opt/backend_backend/daemon-service/manual-incremental-backup/<时间戳>/`

---

### 3. 手工改 component.conf（MinIO）

```bash
vi /opt/install/manual/variables/component.conf
```

在 **MinIO 区域**（`MINIO_PORT` 等配置）**后面**追加：

```properties
# MinIO 存储布局（见 component/08.minio.sh#cluster_conf）
# 纠删码: 0=关闭（单机单目录 / 集群每节点单目录）；1=开启（多盘纠删码，DISK_MNT_NUM 生效）
MINIO_ERASURE_CODE_ENABLE=0
# 纠删码开启时：单机/集群每节点数据目录数量，有效范围 4~16（关闭纠删码时可保持 1）
MINIO_DISK_MNT_NUM=4
# 数据目录前缀，实际路径为 .../data/${PREFIX}1、${PREFIX}2 ...
MINIO_DISK_PREFIX=node
```

---

### 4. 安装 tools-agent

```bash
cd /opt/install/manual/backend
bash ./tools-agent-install.sh
```

（目录已存在且不重拷则直接执行；要覆盖重拷加 `--force`）

脚本会：从 `/opt/backend/tools-agent-1.0-SNAPSHOT` 拷到 `/opt/backend/tools-agent`、JAR 改为 `tools-agent-1.0.jar`、生成 `config/application.yml`、安装 `start.sh` 与随机启动 unit。需先有 **tools-admin** 部署目录。

**人工检查：**`/opt/backend/tools-agent-1.0-SNAPSHOT` 下面是否包含类似`config/application.yml`的路径或文件，如包含，需要手动拷贝`application.yml`到`/opt/backend/tools-agent/config文件夹`下覆盖文件。

---

### 5. 中间件随机启动

```bash
cd /opt/install/manual/component
./daemon-service.sh
```

| 提示 | 输入 |
|------|------|
| 请输入组件序号 [0-选择全部] | `0` |
| 请输入操作序号 | `1` |

（`1` = 重新生成随机启动文件并设置随机启动）

---

### 6. 后端随机启动

```bash
cd /opt/install/manual/backend
./daemon-service.sh
```

| 提示 | 输入 |
|------|------|
| 请输入服务序号 [0-选择全部] | `0` |
| 请输入操作序号 | `1` |

---

### 7. 日常巡检（升级过程中，可选）

```bash
cd /opt/install/manual
./preflight.sh
```

| 菜单 | 输入 |
|------|------|
| 主菜单 | `4`（高级功能） |
| 高级功能 | `8`（日常巡检） |

---

### 8. 日常巡检（全部升级完成后、重启前 — 必做）

尚未重启服务器时，再执行一次巡检作为验收：

```bash
cd /opt/install/manual
./preflight.sh
```

同样：**`4` → `8`**。记录 FAIL 项；通过后由负责人安排重启或分批启停验证。

---

## 命令一览

```bash
tar -zxvf manual-ops-update.tar.gz -C /opt

PUB_CONF=/opt/install/manual/variables/public.conf \
  bash /opt/manual-ops-update/incremental/apply-update.sh

vi /opt/install/manual/variables/component.conf

bash /opt/install/manual/backend/tools-agent-install.sh

cd /opt/install/manual/component && ./daemon-service.sh    # 0 → 1
cd /opt/install/manual/backend && ./daemon-service.sh       # 0 → 1

cd /opt/install/manual && ./preflight.sh                     # 4 → 8（做两次：步骤7可选、步骤8必做）
```

---

## 常见问题

| 现象 | 处理 |
|------|------|
| apply 报 CONTROL_MANUAL_DIR | 检查 `PUB_CONF` 是否指向本机 `variables/public.conf` |
| tools-agent `^M` 报错 | `sed -i 's/\r$//' /opt/backend/tools-agent/start.sh /opt/backend/tools-agent/startup.sh` |
| wait / 启 agent 失败 | 先启动 tools-admin，再启 tools-agent |
| 巡检部分 FAIL | 未重启前部分端口未监听属正常，以步骤 8 整体结果为准 |
