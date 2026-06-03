/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.29
 Source Server Type    : MySQL
 Source Server Version : 50647
 Source Host           : 172.16.3.29:3306
 Source Schema         : asset_atom

 Target Server Type    : MySQL
 Target Server Version : 50647
 File Encoding         : 65001

 Date: 19/05/2022 13:40:54
*/
CREATE DATABASE IF NOT EXISTS `asset_atom`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE asset_atom;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for asset_network_checking_task
-- ----------------------------
CREATE TABLE IF NOT EXISTS `asset_network_checking_task`  (
  `task_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `task_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'ENABLE' COMMENT '任务状态。启动（1）、暂停（2）、完成（3）、失败（4）',
  `execute_type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'ENABLE' COMMENT '执行类型: 定期（1）、周期（2）',
  `start_time` datetime(0) NOT NULL COMMENT '开始时间',
  `end_time` datetime(0) NOT NULL COMMENT '结束时间',
  `execute_cron` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行表达式',
  `remarks` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `task_type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '计划类型: 安全基线入网核查（1）、设备接入口令核查（2）、日志采集成功核查（3）',
  `asset_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '入网核查资产IP',
  `asset_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '入网核查资产类型',
  PRIMARY KEY (`task_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1439146535114006530 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for asset_network_checking_task_survey
-- ----------------------------
CREATE TABLE IF NOT EXISTS `asset_network_checking_task_survey`  (
  `survey_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` bigint(20) UNSIGNED NOT NULL COMMENT '扫描计划ID',
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务状态: 失败（0）、执行中（1）、完成（2）',
  `previous_fire_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '上一次执行时间，格式: yyyy-MM-dd HH:mm:ss',
  `next_fire_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '下一次执行时间，格式: yyyy-MM-dd HH:mm:ss',
  `execute_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '本次执行时间',
  `es_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'es里的_id',
  `process` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '计划执行进度',
  `total_execute_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行计划共耗时',
  PRIMARY KEY (`survey_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1439146537953550338 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for atom_claim
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_claim`  (
  `claim_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `asset_id` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产ID',
  `review_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核ID',
  `claim_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '认领人',
  `claim_status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '认领状态,0未认领 1已认领',
  `deal_end_time` datetime(0) NULL DEFAULT NULL COMMENT '结束处理时间',
  `back_info` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '反馈详情',
  `asset_type` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型',
  `asset_group_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务系统ID',
  `asset_city` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务系统ID',
  PRIMARY KEY (`claim_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '业务系统ID' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for atom_document
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_document`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `asset_id` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产ID',
  `name` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件名称',
  `path` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件路径',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '上传人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '上传时间',
  `notes` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `asset_type` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型',
  `asset_group_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务系统ID',
  `asset_city` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务系统ID',
  `type` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '业务系统ID' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for atom_modify_history
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_modify_history`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `asset_id` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产ID',
  `review_id` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '历史修改次数',
  `raw_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '修改前内容',
  `update_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '修改内容',
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '修改状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for atom_review
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_review`  (
  `review_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `asset_id` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产ID',
  `review_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审批项目名称',
  `review_type` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '审批类型',
  `ask_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '申请人',
  `ask_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '申请时间',
  `ask_reason` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '申请原因',
  `deal_end_time` datetime(0) NULL DEFAULT NULL COMMENT '结束处理时间',
  `review_status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '审批状态,0未通过 1通过',
  PRIMARY KEY (`review_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for atom_review_bind
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_review_bind`  (
  `review_bind_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `review_switch_type` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '审核开关类型',
  `review_account` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '绑定账号',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`review_bind_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for atom_review_history
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_review_history`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `review_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '审核ID',
  `agree_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核人',
  `agree_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '审核时间',
  `agree_result` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '审批结果,0未通过 1通过',
  `agree_notes` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审批反馈详情',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for atom_review_switch
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_review_switch`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `review_switch_type` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '审核开关类型',
  `review_switch_status` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核开关状态 0 关闭 1开启',
  `review_describe` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of atom_review_switch
-- ----------------------------
INSERT INTO `atom_review_switch` VALUES (1, 1, '1', '提供对在网资产入网流程化审核，保证资产真实性、完整性、合法性等。', NULL, 'admin', NULL, NULL);
INSERT INTO `atom_review_switch` VALUES (2, 2, '1', '提供对在网资产变更流程化审核，保证资产真实性、完整性、合法性等。', NULL, 'admin', NULL, NULL);
INSERT INTO `atom_review_switch` VALUES (3, 3, '1', '提供对在网资产认领流程化审核，保证资产真实性、完整性、合法性等。', NULL, 'admin', NULL, NULL);
INSERT INTO `atom_review_switch` VALUES (4, 4, '0', NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `atom_review_switch` VALUES (5, 5, '1', '提供对在网资产退网流程化审核，保证资产真实性、完整性、合法性等。', NULL, 'admin', NULL, NULL);

-- ----------------------------
-- Table structure for atom_white
-- ----------------------------
CREATE TABLE IF NOT EXISTS `atom_white`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '白名单IP',
  `review_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核ID',
  `scope` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '作用域',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '白名单状态,0停用 1启用',
  `white_review_status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '白名单审核状态,0未通过 1已通过',
  `deal_end_time` datetime(0) NULL DEFAULT NULL COMMENT '结束处理时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for databasechangelog
-- ----------------------------
CREATE TABLE IF NOT EXISTS `databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(11) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of databasechangelog
-- ----------------------------
INSERT INTO `databasechangelog` VALUES ('2021-07-14-create-table-asset-network-checking-task', 'other', 'asset_network_checking_task.groovy', '2022-03-24 02:39:04', 1, 'EXECUTED', '8:f8cf7f875ae97783041a13d04d2b6e81', 'createTable tableName=asset_network_checking_task', '资产入网检测任务表', NULL, '3.8.9', NULL, NULL, '8118700628');
INSERT INTO `databasechangelog` VALUES ('2021-07-14-create-table-asset-network-checking-task-survey', 'other', 'asset_network_checking_task_survey.groovy', '2022-03-24 02:39:04', 2, 'EXECUTED', '8:d20d2264c6ffbb3bb07c993a361816b9', 'createTable tableName=asset_network_checking_task_survey', '资产入网检测任务实例表', NULL, '3.8.9', NULL, NULL, '8118702139');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_claim', 'KING', 'atom_claim.groovy', '2022-03-24 02:39:05', 3, 'EXECUTED', '8:78a072517eeffd2a94cf752fb43b4b59', 'createTable tableName=atom_claim', '', NULL, '3.8.9', NULL, NULL, '8118702285');
INSERT INTO `databasechangelog` VALUES ('2020-12-09-atom_claim', 'KING', 'atom_claim.groovy', '2022-03-24 02:39:05', 4, 'EXECUTED', '8:5633ac4ca996ef21c37589e7c2e2469a', 'addColumn tableName=atom_claim', '', NULL, '3.8.9', NULL, NULL, '8118702285');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_document', 'KING', 'atom_document.groovy', '2022-03-24 02:39:05', 5, 'EXECUTED', '8:b73c4c721331f7686a0b7017cce5783d', 'createTable tableName=atom_document', '', NULL, '3.8.9', NULL, NULL, '8118702587');
INSERT INTO `databasechangelog` VALUES ('2020-12-09-atom_document', 'KING', 'atom_document.groovy', '2022-03-24 02:39:05', 6, 'EXECUTED', '8:ddf174d33379af3d7311b23f90e2f048', 'addColumn tableName=atom_document', '', NULL, '3.8.9', NULL, NULL, '8118702587');
INSERT INTO `databasechangelog` VALUES ('2021-03-15-atom_document', 'KING', 'atom_document.groovy', '2022-03-24 02:39:05', 7, 'EXECUTED', '8:53766832a2809a3715122a79757da1fc', 'addColumn tableName=atom_document', '', NULL, '3.8.9', NULL, NULL, '8118702587');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_modify_history', 'KING', 'atom_modify_history.groovy', '2022-03-24 02:39:05', 8, 'EXECUTED', '8:b9c85ea844f0f9a412355d47faaf3821', 'createTable tableName=atom_modify_history', '', NULL, '3.8.9', NULL, NULL, '8118702832');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_review', 'KING', 'atom_review.groovy', '2022-03-24 02:39:05', 9, 'EXECUTED', '8:ae69c4a9f134888ebe0024af268d5d96', 'createTable tableName=atom_review', '', NULL, '3.8.9', NULL, NULL, '8118702953');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_review_bind', 'KING', 'atom_review_bind.groovy', '2022-03-24 02:39:05', 10, 'EXECUTED', '8:1d1556e024eb69970a4750f96f0f58ff', 'createTable tableName=atom_review_bind', '', NULL, '3.8.9', NULL, NULL, '8118703063');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_review_history', 'KING', 'atom_review_history.groovy', '2022-03-24 02:39:06', 11, 'EXECUTED', '8:c8657aad721d102ff4c57b39c3c36608', 'createTable tableName=atom_review_history', '', NULL, '3.8.9', NULL, NULL, '8118703233');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_review_switch', 'KING', 'atom_review_switch.groovy', '2022-03-24 02:39:06', 12, 'EXECUTED', '8:5e3d00ec25b0f09956fe18f12f987c8d', 'createTable tableName=atom_review_switch', '', NULL, '3.8.9', NULL, NULL, '8118703353');
INSERT INTO `databasechangelog` VALUES ('2020-10-21-atom_white', 'KING', 'atom_white.groovy', '2022-03-24 02:39:06', 13, 'EXECUTED', '8:918e8dbf3efb9cd53d2c079c7a69aae2', 'createTable tableName=atom_white', '', NULL, '3.8.9', NULL, NULL, '8118703463');
INSERT INTO `databasechangelog` VALUES ('2020-04-22-log_bin_trust_function_creators', 'botany', 'sequence.groovy', '2022-03-24 02:39:06', 14, 'EXECUTED', '8:271aefc0527e00fd13c59b6a17d82616', 'sql', '', NULL, '3.8.9', NULL, NULL, '8118703619');
INSERT INTO `databasechangelog` VALUES ('2020-04-22-sequence-function', 'botany', 'sequence.groovy', '2022-03-24 02:39:06', 15, 'EXECUTED', '8:113d5773c806a4dae7e45acb34e087b4', 'sql; sql', '', NULL, '3.8.9', NULL, NULL, '8118703619');
INSERT INTO `databasechangelog` VALUES ('2020-04-22-sequence-table', 'botany', 'sequence.groovy', '2022-03-24 02:39:06', 16, 'EXECUTED', '8:3d3f5ee8f2e2821d9f5e11b7e5aa4f39', 'createTable tableName=SEQUENCE', '', NULL, '3.8.9', NULL, NULL, '8118703619');
INSERT INTO `databasechangelog` VALUES ('2020-04-22-sequence-data', 'botany', 'sequence.groovy', '2022-03-24 02:39:06', 17, 'EXECUTED', '8:872378e2025d7b2e5e9e3c492e2852ed', 'sql', '', NULL, '3.8.9', NULL, NULL, '8118703619');

-- ----------------------------
-- Table structure for databasechangeloglock
-- ----------------------------
CREATE TABLE IF NOT EXISTS `databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of databasechangeloglock
-- ----------------------------
INSERT INTO `databasechangeloglock` VALUES (1, b'0', NULL, NULL);

SET FOREIGN_KEY_CHECKS = 1;
