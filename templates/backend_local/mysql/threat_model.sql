/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.29
 Source Server Type    : MySQL
 Source Server Version : 50647
 Source Host           : 172.16.3.29:3306
 Source Schema         : threat_model

 Target Server Type    : MySQL
 Target Server Version : 50647
 File Encoding         : 65001

 Date: 19/05/2022 13:45:28
*/
CREATE DATABASE IF NOT EXISTS `threat_model`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE threat_model;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for domain_analyse_backcheck
-- ----------------------------
CREATE TABLE IF NOT EXISTS `domain_analyse_backcheck`  (
  `analyse_backcheck_id` bigint(20) NOT NULL,
  `domain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名',
  `threat_domain_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报域名表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`analyse_backcheck_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for domain_analyse_dns
-- ----------------------------
CREATE TABLE IF NOT EXISTS `domain_analyse_dns`  (
  `analyse_dns_id` bigint(20) NOT NULL,
  `data_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据类型',
  `data_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报域名表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`analyse_dns_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of domain_analyse_dns
-- ----------------------------
INSERT INTO `domain_analyse_dns` VALUES (1367369362561908737, 'A', '104.21.28.192,172.67.147.83', 1367367984464609282, 'admin', '2021-03-04 15:00:35', NULL, NULL, 1);
INSERT INTO `domain_analyse_dns` VALUES (1367369407545819138, 'SOA', '	brit.ns.cloudflare.com. dns.cloudflare.com. 2036585540 10000 2400 604800 3600', 1367367984464609282, 'admin', '2021-03-04 15:00:46', NULL, NULL, 1);
INSERT INTO `domain_analyse_dns` VALUES (1367369450973642753, 'NS', 'brit.ns.cloudflare.com,ernest.ns.cloudflare.com', 1367367984464609282, 'admin', '2021-03-04 15:00:56', NULL, NULL, 1);
INSERT INTO `domain_analyse_dns` VALUES (1367375802143948801, 'A', '104.21.18.180,172.67.183.25', 1367370822053871618, 'admin', '2021-03-04 15:26:11', NULL, NULL, 1);
INSERT INTO `domain_analyse_dns` VALUES (1367375847832502273, 'SOA', 'kiki.ns.cloudflare.com. dns.cloudflare.com. 2034536986 10000 2400 604800 3600', 1367370822053871618, 'admin', '2021-03-04 15:26:21', NULL, NULL, 1);
INSERT INTO `domain_analyse_dns` VALUES (1367375892346650626, 'NS', 'kiki.ns.cloudflare.com,rajeev.ns.cloudflare.com', 1367370822053871618, 'admin', '2021-03-04 15:26:32', NULL, NULL, 1);
INSERT INTO `domain_analyse_dns` VALUES (1417852232217223169, 'sfsd', 'sdfdsf', 1417777035900444673, 'admin', '2021-07-21 22:21:29', NULL, NULL, 1);

-- ----------------------------
-- Table structure for domain_analyse_history
-- ----------------------------
CREATE TABLE IF NOT EXISTS `domain_analyse_history`  (
  `analyse_history_id` bigint(20) NOT NULL,
  `record_time` datetime(0) NULL DEFAULT NULL COMMENT '时间',
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ip',
  `country` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '国家',
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省/州',
  `carrieroperator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报域名表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`analyse_history_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of domain_analyse_history
-- ----------------------------
INSERT INTO `domain_analyse_history` VALUES (1367368549387026434, '2021-01-16 14:56:44', '104.21.*.*', '美国', '/', 'Cloudflare, Inc.', 1367367984464609282, 'admin', '2021-03-04 14:57:21', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367368724365000706, '2020-05-21 14:57:24', '104.28.*.*', '美国', '/', 'Cloudflare, Inc.', 1367367984464609282, 'admin', '2021-03-04 14:58:03', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367368907291181058, '2019-11-27 14:58:13', '104.28.*.*', '美国', '/', 'Cloudflare, Inc.', 1367367984464609282, 'admin', '2021-03-04 14:58:47', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367369093346312194, '2019-09-03 14:58:54', '91.195.*.*', '德国', '巴伐利亚邦/慕尼黑', 'SEDO GmbH', 1367367984464609282, 'admin', '2021-03-04 14:59:31', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367369272451481601, '2015-11-06 14:59:38', '216.239.*.*', '美国', '加利福尼亚州/山景城', '谷歌公司', 1367367984464609282, 'admin', '2021-03-04 15:00:14', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367374890029629441, '2021-01-23 15:22:03', '104.21.*.*', '美国', '/', 'Cloudflare, Inc.', 1367370822053871618, 'admin', '2021-03-04 15:22:33', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367375058619678722, '2020-06-10 15:22:40', '172.67.*.* ', '美国', '/', 'Cloudflare, Inc.', 1367370822053871618, 'admin', '2021-03-04 15:23:13', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367375257551323137, '2020-04-13 15:23:24', '198.54.*.*', '美国', '乔治亚州/亚特兰大', 'Namecheap, Inc.', 1367370822053871618, 'admin', '2021-03-04 15:24:01', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367375408152002561, '2019-04-12 15:24:11', '104.31.*.* ', '美国', '/', 'Cloudflare, Inc.', 1367370822053871618, 'admin', '2021-03-04 15:24:37', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367375579954888706, '2017-07-13 15:24:49', '69.64.*.*', '美国', '/', ' ', 1367370822053871618, 'admin', '2021-03-04 15:25:18', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1367375746250653698, '2016-07-13 15:25:28', '162.255.*.*', '美国', '亚利桑那州/菲尼克斯', 'Namecheap, Inc.', 1367370822053871618, 'admin', '2021-03-04 15:25:57', NULL, NULL, 1);
INSERT INTO `domain_analyse_history` VALUES (1417852208418742274, '2021-07-21 14:17:41', '3.3.4.5', 'aaa', 'aaa', 'sdfds', 1417777035900444673, 'admin', '2021-07-21 22:21:24', NULL, NULL, 1);

-- ----------------------------
-- Table structure for domain_subdomain
-- ----------------------------
CREATE TABLE IF NOT EXISTS `domain_subdomain`  (
  `subdomain_id` bigint(20) NOT NULL,
  `domain_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报域名表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`subdomain_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of domain_subdomain
-- ----------------------------
INSERT INTO `domain_subdomain` VALUES (1367363864945049602, 'w*.mm3.cm', 1367362858739908609, 'admin', '2021-03-04 14:38:44', NULL, NULL, 1);
INSERT INTO `domain_subdomain` VALUES (1367369539276324865, 'd*.dentalmatrix.net', 1367367984464609282, 'admin', '2021-03-04 15:01:17', NULL, NULL, 1);
INSERT INTO `domain_subdomain` VALUES (1367369571274670081, 'w*.dentalmatrix.net', 1367367984464609282, 'admin', '2021-03-04 15:01:25', NULL, NULL, 1);
INSERT INTO `domain_subdomain` VALUES (1367369605877678081, 'm*.dentalmatrix.net', 1367367984464609282, 'admin', '2021-03-04 15:01:33', NULL, NULL, 1);
INSERT INTO `domain_subdomain` VALUES (1367375952341975042, 'w*.office365-update.com', 1367370822053871618, 'admin', '2021-03-04 15:26:46', NULL, NULL, 1);
INSERT INTO `domain_subdomain` VALUES (1417852248830861313, 'fsdfdsfs', 1417777035900444673, 'admin', '2021-07-21 22:21:33', NULL, NULL, 1);

-- ----------------------------
-- Table structure for domain_whois_register
-- ----------------------------
CREATE TABLE IF NOT EXISTS `domain_whois_register`  (
  `whois_register_id` bigint(255) NOT NULL COMMENT '',
  `register_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '注册者',
  `register_organization` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '注册机构',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `telephone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '电话',
  `register_time` datetime(0) NULL DEFAULT NULL COMMENT '注册时间',
  `exceed_time` datetime(0) NULL DEFAULT NULL COMMENT '过期时间',
  `upd_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `domain_facilitator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名服务商',
  `domain_server` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名服务器',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报域名表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`whois_register_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of domain_whois_register
-- ----------------------------
INSERT INTO `domain_whois_register` VALUES (1367370100650360834, ' WhoisGuard Protected', NULL, '9cac615358c144ebbc48ce7500fdaaec.protect@whoisguard.com', ' ', '+507.8365503', '2019-11-21 15:02:44', '2021-11-21 15:03:05', '2020-11-24 15:02:03', 'NAMECHEAP INC', 'brit.ns.cloudflare.com; ernest.ns.cloudflare.com', 1367367984464609282, 'admin', '2021-03-04 15:03:31', NULL, NULL, 1);
INSERT INTO `domain_whois_register` VALUES (1367376451195715586, 'WhoisGuard Protected', NULL, 'df8799311c624e36aa563d894a223968.protect@whoisguard.com', ' ', ' +507.8365503', '2019-04-19 15:28:08', '2021-04-19 15:28:28', '2020-06-02 15:27:23', 'NAMECHEAP INC', 'rajeev.ns.cloudflare.com; kiki.ns.cloudflare.com', 1367370822053871618, 'admin', '2021-03-04 15:28:45', NULL, NULL, 1);
INSERT INTO `domain_whois_register` VALUES (1417852360776835073, 'dsfds', NULL, 'dsfs', 'sdfds', 'sdfdsfds', '2021-07-21 14:18:25', '2021-07-21 14:18:27', '2021-07-21 14:18:18', 'dsfds', 'dsfds', 1417777035900444673, 'admin', '2021-07-21 22:22:00', NULL, NULL, 1);

-- ----------------------------
-- Table structure for email_backcheck
-- ----------------------------
CREATE TABLE IF NOT EXISTS `email_backcheck`  (
  `email_backcheck_id` bigint(11) NOT NULL,
  `domain_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `information_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '情报内容',
  `register_time` datetime(0) NULL DEFAULT NULL COMMENT '注册时间',
  `exceed_time` datetime(0) NULL DEFAULT NULL COMMENT '过期时间',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报email_id',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  PRIMARY KEY (`email_backcheck_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of email_backcheck
-- ----------------------------
INSERT INTO `email_backcheck` VALUES (1367389257471213569, '1*.xyz', '194.58.112.174', ' ', '2018-11-08 16:19:10', '2021-11-08 16:19:27', 'admin', '2021-03-04 16:19:39', NULL, NULL, 1, 1367388826271596545, 'threat_email');
INSERT INTO `email_backcheck` VALUES (1367389455287173122, '1*.xyz', '185.26.112.217', '远控', '2020-03-09 16:20:12', '2021-03-09 16:20:18', 'admin', '2021-03-04 16:20:26', NULL, NULL, 1, 1367388826271596545, 'threat_email');
INSERT INTO `email_backcheck` VALUES (1367389698116403201, '1*.pw', '194.58.112.174', '远控', '2018-12-06 16:20:55', '2020-12-06 16:21:04', 'admin', '2021-03-04 16:21:24', NULL, NULL, 1, 1367388826271596545, 'threat_email');
INSERT INTO `email_backcheck` VALUES (1417854702519672834, 'sfsd', 'dsfds', 'fdsfds', '2021-07-21 14:27:46', '2021-07-22 14:27:47', 'admin', '2021-07-21 22:31:18', NULL, NULL, 1, 1417436760661385218, 'threat_email');

-- ----------------------------
-- Table structure for engine_checkout_rate
-- ----------------------------
CREATE TABLE IF NOT EXISTS `engine_checkout_rate`  (
  `engine_checkout_id` bigint(20) NOT NULL,
  `engine_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '引擎名称',
  `result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '结果',
  `detection_date` datetime(0) NULL DEFAULT NULL COMMENT '检测日期',
  `threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报表id',
  `engine_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '引擎类型',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`engine_checkout_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报详情-多引擎检出率 ' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for hash_behavior_signature
-- ----------------------------
CREATE TABLE IF NOT EXISTS `hash_behavior_signature`  (
  `behavior_signature_id` bigint(20) NOT NULL,
  `behavior_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '行为类型（高危行为、可疑行为、低危行为）',
  `behavior_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '行为名称',
  `behavior_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '行为内容',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报hash表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`behavior_signature_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报详情-行为签名' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of hash_behavior_signature
-- ----------------------------
INSERT INTO `hash_behavior_signature` VALUES (1367366160781230082, 'middle_level', '反逆向工程', ' 这个二进制可能包含被加密或被压缩的数据，可能被加壳', 1367365492603437058, 'admin', '2021-03-04 14:47:52', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367366275482861570, 'middle_level', '信息搜集', '安装消息钩子', 1367365492603437058, 'admin', '2021-03-04 14:48:19', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367366321636982785, 'high_level', '555', '555', 1367365172120862722, 'admin', '2021-03-04 14:48:30', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367366352754524161, 'low_level', '一般行为', '搜索并加载模块资源', 1367365492603437058, 'admin', '2021-03-04 14:48:38', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367367829829009410, 'low_level', '333', '333', 1367365172120862722, 'admin', '2021-03-04 14:54:30', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367368471700127745, 'middle_level', '222', '222', 1367365172120862722, 'admin', '2021-03-04 14:57:03', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367368512447791105, 'middle_level', '3333', '33', 1367365172120862722, 'admin', '2021-03-04 14:57:13', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367370084535844865, 'high_level', '3322', '111', 1367365172120862722, 'admin', '2021-03-04 15:03:27', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367372054201974786, 'low_level', '33322', '2353', 1367365172120862722, 'admin', '2021-03-04 15:11:17', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367372561226219521, 'middle_level', '777', '888', 1367365172120862722, 'admin', '2021-03-04 15:13:18', NULL, NULL, 1);
INSERT INTO `hash_behavior_signature` VALUES (1367372796191129602, 'high_level', '44', '88', 1367365172120862722, 'admin', '2021-03-04 15:14:14', NULL, NULL, 1);

-- ----------------------------
-- Table structure for hash_information
-- ----------------------------
CREATE TABLE IF NOT EXISTS `hash_information`  (
  `information_id` bigint(20) NOT NULL,
  `sample_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样本名称',
  `sample_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样本类型',
  `sample_size` bigint(20) NULL DEFAULT NULL COMMENT '样本大小',
  `md5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sha256` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `sha1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ss_deep` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁类型(ip\\hash\\domain)',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁id',
  PRIMARY KEY (`information_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of hash_information
-- ----------------------------
INSERT INTO `hash_information` VALUES (1367366025028386817, '9a509aa34c47f22086116b7df9ff9b432f1bbe985cfd7a3344bf7a2e48d87455-1614751367', 'PE32+ executable (GUI) x86-64, for MS Windows', 1659392, ' da6ad4d6bb7f851d684837e54d4ba0f0', '9a509aa34c47f22086116b7df9ff9b432f1bbe985cfd7a3344bf7a2e48d87455', 'fcbb0c54df0cc6be8b52aa7ced9d62e666d0b40e', '12288:5xymzxzoD6Dlvb84MEuncY5Z0n9NPg656q5M:v7HzRucY5Zyi656q', 'admin', '2021-03-04 14:47:19', NULL, NULL, 1, 'threat_hash', 1367365492603437058);

-- ----------------------------
-- Table structure for intelligence_agg_source
-- ----------------------------
CREATE TABLE IF NOT EXISTS `intelligence_agg_source`  (
  `source_id` bigint(255) NOT NULL,
  `intelligence_source_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '情报源类型（微步情报、开源情报）',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁类型(ip\\hash\\domain)',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁id',
  `find_time` datetime(0) NULL DEFAULT NULL COMMENT '时间',
  `information_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '情报内容',
  `valid_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '有效状态',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`source_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of intelligence_agg_source
-- ----------------------------
INSERT INTO `intelligence_agg_source` VALUES (1416079500232187906, 'aa', 'threat_ip', 1, '2021-07-15 16:53:44', 'aa', '11', 'admin', '2021-07-17 00:57:17', NULL, NULL, 1);
INSERT INTO `intelligence_agg_source` VALUES (1416079573728976897, 'vvv', 'threat_ip', 1, '2021-07-16 16:54:02', 'vv', '11', 'admin', '2021-07-17 00:57:35', NULL, NULL, 1);
INSERT INTO `intelligence_agg_source` VALUES (1416079647896854529, 'bb', 'threat_ip', 1, '2021-07-16 16:54:16', 'bb', '11', 'admin', '2021-07-17 00:57:52', NULL, NULL, 1);
INSERT INTO `intelligence_agg_source` VALUES (1417851392572088321, 'sdfs', 'threat_domain', 1417777035900444673, '2021-07-21 14:14:37', 'ssf', '0', 'admin', '2021-07-21 22:18:09', NULL, NULL, 1);
INSERT INTO `intelligence_agg_source` VALUES (1417853821740998657, 'fsfsd', 'threat_hash', 1367365492603437058, '2021-07-21 14:24:15', 'sfsd', '0', 'admin', '2021-07-21 22:27:48', NULL, NULL, 1);
INSERT INTO `intelligence_agg_source` VALUES (1514141541164187649, '互联网', 'threat_ip', 1499391799688175618, '2022-04-13 15:20:30', '情报', '11', 'admin', '2022-04-13 15:20:49', NULL, NULL, 1);
INSERT INTO `intelligence_agg_source` VALUES (1514144564225572866, '互联网', 'threat_domain', 1367370822053871618, '2022-04-13 15:32:40', '漏洞情报', '11', 'admin', '2022-04-13 15:32:50', NULL, NULL, 1);
INSERT INTO `intelligence_agg_source` VALUES (1514162438168182785, 'WEB', 'threat_url', 1367364365883359233, '2022-04-13 16:43:45', 'QQ', '11', 'admin', '2022-04-13 16:43:52', NULL, NULL, 1);

-- ----------------------------
-- Table structure for intelligence_digital_certificate
-- ----------------------------
CREATE TABLE IF NOT EXISTS `intelligence_digital_certificate`  (
  `digital_certificate_id` bigint(20) NOT NULL,
  `certificate_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '证书名称',
  `certificate_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '使用者',
  `issuer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '颁发者',
  `certificate_start_time` datetime(0) NULL DEFAULT NULL COMMENT '开始时间',
  `certificate_invalid_time` datetime(0) NULL DEFAULT NULL COMMENT '失效时间',
  `certificate_fingerprint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '证书指纹',
  `certificate_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '证书状态',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报ip表id',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁类型(ip domain hash)',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`digital_certificate_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of intelligence_digital_certificate
-- ----------------------------
INSERT INTO `intelligence_digital_certificate` VALUES (1417066307753172994, 'dsfdsfds', 'sfsdfsd', 'dsfdsfs', '2021-07-19 10:14:57', '2021-07-19 10:15:01', 'dfdsfds', 'sfds', 1417064834025742337, 'threat_ip', 'admin', '2021-07-19 18:18:30', NULL, NULL, 1);
INSERT INTO `intelligence_digital_certificate` VALUES (1417850628290207745, 'sfs', 'sfsd', 'fsd', '2021-07-21 14:11:27', '2021-07-22 14:11:32', 'dsfsd', 'sfs', 1417848333708124162, 'threat_ip', 'admin', '2021-07-21 22:15:07', NULL, NULL, 1);
INSERT INTO `intelligence_digital_certificate` VALUES (1417852599936049154, 'dfsdfs', 'sfsd', 'sfdsfsd', '2021-07-21 14:19:02', '2021-07-21 14:19:07', 'sfsdfds', 'sfdsfsd', 1417777035900444673, 'threat_domain', 'admin', '2021-07-21 22:22:57', NULL, NULL, 1);
INSERT INTO `intelligence_digital_certificate` VALUES (1514141216491503618, 'adsdf', 'admin', 'sadf', '2022-04-13 15:19:22', '2022-04-13 15:19:28', 'afdf', 'asdf', 1499391799688175618, 'threat_ip', 'admin', '2022-04-13 15:19:32', NULL, NULL, 1);
INSERT INTO `intelligence_digital_certificate` VALUES (1514145110256844802, '高级', 'ad', '政府', '2022-04-13 15:34:34', '2022-04-13 15:34:47', '1', '有效', 1367370822053871618, 'threat_domain', 'admin', '2022-04-13 15:35:00', NULL, NULL, 1);

-- ----------------------------
-- Table structure for intelligence_event
-- ----------------------------
CREATE TABLE IF NOT EXISTS `intelligence_event`  (
  `event_id` bigint(20) NOT NULL,
  `find_time` datetime(0) NULL DEFAULT NULL,
  `intelligence_source_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁类型(ip\\hash\\domain)',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`event_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of intelligence_event
-- ----------------------------
INSERT INTO `intelligence_event` VALUES (1417065986154913793, '2021-07-19 10:13:47', 'aaa', 'threat_ip', 1417064834025742337, 'admin', '2021-07-19 18:17:14', NULL, NULL, 1);
INSERT INTO `intelligence_event` VALUES (1417848753092386818, '2021-07-21 14:04:09', 'aaa', 'threat_ip', 1417848333708124162, 'admin', '2021-07-21 22:07:40', NULL, NULL, 1);
INSERT INTO `intelligence_event` VALUES (1417851427217039361, '2021-07-21 14:14:47', 'sfsd', 'threat_domain', 1417777035900444673, 'admin', '2021-07-21 22:18:17', NULL, NULL, 1);
INSERT INTO `intelligence_event` VALUES (1514141618767200257, '2022-04-13 15:21:04', '互联网', 'threat_ip', 1499391799688175618, 'admin', '2022-04-13 15:21:08', NULL, NULL, 1);
INSERT INTO `intelligence_event` VALUES (1514144636673785858, '2022-04-13 15:33:05', '调查问卷', 'threat_domain', 1367370822053871618, 'admin', '2022-04-13 15:33:07', NULL, NULL, 1);

-- ----------------------------
-- Table structure for ip_back_check_domain
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ip_back_check_domain`  (
  `back_check_domain_id` bigint(20) NOT NULL,
  `find_time` datetime(0) NULL DEFAULT NULL COMMENT '时间',
  `domain_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报ip表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`back_check_domain_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报详情-IP反查 域名记录' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of ip_back_check_domain
-- ----------------------------
INSERT INTO `ip_back_check_domain` VALUES (1417066131462381569, '2021-07-19 10:14:21', 'fdsfs', 1417064834025742337, 'admin', '2021-07-19 18:17:48', NULL, NULL, 1);
INSERT INTO `ip_back_check_domain` VALUES (1417850258897854466, '2021-07-21 14:10:09', 'sfsd', 1417848333708124162, 'admin', '2021-07-21 22:13:39', NULL, NULL, 1);
INSERT INTO `ip_back_check_domain` VALUES (1514142306863742978, '2022-04-13 15:23:50', 'DNS', 1499391799688175618, 'admin', '2022-04-13 15:23:52', NULL, NULL, 1);

-- ----------------------------
-- Table structure for ip_back_check_history
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ip_back_check_history`  (
  `back_check_history_id` bigint(20) NOT NULL,
  `record_time` datetime(0) NULL DEFAULT NULL,
  `domain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `threat_ip_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报ip表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`back_check_history_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报详情-IP反查  历史域名记录' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for ip_back_check_rdns
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ip_back_check_rdns`  (
  `back_check_rdns_id` bigint(20) NOT NULL,
  `rdns_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'rdns名称',
  `record_time` datetime(0) NULL DEFAULT NULL COMMENT '收录时间',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报ip表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`back_check_rdns_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of ip_back_check_rdns
-- ----------------------------
INSERT INTO `ip_back_check_rdns` VALUES (1417066166275104769, 'dsfdsf', '2021-07-19 10:14:29', 1417064834025742337, 'admin', '2021-07-19 18:17:57', NULL, NULL, 1);
INSERT INTO `ip_back_check_rdns` VALUES (1417850295237304322, 'sdfsdf', '2021-07-21 14:10:17', 1417848333708124162, 'admin', '2021-07-21 22:13:47', NULL, NULL, 1);
INSERT INTO `ip_back_check_rdns` VALUES (1514142349016498177, 'rfnd', '2022-04-13 15:24:00', 1499391799688175618, 'admin', '2022-04-13 15:24:02', NULL, NULL, 1);

-- ----------------------------
-- Table structure for ip_open_port
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ip_open_port`  (
  `open_port_id` bigint(20) NOT NULL,
  `upd_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `port` int(255) NULL DEFAULT NULL COMMENT '端口',
  `protocol` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '协议',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报ip表id',
  `create_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`open_port_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报详情-开放端口' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of ip_open_port
-- ----------------------------
INSERT INTO `ip_open_port` VALUES (1417066234956832769, '2021-07-19 10:14:45', 56, 'http', 'fsf', 1417064834025742337, 'admin', '2021-07-19 18:18:13', NULL, NULL, 1);
INSERT INTO `ip_open_port` VALUES (1417850533696069634, '2021-07-21 14:11:13', 80, 'http', 'afsf', 1417848333708124162, 'admin', '2021-07-21 22:14:44', NULL, NULL, 1);
INSERT INTO `ip_open_port` VALUES (1514141303577837570, '2022-04-13 15:19:51', 133, 'http', '端口开放', 1499391799688175618, 'admin', '2022-04-13 15:19:53', NULL, NULL, 1);
INSERT INTO `ip_open_port` VALUES (1514141394749423618, '2022-04-13 15:20:12', 1009, 'www', '端口开放', 1499391799688175618, 'admin', '2022-04-13 15:20:15', NULL, NULL, 1);

-- ----------------------------
-- Table structure for threat_intelligence_domain
-- ----------------------------
CREATE TABLE IF NOT EXISTS `threat_intelligence_domain`  (
  `domain_id` bigint(20) NOT NULL,
  `domain_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名',
  `domain_facilitator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名服务商',
  `domain_server` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名服务器',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型(ip、域名、hash)',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁id',
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '平台标签',
  `user_tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户标记',
  `valid_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `find_time` datetime(0) NULL DEFAULT NULL COMMENT '发现时间',
  `threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`domain_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of threat_intelligence_domain
-- ----------------------------
INSERT INTO `threat_intelligence_domain` VALUES (1367362858739908609, 'st.z.mm3.cm', '无', '无', NULL, NULL, '97959510-FA6F-46F7-927A-F6360B7009EE', '6E0C69BB-4240-4D5F-BBFC-FCDE2D4241BB', '11', '2021-02-02 14:34:32', 'threat_domain', 'admin', '2021-03-04 14:34:45', NULL, NULL, 1);
INSERT INTO `threat_intelligence_domain` VALUES (1367367984464609282, 'dentalmatrix.net', 'NAMECHEAP INC', 'brit.ns.cloudflare.com; ernest.ns.cloudflare.com', NULL, NULL, '97959510-FA6F-46F7-927A-F6360B7009EE', 'F8B82217-51FB-41DE-A69F-6810690FCDFF', '11', '2020-11-24 14:54:42', 'threat_domain', 'admin', '2021-03-04 14:55:07', NULL, NULL, 1);
INSERT INTO `threat_intelligence_domain` VALUES (1367370822053871618, 'office365-update.com', ' NAMECHEAP INC', 'rajeev.ns.cloudflare.com; kiki.ns.cloudflare.com', NULL, NULL, '97959510-FA6F-46F7-927A-F6360B7009CC,97959510-FA6F-46F7-927A-F6360B700CCC', 'F8B82217-51FB-41DE-A69F-6810690FCDFF', '11', '2021-03-04 15:06:04', 'threat_domain', 'admin', '2021-03-04 15:06:23', NULL, NULL, 1);
INSERT INTO `threat_intelligence_domain` VALUES (1514155269892931586, '255.255.255.255', '移动', '交换机', 'threat_hash', 1367365492603437058, NULL, NULL, '0', '2022-04-13 16:15:04', NULL, 'admin', '2022-04-13 16:15:23', NULL, NULL, 1);
INSERT INTO `threat_intelligence_domain` VALUES (1514162715445231618, '122', '移动', '铁通', 'threat_url', 1367364365883359233, NULL, NULL, '11', '2022-04-13 16:44:22', NULL, 'admin', '2022-04-13 16:44:58', NULL, NULL, 1);

-- ----------------------------
-- Table structure for threat_intelligence_email
-- ----------------------------
CREATE TABLE IF NOT EXISTS `threat_intelligence_email`  (
  `email_id` bigint(20) NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `valid_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `find_time` datetime(0) NULL DEFAULT NULL COMMENT '发现时间',
  `threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`email_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报ip' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of threat_intelligence_email
-- ----------------------------
INSERT INTO `threat_intelligence_email` VALUES (1367388826271596545, 'billkillmenow@gmail.com', '11', '2021-03-04 16:17:51', 'threat_email', 'admin', '2021-03-04 16:17:56', NULL, NULL, 1);

-- ----------------------------
-- Table structure for threat_intelligence_hash
-- ----------------------------
CREATE TABLE IF NOT EXISTS `threat_intelligence_hash`  (
  `hash_id` bigint(20) NOT NULL,
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件名称',
  `sha256` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'sha256',
  `find_time` datetime(0) NULL DEFAULT NULL COMMENT '提交时间',
  `virus_family` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '病毒家族',
  `virus_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '病毒类型',
  `labeled_sample` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样本标签',
  `operate_environment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运行环境',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型(ip、域名、hash)',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁id',
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '平台标签',
  `user_tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户标记',
  `valid_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`hash_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报hash' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of threat_intelligence_hash
-- ----------------------------
INSERT INTO `threat_intelligence_hash` VALUES (1367365492603437058, ' /opt/virus/da/6a/da6ad4d6bb7f851d684837e54d4ba0f0', ' 9a509aa34c47f22086116b7df9ff9b432f1bbe985cfd7a3344bf7a2e48d87455', '2021-03-03 14:44:57', '无', '无', 'lang_chinese，timestamp_exception', 'win7_sp1_enx64_office2013', NULL, NULL, NULL, NULL, '11', 'threat_hash', 'admin', '2021-03-04 14:45:13', NULL, NULL, 1);
INSERT INTO `threat_intelligence_hash` VALUES (1367374491247788033, NULL, '4574730667b3925b193084622759114d9ac3afdaa5f5ccac40674549a14565ca', '2020-07-14 15:20:36', '无', '无', NULL, NULL, 'threat_domain', 1367370822053871618, NULL, NULL, NULL, NULL, 'admin', '2021-03-04 15:20:58', NULL, NULL, 1);
INSERT INTO `threat_intelligence_hash` VALUES (1417066028894871554, NULL, 'fdsfsd', '2021-07-19 10:13:57', 'fsfs', 'sfsdf', NULL, NULL, 'threat_ip', 1417064834025742337, NULL, NULL, NULL, NULL, 'admin', '2021-07-19 18:17:24', NULL, NULL, 1);
INSERT INTO `threat_intelligence_hash` VALUES (1417848800286695425, NULL, 'aaa', '2021-07-21 14:04:21', 'aaa', 'aaa', NULL, NULL, 'threat_ip', 1417848333708124162, NULL, NULL, NULL, NULL, 'admin', '2021-07-21 22:07:51', NULL, NULL, 1);
INSERT INTO `threat_intelligence_hash` VALUES (1417851503578537986, NULL, 'dsfsdf', '2021-07-21 14:15:06', 'sffd', 'sfds', NULL, NULL, 'threat_domain', 1417777035900444673, NULL, NULL, NULL, NULL, 'admin', '2021-07-21 22:18:36', NULL, NULL, 1);
INSERT INTO `threat_intelligence_hash` VALUES (1417854551197573122, NULL, 'sfdsf', '2021-07-21 14:27:12', 'safs', 'sfsd', NULL, NULL, 'threat_url', 1415336127573614594, NULL, NULL, NULL, NULL, 'admin', '2021-07-21 22:30:42', NULL, NULL, 1);
INSERT INTO `threat_intelligence_hash` VALUES (1514141783884365826, NULL, 'sha256', '2022-04-13 15:21:45', '熊猫', '爬虫', NULL, NULL, 'threat_ip', 1499391799688175618, NULL, NULL, NULL, NULL, 'admin', '2022-04-13 15:21:47', NULL, NULL, 1);
INSERT INTO `threat_intelligence_hash` VALUES (1514162795376082946, NULL, '256', '2022-04-13 16:45:15', '烧香', '强', NULL, NULL, 'threat_url', 1367364365883359233, NULL, NULL, NULL, NULL, 'admin', '2022-04-13 16:45:17', NULL, NULL, 1);

-- ----------------------------
-- Table structure for threat_intelligence_ip
-- ----------------------------
CREATE TABLE IF NOT EXISTS `threat_intelligence_ip`  (
  `ip_id` bigint(20) NOT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ip地址',
  `geographical_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址位置',
  `asn` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'asn',
  `user_tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户标签',
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '平台标签',
  `valid_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `find_time` datetime(0) NULL DEFAULT NULL COMMENT '发现时间',
  `threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型(ip、域名、hash)',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁id',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`ip_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '威胁情报ip' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of threat_intelligence_ip
-- ----------------------------
INSERT INTO `threat_intelligence_ip` VALUES (1, '172.168.11.211', '黑龙江', '111111111', '6E0C69BB-4240-4D5F-BBFC-FCDE2D4241BF,F8B82217-51FB-41DE-A69F-6810690FCDF3', '97959510-FA6F-46F7-927A-F6360B7009EC,AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-01-12 14:40:46', 'threat_ip', NULL, NULL, 'admin', '2021-01-05 13:26:41', 'admin', '2021-01-05 14:43:53', 2);
INSERT INTO `threat_intelligence_ip` VALUES (1351351514827882498, '101.99.95.176', 'Malaysia', 'AS201133 Verdina Ltd.', NULL, NULL, NULL, NULL, 'threat_ip', NULL, NULL, 'admin', '2021-01-19 10:11:23', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1351352891838877698, '101.99.95.176', 'Malaysia', 'AS201133 Verdina Ltd.', NULL, NULL, '11', NULL, 'threat_ip', NULL, NULL, 'admin', '2021-01-19 10:16:51', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1351711612934942721, '175.126.123.219', 'Daegu, Korea, Republic of', 'AS9318 SK Broadband Co Ltd', NULL, NULL, '11', NULL, 'threat_ip', NULL, NULL, 'admin', '2021-01-20 10:02:17', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1351777225392799745, '175.126.123.219', 'Daegu, Korea, Republic of', 'AS9318 SK Broadband Co Ltd', NULL, NULL, '11', NULL, 'threat_ip', NULL, NULL, 'admin', '2021-01-20 14:23:00', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1353984005812260866, '172.16.2.121', 'Daegu, Korea, Republic of aa', 'AS9318 SK Broadband Co Ltd aa', 'F8B82217-51FB-41DE-A69F-6810690FCDF3,BF125FB6-B4E6-4F7C-9E65-B9A165029F42', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-01-26 16:31:33', 'threat_ip', NULL, NULL, 'admin', '2021-01-20 10:02:17', 'admin', '2021-01-27 13:54:58', 2);
INSERT INTO `threat_intelligence_ip` VALUES (1354297387673796609, '175.126.123.209', 'Daegu, Korea, Republic of', 'AS9318 SK Broadband Co Ltd', NULL, NULL, '11', NULL, 'threat_ip', NULL, NULL, 'admin', '2021-01-20 10:02:17', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1367368348538585089, '104.21.28.192', '美国', '13335（CLOUDFLARENET, US）', '6E0C69BB-4240-4D5F-BBFC-FCDE2D4241BB', '97959510-FA6F-46F7-927A-F6360B7009EE', '11', '2021-03-04 14:56:18', NULL, 'threat_domain', 1367367984464609282, 'admin', '2021-03-04 14:56:33', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1367374719216599041, '104.21.18.180', '美国', '13335（CLOUDFLARENET, US）', '6E0C69BB-4240-4D5F-BBFC-FCDE2D4241BB', '97959510-FA6F-46F7-927A-F6360B7009EE', '11', '2021-03-04 15:21:37', NULL, 'threat_domain', 1367370822053871618, 'admin', '2021-03-04 15:21:52', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1367376872509358081, '202.104.242.37', '中国 广东省 汕头市', 'CHINATELECOM-GUANGDONG-IDC Guangdong, CN', 'C02556C2-98CB-4A46-A01A-65BB17286405,818E74C1-B1F1-43B3-ACBD-DD88B54FF166', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-03-04 15:29:50', 'threat_ip', NULL, NULL, 'admin', '2021-03-04 15:30:26', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1369504679753539585, '2.2.2.2', '南京', '%3c%3e%3c%69%6d%67%20%73%72%63%3d%31%20%6f%6e%65%72%72%6f%72%3d%61%6c%65%72%74%28%31%29%3e', '6E0C69BB-4240-4D5F-BBFC-FCDE2D4241BF', '97959510-FA6F-46F7-927A-F6360B7009EC', '0', '2021-03-10 12:26:54', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-03-10 12:25:34', 'lhl', '2021-03-10 13:53:23', 4);
INSERT INTO `threat_intelligence_ip` VALUES (1414473742350860290, '111.197.249.248', '中国 北京市', 'CHINA169-BJ China Unicom Beijing Province Network, CN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-04-23 14:36:40', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-12 14:36:34', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414475852333236225, '36.103.237.2', '中国 宁夏回族自治区 中卫市', 'CHINANET-NINGXIA-ZHONGWEI-IDC CHINANET NINGXIA province ZHONGWEI IDC network, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', '97959510-FA6F-46F7-927A-F6360B7009EC', '0', '2021-04-22 14:44:23', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-12 14:44:58', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414476523975524354, '39.99.153.26', '中国 北京市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', '3BDADC19-BDE5-4B3B-A62D-41CAB4912D36', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-03-05 14:46:52', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-12 14:47:38', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414476793891569666, '39.103.181.128', '中国 北京市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', '3BDADC19-BDE5-4B3B-A62D-41CAB4912D36', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-03-05 14:48:43', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-12 14:48:42', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414478148597235713, '5.188.168.187', '土耳其 伊斯坦布尔省 伊斯坦布尔', 'GHOST, RU', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-05 14:51:39', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-12 14:54:05', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414479950155661313, '24.121.74.59', '美国 德克萨斯州', 'SUDDENLINK-COMMUNICATIONS, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-01 15:01:13', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-12 15:01:15', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414480283468611586, '24.208.29.54', '美国 威斯康星州 奥什科什', 'TWC-10796-MIDWEST, US', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-20 15:02:29', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-12 15:02:34', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414831684510072833, '1.116.230.132', '中国 上海市', NULL, '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-11 14:18:42', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:18:55', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414831902701961217, '5.206.227.228', '荷兰 南荷兰省 艾瑟尔河畔卡佩勒', 'DOTSI, PT', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-05 14:19:44', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:19:47', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414832207745302530, '8.133.179.231', '中国 上海市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-04-21 14:20:44', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:20:59', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414832459676172289, '8.140.111.1', '中国 北京市', NULL, '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-03-13 14:21:56', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:21:59', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414832707811196930, '14.18.74.55', '中国 广东省 广州市', 'CT-GUANGZHOU-IDC CHINANET Guangdong province network, CN', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-05-27 14:22:59', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:22:59', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414833003861950466, '27.18.18.25', '中国 湖北省 武汉市', 'CHINANET-BACKBONE No.31,Jin-rong Street, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-21 14:24:13', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:24:09', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414833398902472706, '27.18.122.144', '中国 湖北省 武汉市', 'CHINANET-BACKBONE No.31,Jin-rong Street, CN', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-18 14:25:51', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:25:43', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414833711101296641, '27.115.124.101', '中国 上海市', 'CNCGROUP-SH China Unicom Shanghai network, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-05 14:26:59', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:26:58', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414833935282651137, '27.199.149.117', '中国 山东省 济宁市', 'CHINA169-BACKBONE CHINA UNICOM China169 Backbone, CN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-27 14:27:54', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:27:51', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414834317329219586, '34.77.162.8', '比利时 布鲁塞尔首都大区 布鲁塞尔', 'GOOGLE, US', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-03-22 14:29:14', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:29:22', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414834584716099586, '34.86.35.20', '美国 哥伦比亚特区 华盛顿', 'GOOGLE, US', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-04-03 14:30:21', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:30:26', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414836402477121538, '116.85.31.32', '中国 广东省 广州市', 'XJKJ Beijing Xiaoju Science and Technology Co., Ltd., CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-06 14:37:28', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:37:39', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414837250527641602, '58.232.76.47', '韩国 忠清北道 Tyundyu', 'KB-AS SK Broadband Co Ltd, KR', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-13 14:41:06', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:41:02', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414837459403980801, '70.23.89.152', '美国 纽约州 纽约', 'UUNET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-20 14:41:58', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:41:51', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414837959054639105, '178.128.16.168', '新加坡 新加坡 Singapore', 'DIGITALOCEAN-ASN, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-28 14:43:58', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:43:51', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414838220519161857, '182.217.50.173', '韩国 首尔特别市 首尔', 'POWERVIS-AS-KR LG POWERCOMM, KR', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-14 14:44:53', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:44:53', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414838527881953282, '192.241.219.217', '美国 加利福尼亚州 旧金山', 'DIGITALOCEAN-ASN, US', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-14 14:46:06', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:46:06', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414840311182573570, '222.186.160.157', '中国 江苏省 镇江市', 'CHINANET-JIANGSU-PROVINCE-IDC AS Number for CHINANET jiangsu province backbone, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-15 14:53:14', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 14:53:11', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414844985746964481, '104.248.125.138', '美国 新泽西州 北伯根', 'DIGITALOCEAN-ASN, US', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-06 15:11:35', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:11:46', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414845772548063233, '101.198.0.156', '中国 北京市', 'QIHOO Beijing Qihu Technology Company Limited, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-01 15:14:57', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:14:53', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414845949325393921, '101.198.0.150', '中国 北京市', 'QIHOO Beijing Qihu Technology Company Limited, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-01 15:15:41', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:15:36', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414847124502265857, '45.146.164.125', '俄罗斯 莫斯科州 莫斯科', 'SELECTEL, RU', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-25 15:19:58', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:20:16', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414848323506978818, '47.102.212.112', '中国 上海市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-06-03 15:25:03', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:25:02', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414848539903705090, '45.89.107.79', '美国 加利福尼亚州 洛杉矶', 'DEDIPATH-LLC, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-19 15:25:53', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:25:53', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414848853545369601, '47.100.75.121', '中国 上海市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-06-14 15:27:14', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:27:08', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414849058248376321, '205.185.113.44', '美国 内华达州 拉斯维加斯', 'PONYNET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-25 15:28:01', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:27:57', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1414852259651567617, '91.132.58.7', '美国 新泽西州 皮斯卡特维', 'PARSUN-NETWORK-SOLUTIONS, AU', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-07 15:40:44', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-13 15:40:40', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415118427176091649, '39.100.33.142', '中国 北京市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-03-05 09:18:20', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 09:18:19', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415137865627688961, '159.89.118.117', '加拿大 安大略省 多伦多', 'DIGITALOCEAN-ASN, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-07-04 10:35:39', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 10:35:34', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415138022532407297, '35.231.151.7', '美国 南卡罗来纳州 北查尔斯顿', 'GOOGLE, US', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-17 10:36:19', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 10:36:11', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415138312685969410, '138.122.194.185', '美国 纽约州 纽约', 'networksdelmanana.com, HN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-03-05 10:37:13', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 10:37:20', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415138625606213633, '113.102.167.203', '中国 广东省 深圳市', 'CHINANET-BACKBONE No.31,Jin-rong Street, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 10:38:44', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 10:38:35', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415139439154388993, '103.249.87.117', '马来西亚 吉隆坡', 'GIGABIT-MY Gigabit Hosting Sdn Bhd, MY', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-11 10:41:54', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 10:41:49', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415141172660232193, '103.249.87.12', '马来西亚 吉隆坡', 'GIGABIT-MY Gigabit Hosting Sdn Bhd, MY', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-06 10:48:55', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 10:48:42', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415142187484667906, '103.159.64.202', '新加坡 新加坡 Singapore', NULL, '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-06 10:52:48', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 10:52:44', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415144222183481346, '103.155.146.6', '印度 北方邦 阿里格尔', 'ASCLLTD-AS Aligarh Smart City Limited, IN', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-03 11:00:49', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 11:00:49', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415144735864086530, '103.143.10.67', '美国 加利福尼亚州 洛杉矶', NULL, '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-13 11:02:44', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 11:02:52', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415146180491436033, '103.87.10.9', '中国 中国香港', 'TOPWAY-AS-AP TOPWAY GLOBAL LIMITED, HK', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-07-06 11:08:33', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 11:08:36', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415155084394848258, '103.40.172.189', '中国 中国香港', 'CYPRESSTEL-HK Cypresstel Global Network, HK', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 11:44:06', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 11:43:59', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415155315689742338, '103.40.172.173', '中国 中国香港', 'CYPRESSTEL-HK Cypresstel Global Network, HK', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-12 11:45:01', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 11:44:54', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415155560368660482, '101.251.238.50', '中国 北京市', 'CHINA169-BJ China Unicom Beijing Province Network, CN', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 11:46:00', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 11:45:53', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415155792854736898, '101.251.200.219', '中国 北京市', 'CHINANET-IDC-BJ-AP IDC, China Telecommunications Corporation, CN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 11:46:56', 'threat_ip', NULL, NULL, 'hz_wangxiao', '2021-07-14 11:46:48', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415203508586590209, '93.174.95.106', '荷兰 北荷兰省 赞斯塔德', 'INT-NETWORK, SC', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,3BDADC19-BDE5-4B3B-A62D-41CAB4912D36', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 14:56:16', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 14:56:24', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415203767433867265, '92.118.161.49', '美国', 'SOFTLAYER, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-08 14:57:31', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 14:57:26', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415204058694725634, '92.118.161.1', '美国', 'SOFTLAYER, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-11 14:58:28', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 14:58:35', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415204289293365249, '92.118.160.61', '美国 德克萨斯州 达拉斯', 'SOFTLAYER, US', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 14:59:41', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 14:59:30', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415204508160536577, '92.118.160.45', '美国 德克萨斯州 达拉斯', 'SOFTLAYER, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:00:31', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:00:23', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415205520980094977, '92.118.160.29', '美国 德克萨斯州 达拉斯', 'SOFTLAYER, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-27 15:03:40', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:04:24', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415206079502004225, '92.118.160.9', '美国 德克萨斯州 达拉斯', 'SOFTLAYER, US', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:06:25', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:06:37', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415208981117317122, '92.118.160.1', '美国 德克萨斯州 达拉斯', 'SOFTLAYER, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:17:53', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:18:09', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415209224248537089, '89.248.172.16', '荷兰 北荷兰省 赞斯塔德', 'INT-NETWORK, SC', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-04-03 15:19:14', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:19:07', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415209550032711682, '89.163.252.86', '德国 北莱茵－威斯特法伦州 杜塞尔多夫', 'MYLOC-AS IP Backbone of myLoc managed IT AG, DE', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-22 15:20:10', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:20:25', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415210594900946946, '84.238.24.35', '丹麦 中日德兰大区 Tranbjerg', 'BNAA-AS, DK', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-11 15:24:41', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:24:34', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415211991839059969, '82.221.105.7', '冰岛 大雷克雅未克区 雷克雅未克', 'THORDC-AS, IS', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-29 15:30:07', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:30:07', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415212180280750081, '82.221.105.6', '冰岛 大雷克雅未克区 雷克雅未克', 'THORDC-AS, IS', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-10 15:30:56', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:30:52', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415212365329248258, '81.198.240.73', '拉脱维亚 里加市 里加', 'APOLLO-AS Latvia, LV', 'FA2297DC-3F9F-4DF5-8C2A-715CD0C4AC50', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-09 15:31:46', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:31:36', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415212832889286658, '80.82.77.139', '荷兰 北荷兰省 赞斯塔德', 'INT-NETWORK, SC', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:33:36', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:33:27', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415212999906471937, '80.82.77.33', '荷兰 北荷兰省 赞斯塔德', 'INT-NETWORK, SC', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-06 15:34:16', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:34:07', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415213162259591170, '74.120.14.56', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:34:58', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:34:46', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415214457250951170, '74.120.14.55', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:40:05', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:39:55', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415214620812029953, '74.120.14.54', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-19 15:40:42', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:40:34', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415214910269337602, '74.120.14.53', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:41:57', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:41:43', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415215043312660481, '74.120.14.40', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:42:27', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:42:14', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415216169747525634, '74.120.14.39', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:43:25', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:46:43', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415217026731913218, '74.120.14.38', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:50:19', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:50:07', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415217219430821889, '74.120.14.37', '美国 密歇根州 安娜堡', 'CENSYS-ARIN-02, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:51:00', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:50:53', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415217611191398401, '71.6.199.23', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:52:41', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:52:27', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415217808294326274, '71.6.167.142', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:53:26', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:53:14', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415217970089603073, '71.6.165.200', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-11 15:54:03', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:53:52', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415218234150400002, '71.6.146.186', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:55:07', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:54:55', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415218421405102082, '71.6.146.185', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 15:55:51', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:55:40', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415218593518366721, '66.240.236.119', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 15:56:32', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 15:56:21', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415221948043014145, '66.240.219.146', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 16:09:51', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:09:41', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415222122052104193, '66.240.205.34', '美国 加利福尼亚州 圣地亚哥', 'CARINET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 16:10:36', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:10:22', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415222784836022274, '61.242.58.40', '中国 广东省 广州市', 'CNCGROUP-GZ China Unicom Guangzhou network, CN', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-13 16:13:10', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:13:00', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415223165477498881, '61.218.28.200', '中国 中国台湾 台北市', 'HINET Data Communication Business Group, TW', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-06 16:13:54', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:14:31', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415223513927692290, '60.29.78.178', '中国 天津市', 'CHINA169-BACKBONE CHINA UNICOM China169 Backbone, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 16:15:56', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:15:54', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415223695809490945, '59.177.36.26', '印度 德里国家首都辖区 德里', 'MTNL-AP Mahanagar Telephone Nigam Limited, IN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-10 16:16:48', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:16:37', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415223911333801985, '59.110.225.225', '中国 北京市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-07-12 16:17:31', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:17:29', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415224074278318082, '59.95.67.59', '印度 泰米尔纳德邦 霍苏尔', 'BSNL-NIB National Internet Backbone, IN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-24 16:18:17', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:18:08', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415224411336781826, '59.94.204.114', '印度 古吉拉特邦', '印度 古吉拉特邦', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-29 16:19:28', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:19:28', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415224584850944001, '59.94.180.176', '印度 喀拉拉邦 科泽科德', 'BSNL-NIB National Internet Backbone, IN', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-03 16:20:16', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:20:09', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415225250415685634, '59.93.25.78', '印度 喀拉拉邦 戈德亚姆', 'BSNL-NIB National Internet Backbone, IN', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-09 16:22:53', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:22:48', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415225480867524609, '58.255.15.91', '中国 广东省 惠州市', 'CHINA169-GZ China Unicom IP network China169 Guangdong province, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 16:23:52', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:23:43', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415227179082485761, '58.97.231.112', '柬埔寨 金边', '柬埔寨 金边', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-06-21 16:30:34', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:30:28', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415227366525931522, '51.178.41.176', '法国 上法兰西大区 鲁贝', 'OVH, FR', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-04 16:31:17', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:31:12', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415227605433487362, '49.143.32.6', '韩国 忠清北道 Tyundyu', 'HCNCHUNGJU-AS-KR HCN CHUNGBUK CABLE TV SYSTEMS, KR', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 16:32:21', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:32:09', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415227781703307265, '49.83.103.224', '中国 江苏省 盐城市', '中国 江苏省 盐城市', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 16:32:56', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:32:51', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415227963299893249, '49.64.220.39', '中国 江苏省 苏州市', 'CHINANET-JIANGSU-PROVINCE-IDC AS Number for CHINANET jiangsu province backbone, CN', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-07-12 16:33:46', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:33:35', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415228150625898498, '47.243.195.154', '中国 中国香港', 'CNNIC-ALIBABA-US-NET-AP Alibaba (US) Technology Co., Ltd., CN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-07-10 16:34:29', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:34:19', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415228318779740161, '45.229.54.119', '巴西 圣保罗州 圣保罗', 'Paulino Perreira Dos Santos ME, BR', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-03-26 16:35:11', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:35:00', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415228553992114177, '45.229.54.67', '巴西 圣保罗州 圣保罗', 'Paulino Perreira Dos Santos ME, BR', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-15 16:36:05', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:35:56', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415228956464943106, '45.140.90.210', '中国 中国香港', 'XNNET, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-01 16:37:36', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:37:32', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415229137847619585, '45.121.104.220', '中国 中国香港', 'CLOUDIVLIMITED-AS Cloud Iv Limited, HK', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-06 16:38:26', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:38:15', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415229460213436418, '45.83.67.41', '德国 柏林州 柏林', 'SCALEUP, DE', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-01 16:39:05', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:39:32', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415229633597575170, '45.83.66.182', '德国 柏林州 柏林', 'SCALEUP, DE', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-05-21 16:40:24', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:40:13', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415230098171269121, '42.240.133.39', '中国 广东省 广州市', 'CT-GUANGZHOU-IDC CHINANET Guangdong province network, CN', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 16:42:14', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:42:04', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415230252207083522, '42.236.10.93', '中国 河南省 郑州市', 'CHINA169-BACKBONE CHINA UNICOM China169 Backbone, CN', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-12 16:42:49', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:42:40', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415231062160740353, '39.98.116.9', '中国 北京市', 'CNNIC-ALIBABA-CN-NET-AP Hangzhou Alibaba Advertising Co.,Ltd., CN', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-06-22 16:45:54', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:45:54', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415231423592304641, '37.53.43.83', '乌克兰', 'UKRTELNET, UA', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 16:47:30', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:47:20', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415231575283503106, '36.255.223.184', '中国 中国香港', 'UCLOUD-HK-AS-AP UCLOUD INFORMATION TECHNOLOGY (HK) LIMITED, HK', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-06-24 16:48:05', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:47:56', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415231733928857601, '36.150.60.24', '中国 江苏省 南京市', 'CMNET-JIANGSU-AP China Mobile communications corporation, CN', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B,D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-07-13 16:48:43', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:48:34', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415231905555582977, '35.195.57.216', '比利时 布鲁塞尔首都大区 布鲁塞尔', 'GOOGLE, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', '97959510-FA6F-46F7-927A-F6360B7009EC', '11', '2021-07-04 16:49:22', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:49:15', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415232092806090753, '34.96.130.15', '中国 中国香港', 'GOOGLE, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 16:50:09', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:49:59', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415232250868436993, '34.96.130.2', '中国 中国香港', 'GOOGLE, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 16:50:43', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:50:37', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415232434138550273, '34.86.35.27', '美国 哥伦比亚特区 华盛顿', 'GOOGLE, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A,E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-03-21 16:51:28', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:51:21', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1415232685574492161, '34.86.35.15', '美国 哥伦比亚特区 华盛顿', 'GOOGLE, US', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2021-07-14 16:52:08', NULL, NULL, NULL, 'hz_wangxiao', '2021-07-14 16:52:21', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1417852129561632770, '3.3.3.3', 'sfsfs', 'safsf', NULL, NULL, NULL, '2021-07-21 14:17:32', NULL, 'threat_domain', 1417777035900444673, 'admin', '2021-07-21 22:21:05', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1499391799688175618, '1.1.1.1', 'aa', '', 'F8B82217-51FB-41DE-A69F-6810690FCDF3', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', '11', '2022-03-03 14:24:41', 'threat_ip', NULL, NULL, 'admin', '2022-03-03 22:30:37', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1514155026413584386, '1.1.2.3', '哈尔滨', 'asn', NULL, NULL, NULL, '2022-04-20 16:14:22', NULL, 'threat_hash', 1367365492603437058, 'admin', '2022-04-13 16:14:25', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1514161749773844481, '2.2.2.3', 'SDF', 'SF', NULL, NULL, NULL, '2022-04-13 16:40:55', NULL, 'threat_hash', 1367365492603437058, 'admin', '2022-04-13 16:41:08', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1514162082583478274, '2.2.2.89', '2222', '2222', NULL, NULL, NULL, '2022-04-13 16:42:12', NULL, 'threat_hash', 1367365492603437058, 'admin', '2022-04-13 16:42:27', NULL, NULL, 1);
INSERT INTO `threat_intelligence_ip` VALUES (1514162545659805697, '3.3.3.6', 'CHINA', 'ADG', NULL, NULL, NULL, '2022-04-13 16:44:15', NULL, 'threat_url', 1367364365883359233, 'admin', '2022-04-13 16:44:17', NULL, NULL, 1);

-- ----------------------------
-- Table structure for threat_intelligence_url
-- ----------------------------
CREATE TABLE IF NOT EXISTS `threat_intelligence_url`  (
  `url_id` bigint(20) NOT NULL,
  `url_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '网址',
  `host_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '主机名',
  `find_time` datetime(0) NULL DEFAULT NULL COMMENT '提交时间',
  `sha256` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '文件SHA256',
  `scan_result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扫描结果',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报id',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  `threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  `valid_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '有效状态',
  PRIMARY KEY (`url_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of threat_intelligence_url
-- ----------------------------
INSERT INTO `threat_intelligence_url` VALUES (1367363565945700353, 'http://st.z.mm3.cm/', NULL, '1970-01-01 14:36:35', '无', '无', 1367362858739908609, 'threat_domain', NULL, 'admin', '2021-03-04 14:37:33', NULL, NULL, 1, '11');
INSERT INTO `threat_intelligence_url` VALUES (1367363733722054658, 'http://st.z.mm3.cm/CGClass/qinglv/index.php', NULL, '1970-01-01 14:37:55', '无', '无', 1367362858739908609, 'threat_domain', NULL, 'admin', '2021-03-04 14:38:13', NULL, NULL, 1, '11');
INSERT INTO `threat_intelligence_url` VALUES (1367364141571981314, 'http://www.e-qlover.com.cn/', NULL, '2021-03-04 14:39:34', '无', NULL, NULL, NULL, 'threat_url', 'admin', '2021-03-04 14:39:50', NULL, NULL, 1, '11');
INSERT INTO `threat_intelligence_url` VALUES (1367364365883359233, 'st.z.mm3.cm/CGClass/qinglv/index.php	', NULL, '2021-03-04 14:40:39', '无', NULL, NULL, NULL, 'threat_url', 'admin', '2021-03-04 14:40:44', NULL, NULL, 1, '11');
INSERT INTO `threat_intelligence_url` VALUES (1417066078266023937, 'dsfdsf', NULL, '2021-07-19 10:14:08', 'dsfsd', 'dsfsd', 1417064834025742337, 'threat_ip', NULL, 'admin', '2021-07-19 18:17:36', NULL, NULL, 1, '11');
INSERT INTO `threat_intelligence_url` VALUES (1417848890258710530, 'aaavvvv', NULL, '2021-07-21 14:04:33', NULL, 'aaavvv', 1417848333708124162, 'threat_ip', NULL, 'admin', '2021-07-21 22:08:12', 'admin', '2021-07-21 22:11:23', 1, '11');
INSERT INTO `threat_intelligence_url` VALUES (1417851544816934914, 'sdfds', NULL, '2021-07-21 14:15:15', NULL, 'dsfds', 1417777035900444673, 'threat_domain', NULL, 'admin', '2021-07-21 22:18:45', NULL, NULL, 1, NULL);
INSERT INTO `threat_intelligence_url` VALUES (1514141891833167874, 'www.aa.com', NULL, '2022-04-13 15:22:09', NULL, '完成', 1499391799688175618, 'threat_ip', NULL, 'admin', '2022-04-13 15:22:13', NULL, NULL, 1, NULL);
INSERT INTO `threat_intelligence_url` VALUES (1514142261397487617, 'www.baidu.com', NULL, '2022-04-13 15:23:26', NULL, '扫描', 1499391799688175618, 'threat_ip', NULL, 'admin', '2022-04-13 15:23:41', NULL, NULL, 1, NULL);
INSERT INTO `threat_intelligence_url` VALUES (1514144904438153217, 'www.baidu1.com', NULL, '2022-04-13 15:34:02', NULL, '失败', 1367370822053871618, 'threat_domain', NULL, 'admin', '2022-04-13 15:34:11', NULL, NULL, 1, NULL);

-- ----------------------------
-- Table structure for threat_ip_domain_relate
-- ----------------------------
CREATE TABLE IF NOT EXISTS `threat_ip_domain_relate`  (
  `threat_relate_id` bigint(20) NOT NULL,
  `threat_ip_id` bigint(20) NULL DEFAULT NULL,
  `threat_domain_id` bigint(20) NULL DEFAULT NULL,
  `threat_hash_id` bigint(20) NULL DEFAULT NULL,
  `threat_url_id` bigint(20) NULL DEFAULT NULL,
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`threat_relate_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of threat_ip_domain_relate
-- ----------------------------
INSERT INTO `threat_ip_domain_relate` VALUES (1367368348857352193, NULL, 1367367984464609282, NULL, NULL, 'admin', '2021-03-04 14:56:34', NULL, NULL, 1);
INSERT INTO `threat_ip_domain_relate` VALUES (1367374719304679425, NULL, 1367370822053871618, NULL, NULL, 'admin', '2021-03-04 15:21:52', NULL, NULL, 1);
INSERT INTO `threat_ip_domain_relate` VALUES (1417851641525002242, NULL, 1417777035900444673, NULL, NULL, 'admin', '2021-07-21 22:19:08', NULL, NULL, 1);
INSERT INTO `threat_ip_domain_relate` VALUES (1417852129628741633, NULL, 1417777035900444673, NULL, NULL, 'admin', '2021-07-21 22:21:05', NULL, NULL, 1);
INSERT INTO `threat_ip_domain_relate` VALUES (1514155027067895810, NULL, NULL, 1367365492603437058, NULL, 'admin', '2022-04-13 16:14:25', NULL, NULL, 1);
INSERT INTO `threat_ip_domain_relate` VALUES (1514161749966782466, NULL, NULL, 1367365492603437058, NULL, 'admin', '2022-04-13 16:41:08', NULL, NULL, 1);
INSERT INTO `threat_ip_domain_relate` VALUES (1514162082713501698, NULL, NULL, 1367365492603437058, NULL, 'admin', '2022-04-13 16:42:27', NULL, NULL, 1);
INSERT INTO `threat_ip_domain_relate` VALUES (1514162545852743682, NULL, NULL, NULL, 1367364365883359233, 'admin', '2022-04-13 16:44:17', NULL, NULL, 1);

-- ----------------------------
-- Table structure for threat_type
-- ----------------------------
CREATE TABLE IF NOT EXISTS `threat_type`  (
  `threat_type_id` bigint(20) NOT NULL,
  `threat_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `parent_id` bigint(20) NULL DEFAULT NULL,
  `threat_type_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`threat_type_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of threat_type
-- ----------------------------
INSERT INTO `threat_type` VALUES (1, '威胁信息', 0, 'threat');
INSERT INTO `threat_type` VALUES (2, '威胁情报IP', 1, 'threat_ip');
INSERT INTO `threat_type` VALUES (3, '威胁情报域名', 1, 'threat_domain');
INSERT INTO `threat_type` VALUES (4, '威胁情报Hash', 1, 'threat_hash');
INSERT INTO `threat_type` VALUES (5, '威胁情报URL', 1, 'threat_url');
INSERT INTO `threat_type` VALUES (6, '威胁情报邮箱', 1, 'threat_email');
INSERT INTO `threat_type` VALUES (7, '国家信息安全漏洞库', 0, 'vuln');
INSERT INTO `threat_type` VALUES (8, '漏洞信息', 7, 'threat_vuln');
INSERT INTO `threat_type` VALUES (9, '漏洞预警', 7, 'threat_warn');

-- ----------------------------
-- Table structure for url_http_response
-- ----------------------------
CREATE TABLE IF NOT EXISTS `url_http_response`  (
  `id` bigint(20) NOT NULL,
  `final_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '最终网址',
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `status_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态码',
  `response_title` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '响应标题',
  `belong_threat_id` bigint(20) NULL DEFAULT NULL COMMENT '威胁情报id',
  `belong_threat_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '威胁情报类型',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

SET FOREIGN_KEY_CHECKS = 1;
