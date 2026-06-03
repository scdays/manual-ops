
#!/bin/bash
PLATFORM="vuln-platform"
CA_SERVER_ALIAS="$PLATFORM-server"
CA_SERVER_CLIENT="$PLATFORM-client"
KEY_PASS="Hlj1289@"
STORE_PASS="Hlj1289@"
KEY_DIR="/var/vuln/jdk/keys"
KEY_STORE_SERVER="$KEY_DIR/$CA_SERVER_ALIAS.jds"
KEY_STORE_CLIENT="$KEY_DIR/$CA_SERVER_CLIENT.p12"
CER_CLIENT="$KEY_DIR/$CA_SERVER_CLIENT.cer"
VALIDITY=3650
SERVER_PORT=45267

echo "创建JDK证书存放目录: $KEY_DIR"
mkdir -p $KEY_DIR
echo "生成SSL服务端证书文件: $KEY_STORE_SERVER"
keytool -genkeypair -alias $CA_SERVER_ALIAS  -keypass $KEY_PASS -keyalg RSA -keysize 1024 -validity $VALIDITY -keystore $KEY_STORE_SERVER -storepass $STORE_PASS
echo "生成SSL客户端证书文件: $KEY_STORE_SERVER"
keytool -genkeypair -alias $CA_SERVER_CLIENT -keypass $KEY_PASS -keyalg RSA -storetype PKCS12 -keystore $KEY_STORE_CLIENT -storepass $STORE_PASS
echo "将客户端证书注册到服务器端"
keytool -export -alias $CA_SERVER_CLIENT -keypass $KEY_PASS -keystore $KEY_STORE_CLIENT -storetype PKCS12 -rfc -file $CER_CLIENT -storepass $STORE_PASS
keytool -import -v -file $CER_CLIENT -keypass $KEY_PASS -keystore $KEY_STORE_SERVER -storepass $STORE_PASS

#echo "查看证书内容: $KEY_STORE_SERVER"
#keytool -list -v -keystore  $KEY_STORE_SERVER -storepass $STORE_PASS
echo "导出spring配置: "
echo "server:                                           "
echo " port: $SERVER_PORT					  "
echo " ssl:						  "
echo "   # 是否启用SSL支持(默认是 true)		  "
echo "   enabled: true				  "
echo "   # 密钥库的路径				  "
echo "   key-store: file:$KEY_STORE_SERVER"
echo "   # 密钥库类型				  "
echo "   key-store-type: JKS				  "
echo "   # 密钥库中密钥的别名			  "
echo "   key-alias: $CA_SERVER_ALIAS			  "
echo "   # 访问密钥库中密钥的密码			  "
echo "   key-password: $KEY_PASS			  "
echo "   # 访问密钥库的密码				  "
echo "   key-store-password: $STORE_PASS		  "