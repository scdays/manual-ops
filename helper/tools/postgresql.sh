
#!/bin/bash

## 以下是一个基于你提供的安装和配置过程编写的自动化部署 PostgreSQL 的 Shell 脚本。此脚本将执行从下载源码到启动服务的完整流程。
## ---
## 
## ### **脚本说明**
## 1. **变量定义**：
##    - 定义了所有关键路径和版本号，方便修改。
##    
## 2. **依赖安装**：
##    - 自动安装 `readline-devel`, `zlib-devel`, 和 `systemd-devel`。
## 
## 3. **初始化数据库**：
##    - 使用 `initdb` 初始化数据目录。
##    - 注意不可以使用root用户执行initdb命令
## 
## 4. **配置文件生成**：
##    - 自动生成 `postgresql.conf` 和 `pg_hba.conf` 文件。
## 
## 5. **Systemd 配置**：
##    - 自动生成 `postgresql.service` 文件，并启用服务。
## 
## 6. **用户和权限管理**：
##    - 创建用户 `secure` 并设置密码。
##    - 创建模式 `secure` 并授予相关权限。
## 
## 7. **日志记录**：
##    - 配置日志路径为 `/opt/logs/postgresql/${PORT}/`。
## 
## ---
## 
## ### **注意事项**
## - 确保运行脚本的用户具有足够的权限（建议以 `root` 用户运行）。
## - 如果需要自定义某些配置，可以修改脚本中的变量或配置文件内容。
## - 配置文件postgresql.conf的内容只能够支撑数据库服务器正常启动，生产环境中可按需要自行添加优化配置
## - 在生产环境中，建议将 `trust` 方法替换为更安全的认证方式（如 `md5` 或 `scram-sha-256`）。
# 定义变量
SOURCE_DIR="/opt/resources/source"
POSTGRESQL_VERSION="13.20"
PORT=5432
POSTGRESQL_TAR="postgresql-${POSTGRESQL_VERSION}.tar.gz"
POSTGRESQL_URL="https://ftp.postgresql.org/pub/source/v${POSTGRESQL_VERSION}/${POSTGRESQL_TAR}"
INSTALL_PREFIX="/opt/component/postgresql"
DATA_DIR="/opt/storage/postgresql/${PORT}"
CONFIG_DIR="/opt/config/postgresql/${PORT}"
LOG_DIR="/opt/logs/postgresql/${PORT}"
USER="secure"
GROUP="secure"

# 创建必要的目录
mkdir -p ${SOURCE_DIR} ${INSTALL_PREFIX} ${DATA_DIR} ${CONFIG_DIR} ${LOG_DIR}
chown -R ${USER}:${GROUP} ${DATA_DIR} ${CONFIG_DIR} ${LOG_DIR} ${INSTALL_PREFIX}
chown -R ${USER}:${GROUP} /opt/logs/postgresql /opt/config/postgresql /opt/component/postgresql /opt/storage/postgresql
# 下载并解压 PostgreSQL 源码
cd ${SOURCE_DIR}
if [ ! -f "${POSTGRESQL_TAR}" ]; then
    curl -o ${POSTGRESQL_TAR} ${POSTGRESQL_URL}
fi
tar -zxvf ${POSTGRESQL_TAR}
cd postgresql-${POSTGRESQL_VERSION}

# 安装依赖项
yum install -y readline-devel zlib-devel systemd-devel

# 配置、编译并安装 PostgreSQL
./configure \
    --prefix=${INSTALL_PREFIX} \
    --bindir=${INSTALL_PREFIX}/bin \
    --sysconfdir=${CONFIG_DIR} \
    --libdir=${INSTALL_PREFIX}/lib \
    --includedir=${INSTALL_PREFIX}/include \
    --datarootdir=${INSTALL_PREFIX}/share \
    --mandir=${INSTALL_PREFIX}/share/man \
    --docdir=${INSTALL_PREFIX}/share/doc \
    --with-systemd
make && make install

# 初始化数据库
# ${INSTALL_PREFIX}/bin/initdb -D ${DATA_DIR} --username=${USER}
# sudo -u secure ${INSTALL_PREFIX}/bin/initdb -D ${DATA_DIR} --username=${USER}
su - secure -c "${INSTALL_PREFIX}/bin/initdb -D ${DATA_DIR} --username=${USER}"
# 配置 PostgreSQL
mv ${DATA_DIR}/postgresql.conf ${CONFIG_DIR}/
cat <<EOF > ${CONFIG_DIR}/postgresql.conf
listen_addresses = '0.0.0.0'
port=${PORT}
max_connections = 100
logging_collector = on
log_directory = '/opt/logs/postgresql/${PORT}/'
log_filename = 'postgresql-%Y-%m-%d.log'
EOF

# 配置 pg_hba.conf
cat <<EOF > ${DATA_DIR}/pg_hba.conf
# TYPE  DATABASE        USER            ADDRESS                 METHOD

# "local" is for Unix domain socket connections only
local   all             all                                     trust
# IPv4 local connections:
host    all             all             127.0.0.1/32            trust
host    all             secure          0.0.0.0/0              trust
host    all             secure          ::0/0                  trust
# IPv6 local connections:
host    all             all             ::1/128                 trust
# Allow replication connections from localhost, by a user with the
# replication privilege.
local   replication     all                                     trust
host    replication     all             127.0.0.1/32            trust
host    replication     all             ::1/128                 trust
EOF

# 配置 systemd 服务
cat <<EOF > /usr/lib/systemd/system/postgresql.service
[Unit]
Description=PostgreSQL database server
After=network.target

[Service]
Type=forking
User=${USER}
Group=${GROUP}
Environment=PG_DATA=${DATA_DIR}
Environment=PG_CONF=${CONFIG_DIR}/postgresql.conf
ExecStart=${INSTALL_PREFIX}/bin/pg_ctl -w -t 300 -D \${PG_DATA} -o "-c config_file=\${PG_CONF}" start
ExecStop=${INSTALL_PREFIX}/bin/pg_ctl stop -D \${PG_DATA} -s -m fast
ExecReload=${INSTALL_PREFIX}/bin/pg_ctl reload -D \${PG_DATA} -s
KillMode=process
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

# 重新加载 systemd 配置
systemctl daemon-reload

# 启动 PostgreSQL 服务
systemctl start postgresql
systemctl enable postgresql

# 创建用户并设置权限
${INSTALL_PREFIX}/bin/psql -U ${USER} -d postgres -c "CREATE USER secure SUPERUSER;"
${INSTALL_PREFIX}/bin/psql -U ${USER} -d postgres -c "ALTER USER secure PASSWORD '8STRYXLCtn8';"
${INSTALL_PREFIX}/bin/psql -U ${USER} -d postgres -c "CREATE SCHEMA secure;"
${INSTALL_PREFIX}/bin/psql -U ${USER} -d postgres -c "ALTER DEFAULT PRIVILEGES IN SCHEMA secure GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO secure;"

echo "PostgreSQL deployment completed successfully."