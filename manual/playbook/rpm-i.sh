#!/bin/bash

## yum install --downloadonly --downloaddir=/tmp/ gpm-libs -y
## yum install --downloadonly --downloaddir=/tmp/ lsof -y
## yum install --downloadonly --downloaddir=/tmp/ net-tools -y
## yum install --downloadonly --downloaddir=/tmp/ vim-minimal -y
## yum install --downloadonly --downloaddir=/tmp/ vim-filesystem -y
## yum install --downloadonly --downloaddir=/tmp/ vim-common -y
## yum install --downloadonly --downloaddir=/tmp/ vim-enhanced -y

# rpm -e lsof-4.94.0-1.oe2203.x86_64
# rpm -e net-tools-2.10-3.oe2203.x86_64
# rpm -e vim-enhanced-9.0-23.oe2203.x86_64
# rpm -e vim-common-9.0-23.oe2203.x86_64
# rpm -e vim-filesystem-9.0-23.oe2203.noarch
# rpm -e gpm-libs-1.20.7-25.oe2203.x86_64

if [ $# -eq 0 ]
then
    echo '请输入RPM安装软件的目录! ./rpm-i.sh /path/xxx'
    exit 1
elif [ ! -d $1 ]
then
    echo "找不到目录: $*! ./rpm-i.sh /path/xxx"
    exit 1
fi
function check() {
    if [ $1 -eq 0 ]
    then
      echo "安装$2成功!"
    else
      echo "安装$2失败!"
    fi
}

function install() {
    if [ -f $1 ]
    then
        rpm -ivh $1
        check $? $1
        echo '------------------------------------------------------------------------------------'
    else
        return 1
    fi 
}
cd $1
install gpm-libs-1.20.7-25.oe2203.x86_64.rpm
install unzip-6.0-50.oe2203.x86_64.rpm
install lsof-4.94.0-1.oe2203.x86_64.rpm
install net-tools-2.10-3.oe2203.x86_64.rpm
install vim-minimal-9.0-23.oe2203.x86_64.rpm
install vim-filesystem-9.0-23.oe2203.noarch.rpm
install vim-common-9.0-23.oe2203.x86_64.rpm
install vim-enhanced-9.0-23.oe2203.x86_64.rpm
install telnet-0.17-78.oe2203.x86_64.rpm