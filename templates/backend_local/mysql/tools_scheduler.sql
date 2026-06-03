-- MySQL dump 10.13  Distrib 8.0.18, for linux-glibc2.12 (x86_64)
--
-- Host: 10.228.199.11    Database: tools_scheduler
-- ------------------------------------------------------
-- Server version	8.0.18

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES UTF8MB4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `tools_scheduler`
--

USE `tools_scheduler`;

--
-- Table structure for table `databasechangelog`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `databasechangelog` (
  `ID` varchar(255) NOT NULL,
  `AUTHOR` varchar(255) NOT NULL,
  `FILENAME` varchar(255) NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) NOT NULL,
  `MD5SUM` varchar(35) DEFAULT NULL,
  `DESCRIPTION` varchar(255) DEFAULT NULL,
  `COMMENTS` varchar(255) DEFAULT NULL,
  `TAG` varchar(255) DEFAULT NULL,
  `LIQUIBASE` varchar(20) DEFAULT NULL,
  `CONTEXTS` varchar(255) DEFAULT NULL,
  `LABELS` varchar(255) DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `databasechangelog`
--

LOCK TABLES `databasechangelog` WRITE;
/*!40000 ALTER TABLE `databasechangelog` DISABLE KEYS */;
INSERT INTO `databasechangelog` VALUES ('2022-06-16-tool_config','botany','tool_config.groovy','2022-06-17 09:41:36',1,'EXECUTED','8:f79a021424cf15b6e15906a01071d6ad','createTable tableName=tool_config','',NULL,'3.8.9',NULL,NULL,'5433428454'),('2022-06-16-tool_instance','botany','tool_instance.groovy','2022-06-17 09:41:36',2,'EXECUTED','8:625e27e8d913a63d1e5b06231bffc0a6','createTable tableName=tool_instance','',NULL,'3.8.9',NULL,NULL,'5433429454'),('2022-06-16-tool_operate','botany','tool_operate.groovy','2022-06-17 09:41:36',3,'EXECUTED','8:429af1d2fb49ae72578ce656c8288d12','createTable tableName=tool_operate','',NULL,'3.8.9',NULL,NULL,'5433429628'),('2022-06-16-tools','botany','tools.groovy','2022-06-17 09:41:37',4,'EXECUTED','8:7597cb66a0ec55dd500bc19bd63c9093','createTable tableName=tools','',NULL,'3.8.9',NULL,NULL,'5433429772'),('2022-06-16-tools_task_manager','botany','tools_task_manager.groovy','2023-02-02 15:44:59',5,'EXECUTED','8:84aae094ff0af005e68f2eae2da2bbc4','createTable tableName=tools_task_manager','',NULL,'3.8.9',NULL,NULL,'5327870595');
/*!40000 ALTER TABLE `databasechangelog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `databasechangeloglock`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `databasechangeloglock` (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime DEFAULT NULL,
  `LOCKEDBY` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `databasechangeloglock`
--

LOCK TABLES `databasechangeloglock` WRITE;
/*!40000 ALTER TABLE `databasechangeloglock` DISABLE KEYS */;
INSERT INTO `databasechangeloglock` VALUES (1,_binary '\0',NULL,NULL);
/*!40000 ALTER TABLE `databasechangeloglock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tool_config`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `tool_config` (
  `ID` varchar(64) NOT NULL,
  `INS_ID` varchar(64) DEFAULT NULL COMMENT '实例ID',
  `TOOL_ID` varchar(64) DEFAULT NULL COMMENT '工具ID',
  `CONFIG_DATA` longtext COMMENT '配置数据',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工具配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tool_config`
--

LOCK TABLES `tool_config` WRITE;
/*!40000 ALTER TABLE `tool_config` DISABLE KEYS */;
INSERT INTO `tool_config` VALUES ('10','e44ab675fa8446558173532984f3d858','10','{}'),('8','e44ab675fa8446558173532984f3d858','8','{}'),('9','e44ab675fa8446558173532984f3d858','9','{}');
/*!40000 ALTER TABLE `tool_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tool_instance`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `tool_instance` (
  `ID` varchar(64) NOT NULL,
  `INS_IP` varchar(64) DEFAULT NULL COMMENT '实例IP',
  `INS_PORT` decimal(20,0) DEFAULT NULL COMMENT '实例端口',
  `INS_STATUS` decimal(20,0) DEFAULT NULL COMMENT '实例状态 是否正常 0否1是 ',
  `INS_DEFAULT` varchar(64) DEFAULT NULL COMMENT '是否默认 0否1是',
  `INS_STATUS_TIME` timestamp NULL DEFAULT NULL COMMENT '状态更新时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工具实例表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tool_instance`
--

LOCK TABLES `tool_instance` WRITE;
/*!40000 ALTER TABLE `tool_instance` DISABLE KEYS */;
INSERT INTO `tool_instance` VALUES ('e44ab675fa8446558173532984f3d858','10.228.199.9',11011,1,'1','2023-07-24 02:51:48');
/*!40000 ALTER TABLE `tool_instance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tool_operate`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `tool_operate` (
  `ID` varchar(64) NOT NULL,
  `TOOL_ID` varchar(64) DEFAULT NULL COMMENT '工具ID',
  `OPER_NAME` varchar(128) DEFAULT NULL COMMENT '操作名',
  `OPER_CODE` varchar(64) DEFAULT NULL COMMENT '操作编码',
  `OPER_METHOD` varchar(64) DEFAULT NULL COMMENT '操作方法',
  `OPER_CMD` varchar(256) DEFAULT NULL COMMENT '操作命令',
  `OPER_PARAMS` longtext COMMENT '操作参数',
  `PARAMS_EX` longtext COMMENT '参数样例',
  `RESULT_EX` longtext COMMENT '结果样例',
  `OPER_STATUS` decimal(20,0) DEFAULT NULL COMMENT '启用状态 0否1是 是：启用',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工具操作表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tool_operate`
--

LOCK TABLES `tool_operate` WRITE;
/*!40000 ALTER TABLE `tool_operate` DISABLE KEYS */;
INSERT INTO `tool_operate` VALUES ('1','1','SYN扫描','SYN','executeNmap','nmap -oX - ${ip} -sS -T4 -A -n -Pn -sV','ip',NULL,NULL,1),('10','1','本地ping测试','PING','executeCmd','ping ${ip}','ip',NULL,NULL,1),('11','2','安全扫描','scanCreate','scanCreate',NULL,NULL,NULL,NULL,1),('12','2','基线核查','baseCreate','baseCreate',NULL,NULL,NULL,NULL,1),('13','2','弱口令','pwdCreate','pwdCreate',NULL,NULL,NULL,NULL,1),('14','2','任务状态','taskStatus','taskStatus',NULL,'task_id',NULL,NULL,1),('15','2','删除任务','taskDel','taskDel',NULL,'task_id',NULL,NULL,1),('16','2','任务结果','taskRs','taskRs',NULL,'task_id',NULL,NULL,1),('17','3','健康统计','healthStats','healthStats',NULL,NULL,NULL,NULL,1),('18','3','健康警报列表','healthAlerts','healthAlerts',NULL,NULL,NULL,NULL,1),('19','3','新增策略','policiesAdd','policiesAdd',NULL,NULL,NULL,NULL,1),('2','1','UDP扫描','UDP','executeNmap','nmap -oX - ${ip} -sS -T4 -A -n -Pn -sV','ip',NULL,NULL,1),('20','3','修改策略','policiesUpdate','policiesUpdate',NULL,'policy_id',NULL,NULL,1),('21','3','查询策略列表','policiesList','policiesList',NULL,'',NULL,NULL,1),('22','3','删除策略','policiesDel','policiesDel',NULL,'policy_id',NULL,NULL,1),('23','3','新增扫描','scanAdd','scanAdd',NULL,'',NULL,NULL,1),('24','3','查询扫描列表','scanList','scanList',NULL,'',NULL,NULL,1),('25','3','删除扫描','scanDel','scanDel',NULL,'scan_id',NULL,NULL,1),('26','3','执行扫描','launchRun','launchRun',NULL,'launch_id',NULL,NULL,1),('27','3','暂停扫描','launchPause','launchPause',NULL,'launch_id',NULL,NULL,1),('28','3','恢复扫描','launchResume','launchResume',NULL,'launch_id',NULL,NULL,1),('29','3','停止扫描','launchStop','launchStop',NULL,'launch_id',NULL,NULL,1),('3','1','TCP扫描','TCP','executeNmap','nmap -oX - ${ip} -sT -T4 -A -n -Pn -sV','ip',NULL,NULL,1),('30','3','扫描结果','launchRes','launchRes',NULL,'launch_id',NULL,NULL,1),('31','4','任务新增','taskCreate','taskCreate',NULL,NULL,NULL,NULL,1),('32','4','任务执行','taskStart','taskStart',NULL,NULL,NULL,NULL,1),('33','4','任务暂停','taskSuspend','taskSuspend',NULL,NULL,NULL,NULL,1),('34','4','任务恢复','taskResume','taskResume',NULL,NULL,NULL,NULL,1),('35','4','任务删除','taskDelete','taskDelete',NULL,NULL,NULL,NULL,1),('36','4','任务停止','taskStop','taskStop',NULL,NULL,NULL,NULL,1),('37','4','任务进度','taskProgress','taskProgress',NULL,NULL,NULL,NULL,1),('38','4','任务状态','taskStatus','taskStatus',NULL,NULL,NULL,NULL,1),('39','4','任务扫描结果','taskResult','taskResult',NULL,NULL,NULL,NULL,1),('4','1','暴力破解','FORCE_ATTACK','executeNmap','nmap --script brute ${ip}','ip',NULL,NULL,1),('40','4','任务扫描结果(漏洞)总数','taskCountResult','taskCountResult',NULL,NULL,NULL,NULL,1),('41','8','任务创建','taskCreate','taskCreate',NULL,NULL,NULL,NULL,1),('42','8','查看进度','taskProgress','taskProgress',NULL,NULL,NULL,NULL,1),('43','8','任务结果','taskResult','taskResult',NULL,NULL,NULL,NULL,1),('44','8','获取策略列表','policyList','policyList',NULL,NULL,NULL,NULL,1),('45','8','获取字典列表','dicList','dicList',NULL,NULL,NULL,NULL,1),('46','8','分页获取漏洞库接口','pageVulList','pageVulList',NULL,NULL,NULL,NULL,1),('47','8','报表接口','reportResult','reportResult',NULL,NULL,NULL,NULL,1),('48','9','下发web扫描任务接口','webTask','webTask',NULL,NULL,NULL,NULL,1),('49','9','下发系统扫描任务接口','sysStart','sysStart',NULL,NULL,NULL,NULL,1),('5','1','漏洞入侵','VULN_INVA','executeNmap','nmap --script exploit ${ip}','ip',NULL,NULL,1),('50','9','扫描任务控制接口','taskScanControl','taskScanControl',NULL,NULL,NULL,NULL,1),('51','9','获取任务状态','taskStatus','taskStatus',NULL,NULL,NULL,NULL,1),('52','9','获取web扫描结果/导出文件格式','webScanReport','webScanReport',NULL,NULL,NULL,NULL,1),('53','9','获取系统扫描结果/导出文件格式','sysScanReport','sysScanReport',NULL,NULL,NULL,NULL,1),('54','9','获取策略模版列表','policyList','policyList',NULL,NULL,NULL,NULL,1),('55','9','获取性能数据','natureData','natureData',NULL,NULL,NULL,NULL,1),('56','9','获取扫描器版本','scanVer','scanVer',NULL,NULL,NULL,NULL,1),('57','9','下发弱口令任务接口','taskPwd','taskPwd',NULL,NULL,NULL,NULL,1),('58','9','获取密码字典列表','pwdDicList','pwdDicList',NULL,NULL,NULL,NULL,1),('59','9','获取弱口令扫描结果/导出文件格式','pwdScanReport','pwdScanReport',NULL,NULL,NULL,NULL,1),('6','1','安全检查','SAFE_CHECK','executeNmap','nmap --script safe ${ip}','ip',NULL,NULL,1),('60','10','任务创建','taskCreate','taskCreate',NULL,NULL,NULL,NULL,1),('61','10','同步漏洞','pageVulList','pageVulList',NULL,NULL,NULL,NULL,1),('62','10','下载报表','reportResult','reportResult',NULL,NULL,NULL,NULL,1),('65','10','获取结果','scanResult','scanResult',NULL,NULL,NULL,NULL,1),('66','9','获取结果','scanResult','scanResult',NULL,NULL,NULL,NULL,1),('7','1','CVE漏洞验证','CVE_VAL','executeNmap','nmap --script=vulscan/vulscan.nse,vulners --script-args vulscandb=/cve.csv -sV ${ip}','ip',NULL,NULL,1),('8','1','OPENVAS漏洞验证','OPENVAS','executeNmap','nmap --script=vulscan/vulscan.nse --script-args vulscandb=/openvas.csv -sV ${ip}','ip',NULL,NULL,1),('9','1','漏洞验证','VULN_VAL','executeNmap','nmap --script vulners -sV -p80 ${ip}','ip',NULL,NULL,1);
/*!40000 ALTER TABLE `tool_operate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tools`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `tools` (
  `ID` varchar(64) NOT NULL,
  `TOOL_NAME` varchar(128) DEFAULT NULL COMMENT '工具名称',
  `TOOL_VERSION` varchar(64) DEFAULT NULL COMMENT '工具版本-如：绿盟版本6.4',
  `TOOL_CODE` varchar(64) DEFAULT NULL COMMENT '工具编码',
  `TOOL_TYPE` varchar(64) DEFAULT NULL COMMENT '工具类型 1.命令行工具 2.http远程调用工具',
  `TOOL_DESC` varchar(256) DEFAULT NULL COMMENT '工具描述',
  `TOOL_DRIVER` varchar(64) DEFAULT NULL COMMENT '驱动类',
  `TOOL_STATUS` decimal(20,0) DEFAULT NULL COMMENT '启用状态 0否1是 是：启用',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工具表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tools`
--

LOCK TABLES `tools` WRITE;
/*!40000 ALTER TABLE `tools` DISABLE KEYS */;
INSERT INTO `tools` VALUES ('1','cmd指令','V1','cmd','1','cmd指令','cmdToolPluginV1',1),('10','绿盟','V6.0R04F01SP04','LM','2','nfs60扫描','nsfToolPluginV1',1),('2','绿盟','1.0','LM','2','nfs60扫描','NsfToolPluginV1',1),('3','nessus','1.0','nessus','2','nessus扫描','nessusToolPluginV1',1),('4','安恒漏扫','1.0','anheng','2','安恒漏扫','anhengToolPluginV1',0),('5','cmd指令V2','V6.4','cmd','1','cmd指令','cmdToolPluginV2',1),('6','安恒漏扫V2','2.0','anheng','2','安恒漏扫','anhengToolPluginV2',1),('7','nessusV2','2.0','nessus','2','nessus扫描','nessusToolPluginV2',1),('8','启明星辰','GEN-V6.0','QM','2','启明星辰漏扫','qmxcToolPluginV1',1),('9','天融信','V1.6','TRX','2','天融信漏扫','trxToolPluginV1',1);
/*!40000 ALTER TABLE `tools` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tools_task_manager`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `tools_task_manager` (
  `ID` varchar(64) NOT NULL,
  `plugin_type` varchar(128) DEFAULT NULL COMMENT '插件类型',
  `req_task_id` varchar(128) DEFAULT NULL COMMENT '请求任务ID',
  `res_task_id` varchar(128) DEFAULT NULL COMMENT '响应任务ID',
  `node_id` varchar(128) DEFAULT NULL COMMENT '漏管平台扫描节点ID',
  `task_process` varchar(64) DEFAULT NULL COMMENT '任务进度',
  `task_status` varchar(64) DEFAULT NULL COMMENT '0：未完成 1完成',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '任务创建时间',
  `agent_ip` varchar(128) DEFAULT NULL COMMENT 'agentIp',
  `all_param` text COMMENT 'kafka进来的参数内容',
  `tool_id` varchar(128) DEFAULT NULL COMMENT '工具ID',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工具调度任务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tools_task_manager`
--

LOCK TABLES `tools_task_manager` WRITE;
/*!40000 ALTER TABLE `tools_task_manager` DISABLE KEYS */;
INSERT INTO `tools_task_manager` VALUES ('1681919180491431937','LM','1681917734895165442','13018','1623604195919343618','100','1','2023-07-20 06:49:16','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"10.228.199.11\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-20 14:49:08\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"https://10.216.140.119\",\"password\":\"Aqygl0401_^^\",\"node_id\":\"1623604195919343618\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1681917738493878273dft20230720144908r2259\",\"classify\":\"LM\",\"flag\":\"\",\"task_id\":\"1681917734895165442\",\"survey_id\":\"1681917738493878273\",\"scanner_id\":\"1623608691529560066\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"13018\",\"node_id\":\"1623604195919343618\"},\"asset_info\":{\"ip\":\"10.228.199.11\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1681959591629004801','LM','1681959382714867713','10656','1623608755916312335','100','1','2023-07-20 09:29:51','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-20 17:29:02\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1681959385504079874dft20230720172902r2486\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1681959382714867713\",\"survey_id\":\"1681959385504079874\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10656\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682207618176360449','LM','1682207527860363265','10657','1623608755916312335','100','1','2023-07-21 01:55:25','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.132.29;111.63.132.28;111.63.139.6;117.134.74.137;218.207.69.254;111.63.132.98;117.134.74.138;111.63.116.8\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 09:55:04\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682207529009602562dft20230721095504r9561\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682207527860363265\",\"survey_id\":\"1682207529009602562\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10657\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.132.29,111.63.132.28,111.63.139.6,117.134.74.137,218.207.69.254,111.63.132.98,117.134.74.138,111.63.116.8\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682209685376835586','LM','1682209397777555458','10658','1623608755916312335','100','1','2023-07-21 02:03:38','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 10:02:30\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682209398905823233dft20230721100230r4605\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682209397777555458\",\"survey_id\":\"1682209398905823233\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10658\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682211375219974145','LM','1682211189382897665','10659','1623608755916312335','100','1','2023-07-21 02:10:20','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 10:09:37\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682211190490193921dft20230721100937r2748\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682211189382897665\",\"survey_id\":\"1682211190490193921\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10659\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682213720527970305','LM','1682213568312434689','10660','1623608755916312335','100','1','2023-07-21 02:19:40','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 10:19:04\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682213569348427778dft20230721101904r2982\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682213568312434689\",\"survey_id\":\"1682213569348427778\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10660\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682220886232113153','LM','1682220853331943425','13042','1623604195919343618','100','1','2023-07-21 02:48:08','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"10.228.199.11\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 10:48:00\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"https://10.216.140.119\",\"password\":\"Aqygl0401_^^\",\"node_id\":\"1623604195919343618\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682220854967721986dft20230721104800r4275\",\"classify\":\"LM\",\"flag\":\"\",\"task_id\":\"1682220853331943425\",\"survey_id\":\"1682220854967721986\",\"scanner_id\":\"1623608691529560066\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"13042\",\"node_id\":\"1623604195919343618\"},\"asset_info\":{\"ip\":\"10.228.199.11\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682220970181107714','LM','1682220646825385985','10664','1623608755916312335','100','1','2023-07-21 02:48:28','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 10:47:12\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682220647949459458dft20230721104712r1059\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682220646825385985\",\"survey_id\":\"1682220647949459458\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10664\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682223816582602753','LM','1682222504193220610','10665','1623608755916312335','100','1','2023-07-21 02:59:47','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 10:54:34\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682222505426345985dft20230721105434r4893\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682222504193220610\",\"survey_id\":\"1682222505426345985\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10665\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682226937983639554','LM','1682226726930407426','10666','1623608755916312335','100','1','2023-07-21 03:12:11','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 11:11:21\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682226728041897985dft20230721111121r891\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682226726930407426\",\"survey_id\":\"1682226728041897985\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10666\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682229408177037313','LM','1682228334640685057','10667','1623608755916312335','100','1','2023-07-21 03:22:00','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"111.63.82.164;211.138.15.10;111.63.82.169;111.63.82.166;111.63.82.165;111.63.82.168;111.63.82.167\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 11:17:44\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"http://10.216.89.221:23002\",\"password\":\"Aqygl0102_^^\",\"node_id\":\"1623608755916312335\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682228335563431937dft20230721111744r3846\",\"classify\":\"LM\",\"flag\":\"2\",\"task_id\":\"1682228334640685057\",\"survey_id\":\"1682228335563431937\",\"scanner_id\":\"1637637993984098306\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"10667\",\"node_id\":\"1623608755916312335\"},\"asset_info\":{\"ip\":\"111.63.82.164,211.138.15.10,111.63.82.169,111.63.82.166,111.63.82.165,111.63.82.168,111.63.82.167\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10'),('1682318728829313025','LM','1682318693706153985','13046','1623604195919343618','100','1','2023-07-21 09:16:56','10.228.199.9:11011','{\"client_sys\":\"vuln\",\"agentAddress\":\"10.228.199.9:11011\",\"scan_config\":{\"portTcp\":\"T\",\"portUdp\":\"no\",\"isguesspwd\":\"no\",\"scanLevel\":\"3\",\"timeoutRead\":\"5\",\"scanHuawei\":\"no\",\"encoding\":\"UTF-8\",\"scanOracle\":\"no\",\"srvVulDetect\":\"no\",\"targets\":\"10.228.199.11\",\"alertMsg\":\"\",\"taskType\":\"ip\",\"checkAddtional\":\"no\",\"scanAlert\":\"no\",\"portStrategy\":\"allports\",\"spingDelay\":\"0\",\"portSpeed\":\"3\",\"osMatch\":\"no\",\"enableUnsafePlugins\":\"no\",\"ifdebug\":\"no\",\"live\":\"no\",\"timeoutPlugins\":\"40\"},\"call_time\":\"2023-07-21 17:16:49\",\"call_user\":\"admin\",\"scanner_info\":{\"classify\":\"LM\",\"max_task_count\":\"10\",\"version\":\"V6.0R04F01SP04\",\"max_task_ip_count\":\"30\",\"url\":\"https://10.216.140.119\",\"password\":\"Aqygl0401_^^\",\"node_id\":\"1623604195919343618\",\"username\":\"admin\"},\"backType\":\"kafka\",\"task_info\":{\"task_name\":\"1682318698693181441dft20230721171648r5450\",\"classify\":\"LM\",\"flag\":\"\",\"task_id\":\"1682318693706153985\",\"survey_id\":\"1682318698693181441\",\"scanner_id\":\"1623608691529560066\",\"task_type\":\"vuln\",\"rescan\":\"0\",\"plan_id\":\"13046\",\"node_id\":\"1623604195919343618\"},\"asset_info\":{\"ip\":\"10.228.199.11\"},\"callback\":\"vuln_scan_add_result_topic\",\"client_ip\":\"127.0.0.1\",\"operateCode\":\"taskCreate\"}','10');
/*!40000 ALTER TABLE `tools_task_manager` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-07-24 10:51:27
