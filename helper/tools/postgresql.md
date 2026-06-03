根据您的安装路径习惯，您可以使用 `./configure` 脚本中的选项来自定义 PostgreSQL 的安装目录结构。以下是具体的配置方法和说明：

---

### **1. 二进制文件安装路径**
您希望将二进制文件安装到 `/opt/component/postgresql` 下。

#### 配置选项：
```bash
--prefix=/opt/component/postgresql
--bindir=/opt/component/postgresql/bin
```

- `--prefix` 指定了根目录。
- `--bindir` 明确指定了可执行文件的存放位置。

---

### **2. 配置文件安装路径**
您希望将配置文件安装到 `/opt/config/postgresql/5432`。

#### 配置选项：
```bash
--sysconfdir=/opt/config/postgresql/5432
```

- `--sysconfdir` 指定了配置文件的存放目录。
- 注意：PostgreSQL 的主要配置文件（如 `postgresql.conf` 和 `pg_hba.conf`）会默认放置在此目录下。

---

### **3. 日志文件安装路径**
您希望将日志文件存储在 `/opt/logs/postgresql/5432`。

#### 配置说明：
PostgreSQL 的日志文件路径并不是通过 `./configure` 直接设置的，而是通过运行时的配置参数控制。您可以通过以下方式指定日志路径：

1. 在 `postgresql.conf` 中设置以下参数：
   ```plaintext
   logging_collector = on
   log_directory = '/opt/logs/postgresql/5432'
   log_filename = 'postgresql-%Y-%m-%d.log'
   ```

2. 确保该目录存在并具有适当的权限：
   ```bash
   mkdir -p /opt/logs/postgresql/5432
   chown postgres:postgres /opt/logs/postgresql/5432
   ```

---

### **4. 数据文件安装路径**
您希望将数据文件存储在 `/opt/storage/postgresql/5432`。

#### 配置说明：
数据文件的路径也不是通过 `./configure` 设置的，而是在初始化数据库集群时通过 `initdb` 命令指定。例如：

```bash
mkdir -p /opt/storage/postgresql/5432
chown postgres:postgres /opt/storage/postgresql/5432

sudo -u postgres initdb -D /opt/storage/postgresql/5432
```

- `-D` 参数指定了数据目录的位置。
- 确保数据目录的权限正确，通常需要由 `postgres` 用户拥有。

---

### **完整的 ./configure 命令**
综合以上需求，以下是完整的 `./configure` 命令：

```bash
./configure \
    --prefix=/opt/component/postgresql \
    --bindir=/opt/component/postgresql/bin \
    --sysconfdir=/opt/config/postgresql/5432 \
    --libdir=/opt/component/postgresql/lib \
    --includedir=/opt/component/postgresql/include \
    --datarootdir=/opt/component/postgresql/share \
    --mandir=/opt/component/postgresql/share/man \
    --docdir=/opt/component/postgresql/share/doc \
    --with-systemd
```

---

### **后续步骤**
1. **编译和安装**：
   
   ```bash
   make
   sudo make install
   ```
```
   
2. **初始化数据库集群**：
   
   ```bash
   mkdir -p /opt/storage/postgresql/5432
   chown postgres:postgres /opt/storage/postgresql/5432
   sudo -u postgres initdb -D /opt/storage/postgresql/5432
```

3. **配置日志路径**：
   编辑 `/opt/config/postgresql/5432/postgresql.conf` 文件，添加或修改以下内容：
   
   ```plaintext
   logging_collector = on
   log_directory = '/opt/logs/postgresql/5432'
   log_filename = 'postgresql-%Y-%m-%d.log'
   ```
```
   
4. **启动 PostgreSQL**：
   ```bash
   sudo -u postgres pg_ctl -D /opt/storage/postgresql/5432 start
```

---

### **总结**
通过上述配置，您可以完全按照自己的路径习惯安装和部署 PostgreSQL，同时确保二进制文件、配置文件、日志文件和数据文件的路径清晰分离，便于管理和维护。

```bash
cd /opt/resources/source
# 下载数据库源码文件
curl https://ftp.postgresql.org/pub/source/v13.20/postgresql-13.20.tar.gz -o postgresql-13.20.tar.gz 
# 解压缩文件
tar -zxvf postgresql-13.20.tar.gz && cd postgresql-13.20
# 系统配置源代码树
./configure \
    --prefix=/opt/component/postgresql \
    --bindir=/opt/component/postgresql/bin \
    --sysconfdir=/opt/config/postgresql/5432 \
    --libdir=/opt/component/postgresql/lib \
    --includedir=/opt/component/postgresql/include \
    --datarootdir=/opt/component/postgresql/share \
    --mandir=/opt/component/postgresql/share/man \
    --docdir=/opt/component/postgresql/share/doc \
    --with-systemd
# 如遇到错误：configure: error: readline library not found，执行yum install readline-devel
# 如遇到错误：configure: error: zlib library not found，执行yum install zlib-devel
# 如遇到：configure: error: header file <systemd/sd-daemon.h> is required for systemd support，执行yum install systemd-devel

# make
make && make install
mkdir -p /opt/storage/postgresql/5432 && chown -R secure:secure /opt/storage/postgresql
/opt/component/postgresql/bin/initdb
mkdir -p /opt/config/postgresql/5432 && chown -R secure:secure /opt/config/postgresql
mkdir -p /opt/logs/postgresql/5432 && chown -R secure:secure /opt/logs/postgresql
mv /opt/storage/postgresql/5432/postgresql.conf /opt/config/postgresql/5432
# 编辑文件
vi /usr/lib/systemd/system/postgresql.service
vi /opt/storage/postgresql/5432/pg_hba.conf
vi /opt/config/postgresql/5432/postgresql.conf
systemctl daemon-reload
systemctl start postgresql
# 连接数据库
/opt/component/postgresql/bin/psql -U secure -d postgres
	-- 创建用户
	CREATE USER secure SUPERUSER;
	-- 创建该用户密码
	ALTER USER secure PASSWORD '8STRYXLCtn8';
	-- 创建模式 CREATE SCHEMA scam [AUTHORIZATION secure];
	CREATE SCHEMA secure;
	-- 设置默认权限，允许特定用户访问模式中的所有表
	ALTER DEFAULT PRIVILEGES IN SCHEMA secure;
	GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO secure;
```

- vi /usr/lib/systemd/system/postgresql.service

```bash
[Unit]
Description=PostgreSQL database server
After=network.target

[Service]
Type=forking
User=secure
Group=secure
Environment=PG_DATA=/opt/storage/postgresql/5432
Environment=PG_CONF=/opt/config/postgresql/5432/postgresql.conf
ExecStart=/opt/component/postgresql/bin/pg_ctl -w -t 300 -D ${PG_DATA} -o "-c config_file=${PG_CONF}" start
ExecStop=/opt/component/postgresql/bin/pg_ctl stop -D ${PG_DATA} -s -m fast
ExecReload=/opt/component/postgresql/bin/pg_ctl reload -D ${PG_DATA} -s
KillMode=process
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
```

- vi /opt/storage/postgresql/5432/pg_hba.conf

```txt
# TYPE  DATABASE        USER            ADDRESS                 METHOD

# "local" is for Unix domain socket connections only
local   all             all                                     trust
# IPv4 local connections:
host    all             all             127.0.0.1/32            trust
host    all             secure             0.0.0.0/0            trust
host    all             secure          ::0/0            trust
# IPv6 local connections:
host    all             all             ::1/128                 trust
# Allow replication connections from localhost, by a user with the
# replication privilege.
local   replication     all                                     trust
host    replication     all             127.0.0.1/32            trust
host    replication     all             ::1/128                 trust
```

- vi /opt/config/postgresql/5432/postgresql.conf

```
# - Connection Settings -

listen_addresses = '0.0.0.0'            # what IP address(es) to listen on;
#listen_addresses = 'localhost'         # what IP address(es) to listen on;
                                        # comma-separated list of addresses;
                                        # defaults to 'localhost'; use '*' for all
                                        # (change requires restart)
#port = 5432                            # (change requires restart)
max_connections = 100                   # (change requires restart)

# This is used when logging to stderr:
logging_collector = on                  # Enable capturing of stderr and csvlog
                                        # into log files. Required to be on for
                                        # csvlogs.
                                        # (change requires restart)

# These are only used if logging_collector is on:
log_directory = '/opt/logs/postgresql/5432/'                    # directory where log files are written,
                                        # can be absolute or relative to PGDATA
log_filename = 'postgresql-%Y-%m-%d.log'        # log file name pattern,
                                        # can include strftime() escapes
```


