/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.29
 Source Server Type    : MySQL
 Source Server Version : 50647
 Source Host           : 172.16.3.29:3306
 Source Schema         : asset_warn

 Target Server Type    : MySQL
 Target Server Version : 50647
 File Encoding         : 65001

 Date: 19/05/2022 13:41:48
*/
CREATE DATABASE IF NOT EXISTS `asset_warn`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE asset_warn;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for analysis_model
-- ----------------------------
CREATE TABLE IF NOT EXISTS `analysis_model`  (
  `model_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `model_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '模型名称',
  `model_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '模型编码',
  `stage` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '阶段',
  `execution_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行路径',
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  PRIMARY KEY (`model_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for analysis_scene
-- ----------------------------
CREATE TABLE IF NOT EXISTS `analysis_scene`  (
  `scene_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `scene_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分析场景名称',
  `scene_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '编码',
  `data_index` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据索引',
  `status` bigint(20) NULL DEFAULT NULL COMMENT '是否启用',
  `scene_category_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '风险类别编码',
  `cron_expression` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'cron表达式',
  PRIMARY KEY (`scene_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of analysis_scene
-- ----------------------------
INSERT INTO `analysis_scene` VALUES (1, '端口开放数量检测', 'risk_mode_port_opening_survey', NULL, 1, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (2, '非常见端口开放数量检测', 'risk_mode_port_uncommon_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (3, '远程运维端口开放数量检测', 'risk_mode_port_maintenance_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (4, '恶意程序端口变化检测', 'risk_mode_port_change_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (5, '入网资产存活检测', 'risk_mode_asset_survival_online_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (6, '无效资产存活检测', 'risk_mode_asset_survival_offline_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (7, '疑似资产替换检测', 'risk_mode_asset_replace_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (8, '无主资产检测', 'risk_mode_asset_ownerless_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (9, '失联资产检测', 'risk_mode_asset_survival_lose_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (10, '4A绕行检测', 'risk_mode_asset_illegalaccess_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (11, '操作行为检测', 'risk_mode_asset_operation_behavior_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (12, '账户安全检测', 'risk_mode_account_security_survey', NULL, 0, 'user_risk', NULL);
INSERT INTO `analysis_scene` VALUES (13, '系统初始化检测', 'risk_mode_sys_init_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (14, '配置安全类检测', 'risk_mode_config_security_survey', NULL, 1, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (15, '低效无效资产检测', 'risk_mode_asset_inefficiency_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (16, '互联网暴露面检测', 'risk_mode_internet_exposure_survey', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (17, '漏洞指纹分析检测', 'risk_mode_test', NULL, 0, 'asset_risk', NULL);
INSERT INTO `analysis_scene` VALUES (18, '审计日志资产检测', 'risk_mode_shenji', NULL, 0, 'asset_risk', NULL);

-- ----------------------------
-- Table structure for analysis_scene_category
-- ----------------------------
CREATE TABLE IF NOT EXISTS `analysis_scene_category`  (
  `risk_category_id` bigint(32) UNSIGNED NOT NULL AUTO_INCREMENT,
  `risk_category_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '风险类别名称',
  `risk_category_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '风险类别编码',
  PRIMARY KEY (`risk_category_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of analysis_scene_category
-- ----------------------------
INSERT INTO `analysis_scene_category` VALUES (1, '资产风险', 'asset_risk');
INSERT INTO `analysis_scene_category` VALUES (2, '漏洞', 'loophole');
INSERT INTO `analysis_scene_category` VALUES (3, '账号风险', 'user_risk');

-- ----------------------------
-- Table structure for analysis_scene_model
-- ----------------------------
CREATE TABLE IF NOT EXISTS `analysis_scene_model`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `scene_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '场景编码',
  `model_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '模型编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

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
INSERT INTO `databasechangeloglock` VALUES (1, b'0', '2022-03-10 14:46:30', 'LAPTOP-EE4LM6SK (172.16.2.2)');

-- ----------------------------
-- Table structure for task_result_overview
-- ----------------------------
CREATE TABLE IF NOT EXISTS `task_result_overview`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `scene_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '场景编码',
  `target_num` int(11) NULL DEFAULT NULL COMMENT '扫描目标数',
  `hit_num` int(11) NULL DEFAULT NULL COMMENT '命中目标数',
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

SET FOREIGN_KEY_CHECKS = 1;
