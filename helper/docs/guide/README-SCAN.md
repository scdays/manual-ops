## 目的

将 VMware 中的 BCLinux 虚拟机转换为物理机（V2P，Virtual-to-Physical）涉及多个步骤，包括导出虚拟硬盘文件、将其写入物理硬盘，并调整系统配置以适应新的硬件环境。以下是详细的指南：

### 一、系统准备

> 方案一 使用 Live CD/USB 启动系统

- 准备一个大于等于4G的U盘，从Fedora网站下载Fedora Media Writer(U盘启动系统制作软件)和Fedora-Workstation-live(Live系统镜像)

[点击进入Fedora官方镜像下载界面](https://fedoraproject.org/zh-Hans/workstation/download)

[点击直接下载Fedora Media Writer镜像写入软件](https://github.com/FedoraQt/MediaWriter/releases/download/5.2.3/FedoraMediaWriter-win64-5.2.3.exe)

[点击直接下载Fedora-Workstation-live镜像](https://download.fedoraproject.org/pub/fedora/linux/releases/41/Workstation/x86_64/iso/Fedora-Workstation-Live-x86_64-41-1.4.iso)

![image-20250402091845515](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250402091845515.png)

![image-20250402091818012](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250402091818012.png)

- 上述操作需要在个人计算机进行，Live CD/USB制作成功后，U盘与服务器连接，服务器需选择U盘启动进入系统

> 方案二	直接在服务器安装Linux操作系统

- 当前操作需要在服务器当中直接安装与扫描器系统镜像相同版本的BCLinux系统，系统安装的硬盘仅支持在/dev/sda1中进行，如存在多硬盘或磁盘阵列等原因，导致期望安装的硬盘并非/dev/sda1，请联系服务器厂家进行更改设置。安装过程包含磁盘分区、格式化硬盘、镜像写入等操作，会覆盖服务器的磁盘，如有重要数据，切记备份后再进行接下来的操作。

- 安装bclinux系统步骤

  软件选择处需选择”"带GUI的服务器"

  安装目的地，选择磁盘分区时，建议选择手动分区，删除默认的/home分区，把磁盘空间尽量多分配给根分区/，或保证根分区分配大于200G

磁盘

![image-20250226100557113](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250226100557113.png)

![image-20250226101359026](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250226101359026.png)



### 二、扫描器镜像写入

#### 步骤 1：拷贝文件

- 将bclinux86_scanner_4_200.vmdk 文件复制到一个外部存储设备或直接传输到物理服务器上，接下来需要对该文件进行转换，然后写入到服务器磁盘/dev/sda1当中。

#### 步骤 2：转换工具

qemu-utils 用于将bclinux86_scanner_4_200.vmdk 文件转换为output.img文件。如在Live CD/USB系统或者BCLinux系统中未安装qemu-utils，请自行挂载离线yum源进行安装qemu-utils 。

```bash
# 请先卸载bclinux-license-manager
rpm -evh bclinux-license-manager
sudo yum install qemu-img		# CentOS/RHEL/BCLinux/Openeuler
sudo apt-get install qemu-utils	# Debian/Ubuntu
```

#### 步骤3：将 .vmdk 文件转换为物理机可用的格式

当前操作并非只能在服务器中操作，但是由于vmdk文件转换为img后，文件大小约100G，考虑到传输时间成本，一般选择将bclinux86_scanner_4_200.vmdk拷贝至在目标服务器后再进行转换。

使用 qemu-img 工具将 .vmdk 文件转换为物理机可用的格式（如 .img）。

```bash
qemu-img convert -f vmdk -O raw bclinux86_scanner_4_200-0.vmdk output.img
```

#### 步骤 4：将生成的 .img 文件写入物理磁盘

使用 dd 命令将 .img 文件写入物理服务器的硬盘中（请谨慎操作，确保目标磁盘上的数据已备份）。

![image-20250218182118402](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250218182118402.png)

```bash
# 其中 /dev/sdX 是你的目标物理磁盘设备名称。
# sudo dd if=output.img of=/dev/sdX bs=4M status=progress
# 如上图所示，目标物理磁盘设备名称为/dev/sda
# 即命令如下：
sudo dd if=output.img of=/dev/sda bs=4M status=progress
```

#### 步骤5：重新启动服务器，进入服务器系统救援模式，执行后续的操作

### 三、扫描器系统配置

#### 步骤 1：更新引导加载器

1. **系统重新启动后进入救援模式**
   
2. **查看根分区、boot分区文件系统：**
1. **执行命令`df -hT /`查看磁盘根分区文件系统**
   2. 执行命令`df -hT /boot`查看磁盘boot分区文件系统

**如下图示例：**根分区文件系统为**/dev/mapper/bel-root**，boot分区文件系统为**/dev/sda1**

![image-20250219092742929](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250219092742929.png)

#### 步骤2：挂载根分区

将根分区挂载到 /mnt (**命令格式sudo mount /dev/XXX /mnt**)

```bash
# 上图中执行df -hT /命令得到根分区文件系统为/dev/mapper/bel-root
# 即执行命令
sudo mount /dev/mapper/bel-root /mnt
sync
```

#### 步骤3：挂载其他必要的文件系统

```bash
sudo mount -t proc /proc /mnt/proc
sudo mount --rbind /sys /mnt/sys
sudo mount --rbind /dev /mnt/dev
sudo mount --rbind /run /mnt/run
```

#### 步骤4：如果有单独的 /boot 分区，也需要挂载:

```bash
# 上图中执行df -hT /boot命令得到boot分区文件系统为/dev/sda1
# 即执行命令
sudo mount /dev/sda1 /mnt/boot
```

#### 步骤5：执行chroot，进入chroot环境

```bash
# 命令1
chroot /mnt
# 命令2
# /dev/sda为目标物理磁盘设备名称
grub2-install /dev/sda
# 命令3
grub2-mkconfig -o /boot/grub2/grub.cfg
# 命令4
exit
```

#### 步骤6：重新生成 initramfs（如果需要）

1. 重新生成初始化内存盘文件

如果硬件变化较大，可能需要重新生成初始化内存盘文件：

```bash
sudo dracut -f
```

### 四、更新硬件驱动程序

执行完上述步骤，重新启动服务器，然后尝试正常进入操作系统，进入成功后需要配置网络信息

1、检查目录 /etc/sysconfig/network-scripts/下网卡配置文件，多余的网卡文件请删除，然后按需配置网络地址，如下图所示

![image-20250219093049988](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250219093049988.png)

2、重新启动网络管理服务NetworkManager

```bash
sudo systemctl restart NetworkManager
```

### 五、验证扫描器程序

#### 步骤1：执行`docker ps`命令检查docker容器是否启动成功

#### 步骤2：执行`netstat -nltp`命令检查服务运行情况，检查8010端口是否正常

如下图所示：

![image-20250218181805130](C:\Users\scdays\AppData\Roaming\Typora\typora-user-images\image-20250218181805130.png)



### FAQ

#### 修改 Docker 配置以支持双栈扫描

如果希望在现有的 Docker 环境中支持 IPv4 和 IPv6 双栈，而不重新创建自定义网络，可以修改 Docker 的默认网络配置来支持双栈。不过需要注意的是，这通常涉及到 Docker 守护进程的配置更改以及可能需要重启 Docker 服务。

1. **编辑 Docker 配置文件**：首先，找到 Docker 的配置文件，通常位于 `/etc/docker/daemon.json`。如果该文件不存在，则可以创建它。

2. **添加双栈配置**：在 `daemon.json` 文件中添加或修改以下内容，以便 Docker 默认使用双栈（IPv4 和 IPv6）：

   ```json
   {
     "ipv6": true,
     "fixed-cidr-v6": "fd00:dead:beef::/48"
   }
   ```

   这里 `"ipv6": true` 启用了 IPv6 支持，而 `"fixed-cidr-v6"` 则是为容器分配的 IPv6 子网。请根据实际网络环境调整这个值。

3. **重启 Docker 服务**：保存对 `daemon.json` 的更改后，需要重启 Docker 服务以应用新的设置。具体命令取决于操作系统，例如在基于 systemd 的系统上，可以使用：

   ```bash
   sudo systemctl restart docker
   ```

### 