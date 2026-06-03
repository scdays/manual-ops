# DX Docker 容器开机自启升级手册

> 适用场景：Greenbone/GVM 相关 Docker 栈（project 名 `dx`），服务器重启后容器无法启动，或需自动执行 `dx-ospd-openvas-1` 内两条 Python 进程。  
> 适用环境：CentOS 7.x / 同类 Linux，已安装 Docker 与 docker-compose。

---

## 1、问题说明

### 1.1 现象

服务器重启后，执行 `docker start <容器ID>` 或部分容器无法自动恢复，报错类似：

```text
Error response from daemon: network 874a12b3a30514d8d32a624a591c95be3ed90c081401421938aef607de4d98e7 not found
Error: failed to start containers: xxxxx
```

手动执行以下命令后可恢复：

```bash
docker-compose -f /opt/docker-compose.yml -p dx down
docker-compose -f /opt/docker-compose.yml -p dx up -d
```

### 1.2 根因

- 旧容器仍绑定已不存在的 **Docker 网络 ID**（网络被删除或重建后 ID 变化）。
- 常见触发：`docker-compose down`、`docker network prune`、清理脚本、或开机脚本使用 `docker start` 启动旧容器。
- 业务还需在容器 **`dx-ospd-openvas-1`** 内启动两条 Python 进程，容器 Up 不等于业务可用。

### 1.3 升级目标

| 目标 | 说明 |
|------|------|
| Docker 开机自启 | `systemctl enable docker` |
| 容器编排自启 | systemd 托管 `dx.service` |
| 网络异常自愈 | 检测到 `network ... not found` 时自动 `down + up` |
| 正常机器零打扰 | 默认 `up -d --no-recreate`，不重建已在跑的容器 |
| Python 后置初始化 | 两条进程启动成功后才算服务启动成功 |

---

## 2、环境确认（升级前必做）

在**两台服务器**上分别执行，记录输出备查。

### 2.1 确认 compose 与项目名

```bash
ls -l /opt/docker-compose.yml
docker-compose -f /opt/docker-compose.yml -p dx ps
```

### 2.2 确认目标容器名

```bash
docker ps -a --format 'table {{.Names}}\t{{.Status}}\t{{.Image}}' | grep dx-
```

预期存在容器 **`dx-ospd-openvas-1`**（镜像一般为 `dx/ospd-openvas:stable` 或 community 版）。

### 2.3 确认 Python 业务路径（容器内）

```bash
docker exec dx-ospd-openvas-1 ls -l /var/run/ospd/vs_manage_web/manage.py
```

### 2.4 确认 Docker 版本（参考）

```bash
docker --version
docker-compose --version
```

```bash
[root@localhost dx]# docker --version
Docker version 20.10.22, build 3a2c30b
[root@localhost dx]# docker-compose --version
Docker Compose version v2.27.0
```

实验室参考版本：

- Docker 20.10.22
- docker-compose 2.27.0

---

## 3、升级内容概览

本次升级新增两个文件：

| 路径 | 作用 |
|------|------|
| `/opt/dx/start_dx.sh` | 启动编排脚本（compose up + 自愈 + Python 初始化） |
| `/etc/systemd/system/dx.service` | systemd 开机自启单元 |

**不会修改** `/opt/docker-compose.yml` 及现有数据卷。

---

## 4、现场升级步骤

> 以下命令需 **root** 执行。两台服务器操作相同。

### 4.1 创建脚本目录

```bash
mkdir -p /opt/dx
```

### 4.2 创建启动脚本

```bash
cat > /opt/dx/start_dx.sh << 'EOF'
#!/usr/bin/env bash
set -euo pipefail

COMPOSE_FILE="/opt/docker-compose.yml"
PROJECT="dx"
CONTAINER="dx-ospd-openvas-1"

compose() { docker-compose -f "$COMPOSE_FILE" -p "$PROJECT" "$@"; }

wait_running() {
  local tries="${1:-90}"
  for _ in $(seq 1 "$tries"); do
    local state
    state="$(docker inspect -f '{{.State.Status}}' "$CONTAINER" 2>/dev/null || true)"
    [[ "$state" == "running" ]] && return 0
    sleep 2
  done
  return 1
}

post_init_python_once() {
  docker exec "$CONTAINER" /bin/bash -lc '
set -e
pgrep -f "vs_manage_web/manage.py runserver 0.0.0.0:8010" >/dev/null \
  || (nohup /usr/bin/python3 /var/run/ospd/vs_manage_web/manage.py runserver 0.0.0.0:8010 --noreload > /var/log/gvm/vsscan.log 2>&1 &)
pgrep -f "vs_manage_web/manage.py cronloop" >/dev/null \
  || (nohup /usr/bin/python3 /var/run/ospd/vs_manage_web/manage.py cronloop > /var/log/gvm/cronloop.log 2>&1 &)

pgrep -f "vs_manage_web/manage.py runserver 0.0.0.0:8010" >/dev/null
pgrep -f "vs_manage_web/manage.py cronloop" >/dev/null
'
}

echo "[dx] compose up -d --no-recreate"
up_log="$(mktemp)"
set +e
compose up -d --no-recreate 2>&1 | tee "$up_log"
up_rc=${PIPESTATUS[0]}
set -e

heal() {
  echo "[dx] healing with down + up"
  compose down --remove-orphans || true
  compose up -d
}

if [[ "$up_rc" -ne 0 ]] && grep -qE 'network [0-9a-f]{12,} not found' "$up_log"; then
  heal
fi

if ! wait_running 90; then
  heal
  wait_running 90
fi

echo "[dx] post-init python"
for _ in {1..60}; do
  if post_init_python_once; then
    echo "[dx] OK"
    exit 0
  fi
  sleep 2
done

echo "[dx] FAILED: python post-init did not stabilize"
exit 1
EOF

chmod +x /opt/dx/start_dx.sh
dos2unix /opt/dx/start_dx.sh 2>/dev/null || true
```

### 4.3 创建 systemd 单元

```bash
cat > /etc/systemd/system/dx.service << 'EOF'
[Unit]
Description=dx docker compose + post-init python
Requires=docker.service
After=docker.service network-online.target
Wants=network-online.target

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/opt/dx/start_dx.sh
TimeoutStartSec=900

[Install]
WantedBy=multi-user.target
EOF

dos2unix /etc/systemd/system/dx.service 2>/dev/null || true
```

### 4.4 启用 Docker 与 dx 服务

```bash
systemctl enable docker
systemctl start docker

systemctl daemon-reload
systemctl enable dx.service
```

### 4.5 首次验证（不重启服务器）

```bash
systemctl start dx.service
systemctl status dx.service --no-pager
journalctl -u dx.service -e --no-pager
```

### 4.6 清理冲突的自启逻辑（如有）

若存在旧脚本在开机时 `docker start <容器ID>`，需禁用，避免与 `dx.service` 冲突：

```bash
grep -R "docker start" /etc/systemd /etc/rc.local /etc/cron* 2>/dev/null | head -20
grep -R "docker.*prune" /etc/systemd /etc/cron* 2>/dev/null | head -20
```

发现以下情况请现场处理：

- cron/systemd 定时执行 `docker network prune` / `docker system prune` → **停用或改为维护窗口手工执行**
- 旧版 `/opt/docker/start.sh` 仅 `echo` 提示手工进容器 → **改为依赖 dx.service，或从 crontab/rc.local 移除**

---

## 5、验收标准

### 5.1 服务状态

```bash
systemctl is-enabled dx.service    # 期望：enabled
systemctl is-active dx.service     # 期望：active
docker-compose -f /opt/docker-compose.yml -p dx ps
```

关键容器 **`dx-ospd-openvas-1`** 状态为 **Up**。

### 5.2 Python 进程

```bash
docker exec dx-ospd-openvas-1 pgrep -af "vs_manage_web/manage.py"
```

应看到两条进程：

- `manage.py runserver 0.0.0.0:8010 --noreload`
- `manage.py cronloop`

### 5.3 日志

```bash
docker exec dx-ospd-openvas-1 tail -n 50 /var/log/gvm/vsscan.log
docker exec dx-ospd-openvas-1 tail -n 50 /var/log/gvm/cronloop.log
```

### 5.4 重启验收（建议在维护窗口）

```bash
reboot
```

重启后登录检查：

```bash
systemctl status dx.service --no-pager
docker ps | grep dx-ospd-openvas-1
docker exec dx-ospd-openvas-1 pgrep -af "vs_manage_web/manage.py"
```

---

## 6、行为说明（两台服务器兼容策略）

| 场景 | 脚本行为 |
|------|----------|
| 正常服务器：容器已在跑 | `up -d --no-recreate`，不重建已有容器；仅补起缺失容器；Python 幂等启动 |
| 异常服务器：network not found | 自动 `down + up` 重建网络与容器绑定，再启动 Python |
| 容器未进入 running | 自动执行一次 `down + up` 后重试 |
| Python 未就绪 | 最多重试 120 秒，失败则 `dx.service` 退出码非 0 |

**Python 启动命令（容器内，脚本自动执行）：**

```bash
nohup /usr/bin/python3 /var/run/ospd/vs_manage_web/manage.py runserver 0.0.0.0:8010 --noreload > /var/log/gvm/vsscan.log 2>&1 &
nohup /usr/bin/python3 /var/run/ospd/vs_manage_web/manage.py cronloop > /var/log/gvm/cronloop.log 2>&1 &
```

---

## 7、常用运维命令

```bash
# 手动触发一次完整启动流程
systemctl restart dx.service

# 查看最近启动日志
journalctl -u dx.service -n 200 --no-pager

# 仅查看 compose 栈状态
docker-compose -f /opt/docker-compose.yml -p dx ps

# 手工自愈（等价于脚本内 heal 逻辑）
docker-compose -f /opt/docker-compose.yml -p dx down
docker-compose -f /opt/docker-compose.yml -p dx up -d
systemctl start dx.service
```

---

## 8、故障排查

### 8.1 dx.service 启动失败

```bash
journalctl -u dx.service -e --no-pager
/opt/dx/start_dx.sh
```

逐步定位：compose 是否 up 成功 → 容器是否 running → Python 是否拉起。

### 8.2 仍出现 network not found

1. 确认是否还有其他自启脚本在 `docker start` 旧容器。
2. 确认是否有 prune 定时任务删除网络。
3. 手工执行自愈：

```bash
docker-compose -f /opt/docker-compose.yml -p dx down
docker-compose -f /opt/docker-compose.yml -p dx up -d
systemctl start dx.service
```

### 8.3 Python 进程不存在但容器 Up

```bash
docker exec -it dx-ospd-openvas-1 /bin/bash
ls -l /var/run/ospd/vs_manage_web/manage.py
/usr/bin/python3 /var/run/ospd/vs_manage_web/manage.py runserver 0.0.0.0:8010 --noreload
```

查看报错后修复配置或依赖，再 `systemctl restart dx.service`。

### 8.4 脚本换行符错误

若出现 `/bin/bash^M: bad interpreter`：

```bash
dos2unix /opt/dx/start_dx.sh
dos2unix /etc/systemd/system/dx.service
systemctl daemon-reload
```

---

## 9、回滚方案

如需撤销本次升级：

```bash
systemctl disable dx.service
systemctl stop dx.service
rm -f /etc/systemd/system/dx.service
rm -f /opt/dx/start_dx.sh
systemctl daemon-reload
```

回滚后恢复为手工执行：

```bash
docker-compose -f /opt/docker-compose.yml -p dx up -d
# 再手工进入 dx-ospd-openvas-1 执行两条 python 命令
```

---

## 10、升级检查清单

| 序号 | 检查项 | 结果 |
|------|--------|------|
| 1 | `/opt/docker-compose.yml` 存在 | ☐ |
| 2 | 容器名 `dx-ospd-openvas-1` 确认 | ☐ |
| 3 | `/opt/dx/start_dx.sh` 已创建且可执行 | ☐ |
| 4 | `dx.service` 已 enable | ☐ |
| 5 | `systemctl start dx.service` 成功 | ☐ |
| 6 | 两条 Python 进程存在 | ☐ |
| 7 | 重启服务器后自动恢复 | ☐ |
| 8 | 已排查冲突的 docker start / prune 任务 | ☐ |

---

## 11、附录：相关容器列表（project dx）

| 容器名 | 说明 |
|--------|------|
| dx-ospd-openvas-1 | **Python 后置初始化目标容器** |
| dx-gvmd-1 | GVM 管理守护进程 |
| dx-gsa-1 | Web 前端 |
| dx-pg-gvm-1 | PostgreSQL |
| dx-redis-server-1 | Redis |
| dx-openvas-1 / dx-openvasd-1 | OpenVAS 扫描相关 |
| 其他 dx-*-1 | 数据初始化/辅助服务 |

---

**文档版本**：v1.0  
**最后更新**：2026-06-01
