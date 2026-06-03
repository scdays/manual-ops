# 📄 Kafka + ZooKeeper 部署文档（含 SASL 安全配置）

> **版本**：Kafka 3.8+，ZooKeeper 3.8+
> **安全机制**：SASL/PLAIN + JAAS
> **适用场景**：生产环境、内网高安全要求

------

## 🧩 目录

1. [环境准备](https://www.qianwen.com/chat/b050d9c76abc4e6cab6838f26e9227a6#环境准备)  
2. [ZooKeeper 配置 SASL](https://www.qianwen.com/chat/b050d9c76abc4e6cab6838f26e9227a6#zookeeper-配置-sasl)  
3. [Kafka 配置 SASL](https://www.qianwen.com/chat/b050d9c76abc4e6cab6838f26e9227a6#kafka-配置-sasl)  
4. [ACL 权限管理](https://www.qianwen.com/chat/b050d9c76abc4e6cab6838f26e9227a6#acl-权限管理)  
5. [客户端配置示例](https://www.qianwen.com/chat/b050d9c76abc4e6cab6838f26e9227a6#客户端配置示例)  
6. [启动脚本与验证](https://www.qianwen.com/chat/b050d9c76abc4e6cab6838f26e9227a6#启动脚本与验证)  
7. [常见问题排查](https://www.qianwen.com/chat/b050d9c76abc4e6cab6838f26e9227a6#常见问题排查)

------

## 1. 环境准备

### ✅ 软件版本

| 组件      | 版本    |
| --------- | ------- |
| Kafka     | 3.8.0   |
| ZooKeeper | 3.8.0   |
| Java      | JDK 17+ |

### ✅ 网络规划

| 主机   | IP          | 角色                     |
| ------ | ----------- | ------------------------ |
| node32 | 172.16.3.32 | Kafka Broker + ZooKeeper |

> ⚠️ 所有主机需能互相解析域名或使用 `hosts` 文件。

------

## 2. ZooKeeper 配置 SASL

### 🔧 步骤 1：编辑 `zoo_jaas.conf`

```bash
cd /opt/component/zookeeper/conf/
vim zoo_jaas.conf
Server {
    org.apache.zookeeper.server.auth.DigestLoginModule required
    user_kafka="StrongZkPass@2026!"
    user_admin="AdminZkPass@2026!";
};
```

> ✅ `user_kafka` 必须和 Kafka 的 `user_kafka_broker` 一致！

------

### 🔧 步骤 2：修改 `zoo.cfg`

```properties
# zoo.cfg
tickTime=2000
initLimit=10
syncLimit=5
dataDir=/opt/storage/zookeeper/data
clientPort=2181

# 启用 SASL 认证
authProvider.1=org.apache.zookeeper.server.auth.SASLAuthenticationProvider
requireClientAuthScheme=sasl
jaasLoginRenew=3600000
authProvider.x509=org.apache.zookeeper.server.auth.X509AuthenticationProvider
authProvider.digest=org.apache.zookeeper.server.auth.DigestAuthenticationProvider

# 指定 JAAS 配置文件
jaasLoginModule=Server
```

------

### 🔧 步骤 3：设置权限并启动

```bash
chmod 600 zoo_jaas.conf
chown secure:secure zoo_jaas.conf
```

#### 修改启动脚本并启动 ZooKeeper（带 JAAS）

```bash
/etc/systemd/system/multi-user.target.wants/zookeeper.service 
[Unit]
Description=zookeeper service
After=network.target

[Service]
Type=forking
User=secure
Environment=JAVA_HOME=/usr/java/default
Environment=ZOO_LOG_DIR=/opt/logs/zookeeper
Environment=SERVER_JVMFLAGS="-Djava.security.auth.login.config=/opt/component/zookeeper/conf/zoo_jaas.conf"
ExecStart=/opt/component/zookeeper/bin/zkServer.sh start
ExecStop=/opt/component/zookeeper/bin/zkServer.sh stop
Restart=always

systemctl daemon-reload
systemctl restart zookeeper
```

> ✅ 使用 `zkServer.sh status` 验证是否正常运行。

------

## 3. Kafka 配置 SASL

### 🔧 步骤 1：编辑 `kafka_server_jaas.conf`

```bash
cd /opt/component/kafka/config/
vim kafka_server_jaas.conf
KafkaServer {
    org.apache.kafka.common.security.plain.PlainLoginModule required
    username="kafka_broker"
    password="Br0k3r!S3cr3t@2026#K8s"
    user_kafka_broker="Br0k3r!S3cr3t@2026#K8s"
    user_kafka_admin="Adm1n!Mgmt@2026#Ops"
    user_app_producer="Pr0d!App@2026#Send"
    user_app_consumer="C0nsum3r!App@2026#Read";
};

// Kafka Broker 连 ZooKeeper 的身份,
// username和password配置参考zoo_jaas.conf中user_kafka="StrongZkPass@2026!"
Client {
    org.apache.zookeeper.server.auth.DigestLoginModule required
    username="kafka"
    password="StrongZkPass@2026!";
};
```

> ✅ 注意：
>
> - `username` 是 Broker 自身登录名
> - `user_kafka_broker` 是实际密码（必须匹配）
> - `user_app_producer` 和 `user_app_consumer` 是外部应用用户

------

### 🔧 步骤 2：修改 `server.properties`

```properties
# 启用 SASL
sasl.enabled.mechanisms=PLAIN
sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="kafka_broker" password="Br0k3r!S3cr3t@2026#K8s";

# 安全协议
security.inter.broker.protocol=SASL_PLAINTEXT
listeners=SASL_PLAINTEXT://172.16.3.32:9092

# 客户端连接
advertised.listeners=SASL_PLAINTEXT://172.16.3.32:9092

# 允许跨集群通信（可选）
inter.broker.listener.name=SASL_PLAINTEXT

# ACL 配置
authorizer.class.name=kafka.security.authorizer.AclAuthorizer
allow.everyone.if.no.acl.found=true
```

------

### 🔧 步骤 3：设置权限并启动

```bash
chmod 600 kafka_server_jaas.conf
chown secure:secure kafka_server_jaas.conf
```

#### 启动 Kafka（带 JAAS）

```bash
[Unit]
Description=kafka service
After=zookeeper.service
Requires=zookeeper.service

[Service]
Type=forking
User=secure
Environment=JAVA_HOME=/usr/java/default
Environment=LOG_DIR=/opt/logs/kafka/9092
Environment=KAFKA_OPTS="-Djava.security.auth.login.config=/opt/component/kafka/config/kafka_server_jaas.conf"
ExecStart=/opt/component/kafka/bin/kafka-server-start.sh -daemon /opt/config/kafka/9092/server.properties
ExecStop=/opt/component/kafka/bin/kafka-server-stop.sh
Restart=always
LimitNOFILE=65535

[Install]
WantedBy=multi-user.target
```

> ✅ 使用 `jps` 查看是否启动成功。

------

## 4. ACL 权限管理

### ✅ 创建 Topic 并授予权限

```bash
/opt/component/kafka/bin/kafka-acls.sh --list --bootstrap-server 172.16.3.32:9092  --command-config /opt/component/kafka/config/admin-client.properties 

# admin读取写权限
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:kafka_admin \
  --operation WRITE --topic '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties


# 消费者读取权限
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:app_consumer \
  --operation READ \
  --topic '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties

# 消费者组权限（解决当前错误的关键）
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:app_consumer \
  --operation READ \
  --group '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties
  
  
# 消费者读取权限
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:app_consumer \
  --operation READ \
  --topic '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties

# 消费者组权限（解决当前错误的关键）
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:app_consumer \
  --operation READ \
  --group '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties
  
# 消费者获取元数据（必需！）
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:app_consumer \
  --operation DESCRIBE  \
  --group '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties
  
# 生产者增加写权限
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:app_producer \
  --operation WRITE \
  --topic '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties
  
# 生产者获取元数据（必需！）
/opt/component/kafka/bin/kafka-acls.sh --add \
  --allow-principal User:app_producer \
  --operation DESCRIBE \
  --topic '*' \
  --bootstrap-server 172.16.3.32:9092 \
  --command-config /opt/component/kafka/config/admin-client.properties
```

------

## 5. 客户端配置示例

### 📂 `admin-client.properties`（用于管理命令行工具）

```properties
security.protocol=SASL_PLAINTEXT
sasl.mechanism=PLAIN
sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="kafka_admin" password="Adm1n!Mgmt@2026#Ops";
```

### 📂 `producer.properties`

```properties
security.protocol=SASL_PLAINTEXT
sasl.mechanism=PLAIN
sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="app_producer" password="Pr0d!App@2026#Send";
```

### 📂 `consumer.properties`

```properties
security.protocol=SASL_PLAINTEXT
sasl.mechanism=PLAIN
sasl.jaas.config=org.apache.kafka.common.security.plain.PlainLoginModule required username="app_consumer" password="C0nsum3r!App@2026#Read";
```

------

## 6. 启动脚本与验证

### 📜 启动脚本（`start-kafka.sh`）

```bash
#!/bin/bash
export JAVA_HOME=/opt/java/jdk-17
export JAVA_OPTS="-Djava.security.auth.login.config=/opt/component/kafka/config/kafka_server_jaas.conf"

echo "Starting ZooKeeper..."
/opt/component/zookeeper/bin/zkServer.sh start

echo "Starting Kafka..."
/opt/component/kafka/bin/kafka-server-start.sh /opt/component/kafka/config/server.properties &
```

### ✅ 验证步骤

1. **检查服务状态**

   ```bash
   jps
   ```

   应看到 `QuorumPeerMain`（ZooKeeper）和 `Kafka`。

2. **测试 Producer**

   ```bash
   echo "test message" | /opt/component/kafka/bin/kafka-console-producer.sh \
     --bootstrap-server 172.16.3.32:9092 \
     --topic test-topic \
     --producer.config /opt/component/kafka/config/producer.properties
   ```

3. **测试 Consumer**

   ```bash
   /opt/component/kafka/bin/kafka-console-consumer.sh \
     --bootstrap-server 172.16.3.32:9092 \
     --topic test-topic \
     --from-beginning \
     --consumer.config /opt/component/kafka/config/consumer.properties
   ```

------

## 7. 常见问题排查

| 问题                              | 原因                 | 解决方案                                        |
| --------------------------------- | -------------------- | ----------------------------------------------- |
| `No such principal`               | 用户名拼写错误       | 检查 `kafka_server_jaas.conf` 中的 `user_app_*` |
| `Authentication failed`           | 密码错误或未授权     | 使用 `kafka-acls.sh --list` 查看权限            |
| `Connection refused`              | 端口未监听           | 检查 `netstat -an | grep 9092`                  |
| `Timeout expired`                 | DNS 或网络延迟       | 在 `/etc/hosts` 添加 `172.16.3.32 node32`       |
| `Not authorized to access topics` | 缺少 `DESCRIBE` 权限 | 添加 `--operation DESCRIBE`                     |

------

## 📌 总结

✅ 本部署方案实现了：

- ZooKeeper 与 Kafka 双向 SASL 认证
- 外部应用通过 `app_producer/app_consumer` 安全访问
- 基于 ACL 的细粒度权限控制
- 生产级安全性与稳定性

> 💡 **建议**：在生产环境中使用 `SCRAM-SHA-256` 替代 `PLAIN`，避免密码明文传输。

如需升级到 `SCRAM` 或集成 `Keycloak`，可继续扩展。

如有疑问，请提供日志或配置截图，我将协助你解决！