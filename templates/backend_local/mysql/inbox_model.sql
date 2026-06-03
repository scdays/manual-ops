-- MySQL dump 10.13  Distrib 8.0.18, for linux-glibc2.12 (x86_64)
--
-- Host: 10.228.199.11    Database: inbox_model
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
-- Current Database: `inbox_model`
--

USE `inbox_model`;

--
-- Table structure for table `databasechangelog`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `databasechangelog` (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `databasechangelog`
--

LOCK TABLES `databasechangelog` WRITE;
/*!40000 ALTER TABLE `databasechangelog` DISABLE KEYS */;
INSERT INTO `databasechangelog` VALUES ('2021-04-26 10:40:58-inbox_business_config','weirx','inbox_business_config.groovy','2021-08-16 07:12:41',1,'EXECUTED','8:236a9ee1b839b4ad9f1177eac137a89c','createTable tableName=inbox_business_config','',NULL,'3.8.9',NULL,NULL,'9097953708'),('2021-03-31-inbox_business_config_type','weirx','inbox_business_config.groovy','2021-08-16 07:12:41',2,'EXECUTED','8:c0a26760d74ba30e38db230945437884','sql','',NULL,'3.8.9',NULL,NULL,'9097953708'),('2021-05-11 09:06:39-inbox_config_push_list','weirx','inbox_config_push_list.groovy','2021-08-16 07:12:42',3,'EXECUTED','8:c5f5b0a6bbfa0df0dff88ae9b29cc2a6','createTable tableName=inbox_config_push_list','',NULL,'3.8.9',NULL,NULL,'9097955796'),('2021-03-31-inbox_message_log','weirx','inbox_message_log.groovy','2021-08-16 07:12:42',4,'EXECUTED','8:fb1ef64efe63d82870d3c12b50b3c54c','createTable tableName=inbox_message_log','',NULL,'3.8.9',NULL,NULL,'9097956179'),('2021-03-31-inbox_message_log_idx_accept_user','weirx','inbox_message_log.groovy','2021-08-16 07:12:42',5,'EXECUTED','8:055090ff111194d63b26a081fd4bfd6b','sql','',NULL,'3.8.9',NULL,NULL,'9097956179'),('2021-03-31-inbox_message_log_idx_create_time','weirx','inbox_message_log.groovy','2021-08-16 07:12:42',6,'EXECUTED','8:72dfd1524330a5e731885bfc35c95b7b','sql','',NULL,'3.8.9',NULL,NULL,'9097956179'),('2021-03-31-inbox_message_template','weirx','inbox_message_template.groovy','2021-08-16 07:12:42',7,'EXECUTED','8:cbeb9c66ebc4c81b0246b18914aeceb7','createTable tableName=inbox_message_template','',NULL,'3.8.9',NULL,NULL,'9097956714'),('2021-08-16 15:07:46-inbox_notice_config','weirx','inbox_notice_config.groovy','2021-08-16 07:12:43',8,'EXECUTED','8:59dbc5d9fd14fc9ef27fddfa4ff289e3','createTable tableName=inbox_notice_config','',NULL,'3.8.9',NULL,NULL,'9097957100'),('2021-03-31-inbox_notice_log','weirx','inbox_notice_log.groovy','2021-08-16 07:12:43',9,'EXECUTED','8:a108ae59c8fd5f3cd7f2af9607b85099','createTable tableName=inbox_notice_log','',NULL,'3.8.9',NULL,NULL,'9097957559'),('2021-03-31-inbox_notice_log_detail','weirx','inbox_notice_log_detail.groovy','2021-08-16 07:12:44',10,'EXECUTED','8:f13d2f98d52d9fc64e7df28bfd5b9bd1','createTable tableName=inbox_notice_log_detail','',NULL,'3.8.9',NULL,NULL,'9097957906'),('2021-03-31-inbox_notice_log_detail_notice_log_id','weirx','inbox_notice_log_detail.groovy','2021-08-16 07:12:44',11,'EXECUTED','8:62bd21ae4003fb7354f38d819ea51502','sql','',NULL,'3.8.9',NULL,NULL,'9097957906'),('2023-07-18-inbox_business_config-add-column','yec','inbox_business_config.groovy','2023-07-21 16:31:55',12,'EXECUTED','8:ee879e575149e20e8f6c043e5793cc93','addColumn tableName=inbox_business_config','',NULL,'3.8.9',NULL,NULL,'9928364900');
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
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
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
-- Table structure for table `inbox_business_config`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inbox_business_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '业务名称',
  `path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '业务路径',
  `message_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息类型，多个逗号分隔',
  `push_range` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '推送范围（1: 人:2: 用户组:3: 地域:4: 组织机构，5: 公告）',
  `is_delete` tinyint(1) NOT NULL COMMENT '是否删除: 1是；0否',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '修改时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '创建人',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '修改人',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态: 1启用，0禁用',
  `data_version` int(11) NOT NULL DEFAULT '0' COMMENT '乐观锁',
  `request_key` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '请求关键key，用于网关拦截',
  `type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置类型: 1、网关过滤；2、接口api；3、公告（页面选择发送范围）',
  `message_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '简单消息推送内容，暂用于接口api调用消息推送',
  `replace_character` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '替换符，用于在消息中替换关键信息',
  `visible` tinyint(4) NOT NULL DEFAULT '0' COMMENT '显示设置0-显示, 1-不显示',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `idx_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT COMMENT='显示设置0-显示, 1-不显示';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inbox_business_config`
--

LOCK TABLES `inbox_business_config` WRITE;
/*!40000 ALTER TABLE `inbox_business_config` DISABLE KEYS */;
INSERT INTO `inbox_business_config` VALUES (1,'服务监控，类型【service-monitor】',NULL,'sendMessageService','territorySend',1,'2021-08-16 15:12:43','2021-08-26 15:13:32','service-monitor','admin',1,1,NULL,'service-monitor','${msg}','${msg}',0),(2,'未知配置，类型【brain】',NULL,'sendMessageService','userGroupSend',0,'2021-08-16 17:28:27','2021-08-26 15:07:02','brain','admin',1,1,NULL,'brain','${msg}','${msg}',0),(3,'未知配置，类型【vuln】',NULL,'sendMessageService','territorySend',0,'2021-08-18 10:00:36','2021-08-26 15:18:15','vuln','admin',1,1,NULL,'vuln','${msg}','${msg}',0),(4,'未知配置，类型【fingerprint_changes】',NULL,'sendMessageService','userGroupSend',0,'2021-08-19 15:17:42','2021-08-26 15:17:49','fingerprint_changes','admin',1,1,NULL,'fingerprint_changes','${msg}','${msg}',0),(6,'未知配置，类型【risk_analyse】',NULL,'sendMessageService','userGroupSend',0,'2021-09-01 13:47:16','2021-09-01 13:57:19','risk_analyse','admin',1,1,NULL,'risk_analyse','${msg}','${msg}',0),(7,'未知配置，类型【security_rule_analysis】',NULL,'sendMessageService','userGroupSend',0,'2021-09-01 16:00:57','2021-09-07 09:51:36','security_rule_analysis','admin',1,1,NULL,'security_rule_analysis','${msg}','${msg}',0),(8,'未知配置，类型【detection】',NULL,'sendMessageService','userGroupSend',0,'2021-09-01 17:37:51','2021-09-07 09:51:45','detection','admin',1,1,NULL,'detection','${msg}','${msg}',0),(9,'未知配置，类型【disposal】',NULL,'sendMessageService','userGroupSend',0,'2021-09-07 09:49:55','2021-09-07 09:51:58','disposal','admin',1,1,NULL,'disposal','${msg}','${msg}',0),(10,'未知配置，类型【security_event】',NULL,'sendMessageService','userGroupSend',0,'2021-09-07 15:28:26','2021-09-14 13:38:52','security_event','admin',1,1,NULL,'security_event','发现安全事件告警: ${msg}，请及时处理！','${msg}',0),(11,'未知配置，类型【memory_exception】',NULL,'sendMessageService','userGroupSend',0,'2021-09-18 09:54:33','2021-09-18 09:55:33','memory_exception','admin',1,1,NULL,'memory_exception','${msg}','${msg}',0),(12,'服务监控，类型【service_monitor】',NULL,'sendMessageService','userGroupSend',0,'2021-09-18 10:19:30','2022-05-18 16:26:19','service_monitor','admin',1,1,NULL,'service_monitor','${msg}','${msg}',0),(13,'未知配置，类型【emer_event】',NULL,'sendMessageService','userGroupSend',0,'2021-11-08 17:48:46','2021-11-19 16:35:08','emer_event','admin',1,1,NULL,'emer_event','${msg}','${msg}',0),(17,'未知配置，类型【vuln_warning】',NULL,'sendMessageService','userGroupSend',0,'2021-12-30 18:02:02','2021-12-30 18:02:25','vuln_warning','admin',1,1,NULL,'vuln_warning','${msg}','${msg}',0),(20,'未知配置，类型【networking】',NULL,'sendMessageService','userGroupSend',0,'2022-01-06 16:03:32','2022-01-13 08:59:35','networking','admin',1,1,NULL,'networking','${msg}','${msg}',0),(21,'未知配置，类型【urgency_dis_all】',NULL,'sendMessageService','userGroupSend',0,'2022-02-11 13:10:31','2022-02-25 14:17:06','urgency_dis_all','admin',1,1,NULL,'urgency_dis_all','${msg}','${msg}',0),(22,'漏洞备案',NULL,'sendMessageService','personalSend',0,'2022-02-26 22:49:37','2023-06-30 18:20:18','漏洞备案','admin',1,1,NULL,'vuln_record','${msg}','${msg}',0),(23,'未知配置，类型【port】',NULL,'sendMessageService','userGroupSend',0,'2022-04-24 11:34:40','2022-04-24 11:37:52','port','admin',1,1,NULL,'port','${msg}','${msg}',0),(24,'未知配置，类型【vulnerability】',NULL,'sendMessageService','personalSend',0,'2022-05-02 09:38:20','2022-05-02 09:38:20','vulnerability','vulnerability',1,1,NULL,'vulnerability','${msg}','${msg}',0),(25,'未知配置，类型【sendMessageService】',NULL,'sendMessageService','personalSend',0,'2023-02-16 11:29:33','2023-02-16 11:29:33','sendMessageService','sendMessageService',1,1,NULL,'sendMessageService','${msg}','${msg}',0),(26,'未知配置，类型【classly_level】',NULL,'sendMessageService','personalSend',0,'2023-04-28 15:28:56','2023-04-28 15:28:56','classly_level','classly_level',1,1,NULL,'classly_level','${msg}','${msg}',0),(27,'漏洞雁阵',NULL,'sendMessageService','personalSend',0,'2023-05-15 16:57:19','2023-06-30 18:20:01','vuln_verify','admin',1,1,NULL,'vuln_verify','${msg}','${msg}',0),(28,'漏洞备案审核',NULL,'sendMessageService','personalSend',0,'2023-06-30 17:06:22','2023-06-30 18:19:49','vul_record_process_audit','admin',1,1,NULL,'vul_record_process_audit','${msg}','${msg}',0),(29,'未知配置，类型【vuln_scan_sys】',NULL,'sendMessageService','personalSend',0,'2023-07-10 15:06:26','2023-07-10 15:06:26','vuln_scan_sys','vuln_scan_sys',1,1,NULL,'vuln_scan_sys','${msg}','${msg}',0),(30,'系统漏洞扫描任务报告通知',NULL,'sendMessageService','personalSend',0,'2023-07-21 16:27:48','2023-07-21 16:27:48','vul_scan_report_download','vul_scan_report_download',1,1,NULL,'vul_scan_report_download','${msg}','${msg}',1);
/*!40000 ALTER TABLE `inbox_business_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inbox_config_push_list`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inbox_config_push_list` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `config_id` bigint(20) NOT NULL COMMENT '配置id',
  `config_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '站内信message，公告notice',
  `push_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '被推送的id，可以是地域，用户组，组织机构',
  `is_delete` tinyint(1) NOT NULL COMMENT '是否删除: 1是；0否',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '修改时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '创建人',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '修改人',
  `data_version` int(11) NOT NULL DEFAULT '0' COMMENT '乐观锁',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=475 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `inbox_message_log`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inbox_message_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `status` tinyint(1) NOT NULL COMMENT '消息状态: 0、未读；1、已读',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息内容',
  `accept_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息接收人账号',
  `config_id` bigint(20) NOT NULL COMMENT '配置id',
  `push_range` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '推送范围（1: 人，2: 用户组，3: 地域，4: 组织机构，5: 公告）',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '修改时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '创建人',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '修改人',
  `is_delete` tinyint(1) NOT NULL COMMENT '是否删除: 1是；0否',
  `data_version` int(11) NOT NULL DEFAULT '0' COMMENT '乐观锁',
  `message_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '消息类型',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_accept_user` (`accept_user`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=259597 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `inbox_message_template`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inbox_message_template` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `message_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息类型: 1、站内信；2、短信；3、邮件；此处记录消息code',
  `message_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息标题',
  `message_body` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息体',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '修改时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '创建人',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '修改人',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除: 1是；0否',
  `data_version` int(11) NOT NULL DEFAULT '0' COMMENT '乐观锁',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inbox_message_template`
--

LOCK TABLES `inbox_message_template` WRITE;
/*!40000 ALTER TABLE `inbox_message_template` DISABLE KEYS */;
/*!40000 ALTER TABLE `inbox_message_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inbox_notice_config`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inbox_notice_config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `notice_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告名称',
  `notice_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告内容',
  `message_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息类型',
  `push_range` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '推送范围',
  `status` tinyint(255) NOT NULL COMMENT '状态: 1启用，0禁用',
  `is_delete` tinyint(1) NOT NULL COMMENT '是否删除: 1是；0否',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '创建人',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `data_version` int(11) NOT NULL DEFAULT '0' COMMENT '乐观锁',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `inbox_notice_log`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inbox_notice_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `config_id` bigint(20) NOT NULL COMMENT '配置id',
  `push_range` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '推送范围',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` datetime NOT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_version` int(11) NOT NULL DEFAULT '0',
  `config_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置名称',
  `message_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息类型，逗号分隔',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告内容',
  `title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '公告标题',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1682325637200232450 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `inbox_notice_log_detail`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `inbox_notice_log_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `notice_log_id` bigint(20) NOT NULL COMMENT '公告logId',
  `push_range_key` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '推送范围的具体key，可以是人，组织机构，用户组，地域，一个logid对应多个key',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` datetime NOT NULL,
  `update_time` datetime DEFAULT NULL,
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_version` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_notice_log_id` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=110 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;


/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-07-24 10:51:23
