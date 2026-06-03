/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.28(secure)
 Source Server Type    : MySQL
 Source Server Version : 80033
 Source Host           : 172.16.3.28:3306
 Source Schema         : vuln_model

 Target Server Type    : MySQL
 Target Server Version : 80033
 File Encoding         : 65001

 Date: 08/11/2023 20:25:51
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for approve_type_role
-- ----------------------------

CREATE TABLE IF NOT EXISTS `approve_type_role`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `event_type` int(0) NULL DEFAULT NULL COMMENT '事件类型',
  `event_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '事件名称',
  `role_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '角色ID',
  `role_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '角色名称',
  `remarks` varchar(4096) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;


-- ----------------------------
-- Table structure for databasechangelog
-- ----------------------------

CREATE TABLE IF NOT EXISTS `databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of databasechangelog
-- ----------------------------
INSERT INTO `databasechangelog` VALUES ('2020-03-22-vuln_task', 'other', 'vuln_task.groovy', '2021-01-27 09:29:40', 7, 'EXECUTED', NULL, 'createTable tableName=vuln_task', '', NULL, '3.8.0', NULL, NULL, '1739745537');
INSERT INTO `databasechangelog` VALUES ('2020-12-04-create-table-scanner', 'other', 'scanner.groovy', '2021-02-01 05:41:42', 8, 'EXECUTED', '8:bc4c5051b9e08a3db3cc8c0e695732a4', 'createTable tableName=scanner', '漏洞扫描器', NULL, '3.8.0', NULL, NULL, '2158061125');
INSERT INTO `databasechangelog` VALUES ('2021-01-20-create-table-scanner-authorized-person', 'other', 'scanner_authorized_person.groovy', '2021-02-01 05:41:42', 9, 'EXECUTED', '8:a493f194193fe6f9a3ae61967fd83af1', 'createTable tableName=scanner_authorized_person', '授权使用人信息', NULL, '3.8.0', NULL, NULL, '2158062757');
INSERT INTO `databasechangelog` VALUES ('2021-01-20-create-table-scanner-classify', 'other', 'scanner_classify.groovy', '2021-02-01 05:41:42', 10, 'EXECUTED', '8:1d25430e763d9c8036d5a503d0bb834f', 'createTable tableName=scanner_classify', '漏洞扫描器分类', NULL, '3.8.0', NULL, NULL, '2158063019');
INSERT INTO `databasechangelog` VALUES ('2021-01-20-create-table-scanner-task', 'other', 'scanner_task.groovy', '2021-02-01 05:41:43', 11, 'EXECUTED', '8:f599f14d189709b2484a6913f9cfb890', 'createTable tableName=scanner_task', '扫描计划基础表', NULL, '3.8.0', NULL, NULL, '2158063293');
INSERT INTO `databasechangelog` VALUES ('2021-01-20-create-table-scanner-task-lm', 'other', 'scanner_task_lm.groovy', '2021-02-01 05:41:43', 12, 'EXECUTED', '8:c262af6fcdf99b876b7a30a2351f88ec', 'createTable tableName=scanner_task_lm', '扫描计划扩展表-绿盟', NULL, '3.8.0', NULL, NULL, '2158063762');
INSERT INTO `databasechangelog` VALUES ('2021-01-20-create-table-scanner-task-survey', 'other', 'scanner_task_survey.groovy', '2021-02-01 05:41:43', 13, 'EXECUTED', '8:b21f5f070a627e3c639bedcebbad071b', 'createTable tableName=scanner_task_survey', '扫描计划实例表', NULL, '3.8.0', NULL, NULL, '2158063960');
INSERT INTO `databasechangelog` VALUES ('2021-03-01-create-table-scanner_pattern', 'other', 'scanner_pattern.groovy', '2021-03-01 09:07:39', 14, 'EXECUTED', NULL, 'createTable tableName=scanner_pattern', '扫描模式类型表', NULL, '3.8.0', NULL, NULL, '4589657710');
INSERT INTO `databasechangelog` VALUES ('2021-03-02-create-table-scanner-task-lm-pwd', 'other', 'scanner_task_lm_pwd.groovy', '2021-03-03 08:11:59', 15, 'EXECUTED', '8:98ed710960cbf442fa8e33ca099fe81e', 'createTable tableName=scanner_task_lm_pwd', '同步LM弱口令信息表', NULL, '3.8.0', NULL, NULL, '4759115195');
INSERT INTO `databasechangelog` VALUES ('2020-12-04-create-table-scanner-task-survey-scanner', 'other', 'scanner_task_survey_scanner.groovy', '2021-08-18 01:58:03', 16, 'EXECUTED', '8:c8309a5cfbd8561695052f285ecfcdc8', 'createTable tableName=scanner_task_survey_scanner', '计划实例所使用的扫描器', NULL, '3.8.0', NULL, NULL, '9251874908');
INSERT INTO `databasechangelog` VALUES ('2022-07-06-create-table-approve_type_role', 'fy', 'approve_type_role.groovy', '2022-07-06 08:47:24', 17, 'EXECUTED', '8:31fbcef219d125b14a37097ee9b2e4af', 'createTable tableName=approve_type_role', '审批事件类型与角色关系表', NULL, '3.8.9', NULL, NULL, '7097241394');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_record', 'yc', 'vul_record.groovy', '2023-04-14 02:16:11', 18, 'EXECUTED', '8:bf4eb319d8bf25b8e074cc661c5119ba', 'createTable tableName=vul_record', '', NULL, '3.8.9', NULL, NULL, '1438610234');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_record_detail', 'yc', 'vul_record_.groovy', '2023-04-14 02:16:11', 19, 'EXECUTED', '8:5bf1a1c856f08e41be39eecd99c7af3b', 'createTable tableName=vul_record_detail', '', NULL, '3.8.9', NULL, NULL, '1438610600');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_record_host', 'yc', 'vul_record_host.groovy', '2023-04-14 02:16:11', 20, 'EXECUTED', '8:daf94e6dd0d61a2dd5fe6f9ff287031b', 'createTable tableName=vul_record_host', '', NULL, '3.8.9', NULL, NULL, '1438610846');
INSERT INTO `databasechangelog` VALUES ('2023-4-11-create-table-vul_record_notes', 'yc', 'vul_record_notes.groovy', '2023-04-14 02:16:11', 21, 'EXECUTED', '8:1f6de046d8c66a9a0f6b1c458ddcc2cb', 'createTable tableName=vul_record_notes', '', NULL, '3.8.9', NULL, NULL, '1438611017');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_record_slave', 'yc', 'vul_record_slave.groovy', '2023-04-14 02:16:11', 22, 'EXECUTED', '8:0f9c3f9d735bdc9415cb1a2b30e6bc62', 'createTable tableName=vul_record_slave', '', NULL, '3.8.9', NULL, NULL, '1438611155');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_lifecycle', 'mady', 'vul_lifecycle.groovy', '2023-04-25 06:33:27', 23, 'EXECUTED', '8:7abb5f454f770a650d13321099d75a17', 'createTable tableName=vul_lifecycle', '', NULL, '3.8.9', NULL, NULL, '2404407204');
INSERT INTO `databasechangelog` VALUES ('2023-5-15-create-table-vul_list', 'yc', 'vul_list.groovy', '2023-05-16 03:35:04', 24, 'EXECUTED', '8:56476f87231e74913265b3323f659d53', 'createTable tableName=vul_list', '', NULL, '3.8.9', NULL, NULL, '4208105063');
INSERT INTO `databasechangelog` VALUES ('add-unique-constraint-vul_list-vul_cve', 'yc', 'vul_list.groovy', '2023-05-16 03:35:04', 25, 'EXECUTED', '8:a229c9a9d57f8df869c0c8f427e5efa1', 'addUniqueConstraint constraintName=unique-vul_list-vul_cve, tableName=vul_list', '', NULL, '3.8.9', NULL, NULL, '4208105063');
INSERT INTO `databasechangelog` VALUES ('add-unique-constraint-vul_list-vul_id', 'yc', 'vul_list.groovy', '2023-05-16 04:13:41', 26, 'EXECUTED', '8:0cd9aea9ad2bae1a29749cd8e830ddaa', 'addUniqueConstraint constraintName=unique-vul_list-vul_id, tableName=vul_list', '', NULL, '3.8.9', NULL, NULL, '4210421222');
INSERT INTO `databasechangelog` VALUES ('2023-05-29-penetration_test', 'tangfx@mvtech.com.cn', 'penetration_test.groovy', '2023-06-12 06:48:33', 27, 'EXECUTED', '8:341d91e110d9eda45537013293cb28d8', 'createTable tableName=penetration_test', '创建渗透测试表', NULL, '3.8.9', NULL, NULL, '6552513419');
INSERT INTO `databasechangelog` VALUES ('2023-5-17-create-table-vul_process', 'yc', 'vul_process.groovy', '2023-06-26 06:41:33', 28, 'EXECUTED', NULL, 'createTable tableName=vul_process', '', NULL, '3.8.9', NULL, NULL, '7761693627');
INSERT INTO `databasechangelog` VALUES ('2023-06-28-vul_record-add-column', 'yec', 'vul_record.groovy', '2023-06-28 14:28:04', 29, 'EXECUTED', '8:cc19527f05949a9a3762bab6ba219f43', 'addColumn tableName=vul_record', '', NULL, '3.8.9', NULL, NULL, '7962483490');
INSERT INTO `databasechangelog` VALUES ('2023-05-29-penetration_test_file', 'tangfx@mvtech.com.cn', 'penetration_test.groovy', '2023-07-07 03:05:06', 30, 'EXECUTED', NULL, 'createTable tableName=penetration_test_file', '创建渗透测试表', NULL, '3.8.9', NULL, NULL, '8699105125');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_scan_task', 'mady', 'vul_scan_task.groovy', '2023-09-18 15:47:05', 31, 'EXECUTED', '8:fa94354f9f12725437bd7f0268eee70c', 'createTable tableName=vul_rectification_task', '', NULL, '3.8.9', NULL, NULL, '5023224749');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_system', 'mady', 'vul_system.groovy', '2023-09-18 15:47:05', 32, 'EXECUTED', '8:f23c91c6bed7c2f46503f7ef1613e09f', 'createTable tableName=vul_system', '', NULL, '3.8.9', NULL, NULL, '5023225010');
INSERT INTO `databasechangelog` VALUES ('2023-3-17-create-table-vul_scan_task_file', 'mady', 'vul_scan_task_file.groovy', '2023-09-18 18:01:00', 33, 'EXECUTED', NULL, 'createTable tableName=vul_scan_task_file', '', NULL, '3.8.9', NULL, NULL, '5031259501');
INSERT INTO `databasechangelog` VALUES ('2023-9-20-create-table-vul_scan_task_instance', 'mady', 'vul_scan_task_instance.groovy', '2023-09-20 19:26:31', 34, 'EXECUTED', '8:1f915c2e256d7266eac064035e4b970d', 'createTable tableName=vul_scan_task_instance', '', NULL, '3.8.9', NULL, NULL, '5209189773');
INSERT INTO `databasechangelog` VALUES ('2023-10-25-add-column-table-vul_scan_task', 'Done', 'vul_scan_task.groovy', '2023-11-01 17:22:53', 35, 'EXECUTED', '8:aa6c583bb0cc053fbfe55a002a9b384e', 'addColumn tableName=vul_scan_task', '增加字段【target_type】', NULL, '3.8.9', NULL, NULL, '8830572250');

-- ----------------------------
-- Table structure for databasechangeloglock
-- ----------------------------

CREATE TABLE IF NOT EXISTS `databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for penetration_test
-- ----------------------------

CREATE TABLE IF NOT EXISTS `penetration_test`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `report_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '报告名称',
  `internet_login` smallint(0) NULL DEFAULT NULL COMMENT '是否外网登录',
  `ip` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ip',
  `port` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '端口 多个端口,分割',
  `system_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '系统名称',
  `system_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '系统类型0:WEB系统、1:APP、3:小程序、4:其他',
  `domain_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '域名',
  `asset_group_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '业务系统id',
  `asset_group_name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '业务系统名称',
  `asset_org` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '组织机构id',
  `asset_org_name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '组织机构名称',
  `test_account` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试账号',
  `test_time` datetime(0) NULL DEFAULT NULL COMMENT '测试时间',
  `tester` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试人员',
  `tester_tel` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试人员联系方式',
  `vuln_num` int(0) NULL DEFAULT NULL COMMENT '漏洞总数',
  `high_vuln_num` int(0) NULL DEFAULT NULL COMMENT '高危漏洞数量',
  `mid_vuln_num` int(0) NULL DEFAULT NULL COMMENT '中危漏洞数量',
  `low_vuln_num` int(0) NULL DEFAULT NULL COMMENT '低危漏洞数量',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `file_position` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件桶/组/地址等',
  `file_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件名称',
  `file_metadata` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件元数据',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for penetration_test_file
-- ----------------------------

CREATE TABLE IF NOT EXISTS `penetration_test_file`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `penetration_test_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '渗透测试数据id',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `file_position` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件桶/组/地址等',
  `file_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件名称',
  `file_metadata` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件元数据',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner`  (
  `scanner_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `scanner_classify_id` bigint(0) UNSIGNED NOT NULL COMMENT '扫描器分类ID',
  `scanner_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '一件处置需要的code',
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '请求地址（仅包括ip、端口）',
  `username` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '默认扫描器的用户名',
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '默认扫描器的密码',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描器名称',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描器状态',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `leader` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '责任人',
  `version_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '版本名称',
  `version` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '版本',
  `region` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '地域',
  `remarks` varchar(4096) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`scanner_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1415199262456348674 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_authorized_person
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_authorized_person`  (
  `scanner_id` bigint(0) UNSIGNED NOT NULL COMMENT '扫描器ID',
  `user_id` bigint(0) UNSIGNED NOT NULL COMMENT '用户ID',
  `loginname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '系统登录用户名',
  `username` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '密码'
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_classify
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_classify`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `manufacturer_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '厂商名称',
  `manufacturer_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '厂商编码',
  `remarks` varchar(4096) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1405769262778023939 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_pattern
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_pattern`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描模式名称',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描模式类型：1.全面扫描；2.快速扫描；3.用户自定义扫描',
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '状态：1.启用；0.停用',
  `port` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '端口：多个时，逗号分割',
  `remarks` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_task`  (
  `task_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `scanner_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描器ID',
  `task_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '计划名称',
  `task_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '计划类型：漏洞扫描（vuln_scanner）、弱口令扫描（weak_password_scanner）、端口扫描（port_scanner）、资产发现（asset_find_scanner）',
  `task_state` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '计划状态：启动（1）、暂停（2）、完成（3）、失败（4）',
  `execute_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '执行类型：定期（1）、周期（2）',
  `start_time` datetime(0) NOT NULL COMMENT '计划开始时间',
  `end_time` datetime(0) NOT NULL COMMENT '计划结束时间',
  `execute_cron` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '周期计划执行的cron',
  `scan_ip` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '扫描IP',
  `scan_file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描文件路径（里面为扫描的IP或IP段）',
  `scan_ip_query_map` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `scan_port` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描端口',
  `remarks` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`task_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1515868367445786627 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_task_lm
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_task_lm`  (
  `task_id` bigint(0) UNSIGNED NOT NULL COMMENT '主计划ID',
  `template_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞模板：默认值为0，即自动匹配扫描；或弱口令的密码字典id',
  `service_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '服务类型：SNMP|SMB|RDP 等等....',
  `pass_mode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '对于service_type=SNMP，不需要pass_mode，且只需要一个template_id',
  `scan_speed` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描速度：很慢（-2）、较慢（-1）、普通（0）默认值、较快（1）、很快（2）',
  `tcp_scan_mode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'TCP端口扫描方式：CONNECT（默认值）、SYN',
  `udp_scan` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'UDP扫描是否启用：1是；0否',
  `host_survival_test` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '主机存活测试是否启用：1是；0否',
  `icmp_ping` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ICMP PING是否启用：1是；0否',
  `udp_ping` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'UDP PING是否启用：1是；0否',
  `udp_ping_port` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'UDP PING的端口',
  `tcp_ping` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'TCP PING是否启用：1是；0否',
  `tcp_ping_port` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'TCP PING的端口',
  `arp` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ARP是否启用：1是；0否',
  `host_survival_speed` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '主机存活探测速度：普通（0）默认值、较快（1）、很快（2）',
  `scan_depth` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描深度：1、2、3、4、5；默认为3',
  `plugIn_timeout` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '插件超时限制：默认40',
  `socket_timeout` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'Socket超时限制：默认5',
  `dangerous_plugIn_scanning` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '危险插件扫描是否启用：1是；0否',
  `tips_scan_host` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描器提示被扫描主机是否启用：1是；0否',
  `depth_scan_network_device` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '深度扫描重要网络设备是否启用：1是；0否',
  `ignore_plugIn_relation` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描调度忽略插件依赖关系是否启用：1是；0否',
  `oracle_vuln_scan` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '启用oracle漏洞深度扫描是否启用：1是；0否',
  `debug_mode` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '调试模式是否启用：1是；0否',
  `target_sys_language_coding` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '目标系统使用的语言编码是否启用：1是；0否',
  `srv_vul_detect` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_task_lm_pwd
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_task_lm_pwd`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `description` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 226 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_task_survey
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_task_survey`  (
  `task_survey_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` bigint(0) UNSIGNED NOT NULL COMMENT '扫描计划ID',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务状态：失败（0）、执行中（1）、完成（2）',
  `previous_fire_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '上一次执行时间，格式：yyyy-MM-dd HH:mm:ss',
  `next_fire_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '下一次执行时间，格式：yyyy-MM-dd HH:mm:ss',
  `execute_time` datetime(0) NULL DEFAULT NULL COMMENT '本次执行时间',
  `es_index` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'es索引',
  `execute_count` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '执行次数（与扫描文件有关）',
  `process` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '计划执行进度',
  `plan_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`task_survey_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1515868372164378626 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner_task_survey_scanner
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner_task_survey_scanner`  (
  `task_survey_id` bigint(0) UNSIGNED NOT NULL COMMENT '计划实例ID',
  `scanner_id` bigint(0) UNSIGNED NOT NULL COMMENT '扫描器ID',
  `scanner_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描器类型',
  `scanner_ip` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '扫描的IP或IP范围'
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_lifecycle
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_lifecycle`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(0) NOT NULL COMMENT '逻辑删除',
  `vul_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞ID',
  `business_system` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '业务系统',
  `organization` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '组织机构',
  `event_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '事件ID',
  `event_target` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '事件目标',
  `event_name` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '事件名称',
  `event_type` int(0) NULL DEFAULT NULL COMMENT '事件类型',
  `event_remarks` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '事件备注',
  `snapshot_version` int(0) NULL DEFAULT NULL COMMENT '快照版本',
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3858 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_list
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_list`  (
  `vul_list_id` int(0) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(0) NOT NULL COMMENT '逻辑删除',
  `vul_list_source` tinyint(0) NOT NULL COMMENT '名单来源1-界面,2-导入',
  `vul_list_type` tinyint(0) NOT NULL COMMENT '名单类型1-白名单, 2-黑名单',
  `vul_list_status` tinyint(0) NOT NULL COMMENT '名单状态0-禁用, 1-启用',
  `vul_list_data_type` tinyint(0) NOT NULL COMMENT '名单类型1-产品漏洞,2-其他可能',
  `vul_cve` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '漏洞编号',
  `vul_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '漏洞名称',
  `vul_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞编号',
  `remark` varchar(18000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '名单备注',
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`vul_list_id`) USING BTREE,
  UNIQUE INDEX `unique-vul_list-vul_cve`(`vul_cve`) USING BTREE,
  UNIQUE INDEX `unique-vul_list-vul_id`(`vul_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_process
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_process`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `business` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '业务系统',
  `asset_ip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '资产IP',
  `cve` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '漏洞CVE',
  `status` tinyint(0) NULL DEFAULT NULL COMMENT '状态',
  `source` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞来源',
  `remark` varchar(18000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备案备注',
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_record
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_record`  (
  `record_id` int(0) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(0) NOT NULL COMMENT '逻辑删除',
  `record_number` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '备案编号',
  `record_source` tinyint(0) NOT NULL COMMENT '备案来源',
  `record_status` tinyint(0) NOT NULL COMMENT '备案状态',
  `record_type` tinyint(0) NOT NULL COMMENT '备案类型: vul/pwd/conf等',
  `record_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '整改名称(可以是相关系统名称)',
  `record_operator` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备案操作人',
  `system_type` tinyint(0) NULL DEFAULT NULL COMMENT '备案维度类型: 1-业务系统、2-组织机构、3-其他等',
  `system_id` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '根据system_type选择不同的类型数据作为备案数据分类条件',
  `file_position` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件桶/组/地址等',
  `file_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件名称',
  `file_metadata` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件元数据',
  `influence_count` int(0) NULL DEFAULT NULL COMMENT '影响的数量',
  `remark` varchar(18000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备案备注',
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `process_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '流程ID',
  `real_task_id` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务ID',
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 88 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '流程ID' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_record_detail
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_record_detail`  (
  `record_detail_id` int(0) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(0) NOT NULL COMMENT '逻辑删除',
  `record_id` int(0) NOT NULL COMMENT '备案ID',
  `record_number` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '备案编号',
  `repaired` tinyint(0) NOT NULL COMMENT '是否已整改',
  `vul_info_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '系统漏洞/弱口令等ID',
  `vul_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '产品漏洞ID',
  `record_host_id` int(0) NOT NULL,
  `record_domain` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'IPv4、IPv6、URL、DomainName',
  `vul_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞编号',
  `vul_scan_time` datetime(0) NULL DEFAULT NULL COMMENT '漏洞发现时间',
  `vul_publish_org` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞发布组织',
  `vul_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞类型',
  `vul_level` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞危害等级',
  `vul_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞名称',
  `remark` varchar(18000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备案备注',
  `addition_content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附加的内容',
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`record_detail_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 148 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_record_host
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_record_host`  (
  `host_id` int(0) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(0) NOT NULL COMMENT '逻辑删除',
  `record_id` int(0) NOT NULL COMMENT '备案ID',
  `record_number` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '备案编号',
  `record_domain` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '资源地址',
  `record_domain_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源类型:IPv4、IPv6、URL、DomainName',
  `record_domain_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源名称',
  `asset_person` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '责任人',
  `asset_phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `system_id` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '业务系统ID',
  `org_id` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '组织机构ID',
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`host_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 86 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_record_notes
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_record_notes`  (
  `notes_id` int(0) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(0) NOT NULL COMMENT '逻辑删除',
  `notes_category` tinyint(0) NOT NULL COMMENT '类别1-8',
  `can_repair` tinyint(0) NULL DEFAULT NULL COMMENT '是否可整改',
  `notes_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '名称',
  `notes_solution` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '方案',
  `notes_content` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '内容',
  `notes_remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  PRIMARY KEY (`notes_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 108 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_record_slave
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_record_slave`  (
  `slave_id` int(0) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(0) NOT NULL COMMENT '逻辑删除',
  `record_id` tinyint(0) NOT NULL COMMENT '备案ID',
  `record_number` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '备案编号',
  `record_maintainer` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备案维护人: 资产责任人，非操作人员',
  `record_maintain_unit` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备案维护单位: 资产责任人所属组织机构名称',
  `record_contact_way` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备案联系方式: 资产责任人的联系电话',
  `can_repair` tinyint(0) NULL DEFAULT NULL COMMENT '是否可整改',
  `postpone_repair_date` datetime(0) NULL DEFAULT NULL COMMENT '延期整改时间',
  `record_notes_id` tinyint(0) NULL DEFAULT NULL COMMENT '解释说明',
  `asset_protect_level` tinyint(0) NULL DEFAULT NULL COMMENT '保护等级',
  `asset_expire` tinyint(0) NULL DEFAULT NULL COMMENT '老旧设备',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`slave_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 90 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vul_scan_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_scan_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
  `real_task_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务相关-漏洞扫描任务ID,同一任务复扫id不变',
  `execute_end_time` datetime(0) NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '执行时间',
  `target_type` int(0) NULL DEFAULT NULL COMMENT '任务类型：7：页面展示，指标任务',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `task_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务相关-漏洞扫描任务ID,同任务复扫id改变',
  `record_status` int(0) NULL DEFAULT NULL COMMENT '备案状态 0 未备案 1 已备案 2 无需备案',
  `execute_start_time` datetime(0) NULL DEFAULT NULL COMMENT '执行任务开始时间',
  `low_count` int(0) NULL DEFAULT NULL COMMENT '低危漏洞数量',
  `mid_count` int(0) NULL DEFAULT NULL COMMENT '中危漏洞数量',
  `high_count` int(0) NULL DEFAULT NULL COMMENT '高危漏洞数量',
  `task_status` int(0) NULL DEFAULT NULL COMMENT '任务状态 0 执行中  1 已完成',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务类型：7：页面展示，指标任务' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vul_scan_task_file
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_scan_task_file`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `real_task_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务id',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `file_position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '附件桶/组/地址等',
  `file_field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '附件名称',
  `file_metadata` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '附件元数据',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vul_scan_task_instance
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_scan_task_instance`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
  `real_task_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务相关-漏洞扫描任务ID',
  `task_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务相关-漏洞扫描任务ID',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vul_system
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vul_system`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `vuln_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞ID',
  `is_record` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备案状态',
  `tel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '鉴权相关属性',
  `org` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组织',
  `asset_city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产城市',
  `asset_group_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产组id',
  `asset_group_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产组名',
  `asset_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产名',
  `asset_org` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产组织',
  `asset_org_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产组织名',
  `asset_province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产省份',
  `resc_sel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务相关-业务系统联系方式',
  `claim_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务相关-认领人',
  `claim_user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务相关-认领人',
  `record_status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备案状态',
  `threat_category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞类别',
  `vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '第三方厂商漏洞ID',
  `vul_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞类型',
  `bugtraq_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞对应的bugtraq id',
  `cnnvd` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞对应的CNNVD编号',
  `cve_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞对应的CVE编号',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞描述',
  `level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞等级',
  `mess_string` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '漏洞信息说明',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞名称',
  `nsfocus_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞对应的nsfocus id',
  `plugin_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '插件id',
  `solution` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '漏洞建议解决方法',
  `risk_points` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞风险值',
  `url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产相关-漏洞url',
  `target` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产相关-扫描目标',
  `port` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产相关-漏洞端口',
  `protocol` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产相关-漏洞协议',
  `service` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产相关-漏洞服务',
  `application_category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '应用类别',
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务相关-来源',
  `task_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务相关-漏洞扫描任务ID',
  `real_task_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务相关-漏洞扫描任务ID 复扫不变',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改者',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
