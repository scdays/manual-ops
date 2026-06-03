/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.29
 Source Server Type    : MySQL
 Source Server Version : 50647
 Source Host           : 172.16.3.29:3306
 Source Schema         : search_text_model

 Target Server Type    : MySQL
 Target Server Version : 50647
 File Encoding         : 65001

 Date: 19/05/2022 13:44:58
*/
CREATE DATABASE IF NOT EXISTS `search_model`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE search_model;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for asset_assessment_display
-- ----------------------------
CREATE TABLE IF NOT EXISTS `asset_assessment_display`  (
  `display_id` bigint(20) NOT NULL,
  `display_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示名称',
  `display_index` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '查询索引',
  `display_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型名称',
  `display_type_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型编码',
  `display_result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `data_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据类型',
  `score` float NULL DEFAULT NULL COMMENT '得分',
  `score_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`display_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of asset_assessment_display
-- ----------------------------
INSERT INTO `asset_assessment_display` VALUES (1, '资产端口类检测', 'risk_mode_port_*_survey_detail', '端口开放数量检测', 'risk_mode_port_opening_survey', 'true', 'port_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (2, '资产端口类检测', 'risk_mode_port_*_survey_detail', '非常见端口开放数量检测', 'risk_mode_port_uncommon_survey', 'true', 'port_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (3, '资产端口类检测', 'risk_mode_port_*_survey_detail', '远程运维端口开放数量检测', 'risk_mode_port_maintenance_survey', 'true', 'port_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (4, '资产端口类检测', 'risk_mode_port_*_survey_detail', '恶意程序端口变化检测', 'risk_mode_port_change_survey', 'true', 'port_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (5, '资产检测', 'risk_mode_asset_*_survey_detail', '入网资产存活检测', 'risk_mode_asset_survival_online_survey', 'true', 'asset_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (6, '资产检测', 'risk_mode_asset_*_survey_detail', '无效资产存活检测', 'risk_mode_asset_survival_offline_survey', 'true', 'asset_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (7, '资产检测', 'risk_mode_asset_*_survey_detail', '疑似资产替换检测', 'risk_mode_asset_replace_survey', 'true', 'asset_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (8, '资产检测', 'risk_mode_asset_*_survey_detail', '无主资产检测', 'risk_mode_asset_ownerless_survey', 'true', 'asset_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (9, '资产检测', 'risk_mode_asset_*_survey_detail', '失联资产检测', 'risk_mode_asset_survival_lose_survey', 'true', 'asset_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (10, '4A绕行检测', 'risk_mode_asset_illegalaccess_survey_detail', '4A绕行检测', 'risk_mode_asset_illegalaccess_survey', 'true', 'asset_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (11, '操作行为检测', 'risk_mode_asset_operation_behavior_survey_detail', '操作行为检测', 'risk_mode_asset_operation_behavior_survey', 'true', 'asset_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (12, '账户安全检测', 'risk_mode_account_security_survey_detail', 'root权限用户检测', 'user_root_strategy_group', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (13, '系统初始化检测', 'risk_mode_sys_init_survey_detail', '文件alias配置检测', 'alias_command', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (14, '配置安全类检测', 'risk_mode_config_security_survey_detail', 'dns配置检测', 'config_dns_strategy_group', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (15, '配置安全类检测', 'risk_mode_config_security_survey_detail', 'host配置检测', 'config_hosts_strategy_group', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (16, '脆弱性检测', 'vuln_result', '漏洞检测', 'vuln', 'true', 'vuln_type', NULL, 'vuln_score');
INSERT INTO `asset_assessment_display` VALUES (17, '脆弱性检测', 'vuln_result', '弱口令检测', 'weak', 'true', 'weak_type', NULL, 'vuln_score');
INSERT INTO `asset_assessment_display` VALUES (121, '账户安全检测', 'risk_mode_account_security_survey_detail', '特权组用户检测', 'user_privilege_group_stratety_group', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (122, '账户安全检测', 'risk_mode_account_security_survey_detail', '空口令账户检测', 'user_empty_password_strategy_group', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (123, '账户安全检测', 'risk_mode_account_security_survey_detail', 'sudo权限异常账户检测', 'user_sudo_abnormal_strategy_group', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (124, '账户安全检测', 'risk_mode_account_security_survey_detail', '获取用户免密登录的公钥检测', 'user_ssh_strategy_group', 'true', 'limit_type', NULL, 'risk_score');
INSERT INTO `asset_assessment_display` VALUES (125, '账户安全检测', 'risk_mode_account_security_survey_detail', '分析authorized_keys文件检测', 'file_password_permission_strategy_group', 'true', 'limit_type', NULL, 'risk_score');

-- ----------------------------
-- Table structure for asset_assessment_propose
-- ----------------------------
CREATE TABLE IF NOT EXISTS `asset_assessment_propose`  (
  `propose_id` int(11) NOT NULL,
  `propose_content` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`propose_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of asset_assessment_propose
-- ----------------------------
INSERT INTO `asset_assessment_propose` VALUES (1, '对于存在的风险，可能会成为入侵点，请急时排查');
INSERT INTO `asset_assessment_propose` VALUES (2, '对于存在的漏洞进行漏洞修补、安全增强');
INSERT INTO `asset_assessment_propose` VALUES (3, '对于存在的弱口令系统，需在加强使用者安全意识的前提下，督促其修改密码或者使用策略来强制限制密码长度和复杂性');

-- ----------------------------
-- Table structure for asset_assessment_score
-- ----------------------------
CREATE TABLE IF NOT EXISTS `asset_assessment_score`  (
  `score_id` int(11) NOT NULL,
  `score_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `score_type_child` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `score` double(255, 0) NULL DEFAULT NULL,
  PRIMARY KEY (`score_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of asset_assessment_score
-- ----------------------------
INSERT INTO `asset_assessment_score` VALUES (1, 'vuln_score', '很低', 1);
INSERT INTO `asset_assessment_score` VALUES (2, 'vuln_score', '低', 2);
INSERT INTO `asset_assessment_score` VALUES (3, 'vuln_score', '中', 3);
INSERT INTO `asset_assessment_score` VALUES (4, 'vuln_score', '高', 4);
INSERT INTO `asset_assessment_score` VALUES (5, 'vuln_score', '极高', 5);

-- ----------------------------
-- Table structure for cvss_score
-- ----------------------------
CREATE TABLE IF NOT EXISTS `cvss_score`  (
  `cvss_id` int(11) NOT NULL,
  `score_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `score_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `parent_id` int(11) NULL DEFAULT NULL,
  `describe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`cvss_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cvss_score
-- ----------------------------
INSERT INTO `cvss_score` VALUES (1, '基础得分', NULL, NULL, NULL);
INSERT INTO `cvss_score` VALUES (2, '时间得分', NULL, NULL, NULL);
INSERT INTO `cvss_score` VALUES (3, '环境得分', NULL, NULL, NULL);
INSERT INTO `cvss_score` VALUES (4, '可利用性指标', NULL, 1, NULL);
INSERT INTO `cvss_score` VALUES (5, '攻击向量', 'AV', 4, '该指标反映了可能利用漏洞的背景。 攻击者利用易受攻击组件的距离越远（逻辑上和物理上），基本分数就会越高。');
INSERT INTO `cvss_score` VALUES (6, '网络', 'N', 5, '易受攻击的组件绑定到网络堆栈，并且可能的攻击者集超出了列出的其他选项，直至并包括整个 Internet。 这种漏洞通常被称为“可远程利用”，并且可以被认为是一种可在一个或多个网络跃点外（例如，跨一个或多个路由器）的协议级别上利用的攻击。');
INSERT INTO `cvss_score` VALUES (7, '相邻', 'A', 5, '易受攻击的组件绑定到网络堆栈，但攻击仅限于协议级别的逻辑相邻拓扑。 ');
INSERT INTO `cvss_score` VALUES (8, '本地', 'L', 5, '易受攻击的组件未绑定到网络堆栈，攻击者的路径是通过读/写/执行功能。 要么: 攻击者通过本地（如键盘、控制台）或远程（如SSH）访问目标系统来利用该漏洞； 或者攻击者依赖其他人的用户交互来执行利用漏洞所需的操作');
INSERT INTO `cvss_score` VALUES (9, '物理', 'P', 5, '攻击要求攻击者物理接触或操纵易受攻击的组件。 身体互动可能是短暂的或持续的。');
INSERT INTO `cvss_score` VALUES (10, '攻击复杂性', 'AC', 4, '该指标描述了攻击者无法控制的条件，这些条件必须存在才能利用漏洞。 此类条件可能需要收集有关目标或计算异常的更多信息。 该指标的评估不包括为了利用漏洞而进行的用户交互的任何要求。 如果攻击成功需要特定配置，则应假设易受攻击的组件在该配置中，对基本指标进行评分。');
INSERT INTO `cvss_score` VALUES (11, '低', 'L', 10, '不存在专门的访问条件或情有可原的情况。 攻击者可以期望针对易受攻击的组件取得可重复的成功。');
INSERT INTO `cvss_score` VALUES (12, '高', 'H', 10, '成功的攻击取决于攻击者无法控制的条件。 也就是说，成功的攻击不能随意完成，但需要攻击者在预期成功攻击之前投入一些可衡量的努力来准备或执行针对易受攻击的组件。');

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
INSERT INTO `databasechangelog` VALUES ('2020-05-21-search_fulltext_history', 'qiyy@mvtech.com.cn', 'search_fulltext_history.groovy', '2020-06-06 16:08:03', 1, 'EXECUTED', '8:d96a87866eb179004ab3d29b9821d4fa', 'createTable tableName=search_fulltext_history', '', NULL, '3.6.3', NULL, NULL, '1430882573');
INSERT INTO `databasechangelog` VALUES ('2020-05-21-search_fulltext_template', 'qiyy@mvtech.com.cn', 'search_fulltext_template.groovy', '2020-06-06 16:08:03', 2, 'EXECUTED', '8:a83f392561b2e11d852ab7e6a2ba8550', 'createTable tableName=search_fulltext_template', '', NULL, '3.6.3', NULL, NULL, '1430883926');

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

-- ----------------------------
-- Table structure for search_fulltext_history
-- ----------------------------
CREATE TABLE IF NOT EXISTS `search_fulltext_history`  (
  `history_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `history_info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '模板信息',
  `create_user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`history_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for search_fulltext_template
-- ----------------------------
CREATE TABLE IF NOT EXISTS `search_fulltext_template`  (
  `template_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `template_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '模板名称',
  `query_field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字段',
  `query_operator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作符',
  `query_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '查询的值',
  `query_sql` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '解析后语句',
  `create_user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`template_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

SET FOREIGN_KEY_CHECKS = 1;
