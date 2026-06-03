#!/bin/bash

# [root@env-dev-node-3 ansible]# ./secrt.sh
# 1、创建/etc/nginx/ssl/目录
# 2、生成server.key, 需要设置两次密码
# Generating RSA private key, 2048 bit long modulus
# .................................................+++
# .................................+++
# e is 65537 (0x10001)
# Enter pass phrase for /etc/nginx/ssl/server.key:
# Verifying - Enter pass phrase for /etc/nginx/ssl/server.key:
# 3、生成无密码的server.key
# Enter pass phrase for /etc/nginx/ssl/server.key:
# writing RSA key
# 4、创建服务器证书的申请文件 server.csr
# You are about to be asked to enter information that will be incorporated
# into your certificate request.
# What you are about to enter is what is called a Distinguished Name or a DN.
# There are quite a few fields but you can leave some blank
# For some fields there will be a default value,
# If you enter '.', the field will be left blank.
# -----
# Country Name (2 letter code) [XX]:CN
# State or Province Name (full name) []:HLJ
# Locality Name (eg, city) [Default City]:HRB
# Organization Name (eg, company) [Default Company Ltd]:CMCC
# Organizational Unit Name (eg, section) []:VULN
# Common Name (eg, your name or your server's hostname) []:node33
# Email Address []:
# 
# Please enter the following 'extra' attributes
# to be sent with your certificate request
# A challenge password []:
# An optional company name []:
# 5、生成crt证书文件server.crt
# Signature ok
# subject=/C=CN/ST=HLJ/L=HRB/O=CMCC/OU=VULN/CN=node33
# Getting Private key
# [root@env-dev-node-3 ansible]#

# 声明ssl目录
ssl_path=/opt/component/nginx
server_key=${ssl_path}/server.key
server_csr=${ssl_path}/server.csr
server_crt=${ssl_path}/server.crt
echo 1、创建${ssl_path}目录
mkdir -p ${ssl_path}

#echo 2、生成server.key
openssl genrsa -aes256 -out ${server_key} 2048

echo 3、生成无密码的server.key
openssl rsa -in $server_key -out $server_key

echo 4、创建服务器证书的申请文件 server.csr
openssl req -new -key $server_key -out $server_csr

echo 5、生成crt证书文件server.crt
openssl x509 -in $server_csr -out $server_crt -req -signkey $server_key -days 3650





