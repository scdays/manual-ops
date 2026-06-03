-- MySQL dump 10.13  Distrib 8.0.18, for linux-glibc2.12 (x86_64)
--
-- Host: 10.228.199.11    Database: vuln_verification_vpt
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
-- Current Database: `vuln_verification_vpt`
--

USE `vuln_verification_vpt`;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `databasechangelog`
--

LOCK TABLES `databasechangelog` WRITE;
/*!40000 ALTER TABLE `databasechangelog` DISABLE KEYS */;
INSERT INTO `databasechangelog` VALUES ('2022-04-23-create-table-vuln_scan_failure','yc','vuln_scan_failure.groovy','2022-04-28 12:01:46',1,'EXECUTED','8:b285da555f2fbd51506798c4c0cce023','createTable tableName=vuln_scan_failure','',NULL,'3.8.9',NULL,NULL,'1147304041'),('2022-04-25-create-index-vuln_scan_failure_instance_index','yc','vuln_scan_failure.groovy','2022-04-28 12:01:47',2,'EXECUTED','8:01e8a7742440ad4be893651f304e874e','createIndex indexName=vuln_scan_failure_instance_index, tableName=vuln_scan_failure','',NULL,'3.8.9',NULL,NULL,'1147304041'),('2022-04-23-create-table-vuln_scan_host','yc','vuln_scan_host.groovy','2022-04-28 12:01:51',3,'EXECUTED','8:829d16c393303a01d8d5d9e9516f7b80','createTable tableName=vuln_scan_host','',NULL,'3.8.9',NULL,NULL,'1147309740'),('2022-04-24-create-index-vuln_scan_host_instance_index','yc','vuln_scan_host.groovy','2022-04-28 12:01:51',4,'EXECUTED','8:9cb9893b0c5762774d632381694f7d1b','createIndex indexName=vuln_scan_host_instance_index, tableName=vuln_scan_host','',NULL,'3.8.9',NULL,NULL,'1147309740'),('2022-04-23-create-table-vuln_scan_host_plugin','yc','vuln_scan_host_plugin.groovy','2022-04-28 12:01:55',5,'EXECUTED','8:71cc6338c8fe118913a8e23cfaba2f49','createTable tableName=vuln_scan_host_plugin','',NULL,'3.8.9',NULL,NULL,'1147314320'),('2022-04-24-create-index-vuln_scan_host_plugin_index','yc','vuln_scan_host_plugin.groovy','2022-04-28 12:01:56',6,'EXECUTED','8:a649f48abddc9327337adfde3da9d337','createIndex indexName=vuln_scan_host_plugin_index, tableName=vuln_scan_host_plugin','',NULL,'3.8.9',NULL,NULL,'1147314320'),('2022-04-18-create-table-vuln_scan_host_service','yc','vuln_scan_host_service.groovy','2022-04-28 12:02:00',7,'EXECUTED','8:a59bc0719bedfd413e44080eb7a3b19c','createTable tableName=vuln_scan_host_service','',NULL,'3.8.9',NULL,NULL,'1147318640'),('2022-04-24-create-index-vuln_scan_host_service_host_index','yc','vuln_scan_host_service.groovy','2022-04-28 12:02:00',8,'EXECUTED','8:32070c16cf3b6b21b451a7f3469766dd','createIndex indexName=vuln_scan_host_service_host_index, tableName=vuln_scan_host_service','',NULL,'3.8.9',NULL,NULL,'1147318640'),('2022-04-22-create-table-vuln_scan_plugin','yc','vuln_scan_plugin.groovy','2022-04-28 12:02:04',9,'EXECUTED','8:63467071102196b7837dc3fa7a4f16d5','createTable tableName=vuln_scan_plugin','',NULL,'3.8.9',NULL,NULL,'1147323094'),('2022-04-22-create-table-vuln_scan_plugin_family','yc','vuln_scan_plugin_family.groovy','2022-04-28 12:02:09',10,'EXECUTED','8:f3b550e6be44f3ed351b92b108e205d1','createTable tableName=vuln_scan_plugin_family','',NULL,'3.8.9',NULL,NULL,'1147328343'),('2022-04-18-create-table-vuln_scan_policy','yc','vuln_scan_policy.groovy','2022-04-28 12:02:13',11,'EXECUTED','8:a4098f6507cc748a48ba938e32838931','createTable tableName=vuln_scan_policy','',NULL,'3.8.9',NULL,NULL,'1147332108'),('2022-04-25-create-index-vuln_scan_policy_index','yc','vuln_scan_policy.groovy','2022-04-28 12:02:14',12,'EXECUTED','8:ebea23722b335e68f440044cb3fdce14','createIndex indexName=vuln_scan_policy_index, tableName=vuln_scan_policy','',NULL,'3.8.9',NULL,NULL,'1147332108'),('2022-04-18-create-table-vuln_scan_policy_plugin','yc','vuln_scan_policy_plugin.groovy','2022-04-28 12:02:20',13,'EXECUTED','8:6e1bc99f8325339cfd3492416f47c5d3','createTable tableName=vuln_scan_policy_plugin','',NULL,'3.8.9',NULL,NULL,'1147338282'),('2022-04-18-create-table-vuln_scan_result','yc','vuln_scan_result.groovy','2022-04-28 12:02:24',14,'EXECUTED','8:db3a039d2afb7d79ec7186909356da52','createTable tableName=vuln_scan_result','',NULL,'3.8.9',NULL,NULL,'1147343357'),('2022-04-24-create-index-vuln_scan_result_host_index','yc','vuln_scan_result.groovy','2022-04-28 12:02:25',15,'EXECUTED','8:eb939442a5794000db90e4c03ae8b3df','createIndex indexName=vuln_scan_result_host_index, tableName=vuln_scan_result','',NULL,'3.8.9',NULL,NULL,'1147343357'),('2020-01-08-create-table-vuln_scan_task','yc','vuln_scan_task.groovy','2022-04-28 12:02:29',16,'EXECUTED',NULL,'createTable tableName=esmp_task','',NULL,'3.8.9',NULL,NULL,'1147347945'),('2020-01-08-create-table-vuln_scan_task_instance','yc','vuln_scan_task_instance.groovy','2022-04-28 12:02:33',17,'EXECUTED',NULL,'createTable tableName=esmp_task_instance','',NULL,'3.8.9',NULL,NULL,'1147351862'),('2022-04-18-create-table-vuln_product_database','yc','vuln_product_database.groovy','2022-06-24 08:48:24',18,'EXECUTED','8:f0b71ff85485d4b793eb4f72bf2b1e40','createTable tableName=vuln_product_database','',NULL,'3.8.9',NULL,NULL,'6060503404'),('2022-04-18-create-table-vuln_product_reach','yc','vuln_product_reach.groovy','2022-07-05 07:12:26',19,'EXECUTED','8:2082ac3859f10e51c7b088981e628e07','createTable tableName=vuln_product_reach','',NULL,'3.8.9',NULL,NULL,'7005145773'),('2022-07-26-add-column-vuln_product_reach','yc','vuln_product_reach.groovy','2022-07-26 02:03:51',20,'EXECUTED','8:7a14a28d3665d90f916da3c2ea310c9d','addColumn tableName=vuln_product_reach','',NULL,'3.8.9',NULL,NULL,'8801030276'),('2022-07-12-vuln_product_database','fy','vuln_product_database.groovy','2022-07-26 02:07:50',21,'EXECUTED','8:e5b23f6119c3c231b1e3f462794c22e4','addColumn tableName=vuln_product_database','',NULL,'3.8.9',NULL,NULL,'8801270467'),('2022-07-26-add-column-vuln_product_database','yc','vuln_product_database.groovy','2022-07-26 09:01:31',22,'EXECUTED','8:2372bad362fe2875628eabf455e28f37','addColumn tableName=vuln_product_database','',NULL,'3.8.9',NULL,NULL,'8826089965'),('2022-08-05-add-column-vuln_scan_host_service','yc','vuln_scan_host_service.groovy','2022-08-05 03:50:02',23,'EXECUTED','8:c8a476315a3c6c9cfc3f98688f59719e','addColumn tableName=vuln_scan_host_service','',NULL,'3.8.9',NULL,NULL,'9671400723'),('2022-08-17-add-column-policy_sequence','yc','vuln_scan_policy.groovy','2022-08-17 03:59:51',25,'EXECUTED','8:a07f17ec67872eb80ebd945f98882bed','addColumn tableName=vuln_scan_policy','',NULL,'3.8.9',NULL,NULL,'0708791245'),('2022-08-16-create-table-vuln_imagine','yc','vuln_imagine.groovy','2022-08-17 07:44:20',26,'EXECUTED','8:119a5cd94f105c77b88696ee366d7c85','createTable tableName=vuln_imagine','',NULL,'3.8.9',NULL,NULL,'0722258958'),('2022-08-18-create-table-vuln_scan_family','yc','vuln_scan_family.groovy','2022-08-18 07:26:47',27,'EXECUTED',NULL,'createTable tableName=vuln_scan_family','',NULL,'3.8.9',NULL,NULL,'0807606636'),('2022-08-16-create-table-vuln_imagine_origin','yc','vuln_imagine_origin.groovy','2022-08-19 09:30:19',28,'EXECUTED','8:b44253aed81110ec810d7dc84504cf11','createTable tableName=vuln_imagine_origin','',NULL,'3.8.9',NULL,NULL,'0901416986'),('2022-08-29-add-column-scan_host_source','yc','vuln_scan_host.groovy','2022-08-29 09:41:31',29,'EXECUTED','8:54df52ce0c41151803f9f2b9651f6890','addColumn tableName=vuln_scan_host','',NULL,'3.8.9',NULL,NULL,'1766091080'),('2023-01-09-create-table-vuln_product_database_no','yc','vuln_product_database_no.groovy','2023-01-09 03:26:12',30,'EXECUTED','8:7d27c593ab263d1e04d0cac471bfcdee','createTable tableName=vuln_product_database_no','',NULL,'3.8.9',NULL,NULL,'3234772122'),('2022-08-16-create-table-vuln_imagine_software','yc','vuln_imagine_software.groovy','2023-01-11 08:54:13',31,'EXECUTED','8:e93cdae9d1c1ca7e0f14a46230606c7e','createTable tableName=vuln_imagine_software','',NULL,'3.8.9',NULL,NULL,'3427252485'),('2023-01-09-create-table-vuln_product_database_influence','mady','vuln_product_database_influence.groovy','2023-02-10 03:06:59',32,'EXECUTED','8:e287c3406471440168fbd828bd580c37','createTable tableName=vuln_product_database_influence','',NULL,'3.8.9',NULL,NULL,'5998419092'),('2020-01-08-create-table-esmp_task','yc','esmp_task.groovy','2023-03-06 08:26:05',33,'EXECUTED','8:53b0b6d5a2760b090fdb2a7b1f8eaeda','createTable tableName=esmp_task','',NULL,'3.8.9',NULL,NULL,'8091164692'),('2022-11-24-add-column-task-operator','yc','esmp_task.groovy','2023-03-06 08:26:05',34,'EXECUTED','8:a81acd7b6d1696e5830387d111d9bf03','addColumn tableName=esmp_task','',NULL,'3.8.9',NULL,NULL,'8091164692'),('2020-01-08-create-table-esmp_task_instance','yc','esmp_task_instance.groovy','2023-03-06 08:26:06',35,'EXECUTED','8:a2260108269aebe4d5a278f7e6f0d978','createTable tableName=esmp_task_instance','',NULL,'3.8.9',NULL,NULL,'8091165087'),('2022-11-24-add-column-task-instance-operator','yc','esmp_task_instance.groovy','2023-03-06 08:26:06',36,'EXECUTED','8:a19dbdd20927ef4f1ea56bb8c138fa1b','addColumn tableName=esmp_task_instance','',NULL,'3.8.9',NULL,NULL,'8091165087');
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
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `databasechangeloglock`
--

LOCK TABLES `databasechangeloglock` WRITE;
/*!40000 ALTER TABLE `databasechangeloglock` DISABLE KEYS */;
INSERT INTO `databasechangeloglock` VALUES (0,_binary '\0',NULL,NULL);
/*!40000 ALTER TABLE `databasechangeloglock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esmp_task`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `esmp_task` (
  `id` varchar(64) NOT NULL,
  `parent_id` varchar(64) DEFAULT NULL COMMENT '主任务ID',
  `async` tinyint(4) DEFAULT NULL COMMENT '是否异步',
  `pending_register` varchar(128) DEFAULT NULL COMMENT '子任务注册器',
  `task_group` varchar(64) NOT NULL COMMENT '所属任务组',
  `task_type` varchar(64) NOT NULL COMMENT '所属任务类型',
  `task_name` varchar(64) NOT NULL COMMENT '任务名称',
  `task_number` varchar(64) DEFAULT NULL COMMENT '任务编号',
  `task_status` varchar(16) NOT NULL COMMENT '执行状态',
  `task_data` text COMMENT '参数传递',
  `data_status` int(11) NOT NULL COMMENT '数据状态',
  `percent` varchar(16) NOT NULL COMMENT '执行进度百分比',
  `description` varchar(255) DEFAULT NULL COMMENT '描述',
  `cron` varchar(255) DEFAULT NULL COMMENT '任务Cron表达式',
  `cron_expression_summary` varchar(255) DEFAULT NULL COMMENT '任务Cron表达式 详情',
  `start_time` datetime DEFAULT NULL COMMENT '任务开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '任务结束时间',
  `fire_time` datetime DEFAULT NULL COMMENT '当前执行时间',
  `previous_fire_time` datetime DEFAULT NULL COMMENT '上一次执行时间',
  `next_fire_time` datetime DEFAULT NULL COMMENT '下一次次执行时间',
  `application_host` varchar(255) DEFAULT NULL COMMENT '执行主机',
  `request_path` varchar(255) DEFAULT NULL COMMENT '任务执行Path',
  `data_format` varchar(64) DEFAULT NULL COMMENT '参数格式',
  `runing_mode` varchar(64) DEFAULT NULL COMMENT '执行方式',
  `runing_time` int(11) DEFAULT NULL COMMENT '运行次数',
  `total` int(11) DEFAULT NULL COMMENT '任务长度',
  `finish` int(11) DEFAULT NULL COMMENT '已完成数量',
  `pause` int(11) DEFAULT NULL COMMENT '已暂停数量',
  `runing` int(11) DEFAULT NULL COMMENT '运行的数量',
  `create_user` varchar(64) DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(64) DEFAULT NULL COMMENT '修改者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `operator` varchar(64) DEFAULT NULL COMMENT '操作人',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='操作人';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `esmp_task_instance`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `esmp_task_instance` (
  `id` varchar(64) NOT NULL,
  `success` int(11) DEFAULT NULL COMMENT '成功的数量/offset',
  `failure` int(11) DEFAULT NULL COMMENT '失败的数量',
  `total` int(11) DEFAULT NULL COMMENT '任务长度',
  `task_group` varchar(64) NOT NULL COMMENT '所属任务组',
  `task_type` varchar(64) NOT NULL COMMENT '所属任务类型',
  `task_id` varchar(64) NOT NULL COMMENT '任务ID',
  `task_parent_id` varchar(64) DEFAULT NULL COMMENT '主任务ID',
  `task_number` varchar(64) NOT NULL COMMENT '任务编号',
  `task_status` varchar(16) NOT NULL COMMENT '执行状态',
  `percent` varchar(16) NOT NULL COMMENT '执行进度百分比',
  `duration` varchar(64) DEFAULT NULL COMMENT '耗时',
  `fire_time` datetime DEFAULT NULL COMMENT '当前执行时间',
  `previous_fire_time` datetime DEFAULT NULL COMMENT '上一次执行时间',
  `next_fire_time` datetime DEFAULT NULL COMMENT '下一次次执行时间',
  `create_user` varchar(64) DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `operator` varchar(64) DEFAULT NULL COMMENT '操作人',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='操作人';
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `vuln_imagine`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_imagine` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ima_origin` int(11) NOT NULL COMMENT '来源/分类',
  `ima_host` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '主机地址',
  `ima_host_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '主机类型',
  `ima_host_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '主机编码',
  `ima_host_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '主机名称',
  `create_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_imagine`
--

LOCK TABLES `vuln_imagine` WRITE;
/*!40000 ALTER TABLE `vuln_imagine` DISABLE KEYS */;
INSERT INTO `vuln_imagine` VALUES (14,1,'1.1.1.2','asset_linux','asset_linux','测试3','admin',NULL,'2023-01-12 10:09:22','2023-01-12 02:09:23'),(15,1,'172.16.3.3','asset_linux','asset_linux','172.16.3.3','admin',NULL,'2023-01-12 13:53:40','2023-01-12 05:53:40'),(17,2,'1.1.1.3','asset_windows','asset_windows','test1434','admin',NULL,'2023-01-12 14:34:53','2023-01-12 06:34:54'),(18,1,'172.16.3.31','asset_linux','asset_linux','172.16.3.31','admin',NULL,'2023-01-12 15:01:59','2023-01-12 07:02:00');
/*!40000 ALTER TABLE `vuln_imagine` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_imagine_origin`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_imagine_origin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ima_origin_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '编码',
  `ima_origin_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名称',
  `ima_origin_remark` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `create_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_imagine_origin`
--

LOCK TABLES `vuln_imagine_origin` WRITE;
/*!40000 ALTER TABLE `vuln_imagine_origin` DISABLE KEYS */;
INSERT INTO `vuln_imagine_origin` VALUES (1,'asset_linux','Linux主机',NULL,NULL,NULL,'2023-01-11 07:50:10','2023-01-11 07:50:10'),(2,'asset_windows','Windows主机',NULL,NULL,NULL,'2023-01-11 07:54:12','2023-01-11 07:54:12');
/*!40000 ALTER TABLE `vuln_imagine_origin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_imagine_software`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_imagine_software` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `imagine_id` int(11) NOT NULL COMMENT '靶场ID',
  `manufacturer_name` varchar(256) NOT NULL COMMENT '厂家名称',
  `manufacturer_name_en` varchar(256) NOT NULL COMMENT '厂家名称英文',
  `software_name` varchar(256) NOT NULL COMMENT '软件名称',
  `software_version` varchar(256) NOT NULL COMMENT '软件版本',
  `state` int(11) NOT NULL COMMENT '状态',
  `create_user` varchar(64) DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(64) DEFAULT NULL COMMENT '修改者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_imagine_software`
--

LOCK TABLES `vuln_imagine_software` WRITE;
/*!40000 ALTER TABLE `vuln_imagine_software` DISABLE KEYS */;
INSERT INTO `vuln_imagine_software` VALUES (10,14,'ORACLE','ORACLE','MySql','8.0.31',1,'admin','','2023-01-11 17:06:13','2023-01-11 09:06:13'),(11,17,'test1452','test1452','232','222',1,'admin','admin','2023-01-12 14:52:21','2023-01-12 14:52:30'),(12,18,'tomcat','tomcat','tomcat','8',1,'admin',NULL,'2023-01-12 15:02:46','2023-01-12 07:02:47'),(13,15,'1111','1111','111','1111',1,'admin',NULL,'2023-01-12 17:50:01','2023-01-12 09:50:01');
/*!40000 ALTER TABLE `vuln_imagine_software` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_product_database`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_product_database` (
  `id` varchar(64) NOT NULL,
  `vuln_group` int(11) DEFAULT NULL COMMENT '漏洞组织编号:0-CVE、1-NVD、 2-CNVD、3-CNNVD、4-其他 等标准组织编号',
  `vuln_name` varchar(1024) DEFAULT NULL COMMENT '漏洞名称',
  `vuln_id` varchar(64) DEFAULT NULL COMMENT '漏洞编号，部侧核准',
  `lcl_id` varchar(64) DEFAULT NULL COMMENT '下级本地编号',
  `publish_date` varchar(64) DEFAULT NULL COMMENT '发布时间',
  `publish_org` varchar(1024) DEFAULT NULL COMMENT '发布组织',
  `vuln_status` int(11) DEFAULT NULL COMMENT '产品漏洞状态',
  `vuln_type` varchar(64) DEFAULT NULL COMMENT '漏洞类型GB/T 30279-2020分类，参考附录产品漏洞分类码表',
  `vuln_level` int(11) DEFAULT NULL COMMENT '脆弱性级别，参考附录码表',
  `asset_type` text COMMENT '影响资产类型(CPE格式)',
  `vuln_desc` text COMMENT '漏洞原理描述',
  `vuln_solution` text COMMENT '修复建议说明',
  `vuln_source` int(11) DEFAULT NULL COMMENT '漏洞来源:0-漏洞验证,1-漏洞扫描,2-关联分析,3-工信部,4-其他',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `process_status` int(11) DEFAULT NULL COMMENT '流程状态: 0 待审批、1 已审批、2 驳回',
  `vuln_exploit` varchar(16) DEFAULT NULL COMMENT 'unexploited, exploited',
  `cve` varchar(255) DEFAULT NULL,
  `process_id` varchar(255) DEFAULT NULL COMMENT '流程ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='unexploited, exploited';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_product_database`
--

LOCK TABLES `vuln_product_database` WRITE;
/*!40000 ALTER TABLE `vuln_product_database` DISABLE KEYS */;
INSERT INTO `vuln_product_database` VALUES ('1668291704806957058',NULL,'Nacos 反序列化漏洞',NULL,NULL,'2023-06-10 16:15:28',NULL,1,'0',4,NULL,'Nacos存在任意代码执行漏洞','1）根据影响版本中的信息，排查并升级到安全版本。参考链接如下：\nNacos 1.4.6：\nhttps://github.com/alibaba/nacos/releases/tag/1.4.6\nNacos 2.2.3：\nhttps://github.com/alibaba/nacos/releases/tag/2.2.3\n2）临时处置措施\n暂时无法满足升级条件的，该漏洞仅影响7848端口（默认设置下），一般使用时该端 口为Nacos集群间Raft协议的通信端口，不承载客户端请求,可通过禁止该端口的请求 来缓解此漏洞。',4,'2023-06-13 00:18:32','admin',NULL,'2023-06-30 18:15:51',1,NULL,'unknown','8'),('1668294363320410113',NULL,'Apache RocketMQ紧急高危漏洞',NULL,NULL,'2023-06-12 16:18:15',NULL,1,'10',4,NULL,'Apache RocketMQ 是一个分布式消息中间件，它支持多种消息模式，如发布/订阅、点对点、广播等，以及多种消息类型，如有序消息、延迟消息、批量消息等。它具有高吞吐量、低延迟、高可靠性、高可扩展性等特点，适用于互联网、大数据、移动互联网、物联网等领域的实时数据处理。\nApache RocketMQ 在 5.1.1 和 4.9.6 版本之前存在命令注入漏洞。Apache RocketMQ 中的多个组件缺乏权限验证，攻击者可以通过使用更新配置功能，以 RocketMQ 运行的系统用户执行命令。此外，攻击者还可以通过伪造 RocketMQ 协议内容达到相同的利用效果。','1）官方已发布新版本修复了该漏洞，请及时更新至安全版本。\n参考链接：https://rocketmq.apache.org/download/\n2）若无法及时升级，建议不要将Apache RocketMQ直接暴露于公网。如果业务场景要 求Apache RocketMQ向公网开放，建议对NameServer、Broker等端口的访问权限最 小化，避免未授权条件下允许外部访问。',4,'2023-06-13 00:29:06','admin',NULL,'2023-06-12 08:19:10',NULL,NULL,'CVE-2023-33246',NULL),('1668295215510708226',NULL,'Apache dubbo存在远程代码执行漏洞',NULL,NULL,'2023-06-12 16:19:42',NULL,1,'22',4,NULL,'Apache Dubbo 是一款易用、高性能的 WEB 和 RPC 框架，同时为构建企业级微服务提供服务发现、流量治理、可观测、认证鉴权等能力、工具与最佳实践。\ndubbo泛型调用存在反序列化漏洞，可导致恶意代码执行。','1）官方已发布新版本修复了该漏洞，请及时更新至安全版本。\nhttps://github.com/apache/dubbo/releases\n2）若无法及时升级关闭对公网开放的Dubbo服务端端口，仅允许可信任的IP访问。',4,'2023-06-13 00:32:29','admin',NULL,'2023-06-12 08:22:33',NULL,NULL,'CVE-2023-23638',NULL),('1668296060826542081',NULL,'Apache SkyWalking存在sql注入漏洞',NULL,NULL,'2023-06-12 16:22:50',NULL,1,'5',4,NULL,'Apache SkyWalking 是一款应用性能监控（APM）工具，对微服务、云原生和容器化应用提供自动化、高性能的监控方案。其官方网站显示，大量的国内互联网、银行及民航等领域的公司在使用此工具。 在 SkyWalking 多个版本中，默认开放的未授权 GraphQL 接口，通过该接口，攻击者可以构造恶意的请求包进行SQL注入，从而导致用户数据库敏感信息泄露。鉴于该漏洞影响较大，建议企业尽快修复。','1）升级到Apache SkyWalking 8.1.0或更新版本。下载链接：\nhttp://skywalking.apache.org/downloads/\n2）如暂时无法升级，作为缓解措施，建议不要将Apache SkyWalking的GraphQL接口暴露在外网，或在GraphQL接口之上增加一层认证。',4,'2023-06-13 00:35:51','admin',NULL,'2023-06-12 08:25:55',NULL,NULL,'CVE-2020-13921',NULL),('1668915256914255873',NULL,'允许Traceroute探测','MVM-2001-1596125499179016192',NULL,'2022-12-12','CNCERT:*,MVMS:*,CITSEC:*,CNCERT:*,MITRE:*,CVSS:*',0,'25',2,NULL,'本插件使用Traceroute探测来获取扫描器与远程主机之间的路由信息。攻击者也可以利用这些信息来了解目标网络的网络拓扑。',NULL,3,'2023-06-14 17:36:19',NULL,NULL,'2023-06-14 17:32:00',4,NULL,NULL,NULL),('1668915256939421698',NULL,'OpenSSH 安全漏洞(CVE-2021-28041)','MVM-2021-1598601834296123392',NULL,'2021-03-11','CNCERT:*,MVMS:*,CITSEC:CNNVD-202103-527,CNCERT:CNCVE-202128041,MITRE:CVE-2021-28041,CVSS:*',0,'3',2,NULL,'OpenSSH（OpenBSD Secure Shell）是Openbsd计划组的一套用于安全访问远程计算机的连接工具。该工具是SSH协议的开源实现，支持对所有的传输进行加密，可有效阻止窃听、连接劫持以及其他网络级的攻击。 \nOpenSSH 8.2到8.5 存在安全漏洞，攻击者可利用该漏洞在遗留操作系统上不受约束的代理套接字访问。',NULL,3,'2023-06-14 17:36:19',NULL,NULL,'2023-06-14 17:32:00',4,NULL,'CVE-2021-28041',NULL),('1671081188403093506',NULL,'瑞斯康达MSG未授权访问漏洞','MVM-2023-1671065013906972672',NULL,'2023-06-19','NVDB:NVDB-CNVDB-2023126426,CNCERT:*,MVMS:*,CITSEC:*,CNCERT:*,MITRE:*,CVSS:*',0,'23',3,NULL,'漏洞介绍：\n瑞斯康达MSG系列设备为面向运营商的光纤到企业的综合接入设备。发现MSG2100E系列设备特定页面存在未授权访问漏洞，可被利用开启特殊Telnet服务，导致设备被远程控制。\n\n影响型号及版本：\nMSG1200-EPON A\nMSG1200-UPON A、T\nMSG2100-AC B\nMSG2100E-EPON-16V A\nMSG2100E-EPON-32V A\nMSG2100E-EPON-4V A\nMSG2100E-EPON-8V B、C\nMSG2100E-UPON-16V A、E、K、T\nMSG2100E-UPON-32V A、E\nMSG2100E-UPON-4V A、B、T\nMSG2100E-UPON-8V B、C、E、T\nMSG2100-UPON B\nMSG2200E-UP-4V T\nMSG2200-T1 B、C\nMSG2200-T2 B、K\nMSG2200-T3 C、T\nMSG2200-T4 B、C、J、K、T\nMSG2200-UPON C、E\nMSG2300-T2 C、K\n\n修复建议：\n1.采取在管理界面关闭WAN侧Web访问权限的安全加固措施\n2.尽快联系瑞斯康达公司获取漏洞补丁及修补方案，第一时间更新软件',NULL,3,'2023-06-20 17:02:57',NULL,NULL,'2023-06-20 16:58:30',4,NULL,NULL,NULL),('1671081188466008065',NULL,'瑞斯康达MSG认证信息明文硬编码漏洞','MVM-2023-1671066535277502464',NULL,'2023-06-19','NVDB:NVDB-CNVDB-2023421348,CNCERT:*,MVMS:*,CITSEC:*,CNCERT:*,MITRE:*,CVSS:*',0,'25',5,NULL,'漏洞介绍： \n瑞斯康达MSG系列设备为面向运营商的光纤到企业的综合接入设备。发现MSG2100E系列设备特定服务存在认证信息明文硬编码漏洞，可被利用开启特殊Telnet服务，导致设备被远程控制。 影响型号及版本： \nMSG1200-EPON A MSG1200-UPON A、T MSG2100-AC B MSG2100E-EPON-16V A MSG2100E-EPON-32V A MSG2100E-EPON-4V A MSG2100E-EPON-8V B、C MSG2100E-UPON-16V A、E、K、T MSG2100E-UPON-32V A、E MSG2100E-UPON-4V A、B、T MSG2100E-UPON-8V B、C、E、T MSG2100-UPON B MSG2200E-UP-4V T MSG2200-T1 B、C MSG2200-T2 B、K MSG2200-T3 C、T MSG2200-T4 B、C、J、K、T MSG2200-UPON C、E MSG2300-T2 C、K \n修复建议： 1.采取在管理界面关闭WAN侧Web访问权限的安全加固措施 2.尽快联系瑞斯康达公司获取漏洞补丁及修补方案，第一时间更新软件',NULL,3,'2023-06-20 17:02:57',NULL,NULL,'2023-06-20 16:58:30',4,NULL,NULL,NULL),('1673261257938624514',NULL,'SSL证书使用了弱hash算法【原理扫描】','MVM-2010-1605735685195702272',NULL,'2010-08-12','BUGTRAQ:33065,CNCERT:CNVD-2009-12790,MVMS:*,CITSEC:CNNVD-200901-025,CNCERT:CNCVE-20042761,MITRE:CVE-2004-2761,CVSS:*',0,'3',3,NULL,'X.509是由国际电信联盟（ITU-T）制定的数字证书标准。\n\nMD5哈希算法中可能存在冲突，导致用这种算法所签名的X.509数字证书并不安全。攻击者可以生成内容不同但数字签名与源证书相同的额外数字证书，如果WEB浏览器信任了伪造的证书的话，攻击者就可以扮演称为可信任的站点，包括用HTTPS协议加密的电子商务站点。',NULL,3,'2023-06-26 17:25:46',NULL,NULL,'2023-06-26 17:08:59',4,NULL,'CVE-2004-2761',NULL),('1673261257938624515',NULL,'检测到远端rlogin服务正在运行中','MVM-2001-1603307633161412608',NULL,'2001-06-01','CNCERT:*,MVMS:*,CITSEC:CNNVD-199901-080,CNCERT:CNCVE-19990651,MITRE:CVE-1999-0651,CVSS:*',0,'3',2,NULL,'rlogin服务的认证体系相当简单而易受攻击。攻击者可以通过该服务远程暴力穷举猜测用户名、口令，也可以监听其它授权用户的通信过程以获取口令明文。',NULL,3,'2023-06-26 17:25:46',NULL,NULL,'2023-06-26 17:08:59',4,NULL,'CVE-1999-0651',NULL),('1673261257938624516',NULL,'SSH版本信息可被获取','MVM-1999-1597226151909138432',NULL,'1999-01-01','CNCERT:*,MVMS:*,CITSEC:*,CNCERT:*,MITRE:CVE-1999-0634,CVSS:*',0,'3',2,NULL,'SSH服务允许远程攻击者获得ssh的具体信息，如版本号等等。这可能为攻击者发动进一步攻击提供帮助。',NULL,3,'2023-06-26 17:25:46',NULL,NULL,'2023-06-26 17:08:59',4,NULL,'CVE-1999-0634',NULL),('1673261257976373249',NULL,'ICMP timestamp请求响应漏洞','MVM-2017-1590674094104387584',NULL,'1997-08-01','CNCERT:*,MVMS:*,CITSEC:CNNVD-199708-003,CNCERT:*,MITRE:CVE-1999-0524,CVSS:*',0,'3',2,NULL,'远程主机会回复ICMP_TIMESTAMP查询并返回它们系统的当前时间。\n\n这可能允许攻击者攻击一些基于时间认证的协议。',NULL,3,'2023-06-26 17:25:46',NULL,NULL,'2023-06-26 17:08:59',4,NULL,'CVE-1999-0524',NULL),('1673261257976373250',NULL,'OpenSSH CBC模式信息泄露漏洞(CVE-2008-5161)【原理扫描】','MVM-2016-1597863253701173248',NULL,'2016-03-08','BUGTRAQ:32319,CNCERT:CNVD-2009-12630,MVMS:*,CITSEC:CNNVD-200811-321,CNCERT:CNCVE-20085161,MITRE:CVE-2008-5161,CVSS:*',0,'3',4,NULL,'OpenSSH是一种开放源码的SSH协议的实现，初始版本用于OpenBSD平台，现在已经被移植到多种Unix/Linux类操作系统下。\n\n如果配置为CBC模式的话，OpenSSH没有正确地处理分组密码算法加密的SSH会话中所出现的错误，导致可能泄露密文中任意块最多32位纯文本。在以标准配置使用OpenSSH时，攻击者恢复32位纯文本的成功概率为2^{-18}，此外另一种攻击变种恢复14位纯文本的成功概率为2^{-14}。',NULL,3,'2023-06-26 17:25:46',NULL,NULL,'2023-06-26 17:08:59',4,NULL,'CVE-2008-5161',NULL);
/*!40000 ALTER TABLE `vuln_product_database` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_product_database_influence`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_product_database_influence` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `vuln_id` varchar(64) NOT NULL COMMENT '漏洞id',
  `influence_type` varchar(256) DEFAULT NULL COMMENT '影响类型',
  `influence_content` varchar(256) DEFAULT NULL COMMENT '影响内容',
  `influence_version` varchar(256) DEFAULT NULL COMMENT '影响版本',
  `influence_solve` varchar(256) DEFAULT NULL COMMENT '影响解决方案',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_product_database_influence`
--

LOCK TABLES `vuln_product_database_influence` WRITE;
/*!40000 ALTER TABLE `vuln_product_database_influence` DISABLE KEYS */;
INSERT INTO `vuln_product_database_influence` VALUES (31,'1668294363320410113','3','cpe:2.3:a:apache:rocketmq','5.0.0<=${version}<5.1.1','官方已发布新版本修复了该漏洞，请及时更新至安全版本'),(32,'1668294363320410113','3','cpe:2.3:a:apache:rocketmq','4.0.0<=${version}<4.9.6','官方已发布新版本修复了该漏洞，请及时更新至安全版本'),(33,'1668291704806957058','3','cpe:2.3:a:alibaba:nacos','1.4.0<=${version}<1.4.6','升级到安全版本'),(34,'1668291704806957058','3','cpe:2.3:a:alibaba:nacos','2.0.0<=${version}<2.2.3','升级到安全版本'),(35,'1668295215510708226','3','cpe:2.3:a:apache:dubbo','2.7.0<=${version}<=2.7.22','更新至安全版本'),(36,'1668295215510708226','3','cpe:2.3:a:apache:dubbo','3.0.0<=${version}<=3.0.14','更新至安全版本'),(37,'1668295215510708226','3','cpe:2.3:a:apache:dubbo','3.1.0<=${version}<=3.1.6','更新至安全版本'),(38,'1668296060826542081','3','cpe:2.3:a:apache:skywalking','6.0.0<=${version}<=6.6.0','升级到安全版本'),(39,'1668296060826542081','3','cpe:2.3:a:apache:skywalking','${version}==7.0.0','升级到安全版本'),(40,'1668296060826542081','3','cpe:2.3:a:apache:skywalking','8.0.0<=${version}<=8.0.1','升级到安全版本');
/*!40000 ALTER TABLE `vuln_product_database_influence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_product_database_no`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_product_database_no` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `vuln_id` varchar(64) NOT NULL COMMENT '漏洞id',
  `no_name` varchar(128) NOT NULL COMMENT '编号名称',
  `no_value` varchar(256) NOT NULL COMMENT '编号值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=216 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_product_database_no`
--

LOCK TABLES `vuln_product_database_no` WRITE;
/*!40000 ALTER TABLE `vuln_product_database_no` DISABLE KEYS */;
INSERT INTO `vuln_product_database_no` VALUES (97,'1612657756734971905','MVM','MVM-2001-1597568802864898048'),(98,'1623208358850244609','MITRE','CVE-2022-21528'),(99,'1623209351637790721','MITRE','CVE-2022-21509'),(100,'1623209351826534403','MITRE','CVE-2022-21517'),(101,'1623209352015278081','MITRE','CVE-2022-21515'),(102,'1623209352266936321','MITRE','CVE-2022-21537'),(103,'1623209354489917441','MITRE','CVE-1999-0617'),(104,'1623209354552832002','MITRE','CVE-1999-0625'),(105,'1623209354615746561','MITRE','CVE-1999-0531'),(106,'1623209354678661122','MITRE','CVE-1999-0003'),(107,'1623209354678661123','MITRE','CVE-1999-0497'),(108,'1623209354678661124','MITRE','CVE-2007-2450'),(109,'1623209355387498499','MITRE','CVE-2014-4240'),(110,'1623209355387498498','MITRE','CVE-2014-5459'),(111,'1623209355639156737','MITRE','CVE-2015-4791'),(112,'1623209356209582082','MITRE','CVE-2015-4792'),(113,'1623209356335411202','MITRE','CVE-2021-2000'),(114,'1623209356712898562','MITRE','CVE-2021-35623'),(115,'1623209356268302338','MITRE','CVE-2019-2955'),(116,'1623209356712898563','MITRE','CVE-2022-21423'),(117,'1623209878488510466','CNCERT','CNVD-2014-06718'),(118,'1623209878555619329','MITRE','CVE-2022-21527'),(119,'1623209878874386433','MITRE','CVE-2022-21529'),(120,'1623209879121850369','MITRE','CVE-2022-21247'),(121,'1623209879696470018','CITSEC','CNNVD-199901-087'),(122,'1623209878488510466','CITSEC','CNNVD-201410-267'),(123,'1623209879822299138','MITRE','CVE-1999-0634'),(124,'1623209879948128258','CITSEC','CNNVD-201505-428'),(125,'1623209879948128260','CNCERT','CNCVE-19990660'),(126,'1623209878488510466','CNCERT','CNCVE-20143566'),(127,'1623209879696470018','MITRE','CVE-1999-0632'),(128,'1623209879948128258','MITRE','CVE-2015-4000'),(129,'1623209879948128260','MITRE','CVE-1999-0660'),(130,'1623209878488510466','MITRE','CVE-2014-3566'),(131,'1623209881537769473','CITSEC','CNNVD-202104-042'),(132,'1623209881600684034','MITRE','CVE-1999-0626'),(133,'1623209881663598594','MITRE','CVE-2022-21569'),(134,'1623209881600684035','CITSEC','CNNVD-202207-1705'),(135,'1623209881663598595','MITRE','CVE-2020-2922'),(136,'1623209881726513154','MITRE','CVE-1999-0532'),(137,'1623209878488510466','CVSS','6.8(CVSS'),(138,'1623209881856536577','MITRE','CVE-1999-0103'),(139,'1623209882041085953','MITRE','CVE-2008-5519'),(140,'1623209881537769473','MITRE','CVE-2021-28163'),(141,'1623209882104000513','MITRE','CVE-2011-4415'),(142,'1623209881600684035','CNCERT','CNCVE-202221553'),(143,'1623209882359853057','MITRE','CVE-2008-4308'),(144,'1623209881600684035','MITRE','CVE-2022-21553'),(145,'1623209882934472706','MITRE','CVE-2010-1157'),(146,'1623209882997387267','MITRE','CVE-2015-4913'),(147,'1623209883123216386','MITRE','CVE-2015-4807'),(148,'1623209883249045506','MITRE','CVE-2017-10292'),(149,'1623209883374874626','MITRE','CVE-2020-2516'),(150,'1623209883374874627','MITRE','CVE-2020-2734'),(151,'1623209883500703747','MITRE','CVE-2021-2045'),(152,'1623209883437789185','MITRE','CVE-2020-14736'),(153,'1623209883500703746','MITRE','CVE-2020-14743'),(154,'1623209883626532866','MITRE','CVE-2022-21372'),(155,'1623209883689447426','MITRE','CVE-2021-35640'),(156,'1623209883626532867','MITRE','CVE-2021-2336'),(157,'1623214890430717954','MITRE','CVE-2022-21531'),(158,'1623214890728513539','MITRE','CVE-2022-21522'),(159,'1623214891517042690','CITSEC','CNNVD-200208-175'),(160,'1623214891961638914','CITSEC','CNNVD-202102-1230'),(161,'1623214891990999041','MITRE','CVE-1999-0633'),(162,'1623214892074885122','CNCERT','CNVD-2020-60336'),(163,'1623214891517042690','MITRE','CVE-1999-0631'),(164,'1623214892309766146','CNCERT','CNVD-2020-51795'),(165,'1623214892397846529','MITRE','CVE-2011-2204'),(166,'1623214891961638914','MITRE','CVE-2021-23839'),(167,'1623214892490121218','MITRE','CVE-2014-4214'),(168,'1623214892074885122','CITSEC','CNNVD-202010-1202'),(169,'1623214892615950338','MITRE','CVE-2015-4861'),(170,'1623214892615950339','MITRE','CVE-2015-2661'),(171,'1623214892678864898','MITRE','CVE-2015-4864'),(172,'1623214893001826306','MITRE','CVE-2014-6551'),(173,'1623214892309766146','CITSEC','CNNVD-202009-585'),(174,'1623214892074885122','MITRE','CVE-2020-7020'),(175,'1623214893291233282','MITRE','CVE-2019-2547'),(176,'1623214892309766146','CNCERT','CNCVE-20201968'),(177,'1623214893563863042','MITRE','CVE-2020-14740'),(178,'1623214893580640258','MITRE','CVE-2019-2940'),(179,'1623214893643554818','MITRE','CVE-2020-14742'),(180,'1623214893719052289','MITRE','CVE-2019-11291'),(181,'1623214893744218113','MITRE','CVE-2021-2175'),(182,'1623214892309766146','MITRE','CVE-2020-1968'),(183,'1623214893811326978','MITRE','CVE-2021-35633'),(184,'1623214893777772545','MITRE','CVE-2021-2334'),(185,'1623214894109122562','MITRE','CVE-2022-21249'),(186,'1623214894109122561','MITRE','CVE-2021-35625'),(187,'1658475904828596225','NVDB','NVDB'),(188,'1660493368080928770','MITRE','CVE-2022-41742'),(189,'1660493368068345857','CITSEC','CNNVD-199708-003'),(190,'1660493368122871809','MITRE','CVE-2022-41741'),(191,'1660493368173203457','CITSEC','CNNVD-199708-003'),(192,'1660493368068345857','IDSS','773347033850449920'),(193,'1660493368173203457','MITRE','CVE-1999-0524'),(194,'1660493368068345857','MITRE','CVE-1999-0524'),(195,'1668915256939421698','CITSEC','CNNVD-202103-527'),(196,'1668915256939421698','CNCERT','CNCVE-202128041'),(197,'1668915256939421698','MITRE','CVE-2021-28041'),(198,'1671081188403093506','NVDB','NVDB-CNVDB-2023126426'),(199,'1671081188466008065','NVDB','NVDB-CNVDB-2023421348'),(200,'1673261257938624515','CITSEC','CNNVD-199901-080'),(201,'1673261257976373249','CITSEC','CNNVD-199708-003'),(202,'1673261257938624514','BUGTRAQ','33065'),(203,'1673261257938624516','MITRE','CVE-1999-0634'),(204,'1673261257976373250','BUGTRAQ','32319'),(205,'1673261257976373249','MITRE','CVE-1999-0524'),(206,'1673261257938624515','CNCERT','CNCVE-19990651'),(207,'1673261257938624514','CNCERT','CNVD-2009-12790'),(208,'1673261257976373250','CNCERT','CNVD-2009-12630'),(209,'1673261257976373250','CITSEC','CNNVD-200811-321'),(210,'1673261257938624514','CITSEC','CNNVD-200901-025'),(211,'1673261257938624515','MITRE','CVE-1999-0651'),(212,'1673261257976373250','CNCERT','CNCVE-20085161'),(213,'1673261257938624514','CNCERT','CNCVE-20042761'),(214,'1673261257976373250','MITRE','CVE-2008-5161'),(215,'1673261257938624514','MITRE','CVE-2004-2761');
/*!40000 ALTER TABLE `vuln_product_database_no` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_product_reach`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_product_reach` (
  `id` varchar(64) NOT NULL,
  `product_vuln_id` varchar(64) NOT NULL COMMENT '产品漏洞ID',
  `vuln_id` varchar(64) NOT NULL COMMENT '漏洞编号，部侧核准',
  `scan_host` varchar(64) NOT NULL COMMENT '扫描目标',
  `vuln_name` varchar(64) DEFAULT NULL COMMENT '漏洞名称',
  `vuln_status` int(11) DEFAULT NULL COMMENT '产品漏洞状态',
  `vuln_source` int(11) DEFAULT NULL COMMENT '漏洞来源:0-漏洞验证,1-漏洞扫描,2-关联分析,3-工信部,4-其他',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `vuln_exploit` varchar(16) DEFAULT NULL COMMENT 'unexploited, exploited',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='漏洞利用: 0-不可利用, 1-可利用';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_product_reach`
--

LOCK TABLES `vuln_product_reach` WRITE;
/*!40000 ALTER TABLE `vuln_product_reach` DISABLE KEYS */;
INSERT INTO `vuln_product_reach` VALUES ('1551864727110230017','1542369539165851652','CVE-2019-6111','172.16.3.33','OpenSSH 路径遍历漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230018','1542369539165851653','CVE-2018-15919','172.16.3.33','OpenSSH 信息泄露漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230019','1542369539165851650','CVE-2018-15473','172.16.3.33','OpenSSH 竞争条件问题漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230020','1542369539165851657','CVE-2017-15906','172.16.3.28',NULL,NULL,0,'2022-07-26 09:39:17',NULL,NULL),('1551864727110230021','1542369539165851658','CVE-2016-10708','172.16.3.33','OpenSSH sshd 安全漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230022','1542369539165851654','CVE-2021-41617','172.16.3.33','OpenSSH 安全漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230023','1542369539165851656','CVE-2020-14145','172.16.3.33','OpenSSH 信息泄露漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230024','1542369539165851651','CVE-2019-6110','172.16.3.33','OpenSSH 访问控制错误漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230025','1542369539165851655','CVE-2019-6109','172.16.3.33','OpenSSH 访问控制错误漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1551864727110230026','1542369539165851649','CVE-2018-20685','172.16.3.33','OpenSSH 访问控制错误漏洞',0,0,'2022-07-26 09:39:17',NULL,'unexploited'),('1555438411962892289','1555435707379183618','CVE-2017-15906','172.16.3.33',NULL,NULL,0,'2022-08-05 06:19:51',NULL,NULL),('1635538319800610818','1635538318571679751','CVE-2021-28041','172.16.3.129','OpenSSH 资源管理错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610819','1635538318571679762','CVE-2021-41617','172.16.3.129','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610820','1635538318571679753','CVE-2020-14145','172.16.3.129','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610821','1635538318571679766','CVE-2016-20012','172.16.3.129','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610822','1635538318571679746','CVE-2019-6111','172.16.3.70','OpenSSH 路径遍历漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610823','1635538318571679750','CVE-2018-15919','172.16.3.70','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610824','1635538318571679761','CVE-2018-15473','172.16.3.70','OpenSSH 竞争条件问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610825','1635538318571679755','CVE-2017-15906','172.16.3.70',NULL,NULL,0,'2023-03-14 07:08:16',NULL,NULL),('1635538319800610826','1635538318571679758','CVE-2016-10708','172.16.3.70','OpenSSH sshd 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610827','1635538318571679762','CVE-2021-41617','172.16.3.70','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610828','1635538318571679753','CVE-2020-14145','172.16.3.70','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610829','1635538318571679745','CVE-2019-6110','172.16.3.70','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610830','1635538318571679764','CVE-2019-6109','172.16.3.70','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610831','1635538318571679759','CVE-2018-20685','172.16.3.70','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610832','1635538318571679760','CVE-2015-5600','172.16.3.73','OpenSSH sshd 权限许可和访问控制问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610833','1635538318571679765','CVE-2014-1692','172.16.3.73','OpenSSH‘hash_buffer’函数缓冲区错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610834','1635538318571679757','CVE-2015-6564','172.16.3.73','OpenSSH sshd monitor.c文件权限许可和访问控制问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610835','1635538318571679763','CVE-2013-4548','172.16.3.73','OpenSSH ‘mm_newkeys_from_blob’函数权限许可和访问控制问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610836','1635538318571679747','CVE-2014-2653','172.16.3.73','OpenSSH‘verify_host_key’函数输入验证错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610837','1635538318571679748','CVE-2014-2532','172.16.3.73','OpenSSH 权限许可和访问控制问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610838','1635538318571679750','CVE-2018-15919','172.16.3.73','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610839','1635538318571679752','CVE-2016-0778','172.16.3.73',NULL,NULL,0,'2023-03-14 07:08:16',NULL,NULL),('1635538319800610840','1635538318571679762','CVE-2021-41617','172.16.3.73','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610841','1635538318571679753','CVE-2020-14145','172.16.3.73','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610842','1635538318571679756','CVE-2015-5352','172.16.3.73','OpenSSH‘x11_open_helper()’函数权限许可和访问控制问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610843','1635538318571679754','CVE-2016-0777','172.16.3.73',NULL,NULL,0,'2023-03-14 07:08:16',NULL,NULL),('1635538319800610844','1635538318571679746','CVE-2019-6111','172.16.3.20','OpenSSH 路径遍历漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610845','1635538318571679750','CVE-2018-15919','172.16.3.20','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610846','1635538318571679761','CVE-2018-15473','172.16.3.20','OpenSSH 竞争条件问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610847','1635538318571679755','CVE-2017-15906','172.16.3.20',NULL,NULL,0,'2023-03-14 07:08:16',NULL,NULL),('1635538319800610848','1635538318571679758','CVE-2016-10708','172.16.3.20','OpenSSH sshd 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610849','1635538318571679762','CVE-2021-41617','172.16.3.20','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610850','1635538318571679753','CVE-2020-14145','172.16.3.20','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610851','1635538318571679745','CVE-2019-6110','172.16.3.20','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610852','1635538318571679764','CVE-2019-6109','172.16.3.20','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610853','1635538318571679759','CVE-2018-20685','172.16.3.20','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610854','1635538318571679746','CVE-2019-6111','172.16.3.2','OpenSSH 路径遍历漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610855','1635538318571679762','CVE-2021-41617','172.16.3.2','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610856','1635538318571679749','CVE-2019-16905','172.16.3.2',NULL,NULL,0,'2023-03-14 07:08:16',NULL,NULL),('1635538319800610857','1635538318571679753','CVE-2020-14145','172.16.3.2','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610858','1635538318571679745','CVE-2019-6110','172.16.3.2','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610859','1635538318571679764','CVE-2019-6109','172.16.3.2','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610860','1635538318571679759','CVE-2018-20685','172.16.3.2','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610861','1635538318571679746','CVE-2019-6111','172.16.3.21','OpenSSH 路径遍历漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610862','1635538318571679750','CVE-2018-15919','172.16.3.21','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610863','1635538318571679761','CVE-2018-15473','172.16.3.21','OpenSSH 竞争条件问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610864','1635538318571679755','CVE-2017-15906','172.16.3.21',NULL,NULL,0,'2023-03-14 07:08:16',NULL,NULL),('1635538319800610865','1635538318571679758','CVE-2016-10708','172.16.3.21','OpenSSH sshd 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610866','1635538318571679762','CVE-2021-41617','172.16.3.21','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610867','1635538318571679753','CVE-2020-14145','172.16.3.21','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610868','1635538318571679745','CVE-2019-6110','172.16.3.21','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610869','1635538318571679764','CVE-2019-6109','172.16.3.21','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610870','1635538318571679759','CVE-2018-20685','172.16.3.21','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610871','1635538318571679746','CVE-2019-6111','172.16.3.58','OpenSSH 路径遍历漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610872','1635538318571679750','CVE-2018-15919','172.16.3.58','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610873','1635538318571679761','CVE-2018-15473','172.16.3.58','OpenSSH 竞争条件问题漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610874','1635538318571679755','CVE-2017-15906','172.16.3.58',NULL,NULL,0,'2023-03-14 07:08:16',NULL,NULL),('1635538319800610875','1635538318571679758','CVE-2016-10708','172.16.3.58','OpenSSH sshd 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610876','1635538318571679762','CVE-2021-41617','172.16.3.58','OpenSSH 安全漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610877','1635538318571679753','CVE-2020-14145','172.16.3.58','OpenSSH 信息泄露漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610878','1635538318571679745','CVE-2019-6110','172.16.3.58','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610879','1635538318571679764','CVE-2019-6109','172.16.3.58','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited'),('1635538319800610880','1635538318571679759','CVE-2018-20685','172.16.3.58','OpenSSH 访问控制错误漏洞',0,0,'2023-03-14 07:08:16',NULL,'unexploited');
/*!40000 ALTER TABLE `vuln_product_reach` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_scan_failure`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_failure` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `policy_code` varchar(64) NOT NULL COMMENT '策略编码',
  `scan_instance_id` varchar(64) NOT NULL COMMENT '扫描任务实例ID',
  `scan_host` varchar(64) NOT NULL COMMENT '设备IP, 扫描目标IP地址',
  `scanner` varchar(64) NOT NULL COMMENT '扫描器',
  `scan_failure_type` varchar(64) NOT NULL COMMENT '异常类型',
  `scan_failure_name` varchar(64) NOT NULL COMMENT '异常名称',
  `scan_failure_content` varchar(512) DEFAULT NULL COMMENT '异常内容',
  `scan_failure_solution` varchar(512) DEFAULT NULL COMMENT '异常整改建议',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `vuln_scan_failure_instance_index` (`scan_instance_id`,`scan_failure_type`)
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vuln_scan_host`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_host` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `scan_host` varchar(64) NOT NULL COMMENT '扫描目标',
  `policy_code` varchar(64) NOT NULL COMMENT '策略编码',
  `scan_instance_id` varchar(64) NOT NULL COMMENT '扫描任务实例ID',
  `scanner` varchar(64) DEFAULT NULL COMMENT '扫描器',
  `scan_status` varchar(64) NOT NULL COMMENT '扫描状态',
  `vuln_count` int(11) DEFAULT NULL COMMENT '漏洞数量',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `scan_host_source` varchar(64) DEFAULT NULL COMMENT '扫描目标来源/类型',
  PRIMARY KEY (`id`),
  KEY `vuln_scan_host_instance_index` (`scan_instance_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1083 DEFAULT CHARSET=utf8 COMMENT='扫描目标来源/类型';
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `vuln_scan_host_plugin`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_host_plugin` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `scan_host_id` bigint(20) unsigned NOT NULL COMMENT '扫描目标ID',
  `plugin_id` bigint(20) unsigned NOT NULL COMMENT '插件ID',
  `plugin_family_id` bigint(20) unsigned NOT NULL COMMENT '插件分组ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  PRIMARY KEY (`id`),
  KEY `vuln_scan_host_plugin_index` (`scan_host_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1981 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_scan_host_plugin`
--

LOCK TABLES `vuln_scan_host_plugin` WRITE;
/*!40000 ALTER TABLE `vuln_scan_host_plugin` DISABLE KEYS */;
INSERT INTO `vuln_scan_host_plugin` VALUES (991,1521086345100709890,2,1,'2022-05-02 19:16:59',NULL),(992,1521086345100709890,1,1,'2022-05-02 19:16:59',NULL),(993,1521086360783212545,2,1,'2022-05-02 19:16:59',NULL),(994,1521086360783212545,1,1,'2022-05-02 19:16:59',NULL),(995,1523587730602778625,2,1,'2022-05-09 16:56:36',NULL),(996,1523587730602778625,1,1,'2022-05-09 16:56:36',NULL),(997,1523840274683977730,2,1,'2022-05-10 09:40:07',NULL),(998,1523840274683977730,1,1,'2022-05-10 09:40:07',NULL),(999,1523840291981287426,2,1,'2022-05-10 09:40:12',NULL),(1000,1523840291981287426,1,1,'2022-05-10 09:40:12',NULL),(1001,1523843959694614529,2,1,'2022-05-10 09:54:46',NULL),(1002,1523843959694614529,1,1,'2022-05-10 09:54:46',NULL),(1003,1523857125224833025,2,1,'2022-05-10 10:47:05',NULL),(1004,1523857125224833025,1,1,'2022-05-10 10:47:05',NULL),(1005,1523857127137435649,2,1,'2022-05-10 10:47:05',NULL),(1006,1523857127137435649,1,1,'2022-05-10 10:47:05',NULL),(1007,1523857437142638593,2,1,'2022-05-10 10:48:19',NULL),(1008,1523857437142638593,1,1,'2022-05-10 10:48:19',NULL),(1009,1523857439051046914,2,1,'2022-05-10 10:48:19',NULL),(1010,1523857439051046914,1,1,'2022-05-10 10:48:19',NULL),(1011,1523857850164142082,2,1,'2022-05-10 10:49:58',NULL),(1012,1523857850164142082,1,1,'2022-05-10 10:49:58',NULL),(1013,1523857852265488385,2,1,'2022-05-10 10:49:58',NULL),(1014,1523857852265488385,1,1,'2022-05-10 10:49:58',NULL),(1015,1523860309937029122,2,1,'2022-05-10 10:59:44',NULL),(1016,1523860309937029122,1,1,'2022-05-10 10:59:44',NULL),(1017,1523860313560907778,2,1,'2022-05-10 10:59:44',NULL),(1018,1523860313560907778,1,1,'2022-05-10 10:59:44',NULL),(1019,1523861211926298625,2,1,'2022-05-10 11:03:18',NULL),(1020,1523861211926298625,1,1,'2022-05-10 11:03:18',NULL),(1021,1523861219551543298,2,1,'2022-05-10 11:03:18',NULL),(1022,1523861219551543298,1,1,'2022-05-10 11:03:18',NULL),(1023,1523861458807226369,2,1,'2022-05-10 11:04:17',NULL),(1024,1523861458807226369,1,1,'2022-05-10 11:04:17',NULL),(1025,1523861463341268994,2,1,'2022-05-10 11:04:17',NULL),(1026,1523861463341268994,1,1,'2022-05-10 11:04:17',NULL),(1027,1523862203438792706,2,1,'2022-05-10 11:07:15',NULL),(1028,1523862203438792706,1,1,'2022-05-10 11:07:15',NULL),(1029,1523862207884754946,2,1,'2022-05-10 11:07:15',NULL),(1030,1523862207884754946,1,1,'2022-05-10 11:07:15',NULL),(1031,1523863506088951810,2,1,'2022-05-10 11:12:26',NULL),(1032,1523863506088951810,1,1,'2022-05-10 11:12:26',NULL),(1033,1523863517015113729,2,1,'2022-05-10 11:12:26',NULL),(1034,1523863517015113729,1,1,'2022-05-10 11:12:26',NULL),(1035,1523948697958342658,2,1,'2022-05-10 16:50:57',NULL),(1036,1523948697958342658,1,1,'2022-05-10 16:50:57',NULL),(1037,1523949850418864129,2,1,'2022-05-10 16:55:32',NULL),(1038,1523949850418864129,1,1,'2022-05-10 16:55:32',NULL),(1039,1529004738259812354,2,1,'2022-05-24 15:41:51','admin'),(1040,1529004738259812354,1,1,'2022-05-24 15:41:51','admin'),(1041,1529004745004253185,2,1,'2022-05-24 15:41:51','admin'),(1042,1529004747533418497,2,1,'2022-05-24 15:41:51','admin'),(1043,1529031263784853505,2,1,'2022-05-24 17:27:15',NULL),(1044,1529031263784853505,1,1,'2022-05-24 17:27:15',NULL),(1045,1529409200571015169,2,1,'2022-05-25 18:29:03','admin'),(1046,1529409200571015169,1,1,'2022-05-25 18:29:03','admin'),(1047,1529409200600375298,2,1,'2022-05-25 18:29:03','admin'),(1048,1529409200604569601,2,1,'2022-05-25 18:29:03','admin'),(1049,1529419716160905217,2,1,'2022-05-25 19:10:50','admin'),(1050,1529419716160905217,2,1,'2022-05-25 19:10:50','admin'),(1051,1529419716160905217,1,1,'2022-05-25 19:10:50','admin'),(1052,1529419716160905217,1,1,'2022-05-25 19:10:50','admin'),(1053,1529419716173488130,2,1,'2022-05-25 19:10:50','admin'),(1054,1529419716173488130,2,1,'2022-05-25 19:10:50','admin'),(1055,1529419716173488130,2,1,'2022-05-25 19:10:50','admin'),(1056,1529419716173488130,1,1,'2022-05-25 19:10:50','admin'),(1057,1529419716173488130,1,1,'2022-05-25 19:10:50','admin'),(1058,1529419716173488130,1,1,'2022-05-25 19:10:50','admin'),(1059,1529419716202848257,2,1,'2022-05-25 19:10:50','admin'),(1060,1529419716202848257,2,1,'2022-05-25 19:10:50','admin'),(1061,1529419716202848258,2,1,'2022-05-25 19:10:50','admin'),(1062,1529419716202848257,2,1,'2022-05-25 19:10:50','admin'),(1063,1529419716202848257,1,1,'2022-05-25 19:10:50','admin'),(1064,1529419716207042561,2,1,'2022-05-25 19:10:50','admin'),(1065,1529419716207042561,1,1,'2022-05-25 19:10:50','admin'),(1066,1529419716215431169,2,1,'2022-05-25 19:10:50','admin'),(1067,1529419716215431169,1,1,'2022-05-25 19:10:50','admin'),(1068,1530132650711113730,2,1,'2022-05-27 18:23:47',NULL),(1069,1530132650711113730,1,1,'2022-05-27 18:23:47',NULL),(1070,1534664426454454273,2,1,'2022-06-09 06:31:27',NULL),(1071,1534664426454454273,1,1,'2022-06-09 06:31:27',NULL),(1072,1537158320240922625,2,1,'2022-06-16 03:41:17',NULL),(1073,1537158320240922625,1,1,'2022-06-16 03:41:17',NULL),(1074,1537335834590515202,2,1,'2022-06-16 15:26:40',NULL),(1075,1537335834590515202,1,1,'2022-06-16 15:26:40',NULL),(1076,1539488368828473346,2,1,'2022-06-22 14:00:03','admin'),(1077,1539488368828473346,2,1,'2022-06-22 14:00:03','admin'),(1078,1539488373656117250,2,1,'2022-06-22 14:00:03','admin'),(1079,1539488373656117250,2,1,'2022-06-22 14:00:03','admin'),(1080,1539488373656117250,1,1,'2022-06-22 14:00:03','admin'),(1081,1539488373656117250,1,1,'2022-06-22 14:00:03','admin'),(1082,1539488392605982722,2,1,'2022-06-22 14:00:03','admin'),(1083,1539488392605982722,2,1,'2022-06-22 14:00:03','admin'),(1084,1539488392605982722,1,1,'2022-06-22 14:00:03','admin'),(1085,1539488392605982722,1,1,'2022-06-22 14:00:03','admin'),(1086,1539488430467964930,2,1,'2022-06-22 14:00:03','admin'),(1087,1539488430467964930,2,1,'2022-06-22 14:00:03','admin'),(1088,1539488430467964930,1,1,'2022-06-22 14:00:03','admin'),(1089,1539488430467964930,1,1,'2022-06-22 14:00:03','admin'),(1090,1539488441381543938,2,1,'2022-06-22 14:00:03','admin'),(1091,1539488441381543938,2,1,'2022-06-22 14:00:03','admin'),(1092,1539488441381543938,1,1,'2022-06-22 14:00:03','admin'),(1093,1539488441381543938,1,1,'2022-06-22 14:00:03','admin'),(1094,1539488495072829442,2,1,'2022-06-22 14:00:03','admin'),(1095,1539488495072829442,2,1,'2022-06-22 14:00:03','admin'),(1096,1539488498772205569,2,1,'2022-06-22 14:00:03','admin'),(1097,1539488498772205569,2,1,'2022-06-22 14:00:03','admin'),(1098,1539488498772205569,1,1,'2022-06-22 14:00:03','admin'),(1099,1539488498772205569,1,1,'2022-06-22 14:00:03','admin'),(1100,1539488509547372546,2,1,'2022-06-22 14:00:03','admin'),(1101,1539488509547372546,2,1,'2022-06-22 14:00:03','admin'),(1102,1539488509547372546,1,1,'2022-06-22 14:00:03','admin'),(1103,1539488509547372546,1,1,'2022-06-22 14:00:03','admin'),(1104,1539488552908087297,2,1,'2022-06-22 14:00:03','admin'),(1105,1539488552908087297,2,1,'2022-06-22 14:00:03','admin'),(1106,1539488552908087297,2,1,'2022-06-22 14:00:03','admin'),(1107,1539488552908087297,2,1,'2022-06-22 14:00:03','admin'),(1108,1539488552908087297,2,1,'2022-06-22 14:00:03','admin'),(1109,1539488552908087297,2,1,'2022-06-22 14:00:03','admin'),(1110,1539488552908087297,2,1,'2022-06-22 14:00:03','admin'),(1111,1539488556410331138,2,1,'2022-06-22 14:00:03','admin'),(1112,1539488556410331138,2,1,'2022-06-22 14:00:03','admin'),(1113,1539488559916769281,2,1,'2022-06-22 14:00:03','admin'),(1114,1539488559916769281,1,1,'2022-06-22 14:00:03','admin'),(1115,1539488563439984641,2,1,'2022-06-22 14:00:03','admin'),(1116,1539488563439984641,2,1,'2022-06-22 14:00:03','admin'),(1117,1539488567055474689,2,1,'2022-06-22 14:00:03','admin'),(1118,1539488567055474689,2,1,'2022-06-22 14:00:03','admin'),(1119,1539488567055474689,2,1,'2022-06-22 14:00:03','admin'),(1120,1539488567055474689,2,1,'2022-06-22 14:00:03','admin'),(1121,1539488567055474689,1,1,'2022-06-22 14:00:03','admin'),(1122,1539488567055474689,1,1,'2022-06-22 14:00:03','admin'),(1123,1539488567055474689,1,1,'2022-06-22 14:00:03','admin'),(1124,1539488567055474689,1,1,'2022-06-22 14:00:03','admin'),(1125,1539488600530214914,2,1,'2022-06-22 14:00:03','admin'),(1126,1539488600530214914,2,1,'2022-06-22 14:00:03','admin'),(1127,1539488600530214914,1,1,'2022-06-22 14:00:03','admin'),(1128,1539488600530214914,1,1,'2022-06-22 14:00:03','admin'),(1129,1539488642968182785,2,1,'2022-06-22 14:00:03','admin'),(1130,1539488642968182785,2,1,'2022-06-22 14:00:03','admin'),(1131,1539488642968182785,1,1,'2022-06-22 14:00:03','admin'),(1132,1539488642968182785,1,1,'2022-06-22 14:00:03','admin'),(1133,1539488680997937153,2,1,'2022-06-22 14:00:03','admin'),(1134,1539488680997937153,2,1,'2022-06-22 14:00:03','admin'),(1135,1539488680997937153,1,1,'2022-06-22 14:00:03','admin'),(1136,1539488680997937153,1,1,'2022-06-22 14:00:03','admin'),(1137,1539488722626404354,2,1,'2022-06-22 14:00:03','admin'),(1138,1539488722626404354,2,1,'2022-06-22 14:00:03','admin'),(1139,1539488722626404354,1,1,'2022-06-22 14:00:03','admin'),(1140,1539488722626404354,1,1,'2022-06-22 14:00:03','admin'),(1141,1539488734148157441,2,1,'2022-06-22 14:00:03','admin'),(1142,1539488734148157441,2,1,'2022-06-22 14:00:03','admin'),(1143,1539488734148157441,1,1,'2022-06-22 14:00:03','admin'),(1144,1539488734148157441,1,1,'2022-06-22 14:00:03','admin'),(1145,1539488745095290881,2,1,'2022-06-22 14:00:03','admin'),(1146,1539488745095290881,2,1,'2022-06-22 14:00:03','admin'),(1147,1539488748773695490,2,1,'2022-06-22 14:00:03','admin'),(1148,1539488748773695490,2,1,'2022-06-22 14:00:03','admin'),(1149,1539488748773695490,2,1,'2022-06-22 14:00:03','admin'),(1150,1539488748773695490,2,1,'2022-06-22 14:00:03','admin'),(1151,1539488752649232386,2,1,'2022-06-22 14:00:03','admin'),(1152,1539488752649232386,1,1,'2022-06-22 14:00:03','admin'),(1153,1539488757103583233,2,1,'2022-06-22 14:00:03','admin'),(1154,1539488757103583233,2,1,'2022-06-22 14:00:03','admin'),(1155,1539488761180446721,2,1,'2022-06-22 14:00:03','admin'),(1156,1539488761180446721,2,1,'2022-06-22 14:00:03','admin'),(1157,1539488765026623490,2,1,'2022-06-22 14:00:03','admin'),(1158,1539488765026623490,2,1,'2022-06-22 14:00:03','admin'),(1159,1539488768918937601,2,1,'2022-06-22 14:00:03','admin'),(1160,1539488768918937601,2,1,'2022-06-22 14:00:03','admin'),(1161,1539488973760356353,2,1,'2022-06-22 14:00:03','admin'),(1162,1539488973760356353,1,1,'2022-06-22 14:00:03','admin'),(1163,1539488985798008833,2,1,'2022-06-22 14:00:03','admin'),(1164,1539488985798008833,2,1,'2022-06-22 14:00:03','admin'),(1165,1539488985798008833,2,1,'2022-06-22 14:00:03','admin'),(1166,1539488985798008833,1,1,'2022-06-22 14:00:03','admin'),(1167,1539488985798008833,1,1,'2022-06-22 14:00:03','admin'),(1168,1539488985798008833,1,1,'2022-06-22 14:00:03','admin'),(1169,1539489022783381505,2,1,'2022-06-22 14:00:03','admin'),(1170,1539489022783381505,2,1,'2022-06-22 14:00:03','admin'),(1171,1539489026214322178,2,1,'2022-06-22 14:00:03','admin'),(1172,1539489026214322178,2,1,'2022-06-22 14:00:03','admin'),(1173,1539489029469102082,2,1,'2022-06-22 14:00:03','admin'),(1174,1539489029469102082,2,1,'2022-06-22 14:00:03','admin'),(1175,1539489032900042753,2,1,'2022-06-22 14:00:03','admin'),(1176,1539489032900042753,2,1,'2022-06-22 14:00:03','admin'),(1177,1539489036339372033,2,1,'2022-06-22 14:00:03','admin'),(1178,1539489036339372033,2,1,'2022-06-22 14:00:03','admin'),(1179,1539489036339372033,1,1,'2022-06-22 14:00:03','admin'),(1180,1539489036339372033,1,1,'2022-06-22 14:00:03','admin'),(1181,1540154257603235841,2,1,'2022-06-24 10:06:04',NULL),(1182,1540154257603235841,1,1,'2022-06-24 10:06:04',NULL),(1183,1541450759059492865,2,1,'2022-06-27 23:57:54','admin'),(1184,1541450759059492865,2,1,'2022-06-27 23:57:54','admin'),(1185,1541450759063687169,2,1,'2022-06-27 23:57:54','admin'),(1186,1541450759063687169,2,1,'2022-06-27 23:57:54','admin'),(1187,1541450759063687169,1,1,'2022-06-27 23:57:54','admin'),(1188,1541450759063687169,1,1,'2022-06-27 23:57:54','admin'),(1189,1541450759084658690,2,1,'2022-06-27 23:57:54','admin'),(1190,1541450759084658690,2,1,'2022-06-27 23:57:54','admin'),(1191,1541450759084658690,2,1,'2022-06-27 23:57:54','admin'),(1192,1541450759084658690,2,1,'2022-06-27 23:57:54','admin'),(1193,1541450759084658690,1,1,'2022-06-27 23:57:54','admin'),(1194,1541450759084658690,1,1,'2022-06-27 23:57:54','admin'),(1195,1541450759084658690,1,1,'2022-06-27 23:57:54','admin'),(1196,1541450759084658690,1,1,'2022-06-27 23:57:54','admin'),(1197,1541450759189516290,2,1,'2022-06-27 23:57:54','admin'),(1198,1541450759189516290,2,1,'2022-06-27 23:57:54','admin'),(1199,1541450759189516290,1,1,'2022-06-27 23:57:54','admin'),(1200,1541450759189516290,1,1,'2022-06-27 23:57:54','admin'),(1201,1541450759197904898,2,1,'2022-06-27 23:57:54','admin'),(1202,1541450759197904898,2,1,'2022-06-27 23:57:54','admin'),(1203,1541450759197904898,1,1,'2022-06-27 23:57:54','admin'),(1204,1541450759197904898,1,1,'2022-06-27 23:57:54','admin'),(1205,1541450759202099202,2,1,'2022-06-27 23:57:54','admin'),(1206,1541450759202099202,2,1,'2022-06-27 23:57:54','admin'),(1207,1541450759202099202,1,1,'2022-06-27 23:57:54','admin'),(1208,1541450759202099202,1,1,'2022-06-27 23:57:54','admin'),(1209,1541450759202099201,2,1,'2022-06-27 23:57:54','admin'),(1210,1541450759202099201,2,1,'2022-06-27 23:57:54','admin'),(1211,1541450759202099201,2,1,'2022-06-27 23:57:54','admin'),(1212,1541450759202099201,2,1,'2022-06-27 23:57:54','admin'),(1213,1541450759202099201,1,1,'2022-06-27 23:57:54','admin'),(1214,1541450759202099201,1,1,'2022-06-27 23:57:54','admin'),(1215,1541450759214682113,2,1,'2022-06-27 23:57:54','admin'),(1216,1541450759214682113,2,1,'2022-06-27 23:57:54','admin'),(1217,1541450759214682113,1,1,'2022-06-27 23:57:54','admin'),(1218,1541450759214682113,1,1,'2022-06-27 23:57:54','admin'),(1219,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1220,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1221,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1222,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1223,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1224,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1225,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1226,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1227,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1228,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1229,1541450759223070722,2,1,'2022-06-27 23:57:54','admin'),(1230,1541450759223070722,1,1,'2022-06-27 23:57:54','admin'),(1231,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1232,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1233,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1234,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1235,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1236,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1237,1541450759223070721,2,1,'2022-06-27 23:57:54','admin'),(1238,1541450759223070721,1,1,'2022-06-27 23:57:54','admin'),(1239,1541450759223070721,1,1,'2022-06-27 23:57:54','admin'),(1240,1541450759223070721,1,1,'2022-06-27 23:57:54','admin'),(1241,1541450759223070721,1,1,'2022-06-27 23:57:54','admin'),(1242,1541450759239847937,2,1,'2022-06-27 23:57:54','admin'),(1243,1541450759239847937,2,1,'2022-06-27 23:57:54','admin'),(1244,1541450759239847937,1,1,'2022-06-27 23:57:54','admin'),(1245,1541450759239847937,1,1,'2022-06-27 23:57:54','admin'),(1246,1541450759248236545,2,1,'2022-06-27 23:57:54','admin'),(1247,1541450759248236545,2,1,'2022-06-27 23:57:54','admin'),(1248,1541450759248236545,1,1,'2022-06-27 23:57:54','admin'),(1249,1541450759248236545,1,1,'2022-06-27 23:57:54','admin'),(1250,1541450759260819458,2,1,'2022-06-27 23:57:54','admin'),(1251,1541450759260819458,2,1,'2022-06-27 23:57:54','admin'),(1252,1541450759260819457,2,1,'2022-06-27 23:57:54','admin'),(1253,1541450759260819457,2,1,'2022-06-27 23:57:54','admin'),(1254,1541450759260819457,1,1,'2022-06-27 23:57:54','admin'),(1255,1541450759260819457,1,1,'2022-06-27 23:57:54','admin'),(1256,1541450759269208066,2,1,'2022-06-27 23:57:54','admin'),(1257,1541450759269208066,2,1,'2022-06-27 23:57:54','admin'),(1258,1541450759269208066,2,1,'2022-06-27 23:57:54','admin'),(1259,1541450759269208066,2,1,'2022-06-27 23:57:54','admin'),(1260,1541450759269208066,1,1,'2022-06-27 23:57:54','admin'),(1261,1541450759269208066,1,1,'2022-06-27 23:57:54','admin'),(1262,1541450759269208066,1,1,'2022-06-27 23:57:54','admin'),(1263,1541450759269208066,1,1,'2022-06-27 23:57:54','admin'),(1264,1541450759273402369,2,1,'2022-06-27 23:57:54','admin'),(1265,1541450759273402369,2,1,'2022-06-27 23:57:54','admin'),(1266,1541450759273402369,1,1,'2022-06-27 23:57:54','admin'),(1267,1541450759273402369,1,1,'2022-06-27 23:57:54','admin'),(1268,1541450759273402369,2,1,'2022-06-27 23:57:54','admin'),(1269,1541450759273402369,2,1,'2022-06-27 23:57:54','admin'),(1270,1541450759273402370,2,1,'2022-06-27 23:57:54','admin'),(1271,1541450759273402370,2,1,'2022-06-27 23:57:54','admin'),(1272,1541450759273402370,2,1,'2022-06-27 23:57:54','admin'),(1273,1541450759273402370,2,1,'2022-06-27 23:57:54','admin'),(1274,1541450759277596674,2,1,'2022-06-27 23:57:54','admin'),(1275,1541450759277596674,2,1,'2022-06-27 23:57:54','admin'),(1276,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1277,1541450759277596673,1,1,'2022-06-27 23:57:54','admin'),(1278,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1279,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1280,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1281,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1282,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1283,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1284,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1285,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1286,1541450759277596673,1,1,'2022-06-27 23:57:54','admin'),(1287,1541450759277596673,1,1,'2022-06-27 23:57:54','admin'),(1288,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1289,1541450759277596673,2,1,'2022-06-27 23:57:54','admin'),(1290,1541450759281790977,2,1,'2022-06-27 23:57:54','admin'),(1291,1541450759281790977,2,1,'2022-06-27 23:57:54','admin'),(1292,1541450759281790977,2,1,'2022-06-27 23:57:54','admin'),(1293,1541450759281790977,2,1,'2022-06-27 23:57:54','admin'),(1294,1541450759281790977,2,1,'2022-06-27 23:57:54','admin'),(1295,1541450759281790977,2,1,'2022-06-27 23:57:54','admin'),(1296,1541450759281790978,2,1,'2022-06-27 23:57:54','admin'),(1297,1541450759281790978,1,1,'2022-06-27 23:57:54','admin'),(1298,1541450759285985281,2,1,'2022-06-27 23:57:54','admin'),(1299,1541450759285985281,2,1,'2022-06-27 23:57:54','admin'),(1300,1541450759285985281,2,1,'2022-06-27 23:57:54','admin'),(1301,1541450759285985281,2,1,'2022-06-27 23:57:54','admin'),(1302,1541450759285985281,1,1,'2022-06-27 23:57:54','admin'),(1303,1541450759285985281,1,1,'2022-06-27 23:57:54','admin'),(1304,1541450759285985281,1,1,'2022-06-27 23:57:54','admin'),(1305,1541450759285985281,1,1,'2022-06-27 23:57:54','admin'),(1306,1541450759302762497,2,1,'2022-06-27 23:57:54','admin'),(1307,1541450759302762497,2,1,'2022-06-27 23:57:54','admin'),(1308,1541450759302762497,2,1,'2022-06-27 23:57:54','admin'),(1309,1541450759302762497,1,1,'2022-06-27 23:57:54','admin'),(1310,1541450759302762497,2,1,'2022-06-27 23:57:54','admin'),(1311,1541450759302762497,2,1,'2022-06-27 23:57:54','admin'),(1312,1541450759302762497,2,1,'2022-06-27 23:57:54','admin'),(1313,1541450759302762497,2,1,'2022-06-27 23:57:54','admin'),(1314,1541450759302762498,2,1,'2022-06-27 23:57:54','admin'),(1315,1541450759302762498,2,1,'2022-06-27 23:57:54','admin'),(1316,1541450759306956802,2,1,'2022-06-27 23:57:54','admin'),(1317,1541450759306956802,2,1,'2022-06-27 23:57:54','admin'),(1318,1541450759306956802,1,1,'2022-06-27 23:57:54','admin'),(1319,1541450759306956802,1,1,'2022-06-27 23:57:54','admin'),(1320,1541450759311151106,2,1,'2022-06-27 23:57:54','admin'),(1321,1541450759311151106,2,1,'2022-06-27 23:57:54','admin'),(1322,1541450759311151106,2,1,'2022-06-27 23:57:54','admin'),(1323,1541450759311151106,2,1,'2022-06-27 23:57:54','admin'),(1324,1541450759311151106,1,1,'2022-06-27 23:57:54','admin'),(1325,1541450759311151106,1,1,'2022-06-27 23:57:54','admin'),(1326,1541450759319539714,2,1,'2022-06-27 23:57:54','admin'),(1327,1541450759319539714,2,1,'2022-06-27 23:57:54','admin'),(1328,1541450759319539714,1,1,'2022-06-27 23:57:54','admin'),(1329,1541450759319539714,1,1,'2022-06-27 23:57:54','admin'),(1330,1542063284442386434,2,1,'2022-06-29 16:31:51','admin'),(1331,1542063284442386434,2,1,'2022-06-29 16:31:51','admin'),(1332,1542063284442386434,1,1,'2022-06-29 16:31:51','admin'),(1333,1542063284442386434,1,1,'2022-06-29 16:31:51','admin'),(1334,1542063294269640705,2,1,'2022-06-29 16:31:51','admin'),(1335,1542063294269640705,2,1,'2022-06-29 16:31:51','admin'),(1336,1542063294269640705,2,1,'2022-06-29 16:31:51','admin'),(1337,1542063294269640705,2,1,'2022-06-29 16:31:51','admin'),(1338,1542063294269640705,1,1,'2022-06-29 16:31:51','admin'),(1339,1542063294269640705,1,1,'2022-06-29 16:31:51','admin'),(1340,1542063294269640705,1,1,'2022-06-29 16:31:51','admin'),(1341,1542063294269640705,1,1,'2022-06-29 16:31:51','admin'),(1342,1542063321926881282,2,1,'2022-06-29 16:31:51','admin'),(1343,1542063321926881282,2,1,'2022-06-29 16:31:51','admin'),(1344,1542063321926881282,1,1,'2022-06-29 16:31:51','admin'),(1345,1542063321926881282,1,1,'2022-06-29 16:31:51','admin'),(1346,1542063344550957057,2,1,'2022-06-29 16:31:51','admin'),(1347,1542063344550957057,2,1,'2022-06-29 16:31:51','admin'),(1348,1542063344550957057,1,1,'2022-06-29 16:31:51','admin'),(1349,1542063344550957057,1,1,'2022-06-29 16:31:51','admin'),(1350,1542063348602654721,2,1,'2022-06-29 16:31:51','admin'),(1351,1542063348602654721,2,1,'2022-06-29 16:31:51','admin'),(1352,1542063348602654721,1,1,'2022-06-29 16:31:51','admin'),(1353,1542063348602654721,1,1,'2022-06-29 16:31:51','admin'),(1354,1542063378587734018,2,1,'2022-06-29 16:31:51','admin'),(1355,1542063378587734018,2,1,'2022-06-29 16:31:51','admin'),(1356,1542063380710051842,2,1,'2022-06-29 16:31:51','admin'),(1357,1542063380710051842,2,1,'2022-06-29 16:31:51','admin'),(1358,1542063380710051842,1,1,'2022-06-29 16:31:51','admin'),(1359,1542063380710051842,1,1,'2022-06-29 16:31:51','admin'),(1360,1542063438817939457,2,1,'2022-06-29 16:31:51','admin'),(1361,1542063438817939457,2,1,'2022-06-29 16:31:51','admin'),(1362,1542063438817939457,1,1,'2022-06-29 16:31:51','admin'),(1363,1542063438817939457,1,1,'2022-06-29 16:31:51','admin'),(1364,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1365,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1366,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1367,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1368,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1369,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1370,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1371,1542063461483958273,2,1,'2022-06-29 16:31:51','admin'),(1372,1542063463576915969,2,1,'2022-06-29 16:31:51','admin'),(1373,1542063465724399617,2,1,'2022-06-29 16:31:51','admin'),(1374,1542063465724399617,2,1,'2022-06-29 16:31:51','admin'),(1375,1542063467892854786,2,1,'2022-06-29 16:31:51','admin'),(1376,1542063467892854786,1,1,'2022-06-29 16:31:51','admin'),(1377,1542063470019366913,2,1,'2022-06-29 16:31:51','admin'),(1378,1542063470019366913,2,1,'2022-06-29 16:31:51','admin'),(1379,1542063470019366913,2,1,'2022-06-29 16:31:51','admin'),(1380,1542063472267513858,2,1,'2022-06-29 16:31:51','admin'),(1381,1542063472267513858,2,1,'2022-06-29 16:31:51','admin'),(1382,1542063472267513858,2,1,'2022-06-29 16:31:51','admin'),(1383,1542063472267513858,2,1,'2022-06-29 16:31:51','admin'),(1384,1542063472267513858,1,1,'2022-06-29 16:31:51','admin'),(1385,1542063472267513858,1,1,'2022-06-29 16:31:51','admin'),(1386,1542063472267513858,1,1,'2022-06-29 16:31:51','admin'),(1387,1542063472267513858,1,1,'2022-06-29 16:31:51','admin'),(1388,1542063490483376130,2,1,'2022-06-29 16:31:51','admin'),(1389,1542063490483376130,2,1,'2022-06-29 16:31:51','admin'),(1390,1542063490483376130,1,1,'2022-06-29 16:31:51','admin'),(1391,1542063490483376130,1,1,'2022-06-29 16:31:51','admin'),(1392,1542063514055364609,2,1,'2022-06-29 16:31:51','admin'),(1393,1542063514055364609,2,1,'2022-06-29 16:31:51','admin'),(1394,1542063514055364609,1,1,'2022-06-29 16:31:51','admin'),(1395,1542063514055364609,1,1,'2022-06-29 16:31:51','admin'),(1396,1542063536222261249,2,1,'2022-06-29 16:31:51','admin'),(1397,1542063536222261249,2,1,'2022-06-29 16:31:51','admin'),(1398,1542063538277470210,2,1,'2022-06-29 16:31:51','admin'),(1399,1542063538277470210,2,1,'2022-06-29 16:31:51','admin'),(1400,1542063538277470210,1,1,'2022-06-29 16:31:51','admin'),(1401,1542063538277470210,1,1,'2022-06-29 16:31:51','admin'),(1402,1542063560469532674,2,1,'2022-06-29 16:31:51','admin'),(1403,1542063560469532674,2,1,'2022-06-29 16:31:51','admin'),(1404,1542063560469532674,2,1,'2022-06-29 16:31:51','admin'),(1405,1542063560469532674,2,1,'2022-06-29 16:31:51','admin'),(1406,1542063560469532674,1,1,'2022-06-29 16:31:51','admin'),(1407,1542063560469532674,1,1,'2022-06-29 16:31:51','admin'),(1408,1542063560469532674,1,1,'2022-06-29 16:31:51','admin'),(1409,1542063560469532674,1,1,'2022-06-29 16:31:51','admin'),(1410,1542063570300981249,2,1,'2022-06-29 16:31:51','admin'),(1411,1542063570300981249,2,1,'2022-06-29 16:31:51','admin'),(1412,1542063570300981249,1,1,'2022-06-29 16:31:51','admin'),(1413,1542063570300981249,1,1,'2022-06-29 16:31:51','admin'),(1414,1542063576072343554,2,1,'2022-06-29 16:31:51','admin'),(1415,1542063576072343554,2,1,'2022-06-29 16:31:51','admin'),(1416,1542063578244993026,2,1,'2022-06-29 16:31:51','admin'),(1417,1542063578244993026,2,1,'2022-06-29 16:31:51','admin'),(1418,1542063578244993026,2,1,'2022-06-29 16:31:51','admin'),(1419,1542063578244993026,2,1,'2022-06-29 16:31:51','admin'),(1420,1542063580157595649,2,1,'2022-06-29 16:31:51','admin'),(1421,1542063580157595649,2,1,'2022-06-29 16:31:51','admin'),(1422,1542063582028255234,2,1,'2022-06-29 16:31:51','admin'),(1423,1542063582028255234,1,1,'2022-06-29 16:31:51','admin'),(1424,1542063584016355330,2,1,'2022-06-29 16:31:51','admin'),(1425,1542063584016355330,2,1,'2022-06-29 16:31:51','admin'),(1426,1542063585924763649,2,1,'2022-06-29 16:31:51','admin'),(1427,1542063585924763649,2,1,'2022-06-29 16:31:51','admin'),(1428,1542063588244213762,2,1,'2022-06-29 16:31:51','admin'),(1429,1542063588244213762,2,1,'2022-06-29 16:31:51','admin'),(1430,1542063590655938562,2,1,'2022-06-29 16:31:51','admin'),(1431,1542063590655938562,2,1,'2022-06-29 16:31:51','admin'),(1432,1542063592765673473,2,1,'2022-06-29 16:31:51','admin'),(1433,1542063592765673473,2,1,'2022-06-29 16:31:51','admin'),(1434,1542063592765673473,1,1,'2022-06-29 16:31:51','admin'),(1435,1542063592765673473,1,1,'2022-06-29 16:31:51','admin'),(1436,1542063594770550786,2,1,'2022-06-29 16:31:51','admin'),(1437,1542063594770550786,2,1,'2022-06-29 16:31:51','admin'),(1438,1542063596746067969,2,1,'2022-06-29 16:31:51','admin'),(1439,1542063596746067969,2,1,'2022-06-29 16:31:51','admin'),(1440,1542063598671253506,2,1,'2022-06-29 16:31:51','admin'),(1441,1542063598671253506,2,1,'2022-06-29 16:31:51','admin'),(1442,1542063600592244737,2,1,'2022-06-29 16:31:51','admin'),(1443,1542063600592244737,2,1,'2022-06-29 16:31:51','admin'),(1444,1542063602525818882,2,1,'2022-06-29 16:31:51','admin'),(1445,1542063602525818882,1,1,'2022-06-29 16:31:51','admin'),(1446,1542063608779526145,2,1,'2022-06-29 16:31:51','admin'),(1447,1542063608779526145,2,1,'2022-06-29 16:31:51','admin'),(1448,1542063608779526145,2,1,'2022-06-29 16:31:51','admin'),(1449,1542063608779526145,2,1,'2022-06-29 16:31:51','admin'),(1450,1542063608779526145,1,1,'2022-06-29 16:31:51','admin'),(1451,1542063608779526145,1,1,'2022-06-29 16:31:51','admin'),(1452,1542063608779526145,1,1,'2022-06-29 16:31:51','admin'),(1453,1542063608779526145,1,1,'2022-06-29 16:31:51','admin'),(1454,1542063634595467266,2,1,'2022-06-29 16:31:51','admin'),(1455,1542063634595467266,2,1,'2022-06-29 16:31:51','admin'),(1456,1542063636659064833,2,1,'2022-06-29 16:31:51','admin'),(1457,1542063638634582018,2,1,'2022-06-29 16:31:51','admin'),(1458,1542063638634582018,2,1,'2022-06-29 16:31:51','admin'),(1459,1542063640631070721,2,1,'2022-06-29 16:31:51','admin'),(1460,1542063640631070721,2,1,'2022-06-29 16:31:51','admin'),(1461,1542063642623365121,2,1,'2022-06-29 16:31:51','admin'),(1462,1542063642623365121,2,1,'2022-06-29 16:31:51','admin'),(1463,1542063644741488642,2,1,'2022-06-29 16:31:51','admin'),(1464,1542063644741488642,2,1,'2022-06-29 16:31:51','admin'),(1465,1542063644741488642,2,1,'2022-06-29 16:31:51','admin'),(1466,1542063644741488642,2,1,'2022-06-29 16:31:51','admin'),(1467,1542063644741488642,1,1,'2022-06-29 16:31:51','admin'),(1468,1542063644741488642,1,1,'2022-06-29 16:31:51','admin'),(1469,1542063644741488642,1,1,'2022-06-29 16:31:51','admin'),(1470,1542063644741488642,1,1,'2022-06-29 16:31:51','admin'),(1471,1542063654816206849,2,1,'2022-06-29 16:31:51','admin'),(1472,1542063654816206849,2,1,'2022-06-29 16:31:51','admin'),(1473,1542063654816206849,1,1,'2022-06-29 16:31:51','admin'),(1474,1542063654816206849,1,1,'2022-06-29 16:31:51','admin'),(1475,1542063668783239169,2,1,'2022-06-29 16:31:51','admin'),(1476,1542063668783239169,2,1,'2022-06-29 16:31:51','admin'),(1477,1542063671018803202,2,1,'2022-06-29 16:31:51','admin'),(1478,1542063671018803202,2,1,'2022-06-29 16:31:51','admin'),(1479,1542063671018803202,1,1,'2022-06-29 16:31:51','admin'),(1480,1542063671018803202,1,1,'2022-06-29 16:31:51','admin'),(1481,1542063685531095042,2,1,'2022-06-29 16:31:51','admin'),(1482,1542063685531095042,2,1,'2022-06-29 16:31:51','admin'),(1483,1542063685531095042,1,1,'2022-06-29 16:31:51','admin'),(1484,1542063685531095042,1,1,'2022-06-29 16:31:51','admin'),(1485,1542314525437280258,2,1,'2022-06-30 09:10:12','admin'),(1486,1542314525437280258,1,1,'2022-06-30 09:10:12','admin'),(1487,1542314527706398722,2,1,'2022-06-30 09:10:12','admin'),(1488,1542314529958739970,2,1,'2022-06-30 09:10:12','admin'),(1489,1542314529958739970,1,1,'2022-06-30 09:10:12','admin'),(1490,1542314534559891458,2,1,'2022-06-30 09:10:12','admin'),(1491,1542314534559891458,1,1,'2022-06-30 09:10:12','admin'),(1492,1542314543753805826,2,1,'2022-06-30 09:10:12','admin'),(1493,1542314546073255938,2,1,'2022-06-30 09:10:12','admin'),(1494,1542314548250099713,2,1,'2022-06-30 09:10:12','admin'),(1495,1542314550473080834,2,1,'2022-06-30 09:10:12','admin'),(1496,1542314552721227778,2,1,'2022-06-30 09:10:12','admin'),(1497,1542314554965180418,2,1,'2022-06-30 09:10:12','admin'),(1498,1542314554965180418,1,1,'2022-06-30 09:10:12','admin'),(1499,1542317299390562305,2,1,'2022-06-30 09:21:13','admin'),(1500,1542317299390562305,1,1,'2022-06-30 09:21:13','admin'),(1501,1542319893722722305,1,1,'2022-06-30 09:31:31','admin'),(1502,1542319906397908994,1,1,'2022-06-30 09:31:31','admin'),(1503,1542326434060349442,1,1,'2022-06-30 09:57:31','admin'),(1504,1542326876932714498,1,1,'2022-06-30 09:59:17','admin'),(1505,1542339676054495234,1,1,'2022-06-30 10:50:08','admin'),(1506,1542340246293483521,1,1,'2022-06-30 10:52:24','admin'),(1507,1542345446930259970,1,1,'2022-06-30 11:13:02','admin'),(1508,1542348125624922113,1,1,'2022-06-30 11:23:43','admin'),(1509,1542352471058116609,1,1,'2022-06-30 11:40:59','admin'),(1510,1542355280579031042,1,1,'2022-06-30 11:52:09','admin'),(1511,1542359369203367938,1,1,'2022-06-30 12:08:23','admin'),(1512,1542360732968771585,1,1,'2022-06-30 12:13:49','admin'),(1513,1542362727481917441,2,1,'2022-06-30 12:21:44','admin'),(1514,1542362727481917441,2,1,'2022-06-30 12:21:44','admin'),(1515,1542362727481917441,1,1,'2022-06-30 12:21:44','admin'),(1516,1542362727481917441,1,1,'2022-06-30 12:21:44','admin'),(1517,1542362738500354049,2,1,'2022-06-30 12:21:44','admin'),(1518,1542362738500354049,2,1,'2022-06-30 12:21:44','admin'),(1519,1542362738500354049,2,1,'2022-06-30 12:21:44','admin'),(1520,1542362738500354049,2,1,'2022-06-30 12:21:44','admin'),(1521,1542362738500354049,1,1,'2022-06-30 12:21:44','admin'),(1522,1542362738500354049,1,1,'2022-06-30 12:21:44','admin'),(1523,1542362738500354049,1,1,'2022-06-30 12:21:44','admin'),(1524,1542362738500354049,1,1,'2022-06-30 12:21:44','admin'),(1525,1542362771043958786,2,1,'2022-06-30 12:21:44','admin'),(1526,1542362771043958786,2,1,'2022-06-30 12:21:44','admin'),(1527,1542362771043958786,1,1,'2022-06-30 12:21:44','admin'),(1528,1542362771043958786,1,1,'2022-06-30 12:21:44','admin'),(1529,1542362795819712514,2,1,'2022-06-30 12:21:44','admin'),(1530,1542362795819712514,2,1,'2022-06-30 12:21:44','admin'),(1531,1542362795819712514,1,1,'2022-06-30 12:21:44','admin'),(1532,1542362795819712514,1,1,'2022-06-30 12:21:44','admin'),(1533,1542362804191543298,2,1,'2022-06-30 12:21:44','admin'),(1534,1542362804191543298,2,1,'2022-06-30 12:21:44','admin'),(1535,1542362804191543298,1,1,'2022-06-30 12:21:44','admin'),(1536,1542362804191543298,1,1,'2022-06-30 12:21:44','admin'),(1537,1542362811367997442,2,1,'2022-06-30 12:21:44','admin'),(1538,1542362811367997442,2,1,'2022-06-30 12:21:44','admin'),(1539,1542362814069129218,2,1,'2022-06-30 12:21:44','admin'),(1540,1542362814069129218,2,1,'2022-06-30 12:21:44','admin'),(1541,1542362814069129218,1,1,'2022-06-30 12:21:44','admin'),(1542,1542362814069129218,1,1,'2022-06-30 12:21:44','admin'),(1543,1542362848609222657,2,1,'2022-06-30 12:21:44','admin'),(1544,1542362848609222657,2,1,'2022-06-30 12:21:44','admin'),(1545,1542362848609222657,1,1,'2022-06-30 12:21:44','admin'),(1546,1542362848609222657,1,1,'2022-06-30 12:21:44','admin'),(1547,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1548,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1549,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1550,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1551,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1552,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1553,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1554,1542362871451402241,2,1,'2022-06-30 12:21:44','admin'),(1555,1542362873645023233,2,1,'2022-06-30 12:21:44','admin'),(1556,1542362875767341057,2,1,'2022-06-30 12:21:44','admin'),(1557,1542362875767341057,2,1,'2022-06-30 12:21:44','admin'),(1558,1542362878015488002,2,1,'2022-06-30 12:21:44','admin'),(1559,1542362878015488002,1,1,'2022-06-30 12:21:44','admin'),(1560,1542362880213303298,2,1,'2022-06-30 12:21:44','admin'),(1561,1542362880213303298,2,1,'2022-06-30 12:21:44','admin'),(1562,1542362880213303298,2,1,'2022-06-30 12:21:44','admin'),(1563,1542362882398535681,2,1,'2022-06-30 12:21:44','admin'),(1564,1542362882398535681,2,1,'2022-06-30 12:21:44','admin'),(1565,1542362882398535681,2,1,'2022-06-30 12:21:44','admin'),(1566,1542362882398535681,2,1,'2022-06-30 12:21:44','admin'),(1567,1542362882398535681,1,1,'2022-06-30 12:21:44','admin'),(1568,1542362882398535681,1,1,'2022-06-30 12:21:44','admin'),(1569,1542362882398535681,1,1,'2022-06-30 12:21:44','admin'),(1570,1542362882398535681,1,1,'2022-06-30 12:21:44','admin'),(1571,1542362903470718977,2,1,'2022-06-30 12:21:44','admin'),(1572,1542362903470718977,2,1,'2022-06-30 12:21:44','admin'),(1573,1542362903470718977,1,1,'2022-06-30 12:21:44','admin'),(1574,1542362903470718977,1,1,'2022-06-30 12:21:44','admin'),(1575,1542362929655758849,2,1,'2022-06-30 12:21:44','admin'),(1576,1542362929655758849,2,1,'2022-06-30 12:21:44','admin'),(1577,1542362929655758849,1,1,'2022-06-30 12:21:44','admin'),(1578,1542362929655758849,1,1,'2022-06-30 12:21:44','admin'),(1579,1542362953072558081,2,1,'2022-06-30 12:21:44','admin'),(1580,1542362953072558081,2,1,'2022-06-30 12:21:44','admin'),(1581,1542362955203264513,2,1,'2022-06-30 12:21:44','admin'),(1582,1542362955203264513,2,1,'2022-06-30 12:21:44','admin'),(1583,1542362955203264513,1,1,'2022-06-30 12:21:44','admin'),(1584,1542362955203264513,1,1,'2022-06-30 12:21:44','admin'),(1585,1542362978435514370,2,1,'2022-06-30 12:21:44','admin'),(1586,1542362978435514370,2,1,'2022-06-30 12:21:44','admin'),(1587,1542362978435514370,2,1,'2022-06-30 12:21:44','admin'),(1588,1542362978435514370,2,1,'2022-06-30 12:21:44','admin'),(1589,1542362978435514370,1,1,'2022-06-30 12:21:44','admin'),(1590,1542362978435514370,1,1,'2022-06-30 12:21:44','admin'),(1591,1542362978435514370,1,1,'2022-06-30 12:21:44','admin'),(1592,1542362978435514370,1,1,'2022-06-30 12:21:44','admin'),(1593,1542362989193904130,2,1,'2022-06-30 12:21:44','admin'),(1594,1542362989193904130,2,1,'2022-06-30 12:21:44','admin'),(1595,1542362989193904130,1,1,'2022-06-30 12:21:44','admin'),(1596,1542362989193904130,1,1,'2022-06-30 12:21:44','admin'),(1597,1542362995376308226,2,1,'2022-06-30 12:21:44','admin'),(1598,1542362995376308226,2,1,'2022-06-30 12:21:44','admin'),(1599,1542362997301493761,2,1,'2022-06-30 12:21:44','admin'),(1600,1542362997301493761,2,1,'2022-06-30 12:21:44','admin'),(1601,1542362997301493761,2,1,'2022-06-30 12:21:44','admin'),(1602,1542362997301493761,2,1,'2022-06-30 12:21:44','admin'),(1603,1542362999369285633,2,1,'2022-06-30 12:21:44','admin'),(1604,1542362999369285633,2,1,'2022-06-30 12:21:44','admin'),(1605,1542363001420300289,2,1,'2022-06-30 12:21:44','admin'),(1606,1542363001420300289,1,1,'2022-06-30 12:21:44','admin'),(1607,1542363003739750402,2,1,'2022-06-30 12:21:44','admin'),(1608,1542363003739750402,2,1,'2022-06-30 12:21:44','admin'),(1609,1542363005799153665,2,1,'2022-06-30 12:21:44','admin'),(1610,1542363005799153665,2,1,'2022-06-30 12:21:44','admin'),(1611,1542363007866945538,2,1,'2022-06-30 12:21:44','admin'),(1612,1542363007866945538,2,1,'2022-06-30 12:21:44','admin'),(1613,1542363009846657025,2,1,'2022-06-30 12:21:44','admin'),(1614,1542363009846657025,2,1,'2022-06-30 12:21:44','admin'),(1615,1542363011968974849,2,1,'2022-06-30 12:21:44','admin'),(1616,1542363011968974849,2,1,'2022-06-30 12:21:44','admin'),(1617,1542363011968974849,1,1,'2022-06-30 12:21:44','admin'),(1618,1542363011968974849,1,1,'2022-06-30 12:21:44','admin'),(1619,1542363014028378114,2,1,'2022-06-30 12:21:44','admin'),(1620,1542363014028378114,2,1,'2022-06-30 12:21:44','admin'),(1621,1542363016154890242,2,1,'2022-06-30 12:21:44','admin'),(1622,1542363016154890242,2,1,'2022-06-30 12:21:44','admin'),(1623,1542363018277208065,2,1,'2022-06-30 12:21:44','admin'),(1624,1542363018277208065,2,1,'2022-06-30 12:21:44','admin'),(1625,1542363020466634753,2,1,'2022-06-30 12:21:44','admin'),(1626,1542363020466634753,2,1,'2022-06-30 12:21:44','admin'),(1627,1542363022651867137,2,1,'2022-06-30 12:21:44','admin'),(1628,1542363022651867137,1,1,'2022-06-30 12:21:44','admin'),(1629,1542363029203369986,2,1,'2022-06-30 12:21:44','admin'),(1630,1542363029203369986,2,1,'2022-06-30 12:21:44','admin'),(1631,1542363029203369986,2,1,'2022-06-30 12:21:44','admin'),(1632,1542363029203369986,2,1,'2022-06-30 12:21:44','admin'),(1633,1542363029203369986,1,1,'2022-06-30 12:21:44','admin'),(1634,1542363029203369986,1,1,'2022-06-30 12:21:44','admin'),(1635,1542363029203369986,1,1,'2022-06-30 12:21:44','admin'),(1636,1542363029203369986,1,1,'2022-06-30 12:21:44','admin'),(1637,1542363056294379522,2,1,'2022-06-30 12:21:44','admin'),(1638,1542363056294379522,2,1,'2022-06-30 12:21:44','admin'),(1639,1542363058357977090,2,1,'2022-06-30 12:21:44','admin'),(1640,1542363061012971521,2,1,'2022-06-30 12:21:44','admin'),(1641,1542363061012971521,2,1,'2022-06-30 12:21:44','admin'),(1642,1542363063525359618,2,1,'2022-06-30 12:21:44','admin'),(1643,1542363063525359618,2,1,'2022-06-30 12:21:44','admin'),(1644,1542363066046136322,2,1,'2022-06-30 12:21:44','admin'),(1645,1542363066046136322,2,1,'2022-06-30 12:21:44','admin'),(1646,1542363068231368705,2,1,'2022-06-30 12:21:44','admin'),(1647,1542363068231368705,2,1,'2022-06-30 12:21:44','admin'),(1648,1542363068231368705,2,1,'2022-06-30 12:21:44','admin'),(1649,1542363068231368705,2,1,'2022-06-30 12:21:44','admin'),(1650,1542363068231368705,1,1,'2022-06-30 12:21:44','admin'),(1651,1542363068231368705,1,1,'2022-06-30 12:21:44','admin'),(1652,1542363068231368705,1,1,'2022-06-30 12:21:44','admin'),(1653,1542363068231368705,1,1,'2022-06-30 12:21:44','admin'),(1654,1542363078985564162,2,1,'2022-06-30 12:21:44','admin'),(1655,1542363078985564162,2,1,'2022-06-30 12:21:44','admin'),(1656,1542363078985564162,1,1,'2022-06-30 12:21:44','admin'),(1657,1542363078985564162,1,1,'2022-06-30 12:21:44','admin'),(1658,1542363093791457282,2,1,'2022-06-30 12:21:44','admin'),(1659,1542363093791457282,1,1,'2022-06-30 12:21:44','admin'),(1660,1542363102352031745,2,1,'2022-06-30 12:21:44','admin'),(1661,1542363102352031745,2,1,'2022-06-30 12:21:44','admin'),(1662,1542363104746979329,2,1,'2022-06-30 12:21:44','admin'),(1663,1542363104746979329,2,1,'2022-06-30 12:21:44','admin'),(1664,1542363104746979329,1,1,'2022-06-30 12:21:44','admin'),(1665,1542363104746979329,1,1,'2022-06-30 12:21:44','admin'),(1666,1542363119561261058,2,1,'2022-06-30 12:21:44','admin'),(1667,1542363119561261058,2,1,'2022-06-30 12:21:44','admin'),(1668,1542363119561261058,1,1,'2022-06-30 12:21:44','admin'),(1669,1542363119561261058,1,1,'2022-06-30 12:21:44','admin'),(1670,1542363182178025473,1,1,'2022-06-30 12:23:32','admin'),(1671,1542364965902348289,1,1,'2022-06-30 12:30:38','admin'),(1672,1542368387808432129,1,1,'2022-06-30 12:44:14','admin'),(1673,1542368774229659649,1,1,'2022-06-30 12:45:46','admin'),(1674,1542369498929893377,1,1,'2022-06-30 12:48:38','admin'),(1675,1549809498728640514,1,1,'2022-07-21 01:32:33','admin'),(1676,1551568359852556290,1,1,'2022-07-25 22:01:38','admin'),(1677,1551568359881916418,1,1,'2022-07-25 22:01:38','admin'),(1678,1551568359898693634,1,1,'2022-07-25 22:01:38','admin'),(1679,1551568359923859458,1,1,'2022-07-25 22:01:38','admin'),(1680,1551569814969860098,1,1,'2022-07-25 22:07:25','admin'),(1681,1551569814974054402,1,1,'2022-07-25 22:07:25','admin'),(1682,1551569814982443010,1,1,'2022-07-25 22:07:25','admin'),(1683,1551864661247074305,1,1,'2022-07-26 17:39:02','admin'),(1684,1551866021774434306,1,1,'2022-07-26 17:44:26','admin'),(1685,1551868749074440194,1,1,'2022-07-26 17:55:16','admin'),(1686,1551871207645421570,1,1,'2022-07-26 18:05:02','admin'),(1687,1551871952063078402,1,1,'2022-07-26 18:08:00','admin'),(1688,1552098440775491585,1,1,'2022-07-27 09:07:59','admin'),(1689,1552103125856837634,1,1,'2022-07-27 09:26:36','admin'),(1690,1552561612575903746,1,1,'2022-07-28 15:48:28',NULL),(1691,1552561896937132033,1,1,'2022-07-28 15:49:36',NULL),(1692,1553979122865098753,1,1,'2022-08-01 13:41:09',NULL),(1693,1553991849155186689,1,1,'2022-08-01 14:31:43',NULL),(1694,1555388367170945025,1,1,'2022-08-05 11:00:59','admin'),(1695,1555388367204499457,1,1,'2022-08-05 11:00:59','admin'),(1696,1555401408160440322,1,1,'2022-08-05 11:52:48','admin'),(1697,1555405987308630018,1,1,'2022-08-05 12:11:00','admin'),(1698,1555406950912225281,1,1,'2022-08-05 12:14:36','admin'),(1699,1555407956446277634,1,1,'2022-08-05 12:18:49','admin'),(1700,1555409644259274753,1,1,'2022-08-05 12:25:31','admin'),(1701,1555415533724778497,1,1,'2022-08-05 12:48:56','admin'),(1702,1555415918388592642,1,1,'2022-08-05 12:50:27','admin'),(1703,1555430189466001410,1,1,'2022-08-05 13:47:10','admin'),(1704,1555434572069171202,1,1,'2022-08-05 14:04:35','admin'),(1705,1555435343909187585,1,1,'2022-08-05 14:07:39','admin'),(1706,1555436404912910338,1,1,'2022-08-05 14:11:52','admin'),(1707,1555438068751384577,1,1,'2022-08-05 14:18:28','admin'),(1708,1555468109874860034,1,1,'2022-08-05 16:17:51','admin'),(1709,1556879421476937729,1,1,'2022-08-09 13:45:54',NULL),(1710,1559739544826241026,1,1,'2022-08-17 11:11:01','admin'),(1711,1559742076340363265,1,1,'2022-08-17 11:21:04','admin'),(1712,1560193872095567873,1,1,'2022-08-18 17:16:21','admin'),(1713,1561601614740631553,1,1,'2022-08-22 14:30:12','admin'),(1714,1561628088499638273,1,1,'2022-08-22 16:15:24','admin'),(1715,1561895042837880834,1,1,'2022-08-23 09:56:11','admin'),(1716,1562333277158334465,1,1,'2022-08-24 14:57:34','admin'),(1717,1562333279276457986,1,1,'2022-08-24 14:57:34','admin'),(1718,1562333869570220034,1,1,'2022-08-24 14:59:55','admin'),(1719,1562335439334629377,1,1,'2022-08-24 15:06:10','admin'),(1720,1562335441389838337,1,1,'2022-08-24 15:06:10','admin'),(1721,1562335443512156162,1,1,'2022-08-24 15:06:10','admin'),(1722,1562335445697388545,1,1,'2022-08-24 15:06:10','admin'),(1723,1562335447798734850,1,1,'2022-08-24 15:06:10','admin'),(1724,1562335449820389377,1,1,'2022-08-24 15:06:10','admin'),(1725,1562335451657494530,1,1,'2022-08-24 15:06:10','admin'),(1726,1562335453507182594,1,1,'2022-08-24 15:06:10','admin'),(1727,1562335455558197250,1,1,'2022-08-24 15:06:10','admin'),(1728,1562335457433051137,1,1,'2022-08-24 15:06:10','admin'),(1729,1562336504469741569,1,1,'2022-08-24 15:10:24','admin'),(1730,1562336519464378369,1,1,'2022-08-24 15:10:24','admin'),(1731,1562336529685897217,1,1,'2022-08-24 15:10:24','admin'),(1732,1562336535641808897,1,1,'2022-08-24 15:10:24','admin'),(1733,1562336576393666562,1,1,'2022-08-24 15:10:24','admin'),(1734,1562336583519789058,1,1,'2022-08-24 15:10:24','admin'),(1735,1562336597335826434,1,1,'2022-08-24 15:10:24','admin'),(1736,1562348056577007617,1,1,'2022-08-24 15:56:18','admin'),(1737,1562348066605588481,1,1,'2022-08-24 15:56:18','admin'),(1738,1562350734665277442,1,1,'2022-08-24 16:06:56','admin'),(1739,1562350751916449794,1,1,'2022-08-24 16:06:56','admin'),(1740,1562350763354316801,1,1,'2022-08-24 16:06:56','admin'),(1741,1562350769457029122,1,1,'2022-08-24 16:06:56','admin'),(1742,1562350795784675330,1,1,'2022-08-24 16:06:56','admin'),(1743,1562350806215909378,1,1,'2022-08-24 16:06:56','admin'),(1744,1562350847072624641,1,1,'2022-08-24 16:06:56','admin'),(1745,1562615861783519233,1,1,'2022-08-25 09:40:28','admin'),(1746,1562615861787713538,1,1,'2022-08-25 09:40:28','admin'),(1747,1562615861821267970,1,1,'2022-08-25 09:40:28','admin'),(1748,1562615861821267969,1,1,'2022-08-25 09:40:28','admin'),(1749,1562615861825462274,1,1,'2022-08-25 09:40:28','admin'),(1750,1562615861825462274,1,1,'2022-08-25 09:40:28','admin'),(1751,1562615861838045186,1,1,'2022-08-25 09:40:28','admin'),(1752,1562985818220355586,1,1,'2022-08-26 10:10:33','admin'),(1753,1562986210060623874,1,1,'2022-08-26 10:12:06','admin'),(1754,1562986210081595393,1,1,'2022-08-26 10:12:06','admin'),(1755,1562986210089984002,1,1,'2022-08-26 10:12:06','admin'),(1756,1562986210094178306,1,1,'2022-08-26 10:12:06','admin'),(1757,1562986210102566914,1,1,'2022-08-26 10:12:06','admin'),(1758,1562986210106761218,1,1,'2022-08-26 10:12:06','admin'),(1759,1562986210110955521,1,1,'2022-08-26 10:12:06','admin'),(1760,1564167317154840578,1,1,'2022-08-29 16:25:23','admin'),(1761,1564167321055543297,1,1,'2022-08-29 16:25:23','admin'),(1762,1564167330647916545,1,1,'2022-08-29 16:25:23','admin'),(1763,1564167980798590977,1,1,'2022-08-29 16:28:02','admin'),(1764,1564167984850288641,1,1,'2022-08-29 16:28:02','admin'),(1765,1564167994711097346,1,1,'2022-08-29 16:28:02','admin'),(1766,1564178340054171650,1,1,'2022-08-29 17:09:11','admin'),(1767,1564178344152006658,1,1,'2022-08-29 17:09:11','admin'),(1768,1564178355875086337,1,1,'2022-08-29 17:09:11','admin'),(1769,1564178365882695681,1,1,'2022-08-29 17:09:11','admin'),(1770,1635517748731834370,100,100,'2023-03-14 13:46:32','admin'),(1771,1635517751411994625,100,100,'2023-03-14 13:46:32','admin'),(1772,1635517754155069442,100,100,'2023-03-14 13:46:32','admin'),(1773,1635517756726177793,100,100,'2023-03-14 13:46:32','admin'),(1774,1635517759272120322,100,100,'2023-03-14 13:46:32','admin'),(1775,1635517761562210306,100,100,'2023-03-14 13:46:32','admin'),(1776,1635517764045238273,100,100,'2023-03-14 13:46:32','admin'),(1777,1635517766733787137,100,100,'2023-03-14 13:46:32','admin'),(1778,1635517769342644225,100,100,'2023-03-14 13:46:32','admin'),(1779,1635517771892781057,100,100,'2023-03-14 13:46:32','admin'),(1780,1635517992538337281,100,100,'2023-03-14 13:47:30','admin'),(1781,1635517995419824130,100,100,'2023-03-14 13:47:30','admin'),(1782,1635517998192259074,100,100,'2023-03-14 13:47:30','admin'),(1783,1635518001124077569,100,100,'2023-03-14 13:47:30','admin'),(1784,1635518004022341634,100,100,'2023-03-14 13:47:30','admin'),(1785,1635518006924800001,100,100,'2023-03-14 13:47:30','admin'),(1786,1635518009877590017,100,100,'2023-03-14 13:47:30','admin'),(1787,1635518012738105346,100,100,'2023-03-14 13:47:30','admin'),(1788,1635518015506345985,100,100,'2023-03-14 13:47:30','admin'),(1789,1635518018320723970,100,100,'2023-03-14 13:47:30','admin'),(1790,1635518427185672194,100,100,'2023-03-14 13:49:13','admin'),(1791,1635518430251708417,100,100,'2023-03-14 13:49:13','admin'),(1792,1635518434047553538,100,100,'2023-03-14 13:49:13','admin'),(1793,1635518437805649922,100,100,'2023-03-14 13:49:13','admin'),(1794,1635518441672798210,100,100,'2023-03-14 13:49:13','admin'),(1795,1635518444814331906,100,100,'2023-03-14 13:49:13','admin'),(1796,1635518447821647873,100,100,'2023-03-14 13:49:13','admin'),(1797,1635518450954792962,100,100,'2023-03-14 13:49:13','admin'),(1798,1635518454373150721,100,100,'2023-03-14 13:49:13','admin'),(1799,1635518458672312321,100,100,'2023-03-14 13:49:13','admin'),(1800,1635518855805792257,100,100,'2023-03-14 13:50:55','admin'),(1801,1635518858876022786,100,100,'2023-03-14 13:50:55','admin'),(1802,1635518861749121026,100,100,'2023-03-14 13:50:55','admin'),(1803,1635518867264630785,100,100,'2023-03-14 13:50:55','admin'),(1804,1635518870116757505,100,100,'2023-03-14 13:50:55','admin'),(1805,1635518872738197505,100,100,'2023-03-14 13:50:55','admin'),(1806,1635518875565158402,100,100,'2023-03-14 13:50:55','admin'),(1807,1635518877922357249,100,100,'2023-03-14 13:50:55','admin'),(1808,1635518880531214337,100,100,'2023-03-14 13:50:55','admin'),(1809,1635518883207180289,100,100,'2023-03-14 13:50:55','admin'),(1810,1635521707320143874,100,100,'2023-03-14 14:02:16','admin'),(1811,1635521710012887041,100,100,'2023-03-14 14:02:16','admin'),(1812,1635521712223285250,100,100,'2023-03-14 14:02:16','admin'),(1813,1635521714794393601,100,100,'2023-03-14 14:02:16','admin'),(1814,1635521717604577281,100,100,'2023-03-14 14:02:16','admin'),(1815,1635521720544784385,100,100,'2023-03-14 14:02:16','admin'),(1816,1635521725028495361,100,100,'2023-03-14 14:02:16','admin'),(1817,1635521727779958785,100,100,'2023-03-14 14:02:16','admin'),(1818,1635521730598531074,100,100,'2023-03-14 14:02:16','admin'),(1819,1635521733127696385,100,100,'2023-03-14 14:02:16','admin'),(1820,1635525014566547457,1,1,'2023-03-14 14:15:24','admin'),(1821,1635529659166830593,1,1,'2023-03-14 14:33:51','admin'),(1822,1635529664606842881,1,1,'2023-03-14 14:33:51','admin'),(1823,1635529686152982530,1,1,'2023-03-14 14:33:51','admin'),(1824,1635533547446022145,1,1,'2023-03-14 14:49:18','admin'),(1825,1635533550231040002,1,1,'2023-03-14 14:49:18','admin'),(1826,1635533552512741378,1,1,'2023-03-14 14:49:18','admin'),(1827,1635533554878328833,1,1,'2023-03-14 14:49:18','admin'),(1828,1635533675070304258,100,100,'2023-03-14 14:49:49','admin'),(1829,1635533677800796162,100,100,'2023-03-14 14:49:49','admin'),(1830,1635533680497733633,100,100,'2023-03-14 14:49:49','admin'),(1831,1635533683119173633,100,100,'2023-03-14 14:49:49','admin'),(1832,1635536760807174146,100,100,'2023-03-14 15:02:05','admin'),(1833,1635536763533471745,100,100,'2023-03-14 15:02:05','admin'),(1834,1635536766331072514,100,100,'2023-03-14 15:02:05','admin'),(1835,1635536769283862529,100,100,'2023-03-14 15:02:05','admin'),(1836,1635536772018548738,100,100,'2023-03-14 15:02:05','admin'),(1837,1635536774761623554,100,100,'2023-03-14 15:02:05','admin'),(1838,1635536777366286337,100,100,'2023-03-14 15:02:05','admin'),(1839,1635536779635404801,100,100,'2023-03-14 15:02:05','admin'),(1840,1635536782177153026,100,100,'2023-03-14 15:02:05','admin'),(1841,1635536784861507585,100,100,'2023-03-14 15:02:05','admin'),(1842,1635536787298398210,100,100,'2023-03-14 15:02:05','admin'),(1843,1635536789584293889,100,100,'2023-03-14 15:02:05','admin'),(1844,1635536792268648450,100,100,'2023-03-14 15:02:05','admin'),(1845,1635536795007528962,100,100,'2023-03-14 15:02:05','admin'),(1846,1635536797427642369,100,100,'2023-03-14 15:02:05','admin'),(1847,1635536800116191234,100,100,'2023-03-14 15:02:05','admin'),(1848,1635536802725048322,100,100,'2023-03-14 15:02:05','admin'),(1849,1635536805459734530,100,100,'2023-03-14 15:02:05','admin'),(1850,1635536808391553025,100,100,'2023-03-14 15:02:05','admin'),(1851,1635536811205931009,100,100,'2023-03-14 15:02:05','admin'),(1852,1635536813810593793,100,100,'2023-03-14 15:02:05','admin'),(1853,1635536816423645186,100,100,'2023-03-14 15:02:05','admin'),(1854,1635536819217051650,100,100,'2023-03-14 15:02:05','admin'),(1855,1635536822673158145,100,100,'2023-03-14 15:02:05','admin'),(1856,1635536826393505794,100,100,'2023-03-14 15:02:05','admin'),(1857,1635536829644091394,100,100,'2023-03-14 15:02:05','admin'),(1858,1635536833783869441,100,100,'2023-03-14 15:02:05','admin'),(1859,1635536836669550593,100,100,'2023-03-14 15:02:05','admin'),(1860,1635536839790112770,100,100,'2023-03-14 15:02:05','admin'),(1861,1635536842663211009,100,100,'2023-03-14 15:02:05','admin'),(1862,1635536845578252289,100,100,'2023-03-14 15:02:05','admin'),(1863,1635536848434573314,100,100,'2023-03-14 15:02:05','admin'),(1864,1635536851492220929,100,100,'2023-03-14 15:02:05','admin'),(1865,1635536854398873601,100,100,'2023-03-14 15:02:05','admin'),(1866,1635536857271971841,100,100,'2023-03-14 15:02:05','admin'),(1867,1635536860136681473,100,100,'2023-03-14 15:02:05','admin'),(1868,1635536863013974017,100,100,'2023-03-14 15:02:05','admin'),(1869,1635536865983541250,100,100,'2023-03-14 15:02:05','admin'),(1870,1635536868844056577,100,100,'2023-03-14 15:02:05','admin'),(1871,1635537957228195841,100,100,'2023-03-14 15:06:50','admin'),(1872,1635537959920939009,100,100,'2023-03-14 15:06:50','admin'),(1873,1635537962538184706,100,100,'2023-03-14 15:06:50','admin'),(1874,1635537964773748738,100,100,'2023-03-14 15:06:50','admin'),(1875,1635537967328079873,100,100,'2023-03-14 15:06:50','admin'),(1876,1635537969869828098,100,100,'2023-03-14 15:06:50','admin'),(1877,1635537972545794049,100,100,'2023-03-14 15:06:50','admin'),(1878,1635537975427280897,100,100,'2023-03-14 15:06:50','admin'),(1879,1635537978237464577,100,100,'2023-03-14 15:06:50','admin'),(1880,1635537980921819138,100,100,'2023-03-14 15:06:50','admin'),(1881,1635537983601979393,100,100,'2023-03-14 15:06:50','admin'),(1882,1635537986277945345,100,100,'2023-03-14 15:06:50','admin'),(1883,1635537988819693570,100,100,'2023-03-14 15:06:50','admin'),(1884,1635537991378219010,100,100,'2023-03-14 15:06:50','admin'),(1885,1635537994721079298,100,100,'2023-03-14 15:06:50','admin'),(1886,1635537997464154113,100,100,'2023-03-14 15:06:50','admin'),(1887,1635538000345640962,100,100,'2023-03-14 15:06:50','admin'),(1888,1635538003336179713,100,100,'2023-03-14 15:06:50','admin'),(1889,1635538005915676674,100,100,'2023-03-14 15:06:50','admin'),(1890,1635538008545505281,100,100,'2023-03-14 15:06:50','admin'),(1891,1635538011045310466,100,100,'2023-03-14 15:06:50','admin'),(1892,1635538013754830849,100,100,'2023-03-14 15:06:50','admin'),(1893,1635538016867004418,100,100,'2023-03-14 15:06:50','admin'),(1894,1635538019870126081,100,100,'2023-03-14 15:06:50','admin'),(1895,1635538022713864193,100,100,'2023-03-14 15:06:50','admin'),(1896,1635538025381441538,100,100,'2023-03-14 15:06:50','admin'),(1897,1635538217090494465,1,1,'2023-03-14 15:07:52','admin'),(1898,1635538243892097026,1,1,'2023-03-14 15:07:52','admin'),(1899,1635538254600155138,1,1,'2023-03-14 15:07:52','admin'),(1900,1635538260098887681,1,1,'2023-03-14 15:07:52','admin'),(1901,1635538268751736834,1,1,'2023-03-14 15:07:52','admin'),(1902,1635538277517832193,1,1,'2023-03-14 15:07:52','admin'),(1903,1635538295855329282,1,1,'2023-03-14 15:07:52','admin'),(1904,1635538306987012098,1,1,'2023-03-14 15:07:52','admin'),(1905,1635539309505359873,1,1,'2023-03-14 15:12:12','admin'),(1906,1635539344536186882,1,1,'2023-03-14 15:12:12','admin'),(1907,1635539355848224769,1,1,'2023-03-14 15:12:12','admin'),(1908,1635539361690890242,1,1,'2023-03-14 15:12:12','admin'),(1909,1635539374009561089,1,1,'2023-03-14 15:12:12','admin'),(1910,1635539382679187457,1,1,'2023-03-14 15:12:12','admin'),(1911,1635539616650047489,100,100,'2023-03-14 15:13:25','admin'),(1912,1635540359931047937,100,100,'2023-03-14 15:16:23','admin'),(1913,1635540362909003777,100,100,'2023-03-14 15:16:23','admin'),(1914,1635540366755180546,100,100,'2023-03-14 15:16:23','admin'),(1915,1635540457096294402,1,1,'2023-03-14 15:16:46','admin'),(1916,1635540459893895170,1,1,'2023-03-14 15:16:46','admin'),(1917,1635540462825713665,1,1,'2023-03-14 15:16:46','admin'),(1918,1635540465656868866,1,1,'2023-03-14 15:16:46','admin'),(1919,1635540467972124673,1,1,'2023-03-14 15:16:46','admin'),(1920,1635540470534844418,1,1,'2023-03-14 15:16:46','admin'),(1921,1635540473277919233,1,1,'2023-03-14 15:16:46','admin'),(1922,1635540476276846593,1,1,'2023-03-14 15:16:46','admin'),(1923,1635540479338688513,1,1,'2023-03-14 15:16:46','admin'),(1924,1635540482098540546,1,1,'2023-03-14 15:16:46','admin'),(1925,1635540673203613698,100,100,'2023-03-14 15:17:37','admin'),(1926,1635540676022185986,100,100,'2023-03-14 15:17:37','admin'),(1927,1635540678844952577,100,100,'2023-03-14 15:17:37','admin'),(1928,1635540681533501441,100,100,'2023-03-14 15:17:37','admin'),(1929,1635540683995557890,100,100,'2023-03-14 15:17:37','admin'),(1930,1635540686742827010,100,100,'2023-03-14 15:17:37','admin'),(1931,1635540689506873346,100,100,'2023-03-14 15:17:37','admin'),(1932,1635540692275113986,100,100,'2023-03-14 15:17:37','admin'),(1933,1635540695374704642,100,100,'2023-03-14 15:17:37','admin'),(1934,1635540698600124418,100,100,'2023-03-14 15:17:37','admin'),(1935,1635540911779819522,100,100,'2023-03-14 15:18:34','admin'),(1936,1635540914392870914,100,100,'2023-03-14 15:18:34','admin'),(1937,1635540917026893826,100,100,'2023-03-14 15:18:34','admin'),(1938,1635540919488950274,100,100,'2023-03-14 15:18:34','admin'),(1939,1635540922089418753,100,100,'2023-03-14 15:18:34','admin'),(1940,1635540924782161921,100,100,'2023-03-14 15:18:34','admin'),(1941,1635540927487488002,100,100,'2023-03-14 15:18:34','admin'),(1942,1635540930104733697,100,100,'2023-03-14 15:18:34','admin'),(1943,1635540932390629377,100,100,'2023-03-14 15:18:34','admin'),(1944,1635540934626193410,100,100,'2023-03-14 15:18:34','admin'),(1945,1635542255026696193,100,100,'2023-03-14 15:23:54','admin'),(1946,1635542257908183041,100,100,'2023-03-14 15:23:54','admin'),(1947,1635542260974219265,100,100,'2023-03-14 15:23:54','admin'),(1948,1635542264078004225,100,100,'2023-03-14 15:23:54','admin'),(1949,1635542266594586625,100,100,'2023-03-14 15:23:54','admin'),(1950,1635542269329272833,100,100,'2023-03-14 15:23:54','admin'),(1951,1635542272454029313,100,100,'2023-03-14 15:23:54','admin'),(1952,1635542275574591489,100,100,'2023-03-14 15:23:54','admin'),(1953,1635542278384775169,100,100,'2023-03-14 15:23:54','admin'),(1954,1635542281895407617,100,100,'2023-03-14 15:23:54','admin'),(1955,1635542640806195201,100,100,'2023-03-14 15:25:26','admin'),(1956,1635542643360526338,100,100,'2023-03-14 15:25:26','admin'),(1957,1635542646489477121,100,100,'2023-03-14 15:25:26','admin'),(1958,1635542649249329153,100,100,'2023-03-14 15:25:26','admin'),(1959,1635542652072095745,100,100,'2023-03-14 15:25:26','admin'),(1960,1635542654995525633,100,100,'2023-03-14 15:25:26','admin'),(1961,1635542658623598594,100,100,'2023-03-14 15:25:26','admin'),(1962,1635542661295370242,100,100,'2023-03-14 15:25:26','admin'),(1963,1635542663983919106,100,100,'2023-03-14 15:25:26','admin'),(1964,1635542666802491393,100,100,'2023-03-14 15:25:26','admin'),(1965,1635816666694807554,100,100,'2023-03-15 09:34:17','admin'),(1966,1635817240215547905,100,100,'2023-03-15 09:36:36','admin'),(1967,1635817700745932802,100,100,'2023-03-15 09:38:26','admin'),(1968,1635818995456274434,100,100,'2023-03-15 09:43:35','admin'),(1969,1635819235882168321,100,100,'2023-03-15 09:44:32','admin'),(1970,1635819355474358273,100,100,'2023-03-15 09:45:00','admin'),(1971,1635819725982396417,100,100,'2023-03-15 09:46:29','admin'),(1972,1635876880819269634,100,100,'2023-03-15 13:33:35','admin'),(1973,1635877804551811073,100,100,'2023-03-15 13:37:16','admin'),(1974,1635878262431395841,100,100,'2023-03-15 13:39:04','admin'),(1975,1635878441897275394,100,100,'2023-03-15 13:39:48','admin'),(1976,1635879152043274242,100,100,'2023-03-15 13:42:32','admin'),(1977,1648934088171560961,1,1,'2023-04-20 14:18:17','admin'),(1978,1648944587940536322,100,100,'2023-04-20 15:00:00','admin'),(1979,1650323200879337474,100,100,'2023-04-24 10:18:07','admin'),(1980,1650323200879337473,100,100,'2023-04-24 10:18:07','admin');
/*!40000 ALTER TABLE `vuln_scan_host_plugin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_scan_host_service`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_host_service` (
  `id` varchar(64) NOT NULL,
  `scan_host` varchar(64) NOT NULL COMMENT '扫描目标',
  `plugin_id` bigint(20) unsigned NOT NULL COMMENT '插件ID',
  `plugin_family_id` bigint(20) unsigned NOT NULL COMMENT '插件分组ID',
  `scan_instance_id` varchar(64) NOT NULL COMMENT '扫描任务实例ID',
  `port` varchar(64) DEFAULT NULL COMMENT '服务端口',
  `protocol` varchar(64) DEFAULT NULL COMMENT '协议',
  `service` varchar(64) DEFAULT NULL COMMENT '服务',
  `version` varchar(64) DEFAULT NULL COMMENT '版本',
  `cpe` varchar(64) DEFAULT NULL COMMENT 'Common Platform Enumeration, 描述和识别企业计算资产中存在的应用程序',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `vuln_count` int(11) DEFAULT NULL COMMENT '漏洞数量',
  PRIMARY KEY (`id`),
  KEY `vuln_scan_host_service_host_index` (`scan_host`,`plugin_id`,`plugin_family_id`,`scan_instance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='漏洞数量';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_scan_host_service`
--

LOCK TABLES `vuln_scan_host_service` WRITE;
/*!40000 ALTER TABLE `vuln_scan_host_service` DISABLE KEYS */;
/*!40000 ALTER TABLE `vuln_scan_host_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_scan_plugin`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_plugin` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `plugin_family_id` bigint(20) unsigned NOT NULL COMMENT '插件分组ID',
  `plugin_code` varchar(256) NOT NULL COMMENT '插件编码',
  `plugin_name` varchar(256) NOT NULL COMMENT '插件名称',
  `plugin_remark` varchar(512) DEFAULT NULL COMMENT '插件描述',
  `plugin_priority` int(11) NOT NULL COMMENT '优先级, 0+',
  `sequence` int(11) NOT NULL COMMENT '排序序列',
  `metadata` tinyint(4) NOT NULL COMMENT '初始化数据',
  `status` tinyint(4) NOT NULL COMMENT '数据状态0, 1',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=65642 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_scan_plugin`
--

LOCK TABLES `vuln_scan_plugin` WRITE;
/*!40000 ALTER TABLE `vuln_scan_plugin` DISABLE KEYS */;
INSERT INTO `vuln_scan_plugin` VALUES (65637,1,'vulners','vulners','vulners',0,0,0,0,'2022-04-25 07:51:05','admin','admin','2022-04-25 07:51:23'),(65638,1,'http-vulners-regex.nse','http-vulners-regex','http-vulners-regex',1,1,0,1,'2022-04-25 07:51:23','admin','admin','2022-04-25 07:51:23'),(65639,100,'relation_analysis_software','relation_analysis_software','relation_analysis_software',0,0,0,0,'2023-03-03 07:51:23','admin','admin','2023-03-03 07:51:23'),(65640,65536,'nsfocus','nsfocus','nsfocus',0,0,0,0,'2022-04-25 07:51:05','admin','admin','2022-04-25 07:51:23'),(65641,65636,'das_ras','das_ras','das_ras',0,0,0,0,'2022-04-25 07:51:23','admin','admin','2022-04-25 07:51:23');
/*!40000 ALTER TABLE `vuln_scan_plugin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_scan_plugin_family`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_plugin_family` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `plugin_family_name` varchar(256) NOT NULL COMMENT '插件分组名称',
  `plugin_family_code` varchar(256) NOT NULL COMMENT '插件分组编码',
  `plugin_family_remark` varchar(512) DEFAULT NULL COMMENT '描述',
  `plugin_priority` int(11) NOT NULL COMMENT '优先级, 0+',
  `sequence` int(11) NOT NULL COMMENT '排序序列',
  `metadata` tinyint(4) NOT NULL COMMENT '初始化数据',
  `status` tinyint(4) NOT NULL COMMENT '数据状态0, 1',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=65642 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_scan_plugin_family`
--

LOCK TABLES `vuln_scan_plugin_family` WRITE;
/*!40000 ALTER TABLE `vuln_scan_plugin_family` DISABLE KEYS */;
INSERT INTO `vuln_scan_plugin_family` VALUES (65637,'vulners','nmap_vulners','nmap vulners scan',0,0,0,0,'2022-04-25 07:46:24','admin','admin','2022-04-25 07:51:23'),(65638,'vulscan','nmap_vulscan','nmap vulscan',0,0,0,0,'2022-04-25 07:46:24','admin','admin','2022-04-25 07:51:23'),(65639,'relation_analysis','relation_analysis','fingerprint analysis',0,0,0,0,'2023-03-03 07:46:24','admin','admin','2022-04-25 07:51:23'),(65640,'nsfocus','rent_nsfocus','nsfocus',0,0,0,0,'2022-04-25 07:46:24','admin','admin','2022-04-25 07:51:23'),(65641,'DBAPPSecurity','rent_dbapp_security','DBAPPSecurity',0,0,0,0,'2022-04-25 07:46:24','admin','admin','2022-04-25 07:51:23');
/*!40000 ALTER TABLE `vuln_scan_plugin_family` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_scan_policy`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_policy` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) unsigned DEFAULT NULL COMMENT '父ID',
  `policy_family` varchar(64) DEFAULT NULL COMMENT '策略分类',
  `policy_code` varchar(64) DEFAULT NULL COMMENT '策略编码',
  `policy_name` varchar(64) DEFAULT NULL COMMENT '策略名称',
  `policy_remark` varchar(64) DEFAULT NULL COMMENT '策略描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `policy_sequence` tinyint(4) DEFAULT '0' COMMENT 'sort',
  `policy_mode` tinyint(4) DEFAULT NULL COMMENT '策略模式1-only, 2-parallel',
  PRIMARY KEY (`id`),
  KEY `vuln_scan_policy_index` (`policy_code`,`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='sort';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_scan_policy`
--

LOCK TABLES `vuln_scan_policy` WRITE;
/*!40000 ALTER TABLE `vuln_scan_policy` DISABLE KEYS */;
INSERT INTO `vuln_scan_policy` VALUES (5,0,'vuln_verify','vuln_validation','插件扫描','漏洞验证扫描','2022-04-25 01:50:24','admin','admin','2022-04-25 01:50:24',1,1),(6,0,'vuln_verify','vuln_poc','POC插件','POC扫描','2022-04-25 01:50:24','admin','admin','2022-04-25 01:50:24',2,1),(7,0,'vuln_verify','vuln_relation','关联分析','关联分析','2022-04-25 01:50:24','admin','admin','2022-04-25 01:50:24',3,1),(8,0,'vuln_verify','vuln_cwe','漏洞类型','漏洞类型','2022-04-25 01:50:24','admin','admin','2022-04-25 01:50:24',4,1);
/*!40000 ALTER TABLE `vuln_scan_policy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_scan_policy_plugin`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_policy_plugin` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `policy_id` bigint(20) unsigned DEFAULT NULL COMMENT '策略ID',
  `plugin_id` bigint(20) unsigned DEFAULT NULL COMMENT '插件ID',
  `plugin_family_id` bigint(20) unsigned DEFAULT NULL COMMENT '插件分组ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=65642 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vuln_scan_policy_plugin`
--

LOCK TABLES `vuln_scan_policy_plugin` WRITE;
/*!40000 ALTER TABLE `vuln_scan_policy_plugin` DISABLE KEYS */;
INSERT INTO `vuln_scan_policy_plugin` VALUES (65637,1,1,1,'2022-04-27 06:49:28','admin','admin','2022-04-27 06:49:28'),(65638,1,2,1,'2022-04-27 06:49:28','admin','admin','2022-04-27 06:49:28'),(65639,3,100,100,'2022-04-27 06:49:28','admin','admin','2023-03-03 06:49:28'),(65640,2,65536,65536,'2022-04-27 06:49:28','admin','admin','2022-04-27 06:49:28'),(65641,2,65636,65636,'2022-04-27 06:49:28','admin','admin','2022-04-27 06:49:28');
/*!40000 ALTER TABLE `vuln_scan_policy_plugin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vuln_scan_result`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_scan_result` (
  `id` varchar(64) NOT NULL,
  `scan_host` varchar(64) NOT NULL COMMENT '扫描目标',
  `plugin_id` bigint(20) unsigned NOT NULL COMMENT '插件ID',
  `plugin_family_id` bigint(20) unsigned NOT NULL COMMENT '插件分组ID',
  `scan_instance_id` varchar(64) NOT NULL COMMENT '扫描任务实例ID',
  `host_service_id` varchar(64) NOT NULL COMMENT '服务ID',
  `vuln_cve` varchar(64) DEFAULT NULL COMMENT '漏洞CVE编号',
  `vuln_identity` varchar(64) DEFAULT NULL COMMENT '漏洞标识',
  `vuln_name` varchar(64) DEFAULT NULL COMMENT '漏洞名称',
  `vuln_severity` varchar(64) DEFAULT NULL COMMENT '得分',
  `vuln_exploit` varchar(64) DEFAULT NULL COMMENT '漏洞利用',
  `vuln_remark` varchar(64) DEFAULT NULL COMMENT '备注',
  `vuln_solution` varchar(64) DEFAULT NULL COMMENT '漏洞建议',
  `vuln_output` varchar(64) DEFAULT NULL COMMENT '漏洞原串',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user` varchar(256) DEFAULT NULL COMMENT '操作人',
  PRIMARY KEY (`id`),
  KEY `vuln_scan_result_host_index` (`scan_host`,`plugin_id`,`plugin_family_id`,`scan_instance_id`,`host_service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vuln_verification_library`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `vuln_verification_library` (
  `id` bigint(20) NOT NULL,
  `file_path` varchar(2048) DEFAULT NULL COMMENT '文件路径',
  `exploit_type` varchar(255) DEFAULT NULL COMMENT '类型',
  `exploit_platform` varchar(255) DEFAULT NULL COMMENT '平台',
  `exploit_port` varchar(255) DEFAULT NULL COMMENT '端口',
  `vuln_cve_num` varchar(255) DEFAULT NULL COMMENT 'cve编号',
  `vuln_type` varchar(255) DEFAULT NULL COMMENT '漏洞类型',
  `vuln_type_id` int(11) DEFAULT NULL COMMENT '漏洞类型id',
  `vuln_hazard_level` varchar(255) DEFAULT NULL COMMENT '漏洞危害级别',
  `description` varchar(10240) DEFAULT NULL COMMENT '描述',
  `create_user` varchar(256) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_user` varchar(256) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `data_version` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;


/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-07-24 10:51:30
