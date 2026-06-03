-- MySQL dump 10.13  Distrib 8.0.18, for linux-glibc2.12 (x86_64)
--
-- Host: 10.228.199.11    Database: report_service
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
-- Current Database: `report_service`
--

USE `report_service`;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `databasechangelog`
--

LOCK TABLES `databasechangelog` WRITE;
/*!40000 ALTER TABLE `databasechangelog` DISABLE KEYS */;
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-report','yc','report.groovy','2023-07-07 10:41:27',1,'EXECUTED','8:d8d0d6f65ffbb904dc712db917008c06','createTable tableName=report','',NULL,'3.8.9',NULL,NULL,'8726485024'),('2023-3-17-create-table-report_apply','yc','report_apply.groovy','2023-07-07 10:41:28',2,'EXECUTED','8:00e073345b4f5deb2a8de826ff471809','createTable tableName=report_apply','',NULL,'3.8.9',NULL,NULL,'8726487148'),('2023-07-07-report_apply-add-column','yec','report_apply.groovy','2023-07-07 10:41:28',3,'EXECUTED','8:f6c6a51a4c1b0a7d25191fddcddcd07f','addColumn tableName=report_apply','',NULL,'3.8.9',NULL,NULL,'8726487148'),('2023-07-07-report_apply-drop-column','yec','report_apply.groovy','2023-07-07 10:41:28',4,'EXECUTED','8:c27af72fc32a1f23d9d5e7ca35f73940','dropColumn tableName=report_apply','',NULL,'3.8.9',NULL,NULL,'8726487148'),('2023-7-07-create-table-report_apply_param','yc','report_apply_param.groovy','2023-07-07 10:41:28',5,'EXECUTED','8:28c076512314b1c07074f722a01b4d65','createTable tableName=report_apply_param','',NULL,'3.8.9',NULL,NULL,'8726487923'),('2023-3-17-create-table-report_apply_task','yc','report_apply_task.groovy','2023-07-07 10:41:29',6,'EXECUTED','8:2bc4b161fb3ea55de68502f0a9bc13b7','createTable tableName=report_apply_task','',NULL,'3.8.9',NULL,NULL,'8726488186'),('2023-3-17-create-table-report_template','yc','report_template.groovy','2023-07-07 10:41:29',7,'EXECUTED','8:ab53423bd3f88e33355db6e85a330bea','createTable tableName=report_template','',NULL,'3.8.9',NULL,NULL,'8726488525'),('2023-3-17-create-table-report_template_message','yc','report_template_message.groovy','2023-07-07 10:41:29',8,'EXECUTED','8:bc2245b44b6c36adb64e37bc72a55a5b','createTable tableName=report_template_message','',NULL,'3.8.9',NULL,NULL,'8726488714'),('2023-3-17-create-table-report_template_ref','yc','report_template_ref.groovy','2023-07-07 10:41:29',9,'EXECUTED','8:7b62d9b64fdda0a65df99613fb62c6bd','createTable tableName=report_template_ref','',NULL,'3.8.9',NULL,NULL,'8726488908'),('2023-07-07-report-add-column','yec','report.groovy','2023-07-07 12:13:46',10,'EXECUTED','8:edc1e8ca3220cdb9fe85e51caaf3046f','addColumn tableName=report','',NULL,'3.8.9',NULL,NULL,'8732025159'),('2023-07-07-report_apply_task-drop-column','yec','report_apply_task.groovy','2023-07-07 13:06:15',11,'EXECUTED','8:d47021cfec110389d7b3019f32fc699f','dropColumn tableName=report_apply_task','',NULL,'3.8.9',NULL,NULL,'8735174968'),('2023-07-10-report-add-column','yec','report.groovy','2023-07-21 16:07:38',12,'EXECUTED','8:1c3bb071c805f339eb6efeae3958f5b3','addColumn tableName=report','',NULL,'3.8.9',NULL,NULL,'9926907734'),('2023-07-17-report-add-column','yec','report.groovy','2023-07-21 16:07:38',13,'EXECUTED','8:f592ff1ec21929db99f71244c5c92038','addColumn tableName=report','',NULL,'3.8.9',NULL,NULL,'9926907734'),('2023-7-13-create-table-report_apply_download','yc','report_apply_download.groovy','2023-07-21 16:07:39',14,'EXECUTED','8:9429d4580dc0e330d2bc5c91754f7b10','createTable tableName=report_apply_download','',NULL,'3.8.9',NULL,NULL,'9926908842'),('2023-7-13-create-table-report_apply_download_history','yc','report_apply_download_history.groovy','2023-07-21 16:07:39',15,'EXECUTED','8:39050d2b74ce916fcd0d32413cbd57bb','createTable tableName=report_apply_download_history','',NULL,'3.8.9',NULL,NULL,'9926909201'),('2023-07-10-report_template-add-column','yec','report_template.groovy','2023-07-21 16:07:40',16,'EXECUTED','8:9398f0d81cc7d202ba72f55507c8dcef','addColumn tableName=report_template','',NULL,'3.8.9',NULL,NULL,'9926910136'),('2023-07-18-report_template-add-column','yec','report_template.groovy','2023-07-21 16:07:41',17,'EXECUTED','8:1564e3dca610c1d62a70effaf030241f','addColumn tableName=report_template','',NULL,'3.8.9',NULL,NULL,'9926910136'),('2023-07-18-report_template-drop-column','yec','report_template.groovy','2023-07-21 16:07:41',18,'EXECUTED','8:f395abdd083f75a97cd9ddc1c976e29a','dropColumn tableName=report_template','',NULL,'3.8.9',NULL,NULL,'9926910136');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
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
-- Table structure for table `report`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report` (
  `report_id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `report_code` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '报表代码/编码/类型',
  `report_type_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '报表类型编码',
  `report_status` tinyint(4) NOT NULL COMMENT '报表状态',
  `report_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '报表名称',
  `create_user` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建者',
  `update_user` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `collapse` tinyint(4) DEFAULT NULL COMMENT '数据折叠:0-否, 1-是',
  `auto_commit` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否自动提交0-是, 1-否',
  `sequence` tinyint(4) NOT NULL DEFAULT '0' COMMENT '排序',
  `parent_id` int(11) NOT NULL DEFAULT '0' COMMENT '父ID',
  PRIMARY KEY (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT COMMENT='父ID';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report`
--

LOCK TABLES `report` WRITE;
/*!40000 ALTER TABLE `report` DISABLE KEYS */;
INSERT INTO `report` VALUES (1,0,'PRT_VUL','PRT_VUL',0,'漏洞报告','admin',NULL,'2023-04-14 18:00:01',NULL,1,0,0,0),(101,0,'RT_VUL_RECORD','VULN_RECORD',0,'漏洞备案报备表','admin',NULL,'2023-04-15 18:00:01',NULL,0,0,0,1),(102,0,'RT_VUL_SYS_SCAN_TASK','VUL_SCAN',0,'漏洞扫描任务报告','admin',NULL,'2023-04-16 18:00:01',NULL,1,0,0,1);
/*!40000 ALTER TABLE `report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_apply`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_apply` (
  `apply_id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `report_id` tinyint(4) NOT NULL COMMENT '报表ID',
  `apply_source` tinyint(4) NOT NULL COMMENT '报表请求来源/租户: 1-页面请求、2-接口请求',
  `apply_status` tinyint(4) NOT NULL COMMENT '报表请求状态: 1-运行中、2-已完成、3-发生错误、4-告警',
  `apply_identity` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '报表请求身份标识',
  `apply_percent` tinyint(4) NOT NULL COMMENT '报表请求进度0-100',
  `apply_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '报表请求名称',
  `file_position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-组',
  `file_field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-名',
  `create_user` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '报表请求操作人',
  `startTime` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '报表开始运行时间',
  `endTime` datetime DEFAULT NULL COMMENT '报表结束运行时间',
  `org_id` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组织',
  `tenant_id` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '租户',
  PRIMARY KEY (`apply_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT COMMENT='租户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `report_apply_download`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_apply_download` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `report_id` int(11) NOT NULL COMMENT '报表ID',
  `download_status` tinyint(4) NOT NULL COMMENT '0-未下载, 1-报告未生成, 2-下载完成, 3-报告丢失',
  `download_percent` tinyint(4) NOT NULL COMMENT '报表请求下载进度0-100',
  `file_path` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '输出文件夹名称',
  `file_suffix` char(8) COLLATE utf8mb4_general_ci NOT NULL COMMENT '输出文件后缀',
  `file_size` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '文件大小',
  `file_number` int(11) NOT NULL DEFAULT '0' COMMENT '文件数量',
  `remark` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `file_position` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-组',
  `file_field` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-名',
  `org_id` char(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组织',
  `tenant_id` char(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '租户',
  `create_user` char(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '报表请求操作人',
  `startTime` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '下载开始时间',
  `endTime` datetime DEFAULT NULL COMMENT '下载结束时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `report_apply_download_history`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_apply_download_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `apply_task_id` int(11) NOT NULL COMMENT '报表请求任务ID',
  `download_id` int(11) NOT NULL COMMENT '报表下载ID',
  `download_status` tinyint(4) NOT NULL COMMENT '下载状态:0-未下载, 1-下载完成, 2-报告未生成, 3-报告丢失',
  `file_size` bigint(20) unsigned DEFAULT NULL COMMENT '文件大小',
  `filename` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-名',
  `file_position` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-组',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '下载时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `report_apply_param`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_apply_param` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `apply_id` tinyint(4) NOT NULL COMMENT '请求ID',
  `apply_param_format` char(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '请求参数格式, 约定格式, 报告不参与解析',
  `apply_template_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '请求模板ids',
  `apply_param` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '请求参数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `report_apply_task`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_apply_task` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `apply_id` int(11) NOT NULL COMMENT '报表请求ID',
  `report_template_id` int(11) NOT NULL COMMENT '报表模板ID',
  `apply_status` tinyint(4) NOT NULL COMMENT '报表请求状态: 1-运行中、2-已完成、3-发生错误、4-告警',
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '报表请求任务名称',
  `apply_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '报表运行时消息',
  `file_position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-组',
  `file_field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '输出信息-名',
  `create_user` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '报表请求操作人',
  `startTime` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '报表开始运行时间',
  `endTime` datetime DEFAULT NULL COMMENT '报表结束运行时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `report_template`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_template` (
  `report_template_id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `template_status` tinyint(4) NOT NULL COMMENT '模板状态',
  `template_code` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '模板编码',
  `template_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '模板名称',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '描述',
  `template_driver_type` tinyint(4) DEFAULT NULL COMMENT '模板驱动类型',
  `template_driver` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '模板驱动',
  `create_user` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建者',
  `update_user` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `template_source` tinyint(4) NOT NULL COMMENT '报表模板来源',
  `report_id` tinyint(4) NOT NULL COMMENT '报表ID',
  PRIMARY KEY (`report_template_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT COMMENT='报表ID';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_template`
--

LOCK TABLES `report_template` WRITE;
/*!40000 ALTER TABLE `report_template` DISABLE KEYS */;
INSERT INTO `report_template` VALUES (1,0,0,'TP_VUL_RECORD_EXCEL','漏洞备案报备表模板','漏洞备案报告',1,'dr_report_vul_model_record','admin','','2023-04-13 18:00:01',NULL,0,101),(2,0,0,'TP_VUL_SYS_SCAN_TASK_PLATFORM','平台漏扫模板','系统漏洞扫描报告模板',1,'dr_report_vul_sys_scan_task','admin','','2023-04-13 18:00:01',NULL,0,102),(3,1,0,'TP_VUL_SYS_SCAN_TASK_NSFOCUS','绿盟扫描器模板','系统漏洞扫描报告模板-绿盟扫描报告',1,'dr_report_vul_sys_scan_task_nsfcous','admin','','2023-04-13 18:00:01',NULL,0,102);
/*!40000 ALTER TABLE `report_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_template_message`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_template_message` (
  `report_template_message_id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `message_range` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息推送范围',
  `template_id` int(11) NOT NULL COMMENT '消息模板ID',
  `messageType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息类型',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '描述',
  PRIMARY KEY (`report_template_message_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_template_message`
--

LOCK TABLES `report_template_message` WRITE;
/*!40000 ALTER TABLE `report_template_message` DISABLE KEYS */;
INSERT INTO `report_template_message` VALUES (1,0,'personalSend',1,'vuln_record','漏洞备案报表生成消息模板'),(2,0,'personalSend',2,'vuln_scan_sys','系统漏洞报告生成消息模板'),(3,0,'personalSend',3,'vuln_scan_sys','系统漏洞报告生成消息模板');
/*!40000 ALTER TABLE `report_template_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_template_ref`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `report_template_ref` (
  `report_template_ref_id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `report_id` int(11) NOT NULL COMMENT '报表ID',
  `report_template_id` int(11) NOT NULL COMMENT '模板ID',
  PRIMARY KEY (`report_template_ref_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_template_ref`
--

LOCK TABLES `report_template_ref` WRITE;
/*!40000 ALTER TABLE `report_template_ref` DISABLE KEYS */;
INSERT INTO `report_template_ref` VALUES (1,0,101,1),(2,0,102,2);
/*!40000 ALTER TABLE `report_template_ref` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-07-24 10:51:25
