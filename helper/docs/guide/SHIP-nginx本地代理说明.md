# SHIP 前端 Nginx 本地代理说明

## 现象

浏览器访问 `http://localhost:8010/`（或本机 IP:8010）时，页面一直显示 **「加载中....」**，无法进入登录页。

## 原因

`D:\product\SHIP\dist` 是 **Vue 打包后的纯静态资源**，Nginx 只负责 `index.html` 和 `/static/*`。

应用启动后会请求同源接口，例如：

- `/vs/login/`
- `/vs/getSystemConfig/`
- `/vs/importLicense/`
- `/user/login`

若 Nginx **未把 `/vs/` 反向代理到后端**，这些请求会落到 `try_files` 返回 `index.html`，或一直 pending，前端路由守卫/初始化无法完成，于是一直停在加载动画。

> 这与 Docker 里 `manage.py runserver 0.0.0.0:8010` 是两套部署：容器内 Django 占 8010；本机 Nginx 若也监听 8010，只能二选一，或让 Nginx 代理到**另一个端口**的后端。

## 推荐架构（本机 Windows）

| 组件 | 端口 | 说明 |
|------|------|------|
| Nginx | **8010** | 静态 `dist` + 反向代理 `/vs/` |
| Django/API | **8011**（示例） | `manage.py runserver 0.0.0.0:8011` 或实际后端地址 |

配置文件：`D:\Program Files\nginx-1.26.3\conf\master.conf`（已含 `/vs/`、`/user/` 代理）。

修改后端地址：编辑 `master.conf` 中：

```nginx
set $ship_backend http://127.0.0.1:8011;
```

## 操作步骤

### 1. 确认静态资源可访问

```powershell
# PowerShell
Invoke-WebRequest -Uri "http://127.0.0.1:8010/static/js/app.abd5af35.js" -UseBasicParsing | Select-Object StatusCode
```

期望 **200**。

### 2. 启动后端 API

确保本机有 SHIP 对应的后端（Django `vs_manage_web` 等），并监听与 `master.conf` 中 `$ship_backend` 一致，例如：

```bash
# 示例（路径按实际）
python manage.py runserver 0.0.0.0:8011
```

### 3. 重载 Nginx

```powershell
cd "D:\Program Files\nginx-1.26.3"
.\nginx.exe -t
.\nginx.exe -s reload
```

### 4. 浏览器验收

1. 打开 `http://127.0.0.1:8010/`
2. F12 → **Network**，刷新
3. 查看 `/vs/...` 请求：
   - **200/302**：正常
   - **502/504**：后端未启动或端口不对
   - **200 但 Type 为 document、内容为 html**：未配置 `/vs/` 代理（仍走 SPA）

## 常见问题

### Q1：静态 JS/CSS 404

- 检查 `root` 是否为 `D:/product/SHIP/dist`（正斜杠）
- 检查 `location /static/` 的 `alias` 是否以 `/` 结尾

### Q2：端口冲突

- Nginx 已占 **8010** 时，后端不要用 8010，改用 **8011** 等，并同步改 `set $ship_backend`

### Q3：仍一直加载

- 后端未启动
- 许可/授权接口失败（可进 `/vs/importLicense/` 相关页）
- 浏览器控制台 Console 有 JS 报错

### Q4：与 ESMP 主平台区别

主平台（asset-manage-master）还需 `/conf/index.js`、网关 7000、v-components 20209 等；**SHIP dist 独立包主要依赖 `/vs/`**，无需 qiankun 主应用。

## 最小可用 master.conf 片段

```nginx
set $ship_backend http://127.0.0.1:8011;

location /vs/ {
    proxy_pass $ship_backend;
    proxy_set_header Host $http_host;
    proxy_set_header X-Real-IP $remote_addr;
}

location /static/ {
    alias D:/product/SHIP/dist/static/;
}

location / {
    root D:/product/SHIP/dist;
    try_files $uri $uri/ /index.html;
}
```
