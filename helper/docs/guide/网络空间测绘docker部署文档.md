## 网络空间测绘部署文档

### 1、前置条件

​	选择生产环境操作系统适合的docker、docker-compose软件下载并安装

> 实验室操作系统及软件版本: 

- `CentOS Linux release 7.6.1810 (Core)`
- `Docker version 26.1.4`
- `docker-compose version 1.29.2`



### 2、上传安装包到服务器

> 选择一个镜像安装目录，下面以安装到路径/opt为例

- 上传`vuln-platform.tar.gz`、`compose.tar.gz`包到`/opt`目录
- 进入安装目录`cd /opt`



### 3、导入镜像[docker]

> 执行命令:`docker load -i vuln-platform.tar.gz`导入docker镜像包

![image-20240719170013776](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240719170013776.png)

### 4、初始化[docker-compose]

>  初始化过程

- 执行`tar -zxf compose.tar.gz`解压
- 1、`cd /opt/compose`切换至docker-compose.yml文件所在目录下
- 2、删除zookeeper历史数据
- 3、删除kafka历史数据
- 4、修改volumes文件夹权限为777
- 5、修改mysql配置文件权限为644

命令

```shell
rm -rf volumes/zookeeper/data/version-2/*
rm -rf volumes/kafka/data/*
chmod 777 -R volumes
chmod 644 volumes/mysql/conf/my.cnf
```

示例

```
[root@localhost opt]# tar -zxf compose.tar.gz
[root@localhost opt]# ls -lh
total 8.0G
drwxr-xr-x 3 root root   79 Jul 19 15:17 compose
-rw-r--r-- 1 root root  41M Jul 19 15:37 compose.tar.gz
-rw------- 1 root root 7.9G Jul 19 15:02 vuln-platform.tar.gz
[root@localhost compose]# cd /opt/compose
[root@localhost compose]# ls -lh
total 40K
-rw-r--r--  1 root root 20K Jul 19 15:15 docker-compose.build.yml
-rw-r--r--  1 root root 20K Jul 19 15:17 docker-compose.yml
drwxrwxrwx 11 root root 125 Jul 19 15:33 volumes
[root@localhost compose]# rm -rf volumes/zookeeper/data/version-2/*
[root@localhost compose]# rm -rf volumes/kafka/data/*
[root@localhost compose]# chmod 777 -R volumes
[root@localhost compose]# chmod 644 volumes/mysql/conf/my.cnf
```

### 5、修改配置[docker-compose]

> 修改docker-compose.yml配置文件

- 修改`docker-compose.yml`中`KAFKA_CFG_ADVERTISED_LISTENERS`的IP地址修改为物理机IP，`vi docker-compose.yml`

![image-20240719171659184](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240719171659184.png)

> 修改单点登录、用户信息同步接口地址

修改文件：`volumes/backend/clover/application.yml`

![image-20240725094744511](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240725094744511.png)

> 修改注销、异常退出重定向地址

修改文件：`volumes/vuln-web/master/conf/index-online.js`

![image-20240724114219761](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240724114219761.png)

> 修改智能发现资产推送接口配置

修改文件：`volumes/backend/asset-detection/application.yml`

![image-20240725095102037](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240725095102037.png)

> 修改登录扫描结果推送接口配置

修改文件：`volumes/backend/asset-brain/application.yml`

![image-20240725130235758](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240725130235758.png)

### 6、启动服务[docker-compose]

> 执行`docker-compose up -d`安装所有服务

![image-20240719165733321](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240719165733321.png)

> 服务状态查看

通过`docker-compose ps`查看服务状态，启动需要一段时间，可多次执行命令查看启动状态

启动中

![image-20240719161607724](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240719161607724.png)

 启动完成

![image-20240719164119600](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240719164119600.png)

> 其他命令

- docker-compose logs -f xxxx	查看某个服务日志，xxxx为容器名称
- docker-compose stop/start xxxx	停止/启动某个服务，xxxx为容器名称
- docker-compose down	(卸载所有服务)
- docker images | awk '{print $1 ":" $2}' | grep -E '(mysql|elasticsearch|zookeeper|minio|redis|kafka|nacos|backend_probe|platform-model|asset-detection|asset-brain|asset-view|asset-brace|mint|dionaea-service|alarm-model|inbox-model|form-model|morningglory|chart-operation-model|asset-atom|clover|threat-model|vuln-web)' | xargs -n 2 docker rmi（删除所有镜像）

![image-20240719165546738](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240719165546738.png)

### 7、证书导入

> 证书需要厂家提供

- 系统成功启动后，通过浏览器访问http://IP:7000/license，如图所示

![image-20240724153711269](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240724153711269.png)

- 点击`选择文件`, 选择厂家提供的证书文件, 然后点击`上传`, 上传完成进入如下界面，证明证书安装成功

  ![image-20240724153634039](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240724153634039.png)

- 重新访问http://IP:7000/license验证证书状态

![image-20240724153756777](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240724153756777.png)

### 8、系统登录

> 待所有服务都Up(healthy)后，访问：http://物理机IP/user/login

平台默认账号密码为admin/admin

![image-20240719164341946](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240719164341946.png)

## FAQ

### 1、配置解析错误(docker-compose up -d)

v3.1版本docker-compose.yml配置第67行重复，删掉67行即可

实验室环境版本未发现此问题，不同版本docker-compose对yml文件校验有差异

since v3.1.1版本问题已修复

> 故障图示

### ![image-20240723125003596](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240723125003596.png)

> docker-compose.yml配置图示

![image-20240723125034481](C:\Users\张明峰\AppData\Roaming\Typora\typora-user-images\image-20240723125034481.png)

