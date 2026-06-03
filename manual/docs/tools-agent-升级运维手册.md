# tools-agent 升级与运维手册

> 适用：ESMP Manual Ops Center V1.5.6+ 遗留后端 **tools-agent**  
> 脚本目录示例：`/opt/install-v1.5.5/manual`（请按现场 `CONTROL_MANUAL_DIR` 替换）  
> 后端目录默认：`/opt/backend`

**中间件 / 标准后端启停与随机启动**见：[运维-中间件与后端启停手册.md](运维-中间件与后端启停手册.md)

---

## 1. 背景说明

| 项目 | 说明 |
|------|------|
| 原部署 | `/opt/backend/tools-agent-1.0-SNAPSHOT`，仅含 **`start.sh`**，无标准 `setup.sh` 生成的 `startup.sh` |
| 目标部署 | `/opt/backend/tools-agent`，标准化目录与配置 |
| 服务特性 | **不注册 Nacos**；必须先启动 **tools-admin** |
| 随机启动 | systemd unit：`java_app-tools-agent.service` |

### 1.1 升级前后对照

| 项 | 升级前 | 升级后 |
|----|--------|--------|
| 部署目录 | `tools-agent-1.0-SNAPSHOT` | `tools-agent` |
| JAR | `lib/tools-agent-1.0-SNAPSHOT.jar` | `lib/tools-agent-1.0.jar` |
| 配置 | 包内 `application.yml` | `config/application.yml`（本地覆盖） |
| 配置内服务名 | `tools-agent-1.0-SNAPSHOT` | **`tools-agent`** |
| 启停 | 仅 `start.sh` | `start.sh` + `startup.sh`（包装器）+ `daemon-startup.sh` |

---

## 2. 前置条件

1. **manual 脚本已更新**到含 tools-agent 遗留机制的版本（增量包或全量同步）。
2. 源目录存在且含 JAR：  
   `/opt/backend/tools-agent-1.0-SNAPSHOT/lib/tools-agent-1.0-SNAPSHOT.jar`
3. **tools-admin** 已部署（目录 `/opt/backend/tools-admin`），启动 tools-agent 前需先运行。
4. 有 root 或具备 `systemctl`、写 `/opt/backend` 的权限。

### 2.1 需同步的关键文件

```
manual/backend/tools-agent-install.sh          # 一键入口（推荐）
manual/backend/legacy/tools-agent-bootstrap.sh
manual/backend/legacy/tools-agent-extract-config.sh
manual/backend/legacy/tools-agent-start.sh.template
manual/backend/legacy/tools-agent-lib.sh
manual/backend/legacy/tools-agent-fix-crlf.sh
manual/backend/legacy/startup-wrapper.sh
manual/backend/legacy-services.ini
manual/backend/legacy-enable.sh
manual/backend/legacy-java-app.sh
manual/backend/wait-backend-service.sh
manual/lib/lite.sh
```

---

## 3. 一键升级（推荐）

```bash
cd /opt/install-v1.5.5/manual/backend   # 按现场路径修改

chmod +x tools-agent-install.sh \
  legacy/tools-agent-bootstrap.sh \
  legacy/tools-agent-extract-config.sh \
  legacy/tools-agent-fix-crlf.sh

# 默认：拷贝 + JAR 改名 + 提取配置 + 安装脚本 + enable 随机启动
bash ./tools-agent-install.sh
```

### 3.1 常用参数

| 参数 | 含义 |
|------|------|
| （无） | 完整安装；目标目录已存在则**跳过拷贝** |
| `--force` | 备份已有 `tools-agent` 后重新从 SNAPSHOT 拷贝 |
| `--no-unit` | 只装目录与脚本，不 `enable` systemd |
| `--debug` | 入口脚本以 `bash -x` 执行，便于排错 |

示例：

```bash
bash ./tools-agent-install.sh --force
```

### 3.2 安装过程（9 步回显）

脚本会逐步打印 **【步骤 x/9】**，主要包括：

1. 检查源目录 `tools-agent-1.0-SNAPSHOT` 与源 JAR  
2. 检查依赖 `tools-admin` 目录/进程（仅提示，不阻断安装）  
3. `cp -a` 拷贝到 `/opt/backend/tools-agent`  
4. JAR 重命名：`tools-agent-1.0-SNAPSHOT.jar` → `tools-agent-1.0.jar`  
5. 从 JAR 提取 `config/application.yml`，并替换 `tools-agent-1.0-SNAPSHOT` → `tools-agent`  
6. 安装 `start.sh`（读取本地配置，去除 CRLF）  
7. 安装 `startup.sh` 包装器，执行 `legacy-enable.sh`  
8. 检查 `java_app-tools-agent.service` 是否已 enable  
9. 输出汇总与下一步提示  

---

## 4. 分步升级（与一键等价）

若需手工执行或排查，按下列顺序操作。

### 4.1 拷贝目录

```bash
cp -a /opt/backend/tools-agent-1.0-SNAPSHOT /opt/backend/tools-agent
```

### 4.2 JAR 重命名

```bash
cd /opt/backend/tools-agent/lib
mv -f tools-agent-1.0-SNAPSHOT.jar tools-agent-1.0.jar
ls -l tools-agent-1.0.jar
```

### 4.3 提取并修正 application.yml

```bash
bash /opt/install-v1.5.5/manual/backend/legacy/tools-agent-extract-config.sh \
  /opt/backend/tools-agent
```

或手工：

```bash
mkdir -p /opt/backend/tools-agent/config
unzip -p /opt/backend/tools-agent/lib/tools-agent-1.0.jar \
  BOOT-INF/classes/application.yml \
  > /opt/backend/tools-agent/config/application.yml

# 服务名：SNAPSHOT → tools-agent
sed -i 's/tools-agent-1.0-SNAPSHOT/tools-agent/g' \
  /opt/backend/tools-agent/config/application.yml
```

### 4.4 安装 start.sh

```bash
cp -a /opt/install-v1.5.5/manual/backend/legacy/tools-agent-start.sh.template \
  /opt/backend/tools-agent/start.sh
chmod +x /opt/backend/tools-agent/start.sh
sed -i 's/\r$//' /opt/backend/tools-agent/start.sh
```

`start.sh` 启动参数要点：

- 工作目录：`/opt/backend/tools-agent`
- 读取：`config/application.yml`（`--spring.config.additional-location=file:...`）
- JAR：`lib/tools-agent-1.0.jar`

### 4.5 安装 startup 包装器与随机启动

```bash
cd /opt/install-v1.5.5/manual/backend
bash ./legacy-enable.sh tools-agent --unit
systemctl daemon-reload
systemctl is-enabled java_app-tools-agent.service
```

---

## 5. 升级后目录结构

```
/opt/backend/tools-agent/
├── lib/tools-agent-1.0.jar
├── config/application.yml      # 本地配置（必改现场参数）
├── start.sh                    # 手工启停
├── startup.sh                  # 包装器 → source start.sh（systemd 用）
├── logs/
├── drivers/
└── ...
```

---

## 6. 配置修改

```bash
vi /opt/backend/tools-agent/config/application.yml
```

确认已无 `tools-agent-1.0-SNAPSHOT`（应为 `tools-agent`）：

```bash
grep tools-agent /opt/backend/tools-agent/config/application.yml
```

---

## 7. 启停与依赖顺序

### 7.1 依赖关系

```
tools-admin（必须先就绪）
    ↓
tools-agent
```

### 7.2 检查 tools-admin

```bash
ps -ef | grep java | grep tools-admin
/bin/bash /opt/install-v1.5.5/manual/backend/wait-backend-service.sh tools-admin
```

成功示例：

```text
后端依赖 [tools-admin]                                      OK
[wait-backend-service] tools-admin 已就绪 pid=xxxxx
```

若长时间只有旋转符号 `-`，说明 **tools-admin 未启动**，请先：

```bash
systemctl start java_app-tools-admin.service
# 或
cd /opt/install-v1.5.5/manual/backend && ./daemon-startup.sh
```

带进度：

```bash
WAIT_VERBOSE=1 /opt/install-v1.5.5/manual/backend/wait-backend-service.sh tools-admin
```

### 7.3 启动 tools-agent

```bash
cd /opt/backend/tools-agent
./start.sh start -q          # -q：不 tail 日志（适合脚本/systemd）
./start.sh status
```

### 7.4 运维菜单（批量后端）

```bash
cd /opt/install-v1.5.5/manual/backend
./daemon-startup.sh            # 交互，列表中显示 tools-agent [legacy]
```

**说明**：tools-agent 在 `legacy-services.ini` 中标记了 `skip_nacos`，**不会**做 Nacos 注册校验。

非交互示例：

```bash
START_MODE=serial ./daemon-startup.sh -o 0 -s 0
```

### 7.5 systemd

| 项 | 值 |
|----|-----|
| unit 名 | `java_app-tools-agent.service` |
| 依赖 unit | `java_app-tools-admin.service` |
| 启动前 | `wait-middleware.sh`、`wait-backend-service.sh tools-admin` |

```bash
systemctl start java_app-tools-agent.service
systemctl status java_app-tools-agent.service
journalctl -u java_app-tools-agent.service -n 80 --no-pager
```

---

## 8. 随机启动维护

```bash
cd /opt/install-v1.5.5/manual/backend
./daemon-service.sh            # 选 tools-agent [legacy] → 重新生成并 enable
```

或：

```bash
bash ./legacy-enable.sh tools-agent --unit
```

---

## 9. 常见问题

### 9.1 `JAVA_OPT: unbound variable`

**原因**：在 `set -u` 下直接 `source backend.conf`。  
**处理**：使用新版 `tools-agent-install.sh` / `wait-backend-service.sh`（通过 `lite_load_conf_install` 加载）。

临时绕过：

```bash
bash +u ./tools-agent-install.sh
```

### 9.2 `/bin/bash^M: bad interpreter` 或 `$'\r': command not found`

**原因**：脚本为 Windows 换行（CRLF）。  
**处理**：

```bash
bash /opt/install-v1.5.5/manual/backend/legacy/tools-agent-fix-crlf.sh \
  /opt/backend/tools-agent
```

或：

```bash
sed -i 's/\r$//' /opt/backend/tools-agent/start.sh /opt/backend/tools-agent/startup.sh
```

### 9.3 配置加载失败（install 脚本）

检查：

```bash
ls -la /opt/install-v1.5.5/manual/variables/public.conf
ls -la /opt/install-v1.5.5/manual/variables/backend.conf
grep '^BACKEND_DIR=' /opt/install-v1.5.5/manual/variables/backend.conf
```

### 9.4 `wait-backend-service.sh tools-admin` 一直转圈

**原因**：未检测到 tools-admin Java 进程。  
**处理**：先启动 tools-admin（见 7.2），再启 tools-agent。

### 9.5 application.yml 仍是 SNAPSHOT 名称

```bash
sed -i 's/tools-agent-1.0-SNAPSHOT/tools-agent/g' \
  /opt/backend/tools-agent/config/application.yml

# 或重新提取
bash .../legacy/tools-agent-extract-config.sh /opt/backend/tools-agent
```

### 9.6 安装脚本无回显、未生成 tools-agent 目录

1. 使用 `bash ./tools-agent-install.sh`，不要依赖损坏的可执行位。  
2. 看是否有 `[tools-agent-install]` 开头日志；若无，检查是否仍为旧脚本。  
3. 确认源目录 `/opt/backend/tools-agent-1.0-SNAPSHOT` 存在。

---

## 10. 验收清单

- [ ] `/opt/backend/tools-agent/lib/tools-agent-1.0.jar` 存在  
- [ ] `/opt/backend/tools-agent/config/application.yml` 存在且无 `tools-agent-1.0-SNAPSHOT`  
- [ ] `./start.sh status` 正常，无 `^M` 报错  
- [ ] `tools-admin` 已运行，`wait-backend-service.sh tools-admin` 显示 OK  
- [ ] `./start.sh start -q` 后进程含 `tools-agent-1.0.jar`  
- [ ] `systemctl is-enabled java_app-tools-agent.service` 为 enabled（若需随机启动）  
- [ ] `daemon-startup.sh` 列表中可见 `tools-agent [legacy]`，启动不报 Nacos 错误  

---

## 11. 命令速查

| 场景 | 命令 |
|------|------|
| 一键升级 | `cd .../manual/backend && bash ./tools-agent-install.sh` |
| 强制重拷 | `bash ./tools-agent-install.sh --force` |
| 修 CRLF + yml | `bash ./legacy/tools-agent-fix-crlf.sh /opt/backend/tools-agent` |
| 改配置 | `vi /opt/backend/tools-agent/config/application.yml` |
| 等 admin | `wait-backend-service.sh tools-admin` |
| 启 agent | `cd /opt/backend/tools-agent && ./start.sh start -q` |
| 状态 | `./start.sh status` 或 `systemctl status java_app-tools-agent` |
| 后端菜单 | `./daemon-startup.sh` / `./daemon-service.sh` |

---

## 12. legacy-services.ini 说明

```ini
# 格式：服务ID|目录|JAR匹配串|依赖|标志
tools-agent|tools-agent|tools-agent-1.0.jar|tools-admin|skip_nacos
```

| 字段 | 值 | 含义 |
|------|-----|------|
| 服务 ID | `tools-agent` | unit 名 `java_app-tools-agent.service` |
| 目录 | `tools-agent` | 相对 `BACKEND_DIR` |
| JAR 匹配 | `tools-agent-1.0.jar` | 进程检测用 |
| 依赖 | `tools-admin` | 启动前等待 |
| 标志 | `skip_nacos` | daemon-startup 跳过 Nacos 校验 |

---

*文档版本：与 manual-ops-center tools-agent 遗留后端方案同步维护。*
