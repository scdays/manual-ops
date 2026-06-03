# Elasticsearch 离线集群至单节点迁移操作手册（基于 MinIO）

## 1. 文档概述与适用范围

### 1.1 方案背景

本手册旨在指导运维人员将现有的三节点 Elasticsearch 7.17.29 集群，安全、完整地迁移至目标单节点服务器。鉴于当前网络环境为离线状态，且源集群与目标节点之间无法挂载共享存储系统（如 NFS），本方案采用 Elasticsearch 官方推荐的 Snapshot（快照）机制，并指定内网部署的 MinIO 对象存储作为数据传输的中转介质。

### 1.2 核心优势

- **零停机风险**：支持在线备份与恢复，业务中断时间极短。
- **高容错率**：彻底规避了物理文件拷贝可能引发的分片分配异常及权限冲突问题。
- **离线适配性**：通过本地插件包安装方式，完美适配无外网连接的生产环境。

------

## 2. 前置准备与环境检查清单

在执行任何操作前，请严格确认以下前置条件已全部满足：

| 检查项             | 具体要求                                                     | 状态确认 |
| ------------------ | ------------------------------------------------------------ | -------- |
| **版本一致性**     | 确保源集群与目标单节点的 ES 版本均为 `7.17.29`。             | ☐        |
| **MinIO 服务就绪** | 确认 MinIO 服务正常运行，并已创建专用 Bucket（如 `es-migration-bucket`）。 | ☐        |
| **网络连通性**     | 验证所有 ES 节点均可通过 HTTP 协议访问 MinIO 端口（默认 9000）。 | ☐        |
| **离线插件包准备** | 下载 `repository-s3-7.17.29.zip` 并分发至全部 4 台服务器的 `/tmp` 目录。 | ☐        |

------

## 3. 第一阶段：源集群侧配置与快照生成

> **注意**：以下涉及节点环境的操作，必须在源集群的所有三个节点上分别执行。

### 3.1 离线安装 S3 插件

在源集群的三个节点上，使用本地文件路径执行插件安装命令：

```bash
elasticsearch-plugin install file:///tmp/repository-s3-7.17.29.zip --batch
```

**操作要求**：安装完成后，必须依次对三个节点进行滚动重启（Rolling Restart），以确保插件在所有节点成功加载且不影响现有业务。

### 3.2 统一配置访问凭证（Keystore）

为保障密钥安全，严禁明文传递 Access Key (AK) 和 Secret Key (SK)。请在所有三个节点上分别执行：

```bash
echo '你的MinIO_AK' | elasticsearch-keystore add s3.client.default.access_key -f
echo '你的MinIO_SK' | elasticsearch-keystore add s3.client.default.secret_key -f
```

随后，向任意一个节点发送重载请求以生效：

```bash
curl -X POST "http://<源集群IP>:9200/_nodes/reload_secure_settings"
```

### 3.3 注册 MinIO 快照仓库

通过 cURL 命令向集群注册类型为 `s3` 的快照仓库。**关键注意**：对接 MinIO 时必须显式开启路径风格访问。

```bash
curl -X PUT "http://<源集群IP>:9200/_snapshot/minio_repo" \
-H 'Content-Type: application/json' \
-d '{
  "type": "s3",
  "settings": {
    "bucket": "es-migration-bucket",
    "endpoint": "http://<MinIO_IP>:9000",
    "path_style_access": true,
    "compress": true,
    "chunk_size": "512mb"
  }
}'
```

### 3.4 执行全量快照拍摄

触发全局快照指令，ES 主节点会自动协调各数据节点并发推送数据至 MinIO：

```bash
curl -X PUT "http://<源集群IP>:9200/_snapshot/minio_repo/migration_snapshot?wait_for_completion=true"
```

*提示：可通过 `GET /_snapshot/minio_repo/migration_snapshot/_status` 实时监控进度，直至返回 `SUCCESS`。*

------

## 4. 第二阶段：目标单节点侧环境初始化与数据恢复

### 4.1 环境初始化

在目标单节点服务器上，重复执行源集群侧的环境配置步骤：

1. 离线安装 `repository-s3` 插件并重启 ES 服务。
2. 使用 Keystore 注入相同的 MinIO AK/SK。
3. 执行 `_nodes/reload_secure_settings` 使配置生效。

### 4.2 注册同名快照仓库

在目标单节点上执行与源集群完全一致的仓库注册命令（指向同一个 MinIO Bucket）。ES 将自动识别出已存在的快照元数据。

### 4.3 执行数据恢复

调用 `_restore` API 从 MinIO 拉取数据并重建索引。为避免系统级配置冲突，建议不恢复全局状态：

```bash
curl -X POST "http://<目标单节点IP>:9200/_snapshot/minio_repo/migration_snapshot/_restore" \
-H 'Content-Type: application/json' \
-d '{
  "indices": "*",
  "ignore_unavailable": true,
  "include_global_state": false
}'
```

------

## 5. 风险控制与关键注意事项

为确保迁移过程万无一失，请务必遵守以下红线规则：

1. **强制开启路径风格访问**：与 AWS S3 不同，对接 MinIO 时务必在 settings 中设置 `"path_style_access": true`，否则 ES 客户端会因 URL 解析错误导致无法连接存储桶。
2. **严禁手动删除快照文件**：Elasticsearch 快照采用增量段文件复用机制。清理历史快照时，**必须**通过 ES 提供的 `DELETE /_snapshot/minio_repo/<snapshot_name>` API 执行。严禁直接在 MinIO 控制台或通过命令行工具手动删除物理文件，否则会导致依赖该文件的后续快照严重损坏。
3. **可视化层数据隔离说明**：快照与恢复功能仅针对 Elasticsearch 底层的索引数据（Index Data）。Kibana 的 Dashboard、Visualization 等配置若未纳入快照范围，迁移完成后需在目标环境中重新导入或手动配置。