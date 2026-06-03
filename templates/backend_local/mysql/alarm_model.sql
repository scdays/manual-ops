/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.29
 Source Server Type    : MySQL
 Source Server Version : 50647
 Source Host           : 172.16.3.29:3306
 Source Schema         : alarm_model

 Target Server Type    : MySQL
 Target Server Version : 50647
 File Encoding         : 65001

 Date: 12/12/2022 11:17:20
*/
CREATE DATABASE IF NOT EXISTS `alarm_model`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE alarm_model;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for alarm_order
-- ----------------------------
CREATE TABLE IF NOT EXISTS `alarm_order`  (
  `order_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_number` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单流水号',
  `eoms_number` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '第三方工单号',
  `eoms_dispose_user` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '第三方工单处理人',
  `order_status` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单状态',
  `eoms_dispose_idea` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '第三方工单回复意见',
  `eoms_dispose_end_time` datetime(0) NULL DEFAULT NULL COMMENT '第三方处理结束时间',
  `order_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单名称[告警名称]',
  `order_classify` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单类别[父类型]',
  `order_type` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单类型 [vuln_result漏洞告警,port_result端口告警,weak_password_result弱口令告警]',
  `send_way` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '派单方式 [0自动派单1手动派单]',
  `order_detail` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单详情[冗余字段]',
  `dispose_idea` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处理意见',
  `order_level` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单级别',
  `incident_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '事件ID[告警id]',
  `order_dispose_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单处理人',
  `order_dispose_department` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单处理部门[对应所属业务系统]',
  `is_major` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '专业',
  `is_province` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属省份',
  `is_city` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属地市',
  `dispose_begin_time` datetime(0) NULL DEFAULT NULL COMMENT '处理开始时间',
  `dispose_end_time` datetime(0) NULL DEFAULT NULL COMMENT '处理结束时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `asset_org` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属组织机构',
  `asset_group_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属业务系统',
  PRIMARY KEY (`order_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 70 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of alarm_order
-- ----------------------------
INSERT INTO `alarm_order` VALUES (7, 'GD1616657898685', '4534534534535', NULL, '2', NULL, NULL, 'ICMP timestamp请求响应漏洞1', 'vuln', 'vuln_result', '1', NULL, 'test', '3', 'c31971d2de7945ecb5abb4e2ecaf9c84', 'admin', 'IPTV省级平台', '', '黑龙江省', '哈尔滨市', '2021-03-31 15:42:42', NULL, 'admin', '2021-03-25 15:38:19', 'admin', '2021-03-25 15:38:19', '2', NULL, NULL);
INSERT INTO `alarm_order` VALUES (8, 'GD1625022262925', NULL, NULL, '3', NULL, NULL, 'OpenSSH 用户枚举漏洞(CVE-2018-15473)【原理扫描】', 'vuln', 'vuln_result', '1', NULL, NULL, '2', '298b0b017a814a57921b22cfcebae6d0', 'admin', 'aaa', NULL, NULL, NULL, '2021-06-30 11:04:11', NULL, 'admin', '2021-06-30 11:04:24', '-1', '2021-06-30 11:07:39', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (9, 'GD1625033318721', NULL, NULL, '4', NULL, NULL, '检测到远端RPCBIND/PORTMAP正在运行中(CVE-1999-0632)', 'vuln', 'vuln_result', '1', NULL, NULL, '3', 'bcda1bccb3054d7e87f56c096313a643', 'admin', 'aaa', NULL, NULL, NULL, '2021-06-30 14:05:21', NULL, 'admin', '2021-06-30 14:08:40', '-1', '2021-06-30 14:11:55', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (10, 'GD1625033586891', NULL, NULL, '5', NULL, NULL, '检测到远端RPCBIND/PORTMAP正在运行中(CVE-1999-0632)', 'vuln', 'vuln_result', '1', NULL, NULL, '3', 'bcda1bccb3054d7e87f56c096313a643', 'admin', 'aaa', NULL, NULL, NULL, '2021-06-30 14:05:21', NULL, 'admin', '2021-06-30 14:13:08', '-1', '2021-06-30 14:16:23', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (11, 'GD1625033611100', NULL, NULL, '1', NULL, NULL, '检测到远端RPCBIND/PORTMAP正在运行中(CVE-1999-0632)', 'vuln', 'vuln_result', '1', NULL, NULL, '3', 'bcda1bccb3054d7e87f56c096313a643', 'admin', 'aaa', NULL, NULL, NULL, '2021-06-30 14:05:21', NULL, 'admin', '2021-06-30 14:13:32', '-1', '2021-06-30 14:16:47', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (12, 'GD1625033652419', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'qwe', 'aaa', NULL, NULL, NULL, '2021-06-30 14:13:56', NULL, 'admin', '2021-06-30 14:14:13', '-1', '2021-06-30 14:17:28', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (13, 'GD1625033829561', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'qwe', 'aaa', NULL, NULL, NULL, '2021-06-30 14:13:56', NULL, 'admin', '2021-06-30 14:17:14', '-1', '2021-06-30 14:20:30', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (14, 'GD1625034042754', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'qwe', 'aaa', '话务网管系统', NULL, NULL, '2021-06-30 14:13:56', NULL, 'admin', '2021-06-30 14:21:46', '-1', '2021-06-30 14:25:01', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (15, 'GD1625042789941', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', NULL, NULL, NULL, '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 16:46:35', '-1', '2021-06-30 16:49:51', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (16, 'GD1625042865193', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', NULL, NULL, NULL, '2021-06-30 16:45:30', NULL, 'tfx', '2021-06-30 16:48:51', '-1', '2021-06-30 16:52:06', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (17, 'GD1625043150783', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', NULL, NULL, NULL, '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 16:54:20', '-1', '2021-06-30 16:57:35', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (18, 'GD1625043299313', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', NULL, NULL, NULL, '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 16:55:57', '-1', '2021-06-30 16:59:12', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (19, 'GD1625043385106', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', NULL, NULL, NULL, '2021-06-30 16:45:30', NULL, 'tfx', '2021-06-30 16:57:08', '-1', '2021-06-30 17:00:23', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (20, 'GD1625043481488', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', NULL, NULL, NULL, '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 16:58:02', '-1', '2021-06-30 17:01:18', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (21, 'GD1625043621546', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', '安全管控网管', NULL, NULL, '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 17:00:22', '-1', '2021-06-30 17:03:38', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (22, 'GD1625044181878', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', '安全管控网管', NULL, NULL, '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 17:09:43', '-1', '2021-06-30 17:12:58', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (23, 'GD1625044341599', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', '安全管控网管', NULL, '湖北', '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 17:12:22', '-1', '2021-06-30 17:15:37', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (24, 'GD1625044492275', NULL, NULL, '1', NULL, NULL, '探测到SSH服务器支持的算法', 'vuln', 'vuln_result', '1', NULL, NULL, '3', '6a31273e3b054fceb2781f4193e95e2b', 'admin', 'switch', '安全管控网管', NULL, '湖北', '2021-06-30 16:45:30', NULL, 'admin', '2021-06-30 17:14:53', '-1', '2021-06-30 17:18:08', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (25, 'GD1627550004052', NULL, NULL, '1', NULL, NULL, 'ICMP timestamp请求响应漏洞', 'vuln', 'vuln_result', '1', NULL, 'aaa', '2', '18740f1c0c3a473ebfe103074901f0e3', 'sys', 'aaa', '话务网管系统', NULL, NULL, '2021-07-30 17:12:16', NULL, 'admin', '2021-07-29 17:14:01', '-1', '2021-07-29 09:14:10', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (26, 'GD1627955147862', NULL, NULL, '1', NULL, NULL, '猜测出远程SSH服务存在用户名口令', 'vuln', 'weak_password_result', '1', NULL, 'wewe', '1', '8bd73efcfb3e41e8aa9517c19fcff35d', '冯岩123', 'switch', 'OMC', NULL, NULL, '2021-08-04 09:41:42', NULL, 'admin', '2021-08-03 09:46:18', '-1', '2021-08-03 01:46:20', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (27, 'GD1628146482454', NULL, NULL, '1', NULL, NULL, '允许Traceroute探测', 'vuln', 'vuln_result', '1', NULL, '444', '3', 'e8656768f5784f3fada7313c39cfce52', '冯岩333', 'switch', 'OMC', '未分配', '未分配', '2021-08-06 14:54:27', NULL, 'admin', '2021-08-05 14:54:43', '-1', '2021-08-05 06:54:44', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (28, 'GD1628229406818', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, NULL, '2', '8a931e384de5486194bac8e21cd3b866', 'admin', 'switch', '数据综合网管系统', '未分配', '未分配', '2021-08-07 13:56:27', NULL, 'admin', '2021-08-06 13:58:06', '-1', '2021-08-06 05:58:07', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (29, 'GD1629365341110', NULL, NULL, '1', NULL, NULL, '检测到目标主机上运行着NTP服务', 'vuln', 'vuln_result', '1', NULL, 'cs', '2', '67184ee941aa4372937ce1ce71682c64', '冯岩123', '111', '数据综合网管系统', NULL, NULL, '2021-08-20 17:28:46', NULL, 'admin', '2021-08-19 17:29:02', '-1', '2021-08-19 09:29:09', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (30, 'GD1629365373742', NULL, NULL, '1', NULL, NULL, '检测到目标主机上运行着NTP服务', 'vuln', 'vuln_result', '1', NULL, 'cs', '2', '67184ee941aa4372937ce1ce71682c64', '冯岩123', '111', '数据综合网管系统', NULL, NULL, '2021-08-20 17:28:46', NULL, 'admin', '2021-08-19 17:29:34', '-1', '2021-08-19 09:29:41', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (31, 'GD1629365375307', NULL, NULL, '1', NULL, NULL, '检测到目标主机上运行着NTP服务', 'vuln', 'vuln_result', '1', NULL, 'cs', '2', '67184ee941aa4372937ce1ce71682c64', '冯岩123', '111', '数据综合网管系统', NULL, NULL, '2021-08-20 17:28:46', NULL, 'admin', '2021-08-19 17:29:36', '-1', '2021-08-19 09:29:43', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (32, 'GD1629365401022', NULL, NULL, '1', NULL, NULL, '检测到目标主机上运行着NTP服务', 'vuln', 'vuln_result', '1', NULL, 'cs', '2', '67184ee941aa4372937ce1ce71682c64', '冯岩123', '111', '数据综合网管系统', NULL, NULL, '2021-08-20 17:28:46', NULL, 'admin', '2021-08-19 17:30:01', '-1', '2021-08-19 09:30:09', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (33, 'GD1629365741209', NULL, NULL, '1', NULL, NULL, '检测到目标主机上运行着NTP服务', 'vuln', 'vuln_result', '1', NULL, 'cs', '2', '67184ee941aa4372937ce1ce71682c64', '冯岩123', '111', '数据综合网管系统', NULL, NULL, '2021-08-20 17:28:46', NULL, 'admin', '2021-08-19 17:37:38', '-1', '2021-08-19 09:37:46', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (34, 'GD1629366107721', NULL, NULL, '1', NULL, NULL, '检测到目标主机上运行着NTP服务', 'vuln', 'vuln_result', '1', NULL, 'cs', '2', '67184ee941aa4372937ce1ce71682c64', '冯岩123', '111', '数据综合网管系统', NULL, NULL, '2021-08-20 17:28:46', NULL, 'admin', '2021-08-19 17:50:41', '-1', '2021-08-19 09:50:49', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (35, 'GD1630307172672', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '123', '2', '3d1cc5f99bde47bc9c6bbcc01c9db215', '冯岩1234', '来电提醒系统', NULL, NULL, NULL, '2021-08-31 15:05:38', NULL, 'admin', '2021-08-30 15:06:14', '-1', '2021-08-30 07:06:28', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (36, 'GD1630482156859', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '1', '3ddc849f7b434633943be2efcce5fb91', '张三', 'IPTV省级平台', '话务网管系统', NULL, NULL, '2021-09-02 15:42:14', NULL, 'admin', '2021-09-01 15:42:37', '-1', '2021-09-01 07:42:51', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (37, 'GD1630482179940', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '1', '3ddc849f7b434633943be2efcce5fb91', '张三', 'IPTV省级平台', '话务网管系统', NULL, NULL, '2021-09-02 15:42:14', NULL, 'admin', '2021-09-01 15:43:00', '-1', '2021-09-01 07:43:14', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (38, 'GD1630549441333', NULL, NULL, '1', NULL, NULL, '可通过HTTPS获取远端WWW服务信息', 'vuln', 'vuln_result', '1', NULL, 'cs', '1', '747d086752d545a5ad95162990f78541', 'fq', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-02 10:23:39', NULL, 'admin', '2021-09-02 10:24:01', '-1', '2021-09-02 02:24:16', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (39, 'GD1630565205077', NULL, NULL, '1', NULL, NULL, '漏洞新发现资产', 'vuln', 'new_discover_alarm', '1', NULL, '1111', '1', '98ccafbc35104c51a07b193539f85268', '李四', '来电提醒系统', 'OMC', NULL, NULL, '2021-09-03 14:46:27', NULL, 'admin', '2021-09-02 14:46:45', '-1', '2021-09-02 06:47:00', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (40, 'GD1630565833127', NULL, NULL, '1', NULL, NULL, 'ICMP timestamp请求响应漏洞', 'vuln', 'vuln_result', '1', NULL, '333', '2', '088961ef0baf41259a7de4db59b9791c', 'fengyan127', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-03 14:56:57', NULL, 'admin', '2021-09-02 14:57:13', '-1', '2021-09-02 06:57:28', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (41, 'GD1631186218188', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:16:58', '-1', '2021-09-09 11:17:15', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (42, 'GD1631186271465', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:17:52', '-1', '2021-09-09 11:18:10', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (43, 'GD1631186277910', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:17:58', '-1', '2021-09-09 11:18:15', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (44, 'GD1631186297919', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:18:18', '-1', '2021-09-09 11:18:35', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (45, 'GD1631186297920', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:18:18', '-1', '2021-09-09 11:18:35', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (46, 'GD1631186301729', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:18:23', '-1', '2021-09-09 11:18:41', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (47, 'GD1631186331109', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:18:51', '-1', '2021-09-09 11:19:09', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (48, 'GD1631186332598', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '1', 'f9438cc87107442a9470b251bc94e36f', '444', '互联网业务质量监测系统', 'OMC', NULL, NULL, '2021-09-09 19:16:38', NULL, 'admin', '2021-09-09 19:18:53', '-1', '2021-09-09 11:19:11', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (51, 'GD1639555226449', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '2', 'fd6c0a07883449d2b3c52e6b509ed060', 'ygg', 'IPTV省级平台', 'OMC', NULL, NULL, '2021-12-16 15:59:48', NULL, 'admin', '2021-12-15 16:00:26', '-1', '2021-12-15 08:01:40', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (52, 'GD1639555252817', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '2', 'fd6c0a07883449d2b3c52e6b509ed060', 'ygg', 'IPTV省级平台', 'OMC', NULL, NULL, '2021-12-16 15:59:48', NULL, 'admin', '2021-12-15 16:00:53', '-1', '2021-12-15 08:02:07', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (53, 'GD1639555259383', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '2', 'fd6c0a07883449d2b3c52e6b509ed060', 'ygg', 'IPTV省级平台', 'OMC', '广西', NULL, '2021-12-16 15:59:48', NULL, 'admin', '2021-12-15 16:00:59', '-1', '2021-12-15 08:02:13', '1', '3', NULL);
INSERT INTO `alarm_order` VALUES (54, 'GD1639555286235', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '2', 'fd6c0a07883449d2b3c52e6b509ed060', 'ygg', 'IPTV省级平台', 'OMC', '广西', NULL, '2021-12-16 15:59:48', NULL, 'admin', '2021-12-15 16:01:26', '-1', '2021-12-15 08:02:40', '1', '3', NULL);
INSERT INTO `alarm_order` VALUES (55, 'GD1639555292804', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '2', 'fd6c0a07883449d2b3c52e6b509ed060', 'ygg', 'IPTV省级平台', 'OMC', NULL, NULL, '2021-12-16 15:59:48', NULL, 'admin', '2021-12-15 16:01:33', '-1', '2021-12-15 08:02:47', '1', '3', NULL);
INSERT INTO `alarm_order` VALUES (56, 'GD1639555299404', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '2', 'fd6c0a07883449d2b3c52e6b509ed060', 'ygg', 'IPTV省级平台', 'OMC', NULL, NULL, '2021-12-16 15:59:48', NULL, 'admin', '2021-12-15 16:01:39', '-1', '2021-12-15 08:02:53', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (57, 'GD1639556101176', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '测试', '2', 'fd6c0a07883449d2b3c52e6b509ed060', 'ygg', 'IPTV省级平台', 'OMC', NULL, NULL, '2021-12-16 15:59:48', NULL, 'admin', '2021-12-15 16:15:23', '-1', '2021-12-15 08:16:40', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (58, 'GD1648717999929', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, '111', '2', '0cedb77e83ef46889b3d331c25e42385', 'fff', '111', 'OMC', NULL, NULL, '2022-03-31 17:13:00', '2022-03-31 17:13:03', 'admin', '2022-03-31 17:13:20', '-1', '2022-03-31 09:13:19', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (59, 'GD1648718168478', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, NULL, '1', 'e3046827875b43dfac5ce23083105d80', 'admin', 'aaa', '话务网管系统', NULL, NULL, '2022-03-23 17:15:40', '2022-03-31 17:15:43', 'admin', '2022-03-31 17:16:08', '-1', '2022-03-31 09:16:08', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (60, 'GD1648718210843', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, NULL, '1', 'e3046827875b43dfac5ce23083105d80', 'admin', 'aaa', '话务网管系统', NULL, NULL, '2022-03-23 17:15:40', '2022-03-31 17:15:43', 'admin', '2022-03-31 17:16:51', '-1', '2022-03-31 09:16:50', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (61, 'GD1648718285020', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, NULL, '1', 'ba8e5ea7095a4481986400568cc2765b', 'admin', 'aaa', '话务网管系统', NULL, NULL, '2022-03-31 17:17:50', '2022-04-02 17:17:52', 'admin', '2022-03-31 17:18:05', '-1', '2022-03-31 09:18:05', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (62, 'GD1648718599788', NULL, NULL, '1', NULL, NULL, '漏洞新发现端口', 'vuln', 'port_result', '1', NULL, NULL, '1', 'ba8e5ea7095a4481986400568cc2765b', 'admin', 'aaa', '话务网管系统', NULL, NULL, '2022-03-31 17:17:50', '2022-04-02 17:17:52', 'admin', '2022-03-31 17:23:20', '-1', '2022-03-31 09:23:19', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (63, 'GD1648718695977', NULL, NULL, '1', NULL, NULL, '漏洞新发现资产', 'vuln', 'new_discover_alarm', '1', NULL, NULL, '1', '775819ec786043ac9ae3e9ff2f291d0b', 'admin', '111', 'OMC', NULL, NULL, '2022-03-31 17:24:42', '2022-04-02 17:24:47', 'fy', '2022-03-31 17:24:56', '-1', '2022-03-31 09:24:55', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (64, 'GD1648802368790', NULL, NULL, '1', NULL, NULL, '漏洞新发现资产', 'vuln', 'new_discover_alarm', '1', NULL, '9898', '2', '391f6a291c754264b06479f1f87d9ffe', 'sysqq', '111', 'OMC', NULL, NULL, '2022-04-01 16:39:12', '2022-04-08 16:39:14', 'fy', '2022-04-01 16:39:29', '-1', '2022-04-01 08:39:29', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (65, 'GD1652923157765', NULL, NULL, '1', NULL, NULL, '漏洞新发现资产', 'vuln', 'new_discover_alarm', '1', NULL, '本地测试', '1', '82e41ecfe1464ae2be58ad6b174b979e', 'sys', 'switch', 'OMC', NULL, NULL, '2022-05-10 09:18:29', '2022-05-19 09:18:32', 'fy', '2022-05-19 09:19:20', '-1', '2022-05-19 01:19:32', '1', NULL, NULL);
INSERT INTO `alarm_order` VALUES (69, 'GD1665392329877', NULL, NULL, '1', NULL, NULL, 'OpenSSH 安全限制绕过漏洞(CVE-2016-10012)', 'vuln', 'vuln_result', '1', NULL, NULL, '2', 'd3ab1aeb7dff49c1a6c60dbe4cdca777', 'admin', '中国移动通信集团黑龙江有限公司', '数据综合网管系统', '66', '', '2022-10-10 16:58:32', '2022-10-10 16:58:37', 'admin', '2022-10-10 16:58:50', '-1', '2022-10-10 08:58:50', '1', '1', '[\"1\"]');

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
INSERT INTO `databasechangelog` VALUES ('2021-02-04-risk_strategy', 'other', 'risk_strategy.groovy', '2021-02-04 09:01:20', 2, 'EXECUTED', NULL, 'createTable tableName=risk_strategy', '', NULL, '3.8.9', NULL, NULL, '2429237640');
INSERT INTO `databasechangelog` VALUES ('2020-12-29-rule_center', 'other', 'jude_rule.groovy', '2021-02-04 09:01:22', 3, 'EXECUTED', NULL, 'createTable tableName=rule_center', '', NULL, '3.8.9', NULL, NULL, '2429239895');
INSERT INTO `databasechangelog` VALUES ('2021-02-04-strategy_type_tree', 'other', 'strategy_type_tree.groovy', '2021-02-04 09:01:24', 4, 'EXECUTED', NULL, 'createTable tableName=strategy_type_tree', '', NULL, '3.8.9', NULL, NULL, '2429242071');
INSERT INTO `databasechangelog` VALUES ('2021-02-04-finger_collect_strategy', 'other', 'finger_collect_strategy.groovy', '2021-02-05 05:09:31', 5, 'EXECUTED', NULL, 'createTable tableName=finger_collect_strategy', '', NULL, '3.8.9', NULL, NULL, '2501726753');
INSERT INTO `databasechangelog` VALUES ('2021-02-04-oneKey_policy', 'other', 'oneKey_policy.groovy', '2021-02-08 02:29:04', 6, 'EXECUTED', NULL, 'createTable tableName=oneKey_policy', '', NULL, '3.8.9', NULL, NULL, '2751299593');
INSERT INTO `databasechangelog` VALUES ('2020-12-29-alarm_strategy', 'other', 'alarm_strategy.groovy', '2021-02-22 10:13:36', 7, 'EXECUTED', NULL, 'createTable tableName=alarm_strategy', '', NULL, '3.8.9', NULL, NULL, '3988815902');
INSERT INTO `databasechangelog` VALUES ('2021-02-24-data_struture_manage', 'other', 'data_struture_manage.groovy', '2021-02-24 04:07:40', 9, 'EXECUTED', NULL, 'createTable tableName=data_struture_manage', '', NULL, '3.8.9', NULL, NULL, '4139659429');
INSERT INTO `databasechangelog` VALUES ('2021-02-24-strategy_classly', 'other', 'strategy_classly.groovy', '2021-02-24 04:07:42', 10, 'EXECUTED', '8:1f92a7ba127dc9cf83afcaa97b3f2568', 'createTable tableName=strategy_classly', '', NULL, '3.8.9', NULL, NULL, '4139664019');
INSERT INTO `databasechangelog` VALUES ('2021-2-24-strategy_group', 'other', 'strategy_alarm.groovy', '2021-02-24 09:55:21', 11, 'EXECUTED', '8:b36704b36b592ed3e07de97127b578e3', 'createTable tableName=strategy_group', '', NULL, '3.8.9', NULL, NULL, '4160522371');
INSERT INTO `databasechangelog` VALUES ('2021-02-24-strategy_info', 'other', 'strategy_info.groovy', '2021-02-24 09:55:21', 12, 'EXECUTED', '8:c675bf734498865be601c24086db850f', 'createTable tableName=strategy_info', '', NULL, '3.8.9', NULL, NULL, '4160522731');
INSERT INTO `databasechangelog` VALUES ('2021-02-24-rule_classly', 'other', 'rule_classly.groovy', '2021-02-24 13:02:23', 13, 'EXECUTED', '8:d13bd1b93d2e981443f27b2872abf50c', 'createTable tableName=rule_classly', '', NULL, '3.8.9', NULL, NULL, '4171742860');
INSERT INTO `databasechangelog` VALUES ('2021-02-24-rule_nape', 'other', 'rule_nape.groovy', '2021-02-24 13:02:24', 14, 'EXECUTED', '8:001767a61bd52958357835225fe09d29', 'createTable tableName=rule_nape', '', NULL, '3.8.9', NULL, NULL, '4171744952');
INSERT INTO `databasechangelog` VALUES ('2021-03-05-alarm_order', 'other', 'alarm_order.groovy', '2021-03-24 04:47:32', 15, 'EXECUTED', NULL, 'createTable tableName=alarm_order', '', NULL, '3.8.9', NULL, NULL, '6561235928');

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
-- Table structure for field_structure
-- ----------------------------
CREATE TABLE IF NOT EXISTS `field_structure`  (
  `field_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `field_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字段名称',
  `field_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字段编码',
  `field_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字段类型',
  `strategy_classly_id` bigint(20) NULL DEFAULT NULL COMMENT '策略分类id',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `sort_num` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '排序',
  `default_show` bigint(1) UNSIGNED NULL DEFAULT 1 COMMENT '是否默认展示 1 是 2 否',
  PRIMARY KEY (`field_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 253 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of field_structure
-- ----------------------------
INSERT INTO `field_structure` VALUES (1, '采集IP', 'collect_ip', 'text', 2, '日志从哪台采集机采集而来', NULL, NULL);
INSERT INTO `field_structure` VALUES (2, '设备IP', 'equ_ip', 'text', 2, '日志从哪台设备产生', NULL, NULL);
INSERT INTO `field_structure` VALUES (3, '采集时间', 'collect_time', 'date', 2, '日志产生的时间', NULL, NULL);
INSERT INTO `field_structure` VALUES (4, '日志严重级别', 'priority', 'int', 2, '日志等级，严重性0-7', NULL, NULL);
INSERT INTO `field_structure` VALUES (5, '协议', 'protocol', 'text', 2, '日志协议', NULL, NULL);
INSERT INTO `field_structure` VALUES (6, '原始日志正文', 'raw_msg', 'text', 2, '日志正文，后续对日志正文做相应的标准化工作', NULL, NULL);
INSERT INTO `field_structure` VALUES (7, '严重级别', 'serverity', 'text', 2, '由日志正文标准化而来', NULL, NULL);
INSERT INTO `field_structure` VALUES (8, '源IP', 'src_ip', 'text', 2, 'DDoS源IP', NULL, NULL);
INSERT INTO `field_structure` VALUES (9, '源端口', 'src_port', 'text', 2, 'DDoS源端口', NULL, NULL);
INSERT INTO `field_structure` VALUES (10, '目的IP', 'dst_ip', 'text', 2, '被DDoS攻击IP', NULL, NULL);
INSERT INTO `field_structure` VALUES (11, '目的端口', 'dst_port', 'text', 2, '被DDoS攻击端口', NULL, NULL);
INSERT INTO `field_structure` VALUES (12, '总流量', 'total_flow', 'long', 2, 'DDoS攻击总流量', NULL, NULL);
INSERT INTO `field_structure` VALUES (13, '峰值流量', 'peak_flow', 'long', 2, 'DDoS攻击峰值流量', NULL, NULL);
INSERT INTO `field_structure` VALUES (14, '开始时间', 'start_time', 'date', 2, '异常流量记录开始时间', NULL, NULL);
INSERT INTO `field_structure` VALUES (15, '结束时间', 'end_time', 'date', 2, '异常流量记录结束时间', NULL, NULL);
INSERT INTO `field_structure` VALUES (16, '策略信息', 'policy', 'text', 2, '流量清洗策略', NULL, NULL);
INSERT INTO `field_structure` VALUES (17, '响应动作', 'action', 'text', 2, '是否启动清洗策略', NULL, NULL);
INSERT INTO `field_structure` VALUES (18, '攻击类型', 'attack_type', 'text', 2, '攻击所属类型，如UDP flood、TCP syn等', NULL, NULL);
INSERT INTO `field_structure` VALUES (19, '丢弃流量', 'discard_flow', 'long', 2, '丢弃的流量统计', NULL, NULL);
INSERT INTO `field_structure` VALUES (20, '采集IP', 'collect_ip', 'text', 10, '采集IP', NULL, NULL);
INSERT INTO `field_structure` VALUES (21, '设备IP', 'equ_ip', 'text', 10, '设备IP', NULL, NULL);
INSERT INTO `field_structure` VALUES (22, '事件同步时间', 'collect_time', 'date', 10, '事件同步时间', NULL, NULL);
INSERT INTO `field_structure` VALUES (23, '事件发生时间', 'create_time', 'date', 10, '事件发生时间', NULL, NULL);
INSERT INTO `field_structure` VALUES (24, '原始日志正文', 'raw_msg', 'text', 10, '原始日志正文', NULL, NULL);
INSERT INTO `field_structure` VALUES (25, '设备名称', 'equ_name', 'text', 10, '设备名称', NULL, NULL);
INSERT INTO `field_structure` VALUES (26, '标签', 'tag', 'text', 10, '标签', NULL, NULL);
INSERT INTO `field_structure` VALUES (27, '事件名称', 'event_name', 'text', 10, '事件名称', NULL, NULL);
INSERT INTO `field_structure` VALUES (28, '威胁等级 事件威胁等级，例如：高、中、低', 'serverity', 'text', 10, '威胁等级 事件威胁等级，例如：高、中、低', NULL, NULL);
INSERT INTO `field_structure` VALUES (29, '源IP', 'src_ip', 'text', 10, '源IP', NULL, NULL);
INSERT INTO `field_structure` VALUES (30, '源端口', 'src_port', 'text', 10, '源端口', NULL, NULL);
INSERT INTO `field_structure` VALUES (31, '目的IP', 'dst_ip', 'text', 10, '目的IP', NULL, NULL);
INSERT INTO `field_structure` VALUES (32, '目的端口', 'dst_port', 'text', 10, '目的端口', NULL, NULL);
INSERT INTO `field_structure` VALUES (33, 'URL地址', 'url', 'text', 10, 'URL地址', NULL, NULL);
INSERT INTO `field_structure` VALUES (34, '客户端环境', 'client_edition', 'text', 10, '客户端环境', NULL, NULL);
INSERT INTO `field_structure` VALUES (35, '动作', 'action', 'text', 10, '动作', NULL, NULL);
INSERT INTO `field_structure` VALUES (37, '漏洞信息', 'vuln_type', 'text', 21, '漏洞告警类型', NULL, NULL);
INSERT INTO `field_structure` VALUES (38, '弱口令', 'weak', 'text', 21, '漏洞告警类型', NULL, NULL);
INSERT INTO `field_structure` VALUES (39, '端口', 'port', 'text', 21, '漏洞告警类型', NULL, NULL);
INSERT INTO `field_structure` VALUES (40, '未知资产', 'un_asset', 'text', 21, '漏洞告警类型', NULL, NULL);
INSERT INTO `field_structure` VALUES (41, '	linux主机', 'asset_linux', 'text', 13, '资产类型分析规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (42, 'Windows主机', 'asset_windows', 'text', 13, '资产类型分析规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (43, '交换机', 'asset_interchange', 'text', 13, '资产类型分析规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (44, '路由器', 'asset_router', 'text', 13, '资产类型分析规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (45, '防火墙', 'asset_firewall', 'text', 13, '资产类型分析规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (46, '网络存储', 'networked_storage', 'text', 13, '资产类型分析规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (47, '	最大开放端口', 'max_port', 'text', 22, '异常资产端口规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (48, '非常见最大开放端口', 'no_max_port', 'text', 22, '异常资产端口规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (49, '非常见端口', 'no_port', 'text', 22, '异常资产端口规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (50, '	远程运维最大端口', 'dev_max_port', 'int', 22, '异常资产端口规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (51, '	远程运维端口类型', 'dev_port', 'text', 22, '异常资产端口规则', NULL, NULL);
INSERT INTO `field_structure` VALUES (52, '长期未整改', 'long_time_unrectify', 'text', 21, '漏洞告警类型', NULL, NULL);
INSERT INTO `field_structure` VALUES (53, '端口数量', 'port_num', 'int', 31, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (54, '采集ip', 'collect_ip', 'text', 14, '日志从哪台采集机采集而来', NULL, NULL);
INSERT INTO `field_structure` VALUES (55, '设备ip', 'equ_ip', 'text', 14, '日志从哪台设备产生', NULL, NULL);
INSERT INTO `field_structure` VALUES (56, '采集时间', 'collect_time', 'date', 14, '日志产生的时间', NULL, NULL);
INSERT INTO `field_structure` VALUES (57, '日志严重级别', 'priority', 'int', 14, '日志等级，严重性0-7', NULL, NULL);
INSERT INTO `field_structure` VALUES (58, '协议', 'protocol', 'text', 14, '日志协议', NULL, NULL);
INSERT INTO `field_structure` VALUES (59, '原始日志正文', 'raw_msg', 'text', 14, '日志正文，后续对日志正文做相应的标准化工作', NULL, NULL);
INSERT INTO `field_structure` VALUES (60, '严重级别', 'serverity', 'text', 14, '由日志正文标准化而来', NULL, NULL);
INSERT INTO `field_structure` VALUES (61, '源ip', 'src_ip', 'text', 14, '日志的源地址', NULL, NULL);
INSERT INTO `field_structure` VALUES (62, '源端口', 'src_port', 'text', 14, '日志的源端口', NULL, NULL);
INSERT INTO `field_structure` VALUES (63, '源服务', 'src_sev', 'text', 14, '日志的源服务', NULL, NULL);
INSERT INTO `field_structure` VALUES (64, '目的ip', 'dst_ip', 'text', 14, '日志的目的地址', NULL, NULL);
INSERT INTO `field_structure` VALUES (65, '目的端口', 'dst_port', 'text', 14, '日志的目的端口', NULL, NULL);
INSERT INTO `field_structure` VALUES (66, '目的服务', 'dst_sev', 'text', 14, '日志的目的服务', NULL, NULL);
INSERT INTO `field_structure` VALUES (67, '检测时间', 'create_time', 'date', 14, '设备的检测时间', NULL, NULL);
INSERT INTO `field_structure` VALUES (68, '检测计数', 'base_event_count', 'long', 14, '相关事件的计数', NULL, NULL);
INSERT INTO `field_structure` VALUES (69, '事件组', 'event_category', 'text', 14, '所属事件类型组', NULL, NULL);
INSERT INTO `field_structure` VALUES (70, '事件名称', 'event_name', 'text', 14, '具体事件名称', NULL, NULL);
INSERT INTO `field_structure` VALUES (71, '入侵内容', 'message', 'text', 14, '入侵内容', NULL, NULL);
INSERT INTO `field_structure` VALUES (72, '端口数量', 'port_num', 'int', 32, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (76, '端口数量', 'port_num', 'int', 33, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (77, '端口数量', 'port_num', 'int', 34, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (78, '端口', 'port', 'text', 35, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (80, '责任人', 'claimUser', 'text', 40, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (81, '存活状态', 'survival', 'boolean', 41, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (82, '存活状态', 'survival', 'text', 42, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (83, '变化数量', 'changes_number', 'int', 51, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (84, '源地址', 'loginAddress', 'text', 52, '源地址', NULL, NULL);
INSERT INTO `field_structure` VALUES (85, '变化数量', 'changes_number', 'int', 53, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (86, '变化数量', 'changes_number', 'int', 54, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (87, '变化数量', 'changes_number', 'int', 55, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (88, '变化数量', 'changes_number', 'int', 56, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (89, '变化数量', 'changes_number', 'int', 57, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (90, '变化数量', 'changes_number', 'int', 58, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (91, '变化数量', 'changes_number', 'int', 59, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (92, '变化数量', 'changes_number', 'int', 60, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (93, '变化数量', 'changes_number', 'int', 61, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (94, '类型', 'type', 'text', 72, '事件类型', NULL, NULL);
INSERT INTO `field_structure` VALUES (95, '统一高危', 'all', 'int', 65, '统一高危', NULL, NULL);
INSERT INTO `field_structure` VALUES (96, '风险级别', 'level', 'text', 66, '风险级别', NULL, NULL);
INSERT INTO `field_structure` VALUES (97, '统一低危', 'all', 'int', 67, '统一低危', NULL, NULL);
INSERT INTO `field_structure` VALUES (98, '风险级别', 'level', 'int', 68, '风险级别', NULL, NULL);
INSERT INTO `field_structure` VALUES (99, '统一高危', 'all', 'int', 69, '统一高危', NULL, NULL);
INSERT INTO `field_structure` VALUES (100, '统一高危', 'all', 'int', 70, '统一高危', NULL, NULL);
INSERT INTO `field_structure` VALUES (101, '风险级别', 'level', 'int', 71, '风险级别', NULL, NULL);
INSERT INTO `field_structure` VALUES (102, '风险级别', 'level', 'int', 73, '风险级别', NULL, NULL);
INSERT INTO `field_structure` VALUES (103, 'crossdomain', 'crossdomain', 'text', 74, 'crossdomain', NULL, NULL);
INSERT INTO `field_structure` VALUES (104, '变化数量', 'changes_number', 'boolean', 81, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (105, '操作指令', 'command', 'text', 82, '操作指令', NULL, NULL);
INSERT INTO `field_structure` VALUES (106, '变化数量', 'changes_number', 'int', 83, '指纹变化数量', NULL, NULL);
INSERT INTO `field_structure` VALUES (107, '嗅探结果', 'vdata', 'text', 79, '嗅探结果', NULL, NULL);
INSERT INTO `field_structure` VALUES (108, '嗅探结果', 'vdata', 'text', 84, '嗅探结果', NULL, NULL);
INSERT INTO `field_structure` VALUES (109, '统一高危', 'all', 'text', 75, '统一高危', NULL, NULL);
INSERT INTO `field_structure` VALUES (110, '统一高危', 'all', 'text', 77, '统一高危', NULL, NULL);
INSERT INTO `field_structure` VALUES (111, '端口', 'port', 'text', 33, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (112, '端口', 'port', 'text', 34, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (113, '用户ID', 'userId', 'text', 85, '用户ID', NULL, NULL);
INSERT INTO `field_structure` VALUES (114, 'shell', 'shell', 'text', 85, 'shell', NULL, NULL);
INSERT INTO `field_structure` VALUES (115, '用户组ID', 'userGroupId', 'text', 85, '用户组ID', NULL, NULL);
INSERT INTO `field_structure` VALUES (116, 'passwd文件权限', 'passwdFilePermission', 'text', 85, '文件权限', NULL, NULL);
INSERT INTO `field_structure` VALUES (117, 'shadow文件权限', 'shadowFilePermission', 'text', 85, '文件权限', NULL, NULL);
INSERT INTO `field_structure` VALUES (118, '别名', 'name', 'text', 86, '别名', NULL, NULL);
INSERT INTO `field_structure` VALUES (159, '嗅探结果', 'vdata', 'text', 89, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (160, 'nane', '12314', 'boolean', 91, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (161, '常用dns', 'dns', 'text', 92, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (162, 'nane', '1', 'long', 94, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (163, '常用ip', 'ip', 'text', 92, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (165, 'ahe', '2', 'int', 96, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (166, 'address', '3', 'text', 96, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (167, '33e', '33e', 'int', 98, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (168, '44', '34', 'boolean', 98, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (177, '网站IP', 'web_ip', 'text', 39, NULL, NULL, NULL);
INSERT INTO `field_structure` VALUES (179, '时间', 'create_time', 'text', 39, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (180, '内容', 'content', 'text', 39, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (181, '网站名称', 'web_name', 'text', 39, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (182, '类型', 'type', 'text', 39, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (183, '网站IP', 'web_ip', 'text', 38, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (184, '时间', 'create_time', 'text', 38, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (185, '内容', 'content', 'text', 38, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (186, '网站名称', 'web_name', 'text', 38, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (189, '时间', 'create_time', 'text', 37, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (190, '内容', 'content', 'text', 37, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (191, '域名', 'web_name', 'text', 37, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (192, '网站IP', 'web_ip', 'text', 95, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (193, '时间', 'create_time', 'text', 95, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (194, '内容', 'content', 'text', 95, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (195, '网站名称', 'web_name', 'text', 95, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (196, '类型', 'type', 'text', 95, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (204, '无归属责任人天数', 'non_claim_user_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (205, '无归属业务系统天数', 'non_asset_group_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (206, '无归属组织机构天数', 'non_asset_org_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (207, '无归属省份天数', 'non_asset_province_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (208, '无归属机房天数', 'non_computer_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (209, '无归属机柜天数', 'non_cabinet_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (210, '无归属地市天数', 'non_city_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (211, '资产离线天数', 'offline_days', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (212, '数据库', 'application_service', 'text', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (213, '总数', 'sum', 'int', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (214, 'Web站点', 'web_site', 'text', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (215, '运维端口', 'port', 'text', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (216, 'Web应用服务器', 'web_app_servers', 'text', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (217, '启动项', 'start_item', 'text', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (218, '无新登录日志天数', 'non_last_log_days', 'int', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (219, '无操作操作历史天数', 'non_history_days', 'int', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (220, '进程信息', 'process', 'text', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (221, '应用服务', 'app_service', 'text', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (222, 'ARP', 'explore', 'text', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (223, '账号信息', 'account', 'text', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (224, '总数', 'sum', 'int', 105, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (225, '端口', 'port', 'text', 103, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (226, '总数', 'sum', 'int', 108, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (227, '无流量访问天数', 'non_flow_days', 'int', 107, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (228, '告警时间', 'alarm_time', 'text', 112, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (229, '事件类型', 'event_type', 'text', 115, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (230, '事件类型', 'event_type', 'text', 116, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (231, '事件类型', 'event_type', 'text', 117, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (232, '事件类型', 'event_type', 'text', 118, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (233, '事件类型', 'event_type', 'text', 119, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (234, '事件类型', 'event_type', 'text', 120, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (235, '事件类型', 'event_type', 'text', 121, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (236, '告警时间', 'alarm_time', 'text', 113, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (237, '网络状态', 'networkStatus', 'text', 125, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (238, '漏洞年龄', 'vulnAge', 'int', 124, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (239, 'CIA', 'cia', 'text', 123, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (240, '漏洞利用', 'vulnExp', 'text', 124, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (241, '修复级别', 'repairLevel', 'text', 124, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (242, '资产重要度', 'assetImportance', 'text', 126, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (243, '策略描述', 'des', 'text', 128, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (244, 'vpt分数', 'vptScore', 'int', 131, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (245, '检测项', 'check_item', 'text', 125, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (246, '漏洞级别', 'level', 'text', 133, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (247, '资产数', 'asset_number', 'int', 133, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (248, '漏洞渗透数', 'vulnPenetrationNum', 'int', 125, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (249, '安全检测数', 'securityCheckNum', 'int', 125, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (250, '漏洞验证', 'vulnCheck', 'text', 125, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (251, '厂商名称', 'name', 'text', 135, NULL, NULL, 1);
INSERT INTO `field_structure` VALUES (252, '产品名称', 'name', 'text', 136, NULL, NULL, 1);

-- ----------------------------
-- Table structure for rule_classly
-- ----------------------------
CREATE TABLE IF NOT EXISTS `rule_classly`  (
  `rule_classly_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `rule_classly_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则分类名称',
  `rule_classly_code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则分类编码',
  `rule_data_type` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则数据类型',
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`rule_classly_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of rule_classly
-- ----------------------------
INSERT INTO `rule_classly` VALUES (1, '数值', 'number', 'int', NULL, '-1', '2021-02-25 00:51:30', '-1', '2021-02-25 00:51:30', '-1');
INSERT INTO `rule_classly` VALUES (2, '时间', 'time', 'date', NULL, '-1', '2021-02-25 00:51:57', '-1', '2021-02-25 00:51:57', '-1');
INSERT INTO `rule_classly` VALUES (3, '文本', 'text', 'string', NULL, '-1', '2021-04-06 02:58:38', '-1', '2021-04-06 02:58:38', '-1');
INSERT INTO `rule_classly` VALUES (4, '布尔型', 'boolean', 'boolean', NULL, '-1', '2021-04-06 03:06:18', '-1', '2021-04-06 03:06:18', '-1');

-- ----------------------------
-- Table structure for rule_nape
-- ----------------------------
CREATE TABLE IF NOT EXISTS `rule_nape`  (
  `rule_nape_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `rule_nape_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则项名称',
  `rule_nape_property` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则项属性',
  `rule_classly_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '策略分类id',
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`rule_nape_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of rule_nape
-- ----------------------------
INSERT INTO `rule_nape` VALUES (1, '大于', '>', 1, NULL, '-1', '2021-02-25 00:53:14', '-1', '2021-02-25 00:53:14', '-1');
INSERT INTO `rule_nape` VALUES (2, '小于', '<', 1, NULL, '-1', '2021-02-25 00:53:28', '-1', '2021-02-25 00:53:28', '-1');
INSERT INTO `rule_nape` VALUES (3, '等于', '==', 1, NULL, '-1', '2021-02-25 00:53:39', '-1', '2021-02-25 00:53:39', '-1');
INSERT INTO `rule_nape` VALUES (4, '大于等于', '>=', 1, NULL, '-1', '2021-02-25 00:53:52', '-1', '2021-02-25 00:53:52', '-1');
INSERT INTO `rule_nape` VALUES (5, '小于等于', '<=', 1, NULL, '-1', '2021-02-25 00:54:53', '-1', '2021-02-25 00:54:53', '-1');
INSERT INTO `rule_nape` VALUES (6, '不等于', '!=', 1, NULL, '-1', '2021-02-25 00:55:06', '-1', '2021-02-25 00:55:06', '-1');
INSERT INTO `rule_nape` VALUES (7, '小时', 'hour', 2, NULL, '-1', '2021-02-25 00:56:07', '-1', '2021-02-25 00:56:07', '-1');
INSERT INTO `rule_nape` VALUES (8, '分钟', 'minute', 2, NULL, '-1', '2021-02-25 00:56:29', '-1', '2021-02-25 00:56:29', '-1');
INSERT INTO `rule_nape` VALUES (9, '秒', 'sec', 2, NULL, '-1', '2021-02-25 00:57:02', '-1', '2021-02-25 00:57:02', '-1');
INSERT INTO `rule_nape` VALUES (10, '匹配', 'eq', 3, NULL, '-1', '2021-04-06 03:02:45', '-1', '2021-04-06 03:02:45', '-1');
INSERT INTO `rule_nape` VALUES (11, '包含', '⊇', 3, NULL, '-1', '2021-04-15 07:02:21', '-1', '2021-04-15 07:02:21', '-1');
INSERT INTO `rule_nape` VALUES (12, '不为空', 'exist', 4, NULL, '-1', '2021-04-15 11:02:53', '-1', '2021-04-15 11:02:53', '-1');
INSERT INTO `rule_nape` VALUES (13, '为空', 'non-existent', 4, NULL, '-1', '2021-04-15 11:02:59', '-1', '2021-04-15 11:02:59', '-1');
INSERT INTO `rule_nape` VALUES (14, '正则', '[ ]', 3, NULL, '-1', '2021-04-19 02:13:30', '-1', '2021-04-19 02:13:30', '-1');
INSERT INTO `rule_nape` VALUES (15, '等于', '==', 4, NULL, '-1', '2021-10-25 06:25:01', '-1', '2021-10-25 06:25:01', '-1');
INSERT INTO `rule_nape` VALUES (16, '不为空', 'exist', 3, NULL, '-1', '2021-10-25 06:35:54', '-1', '2021-10-25 06:35:54', '-1');
INSERT INTO `rule_nape` VALUES (17, '为空', 'non-existent', 3, NULL, '-1', '2021-10-25 06:36:20', '-1', '2021-10-25 06:36:20', '-1');

-- ----------------------------
-- Table structure for strategy_classly
-- ----------------------------
CREATE TABLE IF NOT EXISTS `strategy_classly`  (
  `strategy_classly_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `strategy_classly_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略分类型名称',
  `strategy_classly_code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略分类型编码',
  `parent_type_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '策略分类父ID',
  `part_model` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '归属平台',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`strategy_classly_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 138 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of strategy_classly
-- ----------------------------
INSERT INTO `strategy_classly` VALUES (1, '安全事件', 'security_event', 0, 1, '1', '-1', '2021-02-24 08:10:36', 'admin', '2021-03-29 16:32:07', '0');
INSERT INTO `strategy_classly` VALUES (2, '抗拒绝服务', 'security_event_ddos', 1, 2, '2', '-1', '2021-02-24 08:11:03', 'admin', '2021-03-29 16:31:50', '0');
INSERT INTO `strategy_classly` VALUES (10, 'WEB应用防火墙', 'security_event_waf', 1, 1, 'waf告警11', 'admin', '2021-03-01 09:55:36', 'admin', '2021-03-29 16:31:58', '3');
INSERT INTO `strategy_classly` VALUES (12, '风险分析', 'risk_analyse', 0, 1, '风险分析模型使用', 'admin', '2021-03-01 13:21:24', 'admin', '2021-03-03 19:55:23', '3');
INSERT INTO `strategy_classly` VALUES (14, '入侵检测', 'security_event_ids', 1, 2, NULL, '-1', '2021-03-01 09:20:42', 'admin', '2021-03-30 09:37:18', '0');
INSERT INTO `strategy_classly` VALUES (15, '入侵防御', 'security_event_ips', 1, 2, NULL, '-1', '2021-03-01 09:21:17', 'admin', '2021-03-29 16:32:17', '0');
INSERT INTO `strategy_classly` VALUES (20, '漏洞告警', 'vuln', 0, 3, NULL, 'admin', '2021-03-03 15:58:49', 'admin', '2021-04-15 15:01:48', '3');
INSERT INTO `strategy_classly` VALUES (21, '漏洞信息告警', 'vuln_result', 20, 3, '漏洞告警使用', 'admin', '2021-03-03 15:59:38', 'admin', '2021-08-05 13:45:39', '10');
INSERT INTO `strategy_classly` VALUES (24, '告警发送规则', 'alarm_type_code', 0, 1, '告警使用', 'admin', '2021-03-03 20:40:00', '-1', '2021-03-03 12:39:59', '1');
INSERT INTO `strategy_classly` VALUES (25, '短信', 'message', 24, 1, '发送告警使用', 'admin', '2021-03-03 20:40:42', '-1', '2021-03-03 12:40:41', '1');
INSERT INTO `strategy_classly` VALUES (26, '邮件', 'email', 24, 1, '发送告警使用', 'admin', '2021-03-03 20:41:27', '-1', '2021-03-03 12:41:27', '1');
INSERT INTO `strategy_classly` VALUES (27, '弱口令告警', 'weak_password_result', 20, 3, NULL, 'admin', '2021-03-08 15:34:22', 'admin', '2021-03-08 16:39:26', '5');
INSERT INTO `strategy_classly` VALUES (28, '漏洞端口告警', 'port_result', 20, 3, NULL, 'admin', '2021-03-08 15:35:55', 'admin', '2021-08-05 14:23:16', '7');
INSERT INTO `strategy_classly` VALUES (29, '新发现资产告警', 'new_discover_alarm', 20, 3, NULL, 'admin', '2021-03-08 15:36:39', 'admin', '2021-03-09 19:36:18', '5');
INSERT INTO `strategy_classly` VALUES (30, '长期未整改告警', 'long_time_unrectify_alarm', 20, 3, NULL, 'admin', '2021-03-08 15:37:11', 'admin', '2021-03-08 15:51:04', '3');
INSERT INTO `strategy_classly` VALUES (32, '端口开放告警', 'risk_mode_port_opening_survey', 12, 1, NULL, 'admin', '2021-03-19 13:43:51', 'admin', '2021-04-06 09:36:38', '2');
INSERT INTO `strategy_classly` VALUES (33, '非常见端口开放告警', 'risk_mode_port_uncommon_survey', 12, 1, NULL, 'admin', '2021-03-19 13:44:06', 'admin', '2021-04-06 09:36:30', '2');
INSERT INTO `strategy_classly` VALUES (34, '远程运维端口开放告警', 'risk_mode_port_maintenance_survey', 12, 1, NULL, 'admin', '2021-03-19 13:44:24', 'admin', '2021-04-06 09:36:47', '2');
INSERT INTO `strategy_classly` VALUES (35, '疑似恶意程序端口告警', 'risk_mode_port_change_survey', 12, 1, NULL, 'admin', '2021-03-19 13:44:40', 'admin', '2021-04-06 09:37:38', '2');
INSERT INTO `strategy_classly` VALUES (36, 'Web访问日志', 'security_event_web', 1, 1, NULL, 'admin', '2021-03-30 09:25:23', '-1', '2021-03-30 01:25:23', '1');
INSERT INTO `strategy_classly` VALUES (37, 'DNS', 'security_event_dns', 1, 1, NULL, 'admin', '2021-03-30 14:51:15', '-1', '2021-03-30 06:51:14', '1');
INSERT INTO `strategy_classly` VALUES (38, 'CDN', 'security_event_cdn', 1, 1, NULL, 'admin', '2021-03-30 14:51:30', '-1', '2021-03-30 06:51:29', '1');
INSERT INTO `strategy_classly` VALUES (39, '网页篡改', 'security_event_webtamper', 1, 1, NULL, 'admin', '2021-03-30 14:58:48', '-1', '2021-03-30 06:58:47', '1');
INSERT INTO `strategy_classly` VALUES (40, '无责任人资产告警', 'risk_mode_asset_ownerless_survey', 12, 1, NULL, 'admin', '2021-04-06 10:32:58', '-1', '2021-04-06 02:32:57', '1');
INSERT INTO `strategy_classly` VALUES (41, '入网资产存活状态告警', 'risk_mode_asset_survival_online_survey', 12, 1, NULL, 'admin', '2021-04-06 10:33:56', 'admin', '2021-04-06 13:29:26', '2');
INSERT INTO `strategy_classly` VALUES (42, '无效资产存活状态告警', 'risk_mode_asset_survival_offline_survey', 12, 1, NULL, 'admin', '2021-04-06 10:34:24', '-1', '2021-04-06 02:34:24', '1');
INSERT INTO `strategy_classly` VALUES (43, '失联资产告警', 'risk_mode_asset_survival_lose_survey', 12, 1, NULL, 'admin', '2021-04-06 10:35:01', '-1', '2021-04-06 02:35:00', '1');
INSERT INTO `strategy_classly` VALUES (44, '疑似资产替换告警', 'risk_mode_asset_replace_survey', 12, 1, NULL, 'admin', '2021-04-06 10:35:49', '-1', '2021-04-06 02:35:49', '1');
INSERT INTO `strategy_classly` VALUES (45, '指纹变化行为', 'fingerprint_changes', 0, 1, '对指纹变化历史行为进行监控及预警', 'admin', '2021-04-09 11:01:17', '-1', '2021-04-09 03:01:16', '1');
INSERT INTO `strategy_classly` VALUES (46, '主板序列号', 'mainboard', 45, 1, NULL, 'admin', '2021-04-09 11:02:57', 'admin', '2021-04-09 11:06:35', '2');
INSERT INTO `strategy_classly` VALUES (47, '操作系统版本', 'operating_system_version', 45, 1, NULL, 'admin', '2021-04-09 11:03:30', 'admin', '2021-04-09 11:06:48', '2');
INSERT INTO `strategy_classly` VALUES (48, '操作系统名称', 'operating_system_name', 45, 1, NULL, 'admin', '2021-04-09 11:04:04', '-1', '2021-04-09 03:04:03', '1');
INSERT INTO `strategy_classly` VALUES (49, '内核版本', 'core_version', 45, 1, NULL, 'admin', '2021-04-09 11:04:28', 'admin', '2021-04-09 11:07:04', '2');
INSERT INTO `strategy_classly` VALUES (50, '主机名称', 'hostname', 45, 1, NULL, 'admin', '2021-04-09 11:04:58', 'admin', '2021-04-09 11:07:13', '2');
INSERT INTO `strategy_classly` VALUES (51, '启动项信息', 'start_item', 45, 1, NULL, 'admin', '2021-04-09 11:05:33', 'admin', '2021-04-09 11:07:22', '2');
INSERT INTO `strategy_classly` VALUES (52, '登录日志', 'risk_mode_asset_illegalaccess_survey', 45, 1, 'qyy', 'admin', '2021-04-09 11:06:19', 'admin', '2021-12-30 11:19:03', '2');
INSERT INTO `strategy_classly` VALUES (54, '开放端口', 'port', 45, 1, NULL, 'admin', '2021-04-09 11:07:56', '-1', '2021-04-09 03:07:56', '1');
INSERT INTO `strategy_classly` VALUES (56, '进程信息', 'process', 45, 1, NULL, 'admin', '2021-04-09 11:08:24', '-1', '2021-04-09 03:08:23', '1');
INSERT INTO `strategy_classly` VALUES (57, '接口信息', 'interface', 45, 1, NULL, 'admin', '2021-04-09 11:08:39', 'admin', '2021-04-09 11:08:55', '2');
INSERT INTO `strategy_classly` VALUES (58, '路由表', 'routing_table', 45, 1, NULL, 'admin', '2021-04-09 11:09:06', '-1', '2021-04-09 03:09:06', '1');
INSERT INTO `strategy_classly` VALUES (59, '账号信息', 'account', 45, 1, NULL, 'admin', '2021-04-09 11:09:25', '-1', '2021-04-09 03:09:24', '1');
INSERT INTO `strategy_classly` VALUES (60, '用户组', 'user_group', 45, 1, NULL, 'admin', '2021-04-09 11:09:38', '-1', '2021-04-09 03:09:37', '1');
INSERT INTO `strategy_classly` VALUES (61, '资产探索', 'explore', 45, 1, NULL, 'admin', '2021-04-09 11:09:49', '-1', '2021-04-09 03:09:49', '1');
INSERT INTO `strategy_classly` VALUES (62, '事件补全', 'event_completion', 0, 4, NULL, 'admin', '2021-04-12 17:11:59', '-1', '2021-04-12 09:11:59', '1');
INSERT INTO `strategy_classly` VALUES (63, '站点信息', 'siteinfo', 62, 4, NULL, 'admin', '2021-04-12 17:12:52', 'admin', '2021-04-12 17:17:28', '2');
INSERT INTO `strategy_classly` VALUES (64, '可用性', 'availability', 62, 4, NULL, 'admin', '2021-04-12 17:13:15', 'admin', '2021-04-12 17:17:17', '2');
INSERT INTO `strategy_classly` VALUES (65, '暗链', 'black_links', 62, 4, NULL, 'admin', '2021-04-12 17:14:00', 'admin', '2021-04-12 17:17:06', '2');
INSERT INTO `strategy_classly` VALUES (66, '挂马', 'malscan', 62, 4, NULL, 'admin', '2021-04-12 17:16:20', 'admin', '2021-04-12 17:16:55', '2');
INSERT INTO `strategy_classly` VALUES (67, '关键词', 'keyword', 62, 4, NULL, 'admin', '2021-04-12 17:17:44', '-1', '2021-04-12 09:17:44', '1');
INSERT INTO `strategy_classly` VALUES (68, '网页变更', 'deface', 62, 4, NULL, 'admin', '2021-04-12 17:18:03', '-1', '2021-04-12 09:18:03', '1');
INSERT INTO `strategy_classly` VALUES (69, 'SQL注入漏洞', 'sql', 62, 4, NULL, 'admin', '2021-04-12 17:18:18', '-1', '2021-04-12 09:18:18', '1');
INSERT INTO `strategy_classly` VALUES (70, 'XSS跨站脚本漏洞', 'xss', 62, 4, NULL, 'admin', '2021-04-12 17:18:35', '-1', '2021-04-12 09:18:34', '1');
INSERT INTO `strategy_classly` VALUES (71, '应用漏洞', 'webvul', 62, 4, NULL, 'admin', '2021-04-12 17:18:53', '-1', '2021-04-12 09:18:52', '1');
INSERT INTO `strategy_classly` VALUES (72, '信息泄露', 'info_leak', 62, 4, NULL, 'admin', '2021-04-12 17:19:16', '-1', '2021-04-12 09:19:16', '1');
INSERT INTO `strategy_classly` VALUES (73, 'CGI漏洞', 'cgi', 62, 4, NULL, 'admin', '2021-04-12 17:19:33', '-1', '2021-04-12 09:19:32', '1');
INSERT INTO `strategy_classly` VALUES (74, 'CSRF跨站请求伪造漏洞', 'csrf', 62, 4, NULL, 'admin', '2021-04-12 17:19:52', '-1', '2021-04-12 09:19:51', '1');
INSERT INTO `strategy_classly` VALUES (75, '表单破解漏洞', 'form_crack', 62, 4, NULL, 'admin', '2021-04-12 17:20:05', '-1', '2021-04-12 09:20:04', '1');
INSERT INTO `strategy_classly` VALUES (76, '统计 URL', 'statistics', 62, 4, NULL, 'admin', '2021-04-12 17:20:24', '-1', '2021-04-12 09:20:24', '1');
INSERT INTO `strategy_classly` VALUES (77, '挖矿', 'cryjack', 62, 4, NULL, 'admin', '2021-04-12 17:20:38', '-1', '2021-04-12 09:20:37', '1');
INSERT INTO `strategy_classly` VALUES (78, '资产分析', 'asset_analysis', 0, 1, NULL, 'admin', '2021-04-15 15:03:07', 'admin', '2021-04-15 15:03:19', '2');
INSERT INTO `strategy_classly` VALUES (79, '防火墙分析', 'asset_firewall', 78, 1, NULL, 'admin', '2021-04-15 15:03:48', 'admin', '2021-04-19 15:10:52', '2');
INSERT INTO `strategy_classly` VALUES (81, '操作历史', 'history', 45, 1, NULL, 'admin', '2021-04-15 16:27:29', '-1', '2021-04-15 08:27:29', '1');
INSERT INTO `strategy_classly` VALUES (82, '操作行为告警', 'risk_mode_asset_operation_behavior_survey', 12, 1, 'analysis_operation_behavior', 'admin', '2021-04-19 10:22:02', 'admin', '2021-05-19 13:37:32', '4');
INSERT INTO `strategy_classly` VALUES (83, '应用服务', 'app_service', 45, 1, NULL, 'admin', '2021-04-19 10:37:21', '-1', '2021-04-19 02:37:48', '1');
INSERT INTO `strategy_classly` VALUES (84, '交换机分析', 'asset_interchanger', 78, 1, NULL, 'admin', '2021-04-20 16:52:29', '-1', '2021-04-20 08:52:58', '1');
INSERT INTO `strategy_classly` VALUES (85, '账号安全告警', 'risk_mode_account_security_survey', 12, 1, 'account_security_analysis', 'admin', '2021-05-06 10:40:04', 'admin', '2021-05-19 13:37:15', '4');
INSERT INTO `strategy_classly` VALUES (86, '系统初始化告警', 'risk_mode_sys_init_survey', 12, 1, NULL, 'admin', '2021-05-26 16:14:58', 'admin', '2021-05-26 16:43:54', '2');
INSERT INTO `strategy_classly` VALUES (89, '中间件分析', 'asset_middleware', 78, 1, NULL, 'admin', '2021-06-24 13:29:42', 'admin', '2021-06-24 13:32:06', '2');
INSERT INTO `strategy_classly` VALUES (92, '配置安全告警', 'risk_mode_config_security_survey', 12, 1, 'analysis_operation_behavior', 'admin', '2021-07-01 10:52:07', 'admin', '2021-07-01 10:52:07', '1');
INSERT INTO `strategy_classly` VALUES (93, '安全策略分析', 'security_rule_analysis', 0, 1, NULL, 'admin', '2021-07-30 11:27:16', '-1', '2021-07-30 03:27:14', '1');
INSERT INTO `strategy_classly` VALUES (94, '安全策略端口检查', 'security_rule_port', 93, 1, NULL, 'admin', '2021-07-30 11:27:56', 'admin', '2021-07-30 13:39:42', '2');
INSERT INTO `strategy_classly` VALUES (95, '关键字', 'keywords', 1, 1, NULL, 'admin', '2021-09-07 17:35:22', '-1', '2021-09-07 09:35:37', '1');
INSERT INTO `strategy_classly` VALUES (96, '应急处置', 'urgency_dis_all', 0, 2, '一件处置', 'admin', '2021-10-09 17:33:40', 'admin', '2022-02-11 15:47:07', '5');
INSERT INTO `strategy_classly` VALUES (98, '域名反劫持发现', 'dns_return_hijack_dis', 96, 2, NULL, 'admin', '2021-10-09 17:38:58', '-1', '2021-10-09 09:39:30', '1');
INSERT INTO `strategy_classly` VALUES (99, '网站反篡改发现', 'web_return_tamper_dis', 96, 2, NULL, 'admin', '2021-10-09 17:39:55', '-1', '2021-10-09 09:40:26', '1');
INSERT INTO `strategy_classly` VALUES (100, '流量反攻击发现', 'flow_return_attack_dis', 96, 2, NULL, 'admin', '2021-10-09 17:40:59', '-1', '2021-10-09 09:41:31', '1');
INSERT INTO `strategy_classly` VALUES (101, '短彩反控制发现', 'sms_return_control_dis', 96, 2, NULL, 'admin', '2021-10-09 17:42:35', '-1', '2021-10-09 09:43:07', '1');
INSERT INTO `strategy_classly` VALUES (102, 'CDN反劫持发现', 'cdn_return_hijack_dis', 96, 2, NULL, 'admin', '2021-10-09 17:44:27', '-1', '2021-10-09 09:44:59', '1');
INSERT INTO `strategy_classly` VALUES (103, '资产维度', 'risk_mode_inefficient assets_survey', 106, 1, NULL, 'admin', '2021-10-18 15:24:36', 'admin', '2021-10-26 15:06:37', '5');
INSERT INTO `strategy_classly` VALUES (105, '指纹维度', '3', 106, 1, NULL, 'admin', '2021-10-25 16:34:18', 'admin', '2021-10-26 14:57:39', '5');
INSERT INTO `strategy_classly` VALUES (106, '低效无效资产分析', 'invalid_inefficient_asset_analysis', 0, 1, NULL, 'admin', '2021-10-26 09:31:52', '-1', '2021-10-26 01:32:35', '1');
INSERT INTO `strategy_classly` VALUES (107, '流量维度', '4', 106, 1, NULL, 'admin', '2021-10-26 13:51:11', 'admin', '2021-10-26 16:28:50', '2');
INSERT INTO `strategy_classly` VALUES (108, '安全事件维度', '4', 106, 1, NULL, 'admin', '2021-10-26 15:16:18', 'admin', '2021-10-26 16:17:12', '2');
INSERT INTO `strategy_classly` VALUES (109, 'IPS告警', 'security_event_ips_alarm', 110, 1, '黑龙江告警通过Kafka接入，标准化后推送告警接口', 'admin', '2021-11-01 10:36:30', 'admin', '2021-11-01 10:45:50', '2');
INSERT INTO `strategy_classly` VALUES (110, '安全事件告警', 'security_event_alarm', 0, 1, '黑龙江大数据推送安全事件告警', 'admin', '2021-11-03 15:14:47', '-1', '2021-11-03 07:15:35', '1');
INSERT INTO `strategy_classly` VALUES (111, '安全告警', 'security_alarm', 0, 1, '针对各模块告警采取统一策略分析', 'admin', '2021-12-01 10:59:22', 'admin', '2021-12-01 11:13:48', '3');
INSERT INTO `strategy_classly` VALUES (112, '告警降噪', 'noise_reduction', 111, 1, '告警降噪策略', 'admin', '2021-12-01 11:03:45', 'admin', '2021-12-01 11:14:02', '2');
INSERT INTO `strategy_classly` VALUES (113, '告警归并', 'alarm_merger', 111, 1, '告警归并策略', 'admin', '2021-12-01 11:04:38', '-1', '2021-12-01 03:05:43', '1');
INSERT INTO `strategy_classly` VALUES (114, '安全事件分类', 'security_event_classification', 0, 4, NULL, 'admin', '2021-12-22 09:58:43', 'admin', '2021-12-22 10:01:35', '2');
INSERT INTO `strategy_classly` VALUES (115, '有害程序事件', 'pest_events', 114, 4, NULL, 'admin', '2021-12-22 09:59:40', 'admin', '2021-12-22 10:14:30', '2');
INSERT INTO `strategy_classly` VALUES (116, '网络攻击事件', 'network_attack_events', 114, 4, NULL, 'admin', '2021-12-22 10:00:10', 'admin', '2021-12-22 10:14:42', '2');
INSERT INTO `strategy_classly` VALUES (117, '信息破坏事件', 'information_destruction_event', 114, 4, NULL, 'admin', '2021-12-22 10:00:42', 'admin', '2021-12-22 10:14:56', '2');
INSERT INTO `strategy_classly` VALUES (118, '信息内容安全事件', 'information_content_security_events', 114, 4, NULL, 'admin', '2021-12-22 10:02:14', 'admin', '2021-12-22 10:15:09', '2');
INSERT INTO `strategy_classly` VALUES (119, '设备设施故障', 'equipment_failure', 114, 4, NULL, 'admin', '2021-12-22 10:02:41', 'admin', '2021-12-22 10:15:21', '2');
INSERT INTO `strategy_classly` VALUES (120, '灾害性事件', 'catastrophic_events', 114, 4, NULL, 'admin', '2021-12-22 10:03:11', 'admin', '2021-12-22 10:15:32', '2');
INSERT INTO `strategy_classly` VALUES (121, '其他事件', 'other_events', 114, 4, NULL, 'admin', '2021-12-22 10:03:34', 'admin', '2021-12-22 10:15:44', '2');
INSERT INTO `strategy_classly` VALUES (122, '漏洞优先级评分模型', 'vuln_priority_score', 0, 3, NULL, 'admin', '2022-02-08 16:23:51', 'admin', '2022-02-25 14:20:23', '3');
INSERT INTO `strategy_classly` VALUES (123, 'CVSS基本评分', 'cvss_base_score', 122, 3, NULL, 'admin', '2022-02-08 16:27:26', 'admin', '2022-11-24 02:30:03', '3');
INSERT INTO `strategy_classly` VALUES (124, '时间因子', 'time_factor_score', 122, 3, NULL, 'admin', '2022-02-08 16:28:44', '-1', '2022-02-08 16:34:08', '1');
INSERT INTO `strategy_classly` VALUES (125, '环境因子', 'environment_factor_score', 122, 3, NULL, 'admin', '2022-02-08 16:29:48', 'admin', '2022-02-09 13:30:59', '2');
INSERT INTO `strategy_classly` VALUES (126, '资产重要度因子', 'asset_importance_score', 122, 3, NULL, 'admin', '2022-02-18 17:26:00', '-1', '2022-02-18 17:31:33', '1');
INSERT INTO `strategy_classly` VALUES (127, '数通设备策略核查', 'equipment_strategy_verification', 0, 1, NULL, 'admin', '2022-02-24 10:18:27', 'admin', '2022-02-24 10:20:19', '2');
INSERT INTO `strategy_classly` VALUES (128, '策略描述核查', 'policy_description_verification', 127, 1, NULL, 'admin', '2022-02-24 10:20:01', 'admin', '2022-02-24 10:25:23', '2');
INSERT INTO `strategy_classly` VALUES (129, '安全区域核查', 'safe_area_verification', 127, 1, NULL, 'admin', '2022-02-24 10:22:47', '-1', '2022-02-24 10:28:24', '1');
INSERT INTO `strategy_classly` VALUES (130, '配置文件核查', 'profile_verification', 127, 1, NULL, 'admin', '2022-02-24 10:23:38', '-1', '2022-02-24 10:29:15', '1');
INSERT INTO `strategy_classly` VALUES (131, '优先级评分等级策略', 'vpt_level_strategy', 122, 3, NULL, 'admin', '2022-03-04 17:22:38', '-1', '2022-03-04 09:22:38', '1');
INSERT INTO `strategy_classly` VALUES (132, '漏洞备案', 'vuln_record', 0, 3, '黑龙江漏洞备案规避策略', 'admin', '2022-04-11 16:24:19', '-1', '2022-04-11 08:24:19', '1');
INSERT INTO `strategy_classly` VALUES (133, '黑龙江信安部', 'hlj_xinan', 132, 3, '信安部报备检测，检测项为漏洞级别、资产数。', 'admin', '2022-04-11 16:38:14', 'admin', '2022-04-11 16:41:15', '2');
INSERT INTO `strategy_classly` VALUES (134, '产品漏洞知识库收集模型', 'product_vuln_collection', 0, 3, NULL, 'admin', '2022-06-22 11:18:28', '-1', '2022-06-22 03:18:28', '1');
INSERT INTO `strategy_classly` VALUES (136, '产品模型', 'product_model', 134, 3, NULL, 'admin', '2022-06-22 11:20:37', 'admin', '2022-06-22 11:27:16', '3');
INSERT INTO `strategy_classly` VALUES (137, '资产存活性异常告警', 'asset_abnormal_alarm', 20, 3, NULL, 'admin', '2022-07-07 15:24:03', '-1', '2022-07-07 07:24:02', '1');

-- ----------------------------
-- Table structure for strategy_group
-- ----------------------------
CREATE TABLE IF NOT EXISTS `strategy_group`  (
  `strategy_group_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `strategy_group_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略组名称',
  `strategy_group_code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略组编码',
  `alarm_level` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '告警级别',
  `part_model` bigint(20) NULL DEFAULT NULL COMMENT '归属平台',
  `strategy_classly_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '策略分类id',
  `description` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`strategy_group_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of strategy_group
-- ----------------------------
INSERT INTO `strategy_group` VALUES (7, 'ddos攻击高危组', 'ddos_high_risk', 1, 2, 2, 'ddos攻击策略', 'admin', '2021-02-26 15:01:33', 'admin', '2021-03-04 12:07:12', '7');
INSERT INTO `strategy_group` VALUES (10, 'ddos攻击中危组', 'ddos_noon_risk', 2, 2, 2, 'ddos攻击策略', 'admin', '2021-02-26 21:22:22', 'admin', '2021-03-03 20:45:38', '3');
INSERT INTO `strategy_group` VALUES (20, 'ddos攻击低危组', 'ddos_low_risk', 3, 2, 2, 'ddos攻击策略1', 'admin', '2021-03-01 15:58:49', 'admin', '2022-10-13 10:40:12', '4');
INSERT INTO `strategy_group` VALUES (30, '资产类型分析规则组', 'asset_type_risk_rule_group', 2, 2, 13, '资产类型分析使用', 'admin', '2021-03-03 20:13:09', 'admin', '2021-03-03 20:26:26', '3');
INSERT INTO `strategy_group` VALUES (31, '异常资产端口规则组', 'excep_asset_port_rule_group', 1, 1, 22, '资产类型分析使用', 'admin', '2021-03-03 20:35:24', 'admin', '2021-03-03 20:35:47', '2');
INSERT INTO `strategy_group` VALUES (36, '端口开发数量告警策略', 'port_num', 3, 1, 32, 'tfx', 'admin', '2021-04-01 17:42:38', 'admin', '2021-12-30 11:21:37', '4');
INSERT INTO `strategy_group` VALUES (39, '非常见端口开放告警策略', 'uncommon_port_num', 3, 1, 33, 'tfx', 'admin', '2021-04-06 09:38:18', 'admin', '2021-12-30 11:21:50', '3');
INSERT INTO `strategy_group` VALUES (40, '远程运维端口开放告警策略', 'maintenance_port_num', 3, 1, 34, 'tfx', 'admin', '2021-04-06 10:38:32', 'admin', '2021-12-30 11:21:57', '2');
INSERT INTO `strategy_group` VALUES (42, '木马MSG Authentication告警策略', 'trojan_horse_msg_authentication', 1, 1, 35, 'tfx', 'admin', '2021-04-06 11:16:51', 'admin', '2021-12-30 11:22:05', '3');
INSERT INTO `strategy_group` VALUES (43, '木马GirlFriend告警策略', 'trojan_horse_girl_friend', 2, 1, 35, 'tfx', 'admin', '2021-04-06 11:23:10', 'admin', '2021-12-30 11:22:11', '3');
INSERT INTO `strategy_group` VALUES (44, '无责任人告警策略', 'ownerless', 3, 1, 40, 'tfx', 'admin', '2021-04-06 13:27:53', 'admin', '2021-12-30 11:22:19', '2');
INSERT INTO `strategy_group` VALUES (45, '入网资产存存活状态告警策略', 'survival_online', 3, 1, 41, 'tfx', 'admin', '2021-04-06 13:31:06', 'admin', '2021-12-30 11:22:31', '2');
INSERT INTO `strategy_group` VALUES (46, '无效资产存活状态告警策略', 'survival_offline', 3, 1, 42, 'tfx', 'admin', '2021-04-06 13:31:37', 'admin', '2021-12-30 11:22:41', '2');
INSERT INTO `strategy_group` VALUES (47, '高危策略组', 'high_risk_strategy_group', 1, 1, 51, NULL, 'admin', '2021-04-09 11:27:37', '-1', '2021-04-09 03:27:36', '1');
INSERT INTO `strategy_group` VALUES (48, '中危策略组', 'medium_risk_strategy_group', 2, 1, 51, NULL, 'admin', '2021-04-09 11:29:06', '-1', '2021-04-09 03:29:06', '1');
INSERT INTO `strategy_group` VALUES (49, '低危策略组', 'low_risk_strategy_group', 3, 1, 51, NULL, 'admin', '2021-04-09 11:30:44', '-1', '2021-04-09 03:30:44', '1');
INSERT INTO `strategy_group` VALUES (50, '高危策略组', 'high_risk_strategy_group_001', 1, 1, 53, NULL, 'admin', '2021-04-09 14:20:22', '-1', '2021-04-09 06:20:22', '1');
INSERT INTO `strategy_group` VALUES (51, '中危策略组', 'medium_risk_strategy_group_001', 2, 1, 53, NULL, 'admin', '2021-04-09 14:21:05', '-1', '2021-04-09 06:21:05', '1');
INSERT INTO `strategy_group` VALUES (52, '低危策略组', 'low_risk_strategy_group_001', 3, 1, 53, NULL, 'admin', '2021-04-09 14:21:58', '-1', '2021-04-09 06:21:57', '1');
INSERT INTO `strategy_group` VALUES (53, '高危策略组', 'high_risk_strategy_group', 1, 1, 54, NULL, 'admin', '2021-04-09 14:28:40', '-1', '2021-04-09 06:28:39', '1');
INSERT INTO `strategy_group` VALUES (54, '中危策略组', 'medium_risk_strategy_group', 2, 1, 54, NULL, 'admin', '2021-04-09 14:29:24', '-1', '2021-04-09 06:29:23', '1');
INSERT INTO `strategy_group` VALUES (55, '低危策略组', 'low_risk_strategy_group', 3, 1, 54, NULL, 'admin', '2021-04-09 14:30:07', '-1', '2021-04-09 06:30:07', '1');
INSERT INTO `strategy_group` VALUES (56, '高危策略组', 'high_risk_strategy_group', 1, 1, 55, NULL, 'admin', '2021-04-09 14:32:59', '-1', '2021-04-09 06:32:58', '1');
INSERT INTO `strategy_group` VALUES (57, '中危策略组', 'medium_risk_strategy_group', 2, 1, 55, NULL, 'admin', '2021-04-09 14:35:17', '-1', '2021-04-09 06:35:16', '1');
INSERT INTO `strategy_group` VALUES (58, '低危策略组', 'low_risk_strategy_group', 3, 1, 55, NULL, 'admin', '2021-04-09 14:35:47', '-1', '2021-04-09 06:35:46', '1');
INSERT INTO `strategy_group` VALUES (59, '高危策略组', 'high_risk_strategy_group', 1, 1, 56, NULL, 'admin', '2021-04-09 14:36:31', '-1', '2021-04-09 06:36:31', '1');
INSERT INTO `strategy_group` VALUES (60, '中危策略组', 'medium_risk_strategy_group', 2, 1, 56, NULL, 'admin', '2021-04-09 14:38:06', '-1', '2021-04-09 06:38:05', '1');
INSERT INTO `strategy_group` VALUES (61, '低危策略组', 'low_risk_strategy_group', 3, 1, 56, NULL, 'admin', '2021-04-09 14:40:36', '-1', '2021-04-09 06:40:36', '1');
INSERT INTO `strategy_group` VALUES (62, '高危策略组', 'high_risk_strategy_group', 1, 1, 57, NULL, 'admin', '2021-04-09 14:41:25', '-1', '2021-04-09 06:41:25', '1');
INSERT INTO `strategy_group` VALUES (63, '中危策略组', 'medium_risk_strategy_group', 2, 1, 57, NULL, 'admin', '2021-04-09 14:42:43', '-1', '2021-04-09 06:42:42', '1');
INSERT INTO `strategy_group` VALUES (64, '低危策略组', 'low_risk_strategy_group', 3, 1, 57, NULL, 'admin', '2021-04-09 14:43:11', '-1', '2021-04-09 06:43:10', '1');
INSERT INTO `strategy_group` VALUES (65, '高危策略组', 'high_risk_strategy_group', 1, 1, 58, 'wrx', 'admin', '2021-04-09 14:43:42', 'admin', '2021-12-30 11:26:18', '2');
INSERT INTO `strategy_group` VALUES (66, '中危策略组', 'medium_risk_strategy_group', 2, 1, 58, 'wrx', 'admin', '2021-04-09 14:44:16', 'admin', '2021-12-30 15:08:50', '2');
INSERT INTO `strategy_group` VALUES (67, '低危策略组', 'low_risk_strategy_group', 3, 1, 58, 'wrx', 'admin', '2021-04-09 14:46:46', 'admin', '2021-12-30 11:26:22', '2');
INSERT INTO `strategy_group` VALUES (68, '高危策略组', 'high_risk_strategy_group', 1, 1, 59, 'wrx', 'admin', '2021-04-09 14:47:12', 'admin', '2021-12-30 11:26:08', '2');
INSERT INTO `strategy_group` VALUES (69, '中危策略组', 'medium_risk_strategy_group', 2, 1, 59, 'wrx', 'admin', '2021-04-09 14:47:52', 'admin', '2021-12-30 11:26:10', '2');
INSERT INTO `strategy_group` VALUES (70, '低危策略组', 'low_risk_strategy_group', 3, 1, 59, 'wrx', 'admin', '2021-04-09 14:48:17', 'admin', '2021-12-30 11:26:13', '2');
INSERT INTO `strategy_group` VALUES (71, '高危策略组', 'high_risk_strategy_group', 1, 1, 60, 'wrx', 'admin', '2021-04-09 14:48:45', 'admin', '2021-12-30 11:25:52', '2');
INSERT INTO `strategy_group` VALUES (72, '中危策略组', 'medium_risk_strategy_group', 2, 1, 60, 'wrx', 'admin', '2021-04-09 14:49:07', 'admin', '2021-12-30 11:25:55', '2');
INSERT INTO `strategy_group` VALUES (73, '低危策略组', 'low_risk_strategy_group', 3, 1, 60, 'wrx', 'admin', '2021-04-09 14:49:33', 'admin', '2021-12-30 11:25:58', '2');
INSERT INTO `strategy_group` VALUES (75, '中危策略组', 'medium_risk_strategy_group', 2, 1, 61, 'wrx', 'admin', '2021-04-09 14:50:36', 'admin', '2021-12-30 11:25:41', '2');
INSERT INTO `strategy_group` VALUES (76, '低危策略组', 'low_risk_strategy_group', 3, 1, 61, 'wrx', 'admin', '2021-04-09 14:51:02', 'admin', '2021-12-30 11:25:44', '2');
INSERT INTO `strategy_group` VALUES (79, '高危策略组', 'high_risk_strategy_group', 1, 1, 61, 'wrx', 'admin', '2021-04-09 15:03:22', 'admin', '2021-12-30 11:25:46', '2');
INSERT INTO `strategy_group` VALUES (80, '非法访问策略组', 'high_risk_strategy_group', 1, 1, 52, NULL, 'admin', '2021-04-12 11:06:03', '-1', '2021-04-12 03:06:02', '1');
INSERT INTO `strategy_group` VALUES (81, '高威策略', 'galway_strategy', 1, 4, 72, NULL, 'admin', '2021-04-12 17:23:06', '-1', '2021-04-12 09:23:06', '1');
INSERT INTO `strategy_group` VALUES (82, '中危策略', 'medium_risk_strategy', 2, 4, 72, NULL, 'admin', '2021-04-12 17:30:47', '-1', '2021-04-12 09:30:46', '1');
INSERT INTO `strategy_group` VALUES (83, '低危策略', 'low_risk_strategy', 3, 4, 72, NULL, 'admin', '2021-04-12 17:33:04', '-1', '2021-04-12 09:33:03', '1');
INSERT INTO `strategy_group` VALUES (84, '高危策略', 'high_risk_strategy', 1, 4, 65, NULL, 'admin', '2021-04-12 17:42:08', '-1', '2021-04-12 09:42:07', '1');
INSERT INTO `strategy_group` VALUES (85, '高危策略', 'high_risk_strategy', 1, 4, 66, NULL, 'admin', '2021-04-12 17:44:22', '-1', '2021-04-12 09:44:21', '1');
INSERT INTO `strategy_group` VALUES (86, '中危策略', 'medium_risk_strategy_group', 2, 4, 66, NULL, 'admin', '2021-04-12 17:45:55', 'admin', '2021-05-18 16:30:34', '3');
INSERT INTO `strategy_group` VALUES (87, '低危策略', 'low_risk_strategy_group', 3, 4, 66, NULL, 'admin', '2021-04-12 17:46:39', 'admin', '2021-05-18 16:30:28', '2');
INSERT INTO `strategy_group` VALUES (88, '低危策略组', 'low_risk_strategy_group', 3, 4, 67, NULL, 'admin', '2021-04-12 17:48:55', '-1', '2021-04-12 09:48:54', '1');
INSERT INTO `strategy_group` VALUES (89, '高危策略组', 'high_risk_strategy_group', 1, 4, 68, NULL, 'admin', '2021-04-12 17:50:15', '-1', '2021-04-12 09:50:15', '1');
INSERT INTO `strategy_group` VALUES (90, '中危策略组', 'medium_risk_strategy_group', 2, 4, 68, NULL, 'admin', '2021-04-12 17:50:42', 'admin', '2021-04-12 17:54:10', '2');
INSERT INTO `strategy_group` VALUES (91, '低危策略组', 'low_risk_strategy_group', 3, 4, 68, NULL, 'admin', '2021-04-12 17:51:06', '-1', '2021-04-12 09:51:06', '1');
INSERT INTO `strategy_group` VALUES (92, '高危策略组', 'high_risk_strategy_group', 1, 4, 69, NULL, 'admin', '2021-04-12 17:53:29', '-1', '2021-04-12 09:53:29', '1');
INSERT INTO `strategy_group` VALUES (93, '高危策略组', 'high_risk_strategy_group', 1, 4, 70, NULL, 'admin', '2021-04-12 17:54:30', '-1', '2021-04-12 09:54:30', '1');
INSERT INTO `strategy_group` VALUES (94, '高危策略组', 'high_risk_strategy_group', 1, 4, 71, NULL, 'admin', '2021-04-12 17:56:15', '-1', '2021-04-12 09:56:14', '1');
INSERT INTO `strategy_group` VALUES (95, '中危策略组', 'medium_risk_strategy_group', 2, 4, 71, NULL, 'admin', '2021-04-12 17:58:35', '-1', '2021-04-12 09:58:35', '1');
INSERT INTO `strategy_group` VALUES (96, '低危策略组', 'low_risk_strategy_group', 3, 4, 71, NULL, 'admin', '2021-04-12 17:59:12', 'admin', '2021-04-12 18:00:38', '2');
INSERT INTO `strategy_group` VALUES (97, '高危策略组', 'high_risk_strategy_group', 1, 4, 73, NULL, 'admin', '2021-04-12 18:02:30', '-1', '2021-04-12 10:02:30', '1');
INSERT INTO `strategy_group` VALUES (98, '中危策略组', 'medium_risk_strategy_group', 2, 4, 73, NULL, 'admin', '2021-04-12 18:03:20', '-1', '2021-04-12 10:03:19', '1');
INSERT INTO `strategy_group` VALUES (99, '低危策略组', 'low_risk_strategy_group', 3, 4, 73, NULL, 'admin', '2021-04-12 18:04:12', '-1', '2021-04-12 10:04:11', '1');
INSERT INTO `strategy_group` VALUES (100, '高危策略组', 'high_risk_strategy_group', 1, 1, 81, 'wrx', 'admin', '2021-04-15 16:48:58', 'admin', '2021-12-30 11:25:19', '2');
INSERT INTO `strategy_group` VALUES (101, '中危策略组', 'medium_risk_strategy_group', 2, 1, 81, 'wrx', 'admin', '2021-04-15 16:49:52', 'admin', '2021-12-30 11:25:22', '2');
INSERT INTO `strategy_group` VALUES (102, '低危策略组', 'low_risk_strategy_group', 3, 1, 81, 'wrx', 'admin', '2021-04-15 16:50:46', 'admin', '2021-12-30 11:25:25', '2');
INSERT INTO `strategy_group` VALUES (103, '中危策略组', 'high_risk_strategy_group', 2, 4, 74, NULL, 'admin', '2021-04-15 18:59:27', '-1', '2021-04-15 10:59:27', '1');
INSERT INTO `strategy_group` VALUES (104, '低危策略组', 'low_risk_strategy_group', 3, 4, 74, '低 – 未包含crossdomain字段', 'admin', '2021-04-15 19:06:20', '-1', '2021-04-15 11:06:19', '1');
INSERT INTO `strategy_group` VALUES (106, '高危策略组', 'high_risk_strategy_group', 1, 1, 82, 'qyy', 'admin', '2021-04-19 10:29:42', 'admin', '2021-12-30 11:21:08', '2');
INSERT INTO `strategy_group` VALUES (107, '高危策略组', 'high_risk_strategy_group', 1, 1, 83, 'wrx', 'admin', '2021-04-19 10:39:30', 'admin', '2021-12-30 11:24:51', '2');
INSERT INTO `strategy_group` VALUES (108, '中危策略组', 'medium_risk_strategy_group', 2, 1, 83, 'wrx', 'admin', '2021-04-19 10:43:36', 'admin', '2021-12-30 11:24:54', '2');
INSERT INTO `strategy_group` VALUES (109, '低危策略组', 'low_risk_strategy_group', 3, 1, 83, 'wrx', 'admin', '2021-04-19 10:44:45', 'admin', '2021-12-30 11:24:58', '2');
INSERT INTO `strategy_group` VALUES (110, '绿盟防火墙', 'nsfocus_firewall', 1, 1, 79, NULL, 'admin', '2021-04-19 14:56:03', 'admin', '2021-04-19 17:59:27', '5');
INSERT INTO `strategy_group` VALUES (111, '思科防火墙', 'cisco_firewall', 1, 1, 79, NULL, 'admin', '2021-04-19 15:14:27', 'admin', '2021-04-19 17:59:31', '2');
INSERT INTO `strategy_group` VALUES (112, '飞塔防火墙', 'fortinet_firewall', 1, 1, 79, NULL, 'admin', '2021-04-19 17:53:04', 'admin', '2021-04-19 17:59:35', '2');
INSERT INTO `strategy_group` VALUES (113, '天融信防火墙', 'topsec_firewall', 1, 1, 79, NULL, 'admin', '2021-04-19 17:59:22', 'admin', '2021-04-20 10:03:22', '2');
INSERT INTO `strategy_group` VALUES (114, '迪普防火墙', 'dptech_firewall', 1, 1, 79, NULL, 'admin', '2021-04-20 09:35:35', '-1', '2021-04-20 01:36:03', '1');
INSERT INTO `strategy_group` VALUES (115, '赛门铁克防火墙', 'sepm_firewall', 1, 1, 79, NULL, 'admin', '2021-04-20 09:57:49', '-1', '2021-04-20 01:58:18', '1');
INSERT INTO `strategy_group` VALUES (116, '华为防火墙', 'huawei_firewall', 1, 1, 79, NULL, 'admin', '2021-04-20 10:02:02', '-1', '2021-04-20 02:02:31', '1');
INSERT INTO `strategy_group` VALUES (117, 'H3C防火墙', 'h3c_firewall', 1, 1, 79, NULL, 'admin', '2021-04-20 16:03:17', '-1', '2021-04-20 08:03:46', '1');
INSERT INTO `strategy_group` VALUES (118, 'Juniper防火墙', 'juniper_firewall', 1, 1, 79, NULL, 'admin', '2021-04-20 16:45:43', '-1', '2021-04-20 08:46:12', '1');
INSERT INTO `strategy_group` VALUES (119, '思科交换机', 'cisco_switch', 1, 1, 84, NULL, 'admin', '2021-04-20 16:54:09', 'admin', '2021-04-20 17:08:12', '2');
INSERT INTO `strategy_group` VALUES (120, '中兴交换机', 'zte_switch', 1, 1, 84, NULL, 'admin', '2021-04-20 17:03:10', 'admin', '2021-04-20 17:08:17', '2');
INSERT INTO `strategy_group` VALUES (121, '华为交换机', 'huawei_switch', 1, 1, 84, NULL, 'admin', '2021-04-20 17:10:08', '-1', '2021-04-20 09:10:37', '1');
INSERT INTO `strategy_group` VALUES (122, '惠普交换机', 'hp_switch', 1, 1, 84, NULL, 'admin', '2021-04-20 17:23:14', '-1', '2021-04-20 09:23:43', '1');
INSERT INTO `strategy_group` VALUES (123, '通用交换机', 'currency_switch', 1, 1, 84, NULL, 'admin', '2021-04-20 17:31:02', '-1', '2021-04-20 09:31:31', '1');
INSERT INTO `strategy_group` VALUES (124, '高危策略组', 'high_risk_strategy_group', 1, 4, 77, NULL, 'admin', '2021-04-22 10:00:58', '-1', '2021-04-22 02:01:26', '1');
INSERT INTO `strategy_group` VALUES (125, '高危策略组', 'high_risk_strategy_group', 1, 4, 75, NULL, 'admin', '2021-04-22 10:01:26', '-1', '2021-04-22 02:01:54', '1');
INSERT INTO `strategy_group` VALUES (126, '检测root权限用户告警策略', 'user_root_strategy_group', 1, 1, 85, 'qyy', 'admin', '2021-05-18 15:31:43', 'admin', '2021-12-30 11:23:11', '3');
INSERT INTO `strategy_group` VALUES (128, '检测特权组账户告警策略', 'user_privilege_group_stratety_group', 1, 1, 85, 'qyy', 'admin', '2021-05-18 16:27:17', 'admin', '2021-12-30 11:23:15', '2');
INSERT INTO `strategy_group` VALUES (129, '检测空口令账户告警策略', 'user_empty_password_strategy_group', 2, 1, 85, 'qyy', 'admin', '2021-05-19 10:37:43', 'admin', '2021-12-30 11:23:18', '2');
INSERT INTO `strategy_group` VALUES (130, '检测sudo权限异常账户告警策略', 'user_sudo_abnormal_strategy_group', 1, 1, 85, 'qyy', 'admin', '2021-05-19 10:38:46', 'admin', '2021-12-30 11:23:21', '2');
INSERT INTO `strategy_group` VALUES (131, '获取用户免密登录的公钥告警策略', 'user_ssh_strategy_group', 2, 1, 85, 'qyy', 'admin', '2021-05-19 10:39:40', 'admin', '2021-12-30 11:23:24', '2');
INSERT INTO `strategy_group` VALUES (132, '检测密码文件权限告警策略', 'file_password_permission_strategy_group', 2, 1, 85, 'qyy', 'admin', '2021-05-20 10:14:02', 'admin', '2021-12-30 11:23:27', '2');
INSERT INTO `strategy_group` VALUES (133, '文件alias配置检测策略组', 'alias_strategy_group', 3, 1, 86, 'qyy', 'admin', '2021-05-26 17:19:19', 'admin', '2021-12-30 11:20:38', '2');
INSERT INTO `strategy_group` VALUES (134, 'dns配置检测策略组', 'config_dns_strategy_group', 2, 1, 92, 'qyy', 'admin', '2021-06-28 14:57:48', 'admin', '2021-12-30 11:20:55', '2');
INSERT INTO `strategy_group` VALUES (135, 'hosts配置检测策略组', 'config_hosts_strategy_group', 1, 1, 92, 'qyy', 'admin', '2021-06-29 14:46:58', 'admin', '2021-12-30 11:20:47', '2');
INSERT INTO `strategy_group` VALUES (137, '深信服防火墙', 'sameorigin_firewall', 1, 1, 79, NULL, 'admin', '2021-10-19 14:46:21', '-1', '2021-10-19 06:47:00', '1');
INSERT INTO `strategy_group` VALUES (140, '资产无归属检测策略组', '1', 3, 1, 103, 'tfx', 'admin', '2021-10-25 16:36:15', 'admin', '2021-12-30 13:21:45', '2');
INSERT INTO `strategy_group` VALUES (141, '资产状态检测策略组', '2', 3, 1, 103, 'tfx', 'admin', '2021-10-25 16:36:44', 'admin', '2021-12-30 13:21:50', '2');
INSERT INTO `strategy_group` VALUES (142, '数据库检测策略组', '3', 3, 1, 103, 'tfx', 'admin', '2021-10-26 10:06:46', 'admin', '2021-12-30 13:21:55', '2');
INSERT INTO `strategy_group` VALUES (143, 'Web站点检测策略组', '4', 3, 1, 103, 'tfx', 'admin', '2021-10-26 10:07:25', 'admin', '2021-12-30 13:21:59', '2');
INSERT INTO `strategy_group` VALUES (144, '运维端口检测策略组', '5', 3, 1, 103, 'tfx', 'admin', '2021-10-26 11:07:33', 'admin', '2021-12-30 13:22:04', '2');
INSERT INTO `strategy_group` VALUES (145, 'Web应用服务器', '6', 3, 1, 103, 'tfx', 'admin', '2021-10-26 13:55:12', 'admin', '2021-12-30 13:22:09', '2');
INSERT INTO `strategy_group` VALUES (146, '启动项检测策略组', '1', 3, 1, 105, 'tfx', 'admin', '2021-10-26 14:40:53', 'admin', '2021-12-30 13:22:20', '2');
INSERT INTO `strategy_group` VALUES (147, '进程信息检测策略组', '2', 3, 1, 105, 'tfx', 'admin', '2021-10-26 14:43:30', 'admin', '2021-12-30 13:22:25', '2');
INSERT INTO `strategy_group` VALUES (148, '账号信息检测策略组', '3', 3, 1, 105, 'tfx', 'admin', '2021-10-26 14:43:51', 'admin', '2021-12-30 13:22:29', '2');
INSERT INTO `strategy_group` VALUES (149, 'ARP检测策略组', '4', 3, 1, 105, 'tfx', 'admin', '2021-10-26 14:44:11', 'admin', '2021-12-30 13:22:40', '2');
INSERT INTO `strategy_group` VALUES (150, '登录日志检测策略组', '5', 3, 1, 105, 'tfx', 'admin', '2021-10-26 14:50:29', 'admin', '2021-12-30 13:22:34', '2');
INSERT INTO `strategy_group` VALUES (151, '开放端口检测策略组', '7', 3, 1, 103, 'tfx', 'admin', '2021-10-26 15:06:11', 'admin', '2021-12-30 13:22:13', '2');
INSERT INTO `strategy_group` VALUES (152, '目的IP检测策略', '1', 3, 1, 108, 'tfx', 'admin', '2021-10-26 16:17:46', 'admin', '2021-12-30 13:20:30', '2');
INSERT INTO `strategy_group` VALUES (153, '流量访问检测策略组', '1', 3, 1, 107, 'tfx', 'admin', '2021-10-26 16:29:23', 'admin', '2021-12-30 13:20:41', '3');
INSERT INTO `strategy_group` VALUES (155, '特别重大网络安全事件', 'particularly_significant_network_security_incidents', 1, 4, 115, '符合下列情形之一的，为特别重大网络安全事件：\n①重要网络和信息系统遭受特别严重的系统损失，造成系统大面积瘫痪，丧失业务处理能力。\n②国家秘密信息、重要敏感信息和关键数据丢失或被窃取、篡改、假冒，对国家安全和社会稳定构成特别严重威胁。\n③其他对国家安全、社会秩序、经济建设和公众利益构成特别严重威胁、造成特别严重影响的网络安全事件。', 'admin', '2021-12-22 10:16:15', 'admin', '2021-12-22 10:42:06', '4');
INSERT INTO `strategy_group` VALUES (156, '重大网络安全事件', 'major_network_security_incidents', 1, 4, 115, '符合下列情形之一且未达到特别重大网络安全事件的，为重大网络安全事件：\n①重要网络和信息系统遭受严重的系统损失，造成系统长时间中断或局部瘫痪，业务处理能力受到极大影响。\n②国家秘密信息、重要敏感信息和关键数据丢失或被窃取、篡改、假冒，对国家安全和社会稳定构成严重威胁。\n③其他对国家安全、社会秩序、经济建设和公众利益构成严重威胁、造成严重影响的网络安全事件。', 'admin', '2021-12-22 10:16:54', 'admin', '2021-12-22 10:49:17', '2');
INSERT INTO `strategy_group` VALUES (157, '较大网络安全事件', 'major_network_security_events', 2, 4, 115, '符合下列情形之一且未达到重大网络安全事件的，为较大网络安全事件：\n①重要网络和信息系统遭受较大的系统损失，造成系统中断，明显影响系统效率，业务处理能力受到影响。\n②国家秘密信息、重要敏感信息和关键数据丢失或被窃取、篡改、假冒，对国家安全和社会稳定构成较严重威胁。\n③其他对国家安全、社会秩序、经济建设和公众利益构成较严重威胁、造成较严重影响的网络安全事件。', 'admin', '2021-12-22 10:17:16', 'admin', '2021-12-22 10:49:49', '2');
INSERT INTO `strategy_group` VALUES (158, '一般网络安全事件', 'general_network_security_events', 3, 4, 115, '除上述情形外，对国家安全、社会秩序、经济建设和公众利益构成一定威胁、造成一定影响的网络安全事件，为一般网络安全事件', 'admin', '2021-12-22 10:17:41', 'admin', '2021-12-22 10:50:10', '2');
INSERT INTO `strategy_group` VALUES (159, '特别重大网络安全事件', 'particularly_significant_network_security_incidents', 1, 4, 116, NULL, 'admin', '2021-12-22 10:20:14', '-1', '2021-12-22 02:21:32', '1');
INSERT INTO `strategy_group` VALUES (160, '重大网络安全事件', 'major_network_security_incidents', 1, 4, 116, NULL, 'admin', '2021-12-22 10:20:33', 'admin', '2021-12-22 10:20:40', '2');
INSERT INTO `strategy_group` VALUES (161, '较大网络安全事件', 'major_network_security_events', 2, 4, 116, NULL, 'admin', '2021-12-22 10:20:59', '-1', '2021-12-22 02:22:17', '1');
INSERT INTO `strategy_group` VALUES (162, '一般网络安全事件', 'general_network_security_events', 3, 4, 116, NULL, 'admin', '2021-12-22 10:21:19', '-1', '2021-12-22 02:22:37', '1');
INSERT INTO `strategy_group` VALUES (163, '特别重大网络安全事件', 'particularly_significant_network_security_incidents', 1, 4, 117, NULL, 'admin', '2021-12-22 10:21:43', '-1', '2021-12-22 02:23:01', '1');
INSERT INTO `strategy_group` VALUES (164, '重大网络安全事件', 'major_network_security_incidents', 1, 4, 117, NULL, 'admin', '2021-12-22 10:22:06', '-1', '2021-12-22 02:23:25', '1');
INSERT INTO `strategy_group` VALUES (165, '较大网络安全事件', 'major_network_security_events', 2, 4, 117, NULL, 'admin', '2021-12-22 10:22:37', '-1', '2021-12-22 02:23:55', '1');
INSERT INTO `strategy_group` VALUES (166, '一般网络安全事件', 'general_network_security_events', 3, 4, 117, NULL, 'admin', '2021-12-22 10:22:58', '-1', '2021-12-22 02:24:16', '1');
INSERT INTO `strategy_group` VALUES (167, '特别重大网络安全事件', 'particularly_significant_network_security_incidents', 1, 4, 118, NULL, 'admin', '2021-12-22 10:30:34', '-1', '2021-12-22 02:31:52', '1');
INSERT INTO `strategy_group` VALUES (168, '重大网络安全事件', 'major_network_security_incidents', 1, 4, 118, NULL, 'admin', '2021-12-22 10:31:00', '-1', '2021-12-22 02:32:18', '1');
INSERT INTO `strategy_group` VALUES (169, '较大网络安全事件', 'major_network_security_events', 2, 4, 118, NULL, 'admin', '2021-12-22 10:31:19', '-1', '2021-12-22 02:32:37', '1');
INSERT INTO `strategy_group` VALUES (170, '一般网络安全事件', 'general_network_security_events', 3, 4, 118, NULL, 'admin', '2021-12-22 10:31:39', '-1', '2021-12-22 02:32:57', '1');
INSERT INTO `strategy_group` VALUES (171, '特别重大网络安全事件', 'particularly_significant_network_security_incidents', 1, 4, 119, NULL, 'admin', '2021-12-22 10:32:03', '-1', '2021-12-22 02:33:21', '1');
INSERT INTO `strategy_group` VALUES (172, '重大网络安全事件', 'major_network_security_incidents', 1, 4, 119, NULL, 'admin', '2021-12-22 10:32:21', '-1', '2021-12-22 02:33:40', '1');
INSERT INTO `strategy_group` VALUES (173, '较大网络安全事件', 'major_network_security_events', 2, 4, 119, NULL, 'admin', '2021-12-22 10:32:41', '-1', '2021-12-22 02:34:00', '1');
INSERT INTO `strategy_group` VALUES (174, '一般网络安全事件', 'general_network_security_events', 3, 4, 119, NULL, 'admin', '2021-12-22 10:33:01', '-1', '2021-12-22 02:34:19', '1');
INSERT INTO `strategy_group` VALUES (175, '特别重大网络安全事件', 'particularly_significant_network_security_incidents', 1, 4, 120, NULL, 'admin', '2021-12-22 10:34:15', '-1', '2021-12-22 02:35:33', '1');
INSERT INTO `strategy_group` VALUES (176, '重大网络安全事件', 'major_network_security_incidents', 1, 4, 120, NULL, 'admin', '2021-12-22 10:34:41', '-1', '2021-12-22 02:35:59', '1');
INSERT INTO `strategy_group` VALUES (177, '较大网络安全事件', 'major_network_security_events', 2, 4, 120, NULL, 'admin', '2021-12-22 10:35:01', '-1', '2021-12-22 02:36:19', '1');
INSERT INTO `strategy_group` VALUES (178, '一般网络安全事件', 'general_network_security_events', 3, 4, 120, NULL, 'admin', '2021-12-22 10:35:22', '-1', '2021-12-22 02:36:40', '1');
INSERT INTO `strategy_group` VALUES (179, '特别重大网络安全事件', 'particularly_significant_network_security_incidents', 1, 4, 121, NULL, 'admin', '2021-12-22 10:35:48', '-1', '2021-12-22 02:37:06', '1');
INSERT INTO `strategy_group` VALUES (180, '重大网络安全事件', 'major_network_security_incidents', 1, 4, 121, NULL, 'admin', '2021-12-22 10:36:07', '-1', '2021-12-22 02:37:26', '1');
INSERT INTO `strategy_group` VALUES (181, '较大网络安全事件', 'major_network_security_events', 2, 4, 121, NULL, 'admin', '2021-12-22 10:36:39', '-1', '2021-12-22 02:37:57', '1');
INSERT INTO `strategy_group` VALUES (182, '一般网络安全事件', 'general_network_security_events', 3, 4, 121, NULL, 'admin', '2021-12-22 10:37:30', '-1', '2021-12-22 02:38:48', '1');
INSERT INTO `strategy_group` VALUES (183, '归并策略', 'merger_group', 3, 1, 113, '时间匹配', 'admin', '2021-12-23 14:03:55', 'admin', '2021-12-23 16:18:46', '2');
INSERT INTO `strategy_group` VALUES (184, '降噪策略', 'noise_group', 3, 1, 112, '时间匹配', 'admin', '2021-12-23 15:47:57', 'admin', '2021-12-23 16:19:20', '3');
INSERT INTO `strategy_group` VALUES (185, '安全检测策略', 'security_detection_strategy', 3, 3, 125, NULL, 'admin', '2022-02-09 11:23:59', '-1', '2022-02-09 11:29:24', '1');
INSERT INTO `strategy_group` VALUES (186, '漏洞渗透策略', 'vuln_penetration_strategy', 3, 3, 125, '开启', 'admin', '2022-02-09 11:26:07', 'admin', '2022-04-29 11:43:12', '2');
INSERT INTO `strategy_group` VALUES (187, '资产网络连接策略', 'asset_network_strategy', 3, 3, 125, '开启', 'admin', '2022-02-09 11:30:07', 'admin', '2022-03-09 14:13:50', '2');
INSERT INTO `strategy_group` VALUES (188, '漏洞发布时间', 'vuln_release_date', 3, 3, 124, '开启', 'admin', '2022-02-10 11:30:42', 'admin', '2022-02-11 10:03:23', '3');
INSERT INTO `strategy_group` VALUES (189, '漏洞利用', 'vuln_exploit', 3, 3, 124, '开启', 'admin', '2022-02-10 13:36:56', 'admin', '2022-02-11 10:03:30', '3');
INSERT INTO `strategy_group` VALUES (190, '修复级别', 'repair_level', 3, 3, 124, '开启', 'admin', '2022-02-10 13:39:34', 'admin', '2022-02-11 10:03:36', '3');
INSERT INTO `strategy_group` VALUES (191, 'CIA分数', 'cvss_cia', 3, 3, 123, '开启', 'admin', '2022-02-10 15:53:32', 'admin', '2022-02-28 14:38:26', '3');
INSERT INTO `strategy_group` VALUES (192, '资产重要度策略', 'asset_importance_strategy', 3, 3, 126, '开启', 'admin', '2022-02-21 09:55:56', 'admin', '2022-02-21 10:07:27', '2');
INSERT INTO `strategy_group` VALUES (193, 'ACL策略未加描述', 'acl_policy', 1, 1, 128, NULL, 'admin', '2022-02-24 10:26:11', 'admin', '2022-02-24 10:26:19', '2');
INSERT INTO `strategy_group` VALUES (194, '域间策略未加描述', 'domain_policy', 1, 1, 128, NULL, 'admin', '2022-02-24 10:27:06', '-1', '2022-02-24 10:32:43', '1');
INSERT INTO `strategy_group` VALUES (195, '优先级评分等级策略', 'vpt_level_strategy', 3, 3, 131, '开启', 'admin', '2022-03-04 17:27:38', 'admin', '2022-03-04 17:49:00', '3');
INSERT INTO `strategy_group` VALUES (196, '资产风险检测策略', 'asset_risk_strategy', 3, 3, 125, '开启', 'admin', '2022-03-17 09:36:11', 'admin', '2022-03-17 09:44:32', '2');
INSERT INTO `strategy_group` VALUES (197, '漏洞验证策略', 'vuln_validate_strategy', 3, 3, 125, '开启', 'admin', '2022-03-30 11:20:20', '-1', '2022-03-30 03:20:20', '1');
INSERT INTO `strategy_group` VALUES (198, '报备检测策略', 'record_check', 3, 3, 133, '规避策略', 'admin', '2022-04-11 16:54:47', '-1', '2022-04-11 08:54:47', '1');
INSERT INTO `strategy_group` VALUES (199, '收集规则策略', 'collect_rule_policies', 0, 3, 136, NULL, 'admin', '2022-06-22 11:28:09', '-1', '2022-06-22 03:28:09', '1');

-- ----------------------------
-- Table structure for strategy_info
-- ----------------------------
CREATE TABLE IF NOT EXISTS `strategy_info`  (
  `strategy_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `strategy_group_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '策略组id',
  `field_id` bigint(20) NULL DEFAULT NULL COMMENT '字段id',
  `rule_nape_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '规则项id',
  `rule_classly_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '规则分类id',
  `strategy_value` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '阈值',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`strategy_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 594 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of strategy_info
-- ----------------------------
INSERT INTO `strategy_info` VALUES (4, 5, 1, 3, 1, '1222', NULL, 'admin', '2021-02-26 14:37:57', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (6, 7, 5, 3, 1, '100', NULL, 'admin', '2021-02-26 15:01:33', 'admin', '2021-08-25 12:55:41', '15');
INSERT INTO `strategy_info` VALUES (11, 10, 1, 1, 1, '101', NULL, 'admin', '2021-02-26 21:22:22', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (26, 10, 4, 2, 1, '1055', NULL, 'admin', '2021-03-01 11:51:05', '-1', '2021-03-01 03:51:06', '1');
INSERT INTO `strategy_info` VALUES (33, 7, 1, 1, 1, '10', NULL, 'admin', '2021-03-01 12:17:33', '-1', '2021-03-01 04:17:34', '1');
INSERT INTO `strategy_info` VALUES (43, 20, 2, 4, 1, '111', NULL, 'admin', '2021-03-01 15:58:49', 'admin', '2021-07-13 11:06:54', '3');
INSERT INTO `strategy_info` VALUES (47, 7, 4, 2, 1, '101', NULL, 'admin', '2021-03-01 16:59:14', '-1', '2021-03-01 08:59:13', '1');
INSERT INTO `strategy_info` VALUES (77, 30, 41, 3, 1, 'linux', NULL, 'admin', '2021-03-03 20:13:09', 'admin', '2021-03-03 20:38:31', '2');
INSERT INTO `strategy_info` VALUES (78, 30, 42, 3, 1, 'windows', NULL, 'admin', '2021-03-03 20:13:09', 'admin', '2021-03-03 20:38:35', '2');
INSERT INTO `strategy_info` VALUES (79, 30, 43, 3, 1, 'interchange', NULL, 'admin', '2021-03-03 20:13:09', 'admin', '2021-03-03 20:38:40', '2');
INSERT INTO `strategy_info` VALUES (80, 30, 44, 3, 1, 'router', NULL, 'admin', '2021-03-03 20:13:09', 'admin', '2021-03-03 20:38:44', '2');
INSERT INTO `strategy_info` VALUES (81, 30, 45, 3, 1, 'firewall', NULL, 'admin', '2021-03-03 20:13:09', 'admin', '2021-03-03 20:38:49', '2');
INSERT INTO `strategy_info` VALUES (82, 30, 46, 3, 1, 'networked_storage', NULL, 'admin', '2021-03-03 20:13:09', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (83, 31, 47, 3, 1, '100', NULL, 'admin', '2021-03-03 20:35:24', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (84, 31, 48, 3, 1, '50', NULL, 'admin', '2021-03-03 20:35:24', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (85, 31, 49, 3, 1, '1.2342345990129299E+19', NULL, 'admin', '2021-03-03 20:35:24', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (86, 31, 50, 3, 1, '3', NULL, 'admin', '2021-03-03 20:35:24', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (87, 31, 51, 3, 1, '21,22,23,3389,5901,5902,5903,5800,5900,5000', NULL, 'admin', '2021-03-03 20:35:24', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (90, 33, 20, 1, 1, '11', NULL, 'admin', '2021-03-04 10:16:35', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (91, 33, 21, 2, 1, '3333', NULL, 'admin', '2021-03-04 10:16:35', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (99, 34, 53, 1, 1, '10', NULL, 'admin', '2021-03-16 09:07:48', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (100, 35, 47, 2, 1, '11', NULL, 'admin', '2021-03-24 15:43:13', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (101, 36, 72, 1, 1, '30', NULL, 'admin', '2021-04-01 17:42:38', 'admin', '2021-09-01 15:38:54', '11');
INSERT INTO `strategy_info` VALUES (104, 39, 76, 1, 1, '10', NULL, 'admin', '2021-04-06 09:38:18', 'admin', '2021-09-02 11:01:58', '5');
INSERT INTO `strategy_info` VALUES (105, 40, 77, 1, 1, '10', NULL, 'admin', '2021-04-06 10:38:32', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (107, 42, 78, 10, 3, '31', NULL, 'admin', '2021-04-06 11:16:51', 'admin', '2021-04-06 11:19:17', '2');
INSERT INTO `strategy_info` VALUES (108, 43, 78, 10, 3, '10000', NULL, 'admin', '2021-04-06 11:23:10', 'admin', '2021-09-02 14:15:10', '4');
INSERT INTO `strategy_info` VALUES (109, 44, 80, 13, 4, '', NULL, 'admin', '2021-04-06 13:27:54', 'admin', '2021-09-01 14:54:07', '3');
INSERT INTO `strategy_info` VALUES (110, 45, 81, 10, 3, 'false', NULL, 'admin', '2021-04-06 13:31:06', 'admin', '2021-09-01 15:00:09', '2');
INSERT INTO `strategy_info` VALUES (111, 46, 82, 10, 3, 'true', NULL, 'admin', '2021-04-06 13:31:37', 'admin', '2021-09-01 15:00:43', '2');
INSERT INTO `strategy_info` VALUES (112, 47, 83, 1, 1, '10', NULL, 'admin', '2021-04-09 11:27:37', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (113, 48, 83, 1, 1, '5', NULL, 'admin', '2021-04-09 11:29:06', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (114, 49, 83, 1, 1, '3', NULL, 'admin', '2021-04-09 11:30:44', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (115, 50, 85, 2, 1, '10', NULL, 'admin', '2021-04-09 14:20:22', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (116, 51, 85, 1, 1, '5', NULL, 'admin', '2021-04-09 14:21:05', 'admin', '2021-04-15 16:23:58', '2');
INSERT INTO `strategy_info` VALUES (117, 52, 85, 2, 1, '3', NULL, 'admin', '2021-04-09 14:21:58', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (118, 53, 86, 1, 1, '10', NULL, 'admin', '2021-04-09 14:28:40', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (119, 54, 86, 1, 1, '5', NULL, 'admin', '2021-04-09 14:29:24', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (120, 55, 86, 1, 1, '1', NULL, 'admin', '2021-04-09 14:30:07', 'admin', '2021-04-21 15:40:24', '2');
INSERT INTO `strategy_info` VALUES (121, 56, 87, 1, 1, '10', NULL, 'admin', '2021-04-09 14:32:59', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (122, 57, 87, 1, 1, '5', NULL, 'admin', '2021-04-09 14:35:17', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (123, 58, 87, 1, 1, '3', NULL, 'admin', '2021-04-09 14:35:47', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (124, 59, 88, 1, 1, '10', NULL, 'admin', '2021-04-09 14:36:31', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (125, 60, 88, 1, 1, '5', NULL, 'admin', '2021-04-09 14:38:06', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (126, 61, 88, 1, 1, '3', NULL, 'admin', '2021-04-09 14:40:36', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (127, 62, 89, 1, 1, '10', NULL, 'admin', '2021-04-09 14:41:25', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (128, 63, 89, 1, 1, '5', NULL, 'admin', '2021-04-09 14:42:43', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (129, 64, 89, 1, 1, '3', NULL, 'admin', '2021-04-09 14:43:11', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (130, 65, 90, 1, 1, '10', NULL, 'admin', '2021-04-09 14:43:42', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (131, 66, 90, 1, 1, '5', NULL, 'admin', '2021-04-09 14:44:16', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (132, 67, 90, 1, 1, '1', NULL, 'admin', '2021-04-09 14:46:46', 'admin', '2021-04-21 15:41:07', '2');
INSERT INTO `strategy_info` VALUES (133, 68, 91, 1, 1, '3', NULL, 'admin', '2021-04-09 14:47:12', 'admin', '2021-04-16 15:40:43', '2');
INSERT INTO `strategy_info` VALUES (134, 69, 91, 1, 1, '2', NULL, 'admin', '2021-04-09 14:47:52', 'admin', '2021-04-16 15:40:38', '2');
INSERT INTO `strategy_info` VALUES (135, 70, 91, 1, 1, '1', NULL, 'admin', '2021-04-09 14:48:17', 'admin', '2021-04-16 15:40:30', '2');
INSERT INTO `strategy_info` VALUES (136, 71, 92, 1, 1, '10', NULL, 'admin', '2021-04-09 14:48:45', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (137, 72, 92, 1, 1, '5', NULL, 'admin', '2021-04-09 14:49:07', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (138, 73, 92, 1, 1, '3', NULL, 'admin', '2021-04-09 14:49:33', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (140, 75, 93, 1, 1, '5', NULL, 'admin', '2021-04-09 14:50:36', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (141, 76, 93, 1, 1, '3', NULL, 'admin', '2021-04-09 14:51:02', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (144, 79, 93, 1, 1, '10', NULL, 'admin', '2021-04-09 15:03:22', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (145, 80, 84, 6, 1, '172.16.3.30', NULL, 'admin', '2021-04-12 11:06:03', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (146, 53, 86, 2, 1, '-10', NULL, 'admin', '2021-04-12 11:22:20', 'admin', '2021-04-15 16:59:36', '2');
INSERT INTO `strategy_info` VALUES (147, 54, 86, 2, 1, '-5', NULL, 'admin', '2021-04-12 11:22:46', 'admin', '2021-04-15 17:01:01', '2');
INSERT INTO `strategy_info` VALUES (148, 55, 86, 2, 1, '-1', NULL, 'admin', '2021-04-12 11:23:06', 'admin', '2021-04-21 15:40:28', '3');
INSERT INTO `strategy_info` VALUES (149, 81, 94, 3, 1, 'source_code', NULL, 'admin', '2021-04-12 17:23:06', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (150, 81, 94, 3, 1, 'webshell', NULL, 'admin', '2021-04-12 17:23:29', '-1', '2021-04-12 09:23:28', '1');
INSERT INTO `strategy_info` VALUES (151, 81, 94, 3, 1, 'backup_files', NULL, 'admin', '2021-04-12 17:24:33', '-1', '2021-04-12 09:24:33', '1');
INSERT INTO `strategy_info` VALUES (152, 81, 94, 3, 1, 'svn_info', NULL, 'admin', '2021-04-12 17:24:46', '-1', '2021-04-12 09:24:46', '1');
INSERT INTO `strategy_info` VALUES (153, 81, 94, 3, 1, 'bash_history', NULL, 'admin', '2021-04-12 17:25:01', '-1', '2021-04-12 09:25:00', '1');
INSERT INTO `strategy_info` VALUES (154, 81, 94, 3, 1, 'bash_rc', NULL, 'admin', '2021-04-12 17:25:14', '-1', '2021-04-12 09:25:14', '1');
INSERT INTO `strategy_info` VALUES (155, 81, 94, 3, 1, 'resion_doc', NULL, 'admin', '2021-04-12 17:25:31', '-1', '2021-04-12 09:25:31', '1');
INSERT INTO `strategy_info` VALUES (156, 82, 94, 3, 1, 'auto_indexes', NULL, 'admin', '2021-04-12 17:30:47', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (157, 82, 94, 3, 1, 'phpinfo', NULL, 'admin', '2021-04-12 17:30:59', '-1', '2021-04-12 09:30:58', '1');
INSERT INTO `strategy_info` VALUES (158, 82, 94, 3, 1, 'server_probe', NULL, 'admin', '2021-04-12 17:31:09', '-1', '2021-04-12 09:31:09', '1');
INSERT INTO `strategy_info` VALUES (159, 82, 94, 3, 1, 'log_info', NULL, 'admin', '2021-04-12 17:31:23', '-1', '2021-04-12 09:31:23', '1');
INSERT INTO `strategy_info` VALUES (160, 82, 94, 3, 1, 'swp_info', NULL, 'admin', '2021-04-12 17:31:35', '-1', '2021-04-12 09:31:35', '1');
INSERT INTO `strategy_info` VALUES (161, 82, 94, 3, 1, 'jsp_samples', NULL, 'admin', '2021-04-12 17:31:46', '-1', '2021-04-12 09:31:46', '1');
INSERT INTO `strategy_info` VALUES (162, 83, 94, 3, 1, 'ip_address', NULL, 'admin', '2021-04-12 17:33:04', 'admin', '2021-04-22 09:56:29', '2');
INSERT INTO `strategy_info` VALUES (167, 83, 94, 3, 1, 'email', NULL, 'admin', '2021-04-12 17:34:24', 'admin', '2021-04-22 09:57:08', '2');
INSERT INTO `strategy_info` VALUES (168, 83, 94, 3, 1, 'flash_object', NULL, 'admin', '2021-04-12 17:34:36', 'admin', '2021-04-22 09:57:12', '2');
INSERT INTO `strategy_info` VALUES (169, 83, 94, 3, 1, 'apps_error_info', NULL, 'admin', '2021-04-12 17:34:47', 'admin', '2021-04-22 09:57:17', '2');
INSERT INTO `strategy_info` VALUES (170, 83, 94, 3, 1, 'admin_login', NULL, 'admin', '2021-04-12 17:34:59', 'admin', '2021-04-22 09:57:21', '2');
INSERT INTO `strategy_info` VALUES (171, 83, 94, 3, 1, 'cgi_documents', NULL, 'admin', '2021-04-12 17:35:10', 'admin', '2021-04-22 09:57:26', '2');
INSERT INTO `strategy_info` VALUES (172, 83, 94, 3, 1, 'test_samples', NULL, 'admin', '2021-04-12 17:35:21', 'admin', '2021-04-22 09:57:30', '2');
INSERT INTO `strategy_info` VALUES (173, 83, 94, 10, 3, 'statics_info', NULL, 'admin', '2021-04-12 17:35:35', '-1', '2021-04-12 09:35:34', '1');
INSERT INTO `strategy_info` VALUES (174, 83, 94, 10, 3, 'default_diretory', NULL, 'admin', '2021-04-12 17:35:49', '-1', '2021-04-12 09:35:48', '1');
INSERT INTO `strategy_info` VALUES (175, 83, 94, 10, 3, 'sensitive_documents', NULL, 'admin', '2021-04-12 17:36:05', '-1', '2021-04-12 09:36:05', '1');
INSERT INTO `strategy_info` VALUES (176, 83, 94, 10, 3, 'frontpage', NULL, 'admin', '2021-04-12 17:36:17', '-1', '2021-04-12 09:36:16', '1');
INSERT INTO `strategy_info` VALUES (177, 83, 94, 10, 3, 'hided_files', NULL, 'admin', '2021-04-12 17:36:30', '-1', '2021-04-12 09:36:29', '1');
INSERT INTO `strategy_info` VALUES (178, 84, 95, 3, 1, '0', NULL, 'admin', '2021-04-12 17:42:08', 'admin', '2021-04-12 17:53:46', '2');
INSERT INTO `strategy_info` VALUES (179, 85, 96, 3, 1, 'mal', NULL, 'admin', '2021-04-12 17:44:22', 'admin', '2021-04-22 09:54:51', '2');
INSERT INTO `strategy_info` VALUES (180, 86, 96, 3, 1, 'high', NULL, 'admin', '2021-04-12 17:45:55', 'admin', '2021-04-22 09:55:20', '2');
INSERT INTO `strategy_info` VALUES (181, 87, 96, 3, 1, 'anomalous', NULL, 'admin', '2021-04-12 17:46:39', 'admin', '2021-04-22 09:55:40', '2');
INSERT INTO `strategy_info` VALUES (182, 88, 97, 3, 1, '0', NULL, 'admin', '2021-04-12 17:48:55', 'admin', '2021-04-12 17:53:59', '2');
INSERT INTO `strategy_info` VALUES (183, 89, 98, 3, 1, '4', NULL, 'admin', '2021-04-12 17:50:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (184, 90, 98, 3, 1, '3', NULL, 'admin', '2021-04-12 17:50:42', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (185, 91, 98, 3, 1, '2', NULL, 'admin', '2021-04-12 17:51:06', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (186, 91, 98, 3, 1, '1', NULL, 'admin', '2021-04-12 17:51:13', '-1', '2021-04-12 09:51:13', '1');
INSERT INTO `strategy_info` VALUES (187, 92, 99, 3, 1, '0', NULL, 'admin', '2021-04-12 17:53:29', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (188, 93, 100, 3, 1, '0', NULL, 'admin', '2021-04-12 17:54:30', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (189, 94, 101, 3, 1, '8', NULL, 'admin', '2021-04-12 17:56:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (190, 94, 101, 3, 1, '9', NULL, 'admin', '2021-04-12 17:57:18', '-1', '2021-04-12 09:57:17', '1');
INSERT INTO `strategy_info` VALUES (191, 94, 101, 3, 1, '10', NULL, 'admin', '2021-04-12 17:57:26', '-1', '2021-04-12 09:57:25', '1');
INSERT INTO `strategy_info` VALUES (192, 95, 101, 3, 1, '5', NULL, 'admin', '2021-04-12 17:58:35', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (193, 95, 101, 3, 1, '6', NULL, 'admin', '2021-04-12 17:58:43', '-1', '2021-04-12 09:58:43', '1');
INSERT INTO `strategy_info` VALUES (194, 95, 101, 3, 1, '7', NULL, 'admin', '2021-04-12 17:58:51', '-1', '2021-04-12 09:58:51', '1');
INSERT INTO `strategy_info` VALUES (195, 96, 101, 3, 1, '1', NULL, 'admin', '2021-04-12 17:59:12', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (196, 96, 101, 3, 1, '2', NULL, 'admin', '2021-04-12 17:59:20', '-1', '2021-04-12 09:59:19', '1');
INSERT INTO `strategy_info` VALUES (197, 96, 101, 3, 1, '3', NULL, 'admin', '2021-04-12 17:59:27', '-1', '2021-04-12 09:59:26', '1');
INSERT INTO `strategy_info` VALUES (198, 96, 101, 3, 1, '4', NULL, 'admin', '2021-04-12 17:59:35', '-1', '2021-04-12 09:59:35', '1');
INSERT INTO `strategy_info` VALUES (199, 97, 102, 3, 1, '8', NULL, 'admin', '2021-04-12 18:02:30', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (200, 97, 102, 3, 1, '9', NULL, 'admin', '2021-04-12 18:02:38', '-1', '2021-04-12 10:02:38', '1');
INSERT INTO `strategy_info` VALUES (201, 97, 102, 3, 1, '10', NULL, 'admin', '2021-04-12 18:02:44', '-1', '2021-04-12 10:02:44', '1');
INSERT INTO `strategy_info` VALUES (202, 98, 102, 3, 1, '5', NULL, 'admin', '2021-04-12 18:03:20', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (203, 98, 102, 3, 1, '6', NULL, 'admin', '2021-04-12 18:03:31', '-1', '2021-04-12 10:03:31', '1');
INSERT INTO `strategy_info` VALUES (204, 98, 102, 3, 1, '7', NULL, 'admin', '2021-04-12 18:03:39', '-1', '2021-04-12 10:03:38', '1');
INSERT INTO `strategy_info` VALUES (205, 99, 102, 3, 1, '1', NULL, 'admin', '2021-04-12 18:04:12', 'admin', '2021-10-04 20:33:57', '3');
INSERT INTO `strategy_info` VALUES (206, 99, 102, 3, 1, '2', NULL, 'admin', '2021-04-12 18:04:19', '-1', '2021-04-12 10:04:18', '1');
INSERT INTO `strategy_info` VALUES (207, 99, 102, 3, 1, '4', NULL, 'admin', '2021-04-12 18:04:26', 'admin', '2021-04-20 15:23:42', '2');
INSERT INTO `strategy_info` VALUES (209, 100, 104, 2, 1, '-30', NULL, 'admin', '2021-04-15 16:48:58', 'admin', '2021-04-20 11:13:52', '3');
INSERT INTO `strategy_info` VALUES (210, 101, 104, 2, 1, '-15', NULL, 'admin', '2021-04-15 16:49:52', 'admin', '2021-04-20 11:14:00', '3');
INSERT INTO `strategy_info` VALUES (211, 102, 104, 2, 1, '-1', NULL, 'admin', '2021-04-15 16:50:46', 'admin', '2021-04-20 11:13:38', '3');
INSERT INTO `strategy_info` VALUES (212, 103, 103, 12, 4, NULL, NULL, 'admin', '2021-04-15 18:59:27', 'admin', '2021-04-15 19:04:26', '3');
INSERT INTO `strategy_info` VALUES (213, 104, 103, 13, 4, NULL, NULL, 'admin', '2021-04-15 19:06:20', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (214, 56, 87, 2, 1, '-10', NULL, 'admin', '2021-04-16 15:41:34', '-1', '2021-04-16 07:41:58', '1');
INSERT INTO `strategy_info` VALUES (215, 57, 87, 2, 1, '-5', NULL, 'admin', '2021-04-16 15:41:49', '-1', '2021-04-16 07:42:13', '1');
INSERT INTO `strategy_info` VALUES (216, 58, 87, 2, 1, '-3', NULL, 'admin', '2021-04-16 15:42:05', '-1', '2021-04-16 07:42:29', '1');
INSERT INTO `strategy_info` VALUES (218, 68, 91, 2, 1, '-3', NULL, 'admin', '2021-04-19 10:09:12', '-1', '2021-04-19 02:09:38', '1');
INSERT INTO `strategy_info` VALUES (219, 69, 91, 2, 1, '-2', NULL, 'admin', '2021-04-19 10:09:22', '-1', '2021-04-19 02:09:49', '1');
INSERT INTO `strategy_info` VALUES (220, 70, 91, 2, 1, '-1', NULL, 'admin', '2021-04-19 10:09:32', '-1', '2021-04-19 02:09:58', '1');
INSERT INTO `strategy_info` VALUES (221, 106, 105, 14, 3, '.*sudo.*', NULL, 'admin', '2021-04-19 10:29:42', 'admin', '2021-04-19 15:58:23', '3');
INSERT INTO `strategy_info` VALUES (222, 107, 106, 1, 1, '5', NULL, 'admin', '2021-04-19 10:39:30', 'admin', '2021-04-19 10:51:58', '2');
INSERT INTO `strategy_info` VALUES (223, 107, 106, 2, 1, '-5', NULL, 'admin', '2021-04-19 10:39:46', 'admin', '2021-04-19 10:52:06', '2');
INSERT INTO `strategy_info` VALUES (224, 108, 106, 1, 1, '2', NULL, 'admin', '2021-04-19 10:43:36', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (225, 108, 106, 2, 1, '-2', NULL, 'admin', '2021-04-19 10:44:14', '-1', '2021-04-19 02:44:41', '1');
INSERT INTO `strategy_info` VALUES (226, 109, 106, 1, 1, '1', NULL, 'admin', '2021-04-19 10:44:45', 'admin', '2021-04-19 10:52:25', '2');
INSERT INTO `strategy_info` VALUES (227, 109, 106, 2, 1, '0', NULL, 'admin', '2021-04-19 10:44:57', 'admin', '2021-04-20 14:34:54', '3');
INSERT INTO `strategy_info` VALUES (228, 110, 107, 11, 3, 'NSFOCUS', NULL, 'admin', '2021-04-19 14:56:03', 'admin', '2021-04-22 17:06:27', '3');
INSERT INTO `strategy_info` VALUES (229, 111, 107, 11, 3, 'Cisco', NULL, 'admin', '2021-04-19 15:14:27', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (230, 112, 107, 11, 3, 'Fortinet', NULL, 'admin', '2021-04-19 17:53:04', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (231, 113, 107, 11, 3, 'TOPSEC', NULL, 'admin', '2021-04-19 17:59:22', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (232, 114, 107, 11, 3, 'dptech', NULL, 'admin', '2021-04-20 09:35:35', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (233, 115, 107, 11, 3, 'SEPM', NULL, 'admin', '2021-04-20 09:57:49', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (234, 116, 107, 11, 3, 'login-logo-secoway', NULL, 'admin', '2021-04-20 10:02:02', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (236, 116, 107, 11, 3, 'Huawei', NULL, 'admin', '2021-04-20 10:13:07', '-1', '2021-04-20 02:13:36', '1');
INSERT INTO `strategy_info` VALUES (237, 116, 107, 11, 3, 'USG', NULL, 'admin', '2021-04-20 10:13:31', 'admin', '2021-04-20 10:37:17', '2');
INSERT INTO `strategy_info` VALUES (262, 116, 107, 11, 3, 'Eudemon', NULL, 'admin', '2021-04-20 10:35:27', '-1', '2021-04-20 02:35:55', '1');
INSERT INTO `strategy_info` VALUES (269, 99, 102, 3, 1, '3', NULL, 'admin', '2021-04-20 15:22:19', 'admin', '2021-04-20 17:27:42', '7');
INSERT INTO `strategy_info` VALUES (271, 116, 107, 11, 3, '华为', NULL, 'admin', '2021-04-20 15:33:32', '-1', '2021-04-20 07:34:01', '1');
INSERT INTO `strategy_info` VALUES (272, 117, 107, 11, 3, 'h3c', NULL, 'admin', '2021-04-20 16:03:17', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (274, 117, 107, 11, 3, '/svpn/index.cgi', NULL, 'admin', '2021-04-20 16:35:26', '-1', '2021-04-20 08:35:55', '1');
INSERT INTO `strategy_info` VALUES (275, 117, 107, 11, 3, '华三', NULL, 'admin', '2021-04-20 16:35:47', '-1', '2021-04-20 08:36:16', '1');
INSERT INTO `strategy_info` VALUES (279, 118, 107, 11, 3, 'juniper', NULL, 'admin', '2021-04-20 16:45:43', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (280, 118, 107, 11, 3, 'redirect failed....', NULL, 'admin', '2021-04-20 16:47:39', '-1', '2021-04-20 08:48:08', '1');
INSERT INTO `strategy_info` VALUES (282, 119, 108, 11, 3, 'Access not permitted. Closing connection...', NULL, 'admin', '2021-04-20 16:54:09', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (283, 119, 108, 11, 3, 'Cisco', NULL, 'admin', '2021-04-20 16:56:16', '-1', '2021-04-20 08:56:45', '1');
INSERT INTO `strategy_info` VALUES (284, 120, 108, 11, 3, 'ZXR10', NULL, 'admin', '2021-04-20 17:03:10', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (285, 121, 108, 11, 3, 'S5720', NULL, 'admin', '2021-04-20 17:10:08', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (286, 121, 108, 11, 3, 'S6700', NULL, 'admin', '2021-04-20 17:11:53', '-1', '2021-04-20 09:12:22', '1');
INSERT INTO `strategy_info` VALUES (287, 121, 108, 11, 3, 'HW9306', NULL, 'admin', '2021-04-20 17:13:40', '-1', '2021-04-20 09:14:07', '1');
INSERT INTO `strategy_info` VALUES (288, 121, 108, 11, 3, 'HW9303', NULL, 'admin', '2021-04-20 17:14:05', '-1', '2021-04-20 09:14:34', '1');
INSERT INTO `strategy_info` VALUES (289, 121, 108, 11, 3, 'HWS9303', NULL, 'admin', '2021-04-20 17:15:07', '-1', '2021-04-20 09:15:36', '1');
INSERT INTO `strategy_info` VALUES (290, 121, 108, 11, 3, 'HWS9306', NULL, 'admin', '2021-04-20 17:16:17', '-1', '2021-04-20 09:16:46', '1');
INSERT INTO `strategy_info` VALUES (291, 121, 108, 11, 3, 'S6720', NULL, 'admin', '2021-04-20 17:17:33', '-1', '2021-04-20 09:18:01', '1');
INSERT INTO `strategy_info` VALUES (293, 121, 108, 11, 3, 'H5700', NULL, 'admin', '2021-04-20 17:19:41', '-1', '2021-04-20 09:20:08', '1');
INSERT INTO `strategy_info` VALUES (294, 121, 108, 11, 3, 'H5720', NULL, 'admin', '2021-04-20 17:20:02', '-1', '2021-04-20 09:20:31', '1');
INSERT INTO `strategy_info` VALUES (295, 121, 108, 11, 3, ' S12700', NULL, 'admin', '2021-04-20 17:20:53', '-1', '2021-04-20 09:21:22', '1');
INSERT INTO `strategy_info` VALUES (296, 121, 108, 11, 3, 'S7700', NULL, 'admin', '2021-04-20 17:21:11', '-1', '2021-04-20 09:21:38', '1');
INSERT INTO `strategy_info` VALUES (297, 121, 108, 11, 3, 'S1700', NULL, 'admin', '2021-04-20 17:21:30', '-1', '2021-04-20 09:21:59', '1');
INSERT INTO `strategy_info` VALUES (298, 121, 108, 11, 3, 'S5730', NULL, 'admin', '2021-04-20 17:21:50', '-1', '2021-04-20 09:22:17', '1');
INSERT INTO `strategy_info` VALUES (299, 122, 108, 10, 3, 'ProCurve', NULL, 'admin', '2021-04-20 17:23:14', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (300, 122, 108, 11, 3, 'HP', NULL, 'admin', '2021-04-20 17:23:45', '-1', '2021-04-20 09:24:13', '1');
INSERT INTO `strategy_info` VALUES (301, 121, 108, 11, 3, 'Quidway', NULL, 'admin', '2021-04-20 17:26:38', '-1', '2021-04-20 09:27:07', '1');
INSERT INTO `strategy_info` VALUES (302, 123, 108, 11, 3, 'switch', NULL, 'admin', '2021-04-20 17:31:02', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (306, 124, 110, 3, 1, '0', NULL, 'admin', '2021-04-22 10:00:58', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (307, 125, 109, 3, 1, '0', NULL, 'admin', '2021-04-22 10:01:26', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (309, 39, 111, 10, 3, '111,53,13003', NULL, 'admin', '2021-04-29 09:56:46', 'admin', '2021-09-01 17:43:52', '3');
INSERT INTO `strategy_info` VALUES (310, 40, 112, 10, 3, '22,33', NULL, 'admin', '2021-04-29 10:05:32', '-1', '2021-04-29 02:06:04', '1');
INSERT INTO `strategy_info` VALUES (311, 126, 113, 3, NULL, '0', NULL, 'admin', '2021-05-18 15:31:44', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (313, 128, 114, 3, NULL, '/bin/bash', NULL, 'admin', '2021-05-18 16:27:17', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (314, 128, 115, 3, NULL, '0', NULL, 'admin', '2021-05-18 16:27:17', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (315, 129, 113, 3, NULL, '0', NULL, 'admin', '2021-05-19 10:37:43', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (316, 130, 113, 3, NULL, '0', NULL, 'admin', '2021-05-19 10:38:46', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (317, 131, 113, 3, NULL, '0', NULL, 'admin', '2021-05-19 10:39:40', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (318, 132, 116, 6, NULL, '-rw-r--r--', NULL, 'admin', '2021-05-20 10:14:02', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (320, 132, 117, 6, 1, '----------', NULL, 'admin', '2021-05-20 10:17:37', '-1', '2021-05-20 02:18:21', '1');
INSERT INTO `strategy_info` VALUES (321, 133, 118, 11, 3, 'ps', NULL, 'admin', '2021-05-26 17:19:19', 'admin', '2021-05-26 17:53:37', '2');
INSERT INTO `strategy_info` VALUES (322, 133, 118, 11, 3, 'strings', NULL, 'admin', '2021-05-26 17:41:47', '-1', '2021-05-26 09:42:34', '1');
INSERT INTO `strategy_info` VALUES (323, 133, 118, 11, 3, 'netstat', NULL, 'admin', '2021-05-26 17:50:51', '-1', '2021-05-26 09:51:38', '1');
INSERT INTO `strategy_info` VALUES (324, 133, 118, 11, 3, 'find', NULL, 'admin', '2021-05-26 17:51:07', 'admin', '2021-05-26 17:51:37', '2');
INSERT INTO `strategy_info` VALUES (325, 133, 118, 11, 3, 'echo', NULL, 'admin', '2021-05-26 17:51:26', 'admin', '2021-05-26 17:51:57', '2');
INSERT INTO `strategy_info` VALUES (326, 133, 118, 11, 3, 'iptables', NULL, 'admin', '2021-05-26 17:52:13', '-1', '2021-05-26 09:53:00', '1');
INSERT INTO `strategy_info` VALUES (327, 133, 118, 11, 3, 'lastlog', NULL, 'admin', '2021-05-26 17:52:28', '-1', '2021-05-26 09:53:15', '1');
INSERT INTO `strategy_info` VALUES (328, 133, 118, 1, 1, 'who', NULL, 'admin', '2021-05-26 17:52:42', '-1', '2021-05-26 09:53:29', '1');
INSERT INTO `strategy_info` VALUES (329, 133, 118, 1, 1, 'ifconfig', NULL, 'admin', '2021-05-26 17:52:53', '-1', '2021-05-26 09:53:40', '1');
INSERT INTO `strategy_info` VALUES (330, 133, 118, 1, 1, 'ssh', NULL, 'admin', '2021-05-26 17:53:04', '-1', '2021-05-26 09:53:51', '1');
INSERT INTO `strategy_info` VALUES (331, 7, 7, 1, 1, '200', NULL, 'admin', '2021-06-16 15:59:16', 'admin', '2021-07-12 11:37:51', '2');
INSERT INTO `strategy_info` VALUES (332, 134, 161, 10, 3, '114.114.114.114', NULL, 'admin', '2021-06-28 14:57:49', 'admin', '2021-06-28 17:19:10', '3');
INSERT INTO `strategy_info` VALUES (334, 134, 161, 10, 3, '8.8.8.8', NULL, 'admin', '2021-06-28 16:22:04', '-1', '2021-06-28 08:23:05', '1');
INSERT INTO `strategy_info` VALUES (335, 135, 163, 6, NULL, '::1', NULL, 'admin', '2021-06-29 14:46:58', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (336, 134, 161, 10, 3, '114.114.115.115', NULL, 'admin', '2021-07-01 10:52:00', '-1', '2021-07-01 10:55:15', '1');
INSERT INTO `strategy_info` VALUES (337, 134, 161, 10, 3, '223.6.6.6', NULL, 'admin', '2021-07-01 10:52:26', 'admin', '2021-07-01 10:53:43', '2');
INSERT INTO `strategy_info` VALUES (338, 134, 161, 10, 3, '223.5.5.5', NULL, 'admin', '2021-07-01 10:52:33', '-1', '2021-07-01 10:55:48', '1');
INSERT INTO `strategy_info` VALUES (339, 134, 161, 10, 3, '180.76.76.76', NULL, 'admin', '2021-07-01 10:54:14', 'admin', '2021-07-01 10:57:10', '2');
INSERT INTO `strategy_info` VALUES (340, 134, 161, 10, 3, '101.226.4.6', NULL, 'admin', '2021-07-01 10:59:07', '-1', '2021-07-01 11:02:23', '1');
INSERT INTO `strategy_info` VALUES (341, 134, 161, 10, 3, '123.125.81.6', NULL, 'admin', '2021-07-01 11:00:13', '-1', '2021-07-01 11:03:28', '1');
INSERT INTO `strategy_info` VALUES (342, 134, 161, 10, 3, '112.124.47.27', NULL, 'admin', '2021-07-01 11:01:16', '-1', '2021-07-01 11:04:32', '1');
INSERT INTO `strategy_info` VALUES (344, 134, 161, 10, 3, '114.215.126.16', NULL, 'admin', '2021-07-01 11:02:05', '-1', '2021-07-01 11:05:21', '1');
INSERT INTO `strategy_info` VALUES (345, 134, 161, 10, 3, '8.8.4.4', NULL, 'admin', '2021-07-01 11:03:05', '-1', '2021-07-01 11:06:21', '1');
INSERT INTO `strategy_info` VALUES (346, 134, 161, 10, 3, '208.67.222.222', NULL, 'admin', '2021-07-01 11:03:54', '-1', '2021-07-01 11:07:10', '1');
INSERT INTO `strategy_info` VALUES (347, 134, 161, 10, 3, '208.67.220.220', NULL, 'admin', '2021-07-01 11:05:12', '-1', '2021-07-01 11:08:28', '1');
INSERT INTO `strategy_info` VALUES (369, 134, 161, 10, 3, '208.67.222.123', NULL, 'admin', '2021-07-01 13:37:31', '-1', '2021-07-01 13:40:46', '1');
INSERT INTO `strategy_info` VALUES (373, 134, 161, 10, 3, '208.67.220.123', NULL, 'admin', '2021-07-01 13:41:44', '-1', '2021-07-01 13:44:59', '1');
INSERT INTO `strategy_info` VALUES (374, 134, 161, 10, 3, '199.91.73.222', NULL, 'admin', '2021-07-01 13:42:39', '-1', '2021-07-01 13:45:55', '1');
INSERT INTO `strategy_info` VALUES (375, 134, 161, 10, 3, '178.79.131.110', NULL, 'admin', '2021-07-01 13:43:46', '-1', '2021-07-01 13:47:02', '1');
INSERT INTO `strategy_info` VALUES (376, 134, 161, 10, 3, '216.146.35.35', NULL, 'admin', '2021-07-01 13:44:45', '-1', '2021-07-01 13:48:00', '1');
INSERT INTO `strategy_info` VALUES (377, 134, 161, 10, 3, '216.146.36.36', NULL, 'admin', '2021-07-01 13:45:12', '-1', '2021-07-01 13:48:27', '1');
INSERT INTO `strategy_info` VALUES (378, 134, 161, 10, 3, '8.26.56.26', NULL, 'admin', '2021-07-01 13:46:09', '-1', '2021-07-01 13:49:24', '1');
INSERT INTO `strategy_info` VALUES (379, 134, 161, 10, 3, '8.20.247.20', NULL, 'admin', '2021-07-01 13:46:23', '-1', '2021-07-01 13:49:38', '1');
INSERT INTO `strategy_info` VALUES (380, 134, 161, 10, 3, '156.154.70.1', NULL, 'admin', '2021-07-01 13:46:37', '-1', '2021-07-01 13:49:53', '1');
INSERT INTO `strategy_info` VALUES (381, 134, 161, 10, 3, '156.154.71.1', NULL, 'admin', '2021-07-01 13:46:51', '-1', '2021-07-01 13:50:06', '1');
INSERT INTO `strategy_info` VALUES (382, 134, 161, 10, 3, '199.85.126.10', NULL, 'admin', '2021-07-01 13:47:04', '-1', '2021-07-01 13:50:19', '1');
INSERT INTO `strategy_info` VALUES (383, 134, 161, 10, 3, '199.85.127.10', NULL, 'admin', '2021-07-01 13:47:18', '-1', '2021-07-01 13:50:33', '1');
INSERT INTO `strategy_info` VALUES (384, 134, 161, 10, 3, '42.120.21.30', NULL, 'admin', '2021-07-01 13:51:19', '-1', '2021-07-01 13:54:34', '1');
INSERT INTO `strategy_info` VALUES (386, 134, 161, 10, 3, '114.114.114.119', NULL, 'admin', '2021-07-01 13:58:09', '-1', '2021-07-01 14:01:25', '1');
INSERT INTO `strategy_info` VALUES (387, 134, 161, 10, 3, '114.114.115.119', NULL, 'admin', '2021-07-01 13:58:30', '-1', '2021-07-01 14:01:45', '1');
INSERT INTO `strategy_info` VALUES (388, 134, 161, 10, 3, '114.114.114.110', NULL, 'admin', '2021-07-01 13:58:57', '-1', '2021-07-01 14:02:13', '1');
INSERT INTO `strategy_info` VALUES (389, 134, 161, 10, 3, '114.114.115.110', NULL, 'admin', '2021-07-01 13:59:23', '-1', '2021-07-01 14:02:38', '1');
INSERT INTO `strategy_info` VALUES (390, 134, 161, 10, 3, '218.30.118.6', NULL, 'admin', '2021-07-01 14:00:37', '-1', '2021-07-01 14:03:53', '1');
INSERT INTO `strategy_info` VALUES (393, 134, 161, 10, 3, '140.207.198.6', NULL, 'admin', '2021-07-01 14:04:39', '-1', '2021-07-01 14:07:55', '1');
INSERT INTO `strategy_info` VALUES (395, 137, 107, 11, NULL, 'sameorigin', NULL, 'admin', '2021-10-19 14:46:21', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (396, 121, 108, 11, 3, 'S9312', NULL, 'admin', '2021-10-21 09:15:47', '-1', '2021-10-21 01:16:27', '1');
INSERT INTO `strategy_info` VALUES (406, 140, 204, 4, NULL, '7', NULL, 'admin', '2021-10-25 16:36:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (407, 140, 205, 4, NULL, '7', NULL, 'admin', '2021-10-25 16:36:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (408, 140, 206, 4, NULL, '7', NULL, 'admin', '2021-10-25 16:36:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (409, 140, 208, 4, NULL, '7', NULL, 'admin', '2021-10-25 16:36:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (410, 140, 209, 4, NULL, '7', NULL, 'admin', '2021-10-25 16:36:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (411, 140, 207, 4, NULL, '7', NULL, 'admin', '2021-10-25 16:36:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (412, 140, 210, 4, NULL, '7', NULL, 'admin', '2021-10-25 16:36:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (413, 141, 211, 4, NULL, '3', NULL, 'admin', '2021-10-25 16:36:44', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (414, 142, 212, 11, NULL, 'oracle,mysql,mongodb,postgresql,sqlserver', NULL, 'admin', '2021-10-26 10:06:46', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (415, 142, 213, 5, NULL, '1', NULL, 'admin', '2021-10-26 10:06:46', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (416, 143, 214, 11, 3, '1', NULL, 'admin', '2021-10-26 10:07:25', 'admin', '2021-10-26 10:08:58', '2');
INSERT INTO `strategy_info` VALUES (417, 143, 213, 5, NULL, '1', NULL, 'admin', '2021-10-26 10:07:25', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (418, 144, 213, 5, NULL, '20', NULL, 'admin', '2021-10-26 11:07:33', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (419, 144, 215, 11, 3, '21,22,23,80,8080/3128,8081,9080', NULL, 'admin', '2021-10-26 13:50:46', '-1', '2021-10-26 05:51:28', '1');
INSERT INTO `strategy_info` VALUES (420, 145, 216, 11, NULL, NULL, NULL, 'admin', '2021-10-26 13:55:12', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (421, 145, 213, 5, NULL, '1', NULL, 'admin', '2021-10-26 13:55:12', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (422, 146, 217, 11, 3, 'rsyslog,tuned,getty@,microcode,	rhel-import-state,	rhel-readonly,netconsole,crond,postfix,vgauthd,network', NULL, 'admin', '2021-10-26 14:40:53', 'admin', '2021-10-26 15:15:34', '2');
INSERT INTO `strategy_info` VALUES (423, 146, 224, 5, 1, '10', NULL, 'admin', '2021-10-26 14:42:35', 'admin', '2021-10-26 14:57:55', '2');
INSERT INTO `strategy_info` VALUES (424, 147, 220, 11, 3, 'sshd,qmgr,bash,nfit,rcu_bh,auditd,agetty,lvmetad', NULL, 'admin', '2021-10-26 14:43:30', 'admin', '2021-10-26 15:13:41', '2');
INSERT INTO `strategy_info` VALUES (425, 147, 224, 4, NULL, '10', NULL, 'admin', '2021-10-26 14:43:30', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (427, 149, 224, NULL, NULL, NULL, NULL, 'admin', '2021-10-26 14:44:11', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (429, 151, 213, 5, NULL, '1', NULL, 'admin', '2021-10-26 15:06:11', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (430, 151, 225, 11, 3, '', NULL, 'admin', '2021-10-26 15:06:48', '-1', '2021-10-26 07:07:31', '1');
INSERT INTO `strategy_info` VALUES (431, 150, 218, 4, 1, '7', NULL, 'admin', '2021-10-26 15:08:51', '-1', '2021-10-26 07:09:34', '1');
INSERT INTO `strategy_info` VALUES (432, 148, 223, 5, 1, '1', NULL, 'admin', '2021-10-26 15:09:19', '-1', '2021-10-26 07:10:01', '1');
INSERT INTO `strategy_info` VALUES (433, 152, 226, NULL, NULL, NULL, NULL, 'admin', '2021-10-26 16:17:46', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (434, 153, 227, 4, NULL, '3', NULL, 'admin', '2021-10-26 16:29:23', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (436, 155, 229, 15, 4, '111', NULL, 'admin', '2021-12-22 10:16:15', 'admin', '2022-01-10 14:17:39', '2');
INSERT INTO `strategy_info` VALUES (437, 156, 229, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:16:54', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (438, 157, 229, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:17:16', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (439, 158, 229, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:17:41', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (440, 159, 230, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:20:14', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (441, 160, 230, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:20:33', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (442, 161, 230, 3, NULL, '1111', NULL, 'admin', '2021-12-22 10:20:59', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (443, 162, 230, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:21:19', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (444, 163, 231, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:21:43', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (445, 164, 231, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:22:06', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (446, 165, 231, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:22:37', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (447, 166, 231, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:22:58', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (448, 167, 232, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:30:34', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (449, 168, 232, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:31:00', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (450, 169, 232, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:31:19', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (451, 170, 232, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:31:39', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (452, 171, 233, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:32:03', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (453, 172, 233, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:32:21', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (454, 173, 233, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:32:41', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (455, 174, 233, 3, NULL, '1', NULL, 'admin', '2021-12-22 10:33:01', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (456, 175, 234, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:34:15', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (457, 176, 234, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:34:41', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (458, 177, 234, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:35:01', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (459, 178, 234, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:35:22', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (460, 179, 235, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:35:48', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (461, 180, 235, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:36:07', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (462, 181, 235, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:36:39', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (463, 182, 235, 3, NULL, '111', NULL, 'admin', '2021-12-22 10:37:30', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (464, 183, 236, 8, 2, '5', NULL, 'admin', '2021-12-23 14:03:55', 'admin', '2022-01-04 14:29:12', '4');
INSERT INTO `strategy_info` VALUES (467, 184, 228, 8, NULL, '5', NULL, 'admin', '2021-12-23 15:47:57', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (468, 185, 237, 3, NULL, '111', NULL, 'admin', '2022-02-09 11:23:59', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (470, 187, 237, 10, 3, 'public_address_N-1.5', NULL, 'admin', '2022-02-09 11:30:07', 'admin', '2022-03-09 14:08:58', '2');
INSERT INTO `strategy_info` VALUES (474, 191, 239, 10, 3, 'CVSS3N-0.0', NULL, 'admin', '2022-02-10 15:53:32', 'admin', '2022-02-28 15:06:04', '4');
INSERT INTO `strategy_info` VALUES (482, 189, 240, 10, 3, 'CVSS3X-1', NULL, 'admin', '2022-02-11 15:43:40', 'admin', '2022-02-25 16:13:43', '3');
INSERT INTO `strategy_info` VALUES (483, 189, 240, 10, 3, 'CVSS3U-0.91', NULL, 'admin', '2022-02-11 15:44:06', 'admin', '2022-02-25 16:13:51', '3');
INSERT INTO `strategy_info` VALUES (484, 189, 240, 10, 3, 'CVSS3P-0.94', NULL, 'admin', '2022-02-11 15:44:35', 'admin', '2022-02-25 16:14:01', '3');
INSERT INTO `strategy_info` VALUES (485, 189, 240, 10, 3, 'CVSS3F-0.97', NULL, 'admin', '2022-02-11 15:45:19', 'admin', '2022-02-25 16:14:08', '2');
INSERT INTO `strategy_info` VALUES (486, 189, 240, 10, 3, 'CVSS3H-1', NULL, 'admin', '2022-02-11 15:45:39', 'admin', '2022-02-25 16:14:14', '2');
INSERT INTO `strategy_info` VALUES (487, 190, 241, 10, 3, 'CVSS3X-1', NULL, 'admin', '2022-02-11 15:51:27', 'admin', '2022-02-25 16:23:16', '2');
INSERT INTO `strategy_info` VALUES (488, 190, 241, 10, 3, 'CVSS3O-0.95', NULL, 'admin', '2022-02-11 15:52:03', 'admin', '2022-02-25 16:23:23', '2');
INSERT INTO `strategy_info` VALUES (489, 190, 241, 10, 3, 'CVSS3T-0.96', NULL, 'admin', '2022-02-11 15:52:28', 'admin', '2022-02-25 16:23:30', '2');
INSERT INTO `strategy_info` VALUES (490, 190, 241, 10, 3, 'CVSS3W-0.97', NULL, 'admin', '2022-02-11 15:53:02', 'admin', '2022-02-25 16:23:40', '2');
INSERT INTO `strategy_info` VALUES (491, 190, 241, 10, 3, 'CVSS3U-1', NULL, 'admin', '2022-02-11 15:53:26', 'admin', '2022-02-25 16:23:49', '2');
INSERT INTO `strategy_info` VALUES (492, 192, 242, 10, 3, 'general_asset-1.0', NULL, 'admin', '2022-02-21 09:55:56', 'admin', '2022-05-09 16:56:28', '3');
INSERT INTO `strategy_info` VALUES (493, 192, 242, 10, 3, 'major_asset-1.5', NULL, 'admin', '2022-02-21 09:56:25', 'admin', '2022-05-09 16:56:44', '2');
INSERT INTO `strategy_info` VALUES (494, 192, 242, 10, 3, 'test_asset-0.5', NULL, 'admin', '2022-02-21 09:57:19', 'admin', '2022-05-09 16:56:57', '2');
INSERT INTO `strategy_info` VALUES (495, 193, 243, 3, NULL, NULL, NULL, 'admin', '2022-02-24 10:26:11', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (496, 194, 243, 3, NULL, NULL, NULL, 'admin', '2022-02-24 10:27:06', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (497, 189, 240, 10, 3, 'CVSS2U-0.85', NULL, 'admin', '2022-02-25 16:15:04', '-1', '2022-02-25 16:20:41', '1');
INSERT INTO `strategy_info` VALUES (498, 189, 240, 10, 3, 'CVSS2POC-0.9', NULL, 'admin', '2022-02-25 16:16:37', '-1', '2022-02-25 16:22:15', '1');
INSERT INTO `strategy_info` VALUES (499, 189, 240, 10, 3, 'CVSS2F-0.95', NULL, 'admin', '2022-02-25 16:17:08', '-1', '2022-02-25 16:22:45', '1');
INSERT INTO `strategy_info` VALUES (500, 189, 240, 10, 3, 'CVSS2H-1.00', NULL, 'admin', '2022-02-25 16:17:49', '-1', '2022-02-25 16:23:26', '1');
INSERT INTO `strategy_info` VALUES (501, 189, 240, 10, 3, 'CVSS2N-1.00', NULL, 'admin', '2022-02-25 16:18:52', '-1', '2022-02-25 16:24:30', '1');
INSERT INTO `strategy_info` VALUES (502, 190, 241, 10, 3, 'CVSS2OF-0.87', NULL, 'admin', '2022-02-25 16:24:55', '-1', '2022-02-25 16:30:33', '1');
INSERT INTO `strategy_info` VALUES (503, 190, 241, 10, 3, 'CVSS2TF-0.90', NULL, 'admin', '2022-02-25 16:25:30', '-1', '2022-02-25 16:31:08', '1');
INSERT INTO `strategy_info` VALUES (504, 190, 241, 10, 3, 'CVSS2W-0.95', NULL, 'admin', '2022-02-25 16:25:59', '-1', '2022-02-25 16:31:36', '1');
INSERT INTO `strategy_info` VALUES (505, 190, 241, 10, 3, 'CVSS2U-1.00', NULL, 'admin', '2022-02-25 16:26:27', '-1', '2022-02-25 16:32:04', '1');
INSERT INTO `strategy_info` VALUES (506, 190, 241, 10, 3, 'CVSSN-1.00', NULL, 'admin', '2022-02-25 16:26:46', '-1', '2022-02-25 16:32:23', '1');
INSERT INTO `strategy_info` VALUES (507, 191, 239, 10, 3, 'CVSS3L-0.22', NULL, 'admin', '2022-02-28 14:32:52', 'admin', '2022-02-28 15:06:09', '3');
INSERT INTO `strategy_info` VALUES (508, 191, 239, 10, 3, 'CVSS3H-0.56', NULL, 'admin', '2022-02-28 14:33:09', 'admin', '2022-02-28 15:06:13', '3');
INSERT INTO `strategy_info` VALUES (509, 191, 239, 10, 3, 'CVSS2N-0.0', NULL, 'admin', '2022-02-28 14:33:52', 'admin', '2022-02-28 15:06:19', '3');
INSERT INTO `strategy_info` VALUES (510, 191, 239, 10, 3, 'CVSS2P-0.275', NULL, 'admin', '2022-02-28 14:34:11', 'admin', '2022-02-28 15:06:24', '3');
INSERT INTO `strategy_info` VALUES (511, 191, 239, 10, 3, 'CVSS2C-0.66', NULL, 'admin', '2022-02-28 14:34:29', 'admin', '2022-02-28 15:06:28', '3');
INSERT INTO `strategy_info` VALUES (512, 195, 244, 2, 1, '9.0-低', NULL, 'admin', '2022-03-04 17:27:38', 'admin', '2022-05-11 14:12:51', '4');
INSERT INTO `strategy_info` VALUES (513, 195, 244, 2, 1, '12.0-中', NULL, 'admin', '2022-03-04 17:27:59', 'admin', '2022-05-11 14:12:44', '3');
INSERT INTO `strategy_info` VALUES (514, 195, 244, 2, 1, '16.0-高', NULL, 'admin', '2022-03-04 17:28:19', 'admin', '2022-05-11 14:13:03', '5');
INSERT INTO `strategy_info` VALUES (515, 187, 237, 10, 3, 'public_address_A-1.2', NULL, 'admin', '2022-03-09 14:11:05', '-1', '2022-03-09 06:11:05', '1');
INSERT INTO `strategy_info` VALUES (516, 187, 237, 10, 3, 'public_address_L-1.0', NULL, 'admin', '2022-03-09 14:11:31', '-1', '2022-03-09 06:11:30', '1');
INSERT INTO `strategy_info` VALUES (517, 187, 237, 10, 3, 'private_address_A-1.2', NULL, 'admin', '2022-03-09 14:12:57', '-1', '2022-03-09 06:12:56', '1');
INSERT INTO `strategy_info` VALUES (518, 187, 237, 10, 3, 'private_address_L-1.0', NULL, 'admin', '2022-03-09 14:13:17', 'admin', '2022-05-11 15:46:26', '3');
INSERT INTO `strategy_info` VALUES (520, 196, 245, 10, 3, '4A绕行检测-risk_mode_asset_illegalaccess_survey_detail-0.1', NULL, 'admin', '2022-03-17 10:12:31', 'admin', '2022-03-17 13:46:05', '4');
INSERT INTO `strategy_info` VALUES (521, 196, 245, 10, 3, '操作行为检测-risk_mode_asset_operation_behavior_survey_detail-0.1', NULL, 'admin', '2022-03-17 10:13:04', 'admin', '2022-03-17 13:46:17', '5');
INSERT INTO `strategy_info` VALUES (522, 196, 245, 10, 3, 'root权限用户检测-risk_mode_account_security_survey_detail-user_root_strategy_group-0.1', NULL, 'admin', '2022-03-17 10:45:54', 'admin', '2022-03-17 13:46:28', '4');
INSERT INTO `strategy_info` VALUES (523, 196, 245, 10, 3, '特权组用户检测-risk_mode_account_security_survey_detail-user_privilege_group_stratety_group-0.1', NULL, 'admin', '2022-03-17 10:46:10', 'admin', '2022-03-17 13:46:38', '3');
INSERT INTO `strategy_info` VALUES (524, 196, 245, 10, 3, '空口令账户检测-risk_mode_account_security_survey_detail-user_empty_password_strategy_group-0.1', NULL, 'admin', '2022-03-17 10:46:24', 'admin', '2022-03-17 13:46:48', '3');
INSERT INTO `strategy_info` VALUES (525, 196, 245, 10, 3, 'sudo权限异常账户检测-risk_mode_account_security_survey_detail-user_sudo_abnormal_strategy_group-0.1', NULL, 'admin', '2022-03-17 10:46:45', 'admin', '2022-03-17 13:46:59', '3');
INSERT INTO `strategy_info` VALUES (526, 196, 245, 10, 3, '获取用户免密登录的公钥检测-risk_mode_account_security_survey_detail-user_ssh_strategy_group-0.1', NULL, 'admin', '2022-03-17 10:47:04', 'admin', '2022-03-17 13:47:11', '3');
INSERT INTO `strategy_info` VALUES (527, 196, 245, 10, 3, '分析authorized_keys文件检测-risk_mode_account_security_survey_detail-file_password_permission_strategy_group-0.1', NULL, 'admin', '2022-03-17 10:47:36', 'admin', '2022-03-17 13:47:19', '3');
INSERT INTO `strategy_info` VALUES (528, 196, 245, 10, 3, '文件alias配置检测-risk_mode_sys_init_survey_detail-alias_command-0.1', NULL, 'admin', '2022-03-17 10:48:06', 'admin', '2022-03-17 13:47:34', '3');
INSERT INTO `strategy_info` VALUES (529, 196, 245, 10, 3, 'dns配置检测-risk_mode_config_security_survey_detail-config_dns_strategy_group-0.1', NULL, 'admin', '2022-03-17 10:48:24', 'admin', '2022-03-17 13:47:43', '3');
INSERT INTO `strategy_info` VALUES (530, 196, 245, 10, 3, 'host配置检测-risk_mode_config_security_survey_detail-config_hosts_strategy_group-0.1', NULL, 'admin', '2022-03-17 10:48:46', 'admin', '2022-03-17 13:47:54', '3');
INSERT INTO `strategy_info` VALUES (532, 195, 244, 3, 1, '0.0-无', NULL, 'admin', '2022-04-01 12:37:30', '-1', '2022-04-01 04:37:29', '1');
INSERT INTO `strategy_info` VALUES (533, 198, 246, 3, NULL, '高危', NULL, 'admin', '2022-04-11 16:54:47', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (534, 198, 247, 1, 1, '50', NULL, 'admin', '2022-04-11 16:54:47', 'admin', '2022-04-25 13:17:56', '2');
INSERT INTO `strategy_info` VALUES (535, 186, 248, 2, 1, '10-1.0', NULL, 'admin', '2022-04-29 11:38:41', 'admin', '2022-05-11 13:48:17', '5');
INSERT INTO `strategy_info` VALUES (540, 197, 250, 10, 3, 'exploit-1', NULL, 'admin', '2022-04-29 11:51:31', '-1', '2022-04-29 03:51:31', '1');
INSERT INTO `strategy_info` VALUES (541, 188, 238, 2, 1, '2-1.0', NULL, 'admin', '2022-05-11 10:14:04', '-1', '2022-05-11 02:14:04', '1');
INSERT INTO `strategy_info` VALUES (542, 188, 238, 2, 1, '5-0.8', NULL, 'admin', '2022-05-11 11:15:17', '-1', '2022-05-11 03:15:17', '1');
INSERT INTO `strategy_info` VALUES (543, 188, 238, 2, 1, '20-0.5', NULL, 'admin', '2022-05-11 11:15:35', '-1', '2022-05-11 03:15:34', '1');
INSERT INTO `strategy_info` VALUES (544, 188, 238, 2, 1, '50-0.6', NULL, 'admin', '2022-05-11 11:15:53', '-1', '2022-05-11 03:15:53', '1');
INSERT INTO `strategy_info` VALUES (545, 188, 238, 2, 1, '80-0.7', NULL, 'admin', '2022-05-11 11:16:22', '-1', '2022-05-11 03:16:22', '1');
INSERT INTO `strategy_info` VALUES (546, 188, 238, 2, 1, '100-0.9', NULL, 'admin', '2022-05-11 11:16:51', '-1', '2022-05-11 03:16:51', '1');
INSERT INTO `strategy_info` VALUES (547, 188, 238, 1, 1, '300-0.3', NULL, 'admin', '2022-05-11 11:17:17', 'admin', '2022-05-11 11:18:02', '2');
INSERT INTO `strategy_info` VALUES (548, 188, 238, 1, 1, '200-0.5', NULL, 'admin', '2022-05-11 11:17:55', '-1', '2022-05-11 03:17:54', '1');
INSERT INTO `strategy_info` VALUES (549, 188, 238, 1, 1, '100-0.7', NULL, 'admin', '2022-05-11 11:18:26', '-1', '2022-05-11 03:18:26', '1');
INSERT INTO `strategy_info` VALUES (550, 186, 248, 1, 1, '10-2.0', NULL, 'admin', '2022-05-11 13:47:38', '-1', '2022-05-11 05:47:38', '1');
INSERT INTO `strategy_info` VALUES (551, 195, 244, 2, 1, '20.0-严重', NULL, 'admin', '2022-05-11 14:13:29', '-1', '2022-05-11 06:13:28', '1');
INSERT INTO `strategy_info` VALUES (552, 187, 237, 10, 3, 'private_address_N-1.2', NULL, 'admin', '2022-05-11 15:48:06', '-1', '2022-05-11 07:48:05', '1');
INSERT INTO `strategy_info` VALUES (553, 199, 252, 11, NULL, 'Chrome', NULL, 'admin', '2022-06-22 11:28:09', NULL, NULL, '1');
INSERT INTO `strategy_info` VALUES (554, 199, 252, 11, 3, 'Firefox', NULL, 'admin', '2022-06-22 13:28:30', '-1', '2022-06-22 05:28:29', '1');
INSERT INTO `strategy_info` VALUES (555, 199, 252, 11, 3, 'Acrobat', NULL, 'admin', '2022-06-22 13:28:51', '-1', '2022-06-22 05:28:51', '1');
INSERT INTO `strategy_info` VALUES (556, 199, 252, 11, 3, 'Thunderbird', NULL, 'admin', '2022-06-22 13:29:04', '-1', '2022-06-22 05:29:04', '1');
INSERT INTO `strategy_info` VALUES (557, 199, 252, 11, 3, 'Seamonkey', NULL, 'admin', '2022-06-22 13:29:17', '-1', '2022-06-22 05:29:17', '1');
INSERT INTO `strategy_info` VALUES (558, 199, 252, 11, 3, 'Internet_explorer', NULL, 'admin', '2022-06-22 13:29:41', '-1', '2022-06-22 05:29:40', '1');
INSERT INTO `strategy_info` VALUES (559, 199, 252, 11, 3, 'Wireshark', NULL, 'admin', '2022-06-22 13:29:57', '-1', '2022-06-22 05:29:56', '1');
INSERT INTO `strategy_info` VALUES (560, 199, 252, 11, 3, 'Safari', NULL, 'admin', '2022-06-22 13:30:12', '-1', '2022-06-22 05:30:11', '1');
INSERT INTO `strategy_info` VALUES (561, 199, 252, 11, 3, 'Mysql', NULL, 'admin', '2022-06-22 13:30:24', '-1', '2022-06-22 05:30:24', '1');
INSERT INTO `strategy_info` VALUES (562, 199, 252, 11, 3, 'Php', NULL, 'admin', '2022-06-22 13:30:38', '-1', '2022-06-22 05:30:37', '1');
INSERT INTO `strategy_info` VALUES (563, 199, 252, 11, 3, 'Database_server', NULL, 'admin', '2022-06-22 13:30:53', '-1', '2022-06-22 05:30:53', '1');
INSERT INTO `strategy_info` VALUES (564, 199, 252, 11, 3, 'Jdk', NULL, 'admin', '2022-06-22 13:31:09', '-1', '2022-06-22 05:31:09', '1');
INSERT INTO `strategy_info` VALUES (565, 199, 252, 11, 3, 'Fusion_middleware', NULL, 'admin', '2022-06-22 13:31:39', '-1', '2022-06-22 05:31:38', '1');
INSERT INTO `strategy_info` VALUES (566, 199, 252, 11, 3, 'Tomcat', NULL, 'admin', '2022-06-22 13:32:10', '-1', '2022-06-22 05:32:10', '1');
INSERT INTO `strategy_info` VALUES (567, 199, 252, 11, 3, 'Application_server', NULL, 'admin', '2022-06-22 13:32:28', '-1', '2022-06-22 05:32:28', '1');
INSERT INTO `strategy_info` VALUES (568, 199, 252, 11, 3, 'Db2', NULL, 'admin', '2022-06-22 13:32:45', '-1', '2022-06-22 05:32:44', '1');
INSERT INTO `strategy_info` VALUES (569, 199, 252, 11, 3, 'Http_server', NULL, 'admin', '2022-06-22 13:33:06', '-1', '2022-06-22 05:33:05', '1');
INSERT INTO `strategy_info` VALUES (570, 199, 252, 11, 3, 'Postgresql', NULL, 'admin', '2022-06-22 13:33:55', '-1', '2022-06-22 05:33:54', '1');
INSERT INTO `strategy_info` VALUES (571, 199, 252, 11, 3, 'Weblogic_server', NULL, 'admin', '2022-06-22 13:34:14', '-1', '2022-06-22 05:34:13', '1');
INSERT INTO `strategy_info` VALUES (572, 199, 252, 11, 3, 'vmware', NULL, 'admin', '2022-06-22 13:34:32', '-1', '2022-06-22 05:34:31', '1');
INSERT INTO `strategy_info` VALUES (573, 199, 252, 11, 3, 'Django', NULL, 'admin', '2022-06-22 13:35:09', '-1', '2022-06-22 05:35:08', '1');
INSERT INTO `strategy_info` VALUES (574, 199, 252, 11, 3, 'Database_10g', NULL, 'admin', '2022-06-22 13:35:59', '-1', '2022-06-22 05:35:58', '1');
INSERT INTO `strategy_info` VALUES (575, 199, 252, 11, 3, 'Sql_server', NULL, 'admin', '2022-06-22 13:37:42', '-1', '2022-06-22 05:37:41', '1');
INSERT INTO `strategy_info` VALUES (576, 199, 252, 11, 3, 'Python', NULL, 'admin', '2022-06-22 13:38:17', '-1', '2022-06-22 05:38:17', '1');
INSERT INTO `strategy_info` VALUES (577, 199, 252, 11, 3, 'Redmine', NULL, 'admin', '2022-06-22 13:38:30', '-1', '2022-06-22 05:38:30', '1');
INSERT INTO `strategy_info` VALUES (578, 199, 252, 11, 3, 'Cxf', NULL, 'admin', '2022-06-22 13:38:58', '-1', '2022-06-22 05:38:57', '1');
INSERT INTO `strategy_info` VALUES (579, 199, 252, 11, 3, 'Kibana', NULL, 'admin', '2022-06-22 13:39:26', '-1', '2022-06-22 05:39:26', '1');
INSERT INTO `strategy_info` VALUES (580, 199, 252, 11, 3, 'Webcenter_sites', NULL, 'admin', '2022-06-22 13:39:47', '-1', '2022-06-22 05:39:46', '1');
INSERT INTO `strategy_info` VALUES (581, 199, 252, 11, 3, 'Database', NULL, 'admin', '2022-06-22 13:40:10', '-1', '2022-06-22 05:40:10', '1');
INSERT INTO `strategy_info` VALUES (582, 199, 252, 11, 3, 'Jboss', NULL, 'admin', '2022-06-22 13:40:53', '-1', '2022-06-22 05:40:52', '1');
INSERT INTO `strategy_info` VALUES (583, 199, 252, 11, 3, 'Java', NULL, 'admin', '2022-06-22 13:41:42', '-1', '2022-06-22 05:41:41', '1');
INSERT INTO `strategy_info` VALUES (584, 199, 252, 11, 3, 'Oracle', NULL, 'admin', '2022-06-22 13:42:11', '-1', '2022-06-22 05:42:11', '1');
INSERT INTO `strategy_info` VALUES (585, 199, 252, 11, 3, 'Iis', NULL, 'admin', '2022-06-22 13:43:06', '-1', '2022-06-22 05:43:05', '1');
INSERT INTO `strategy_info` VALUES (586, 199, 252, 11, 3, 'Berkeley', NULL, 'admin', '2022-06-22 13:43:38', '-1', '2022-06-22 05:43:38', '1');
INSERT INTO `strategy_info` VALUES (587, 199, 252, 11, 3, 'Kafka', NULL, 'admin', '2022-06-22 13:44:51', '-1', '2022-06-22 05:44:50', '1');
INSERT INTO `strategy_info` VALUES (588, 199, 252, 11, 3, 'Redis', NULL, 'admin', '2022-06-22 13:45:03', '-1', '2022-06-22 05:45:03', '1');
INSERT INTO `strategy_info` VALUES (589, 199, 252, 11, 3, 'ssh', NULL, 'admin', '2022-06-22 13:48:09', 'admin', '2022-06-23 10:34:48', '2');
INSERT INTO `strategy_info` VALUES (590, 199, 252, 11, 3, 'Jetty', NULL, 'admin', '2022-06-22 13:48:42', '-1', '2022-06-22 05:48:41', '1');
INSERT INTO `strategy_info` VALUES (591, 199, 252, 11, 3, 'Nginx', NULL, 'admin', '2022-06-22 13:49:01', '-1', '2022-06-22 05:49:01', '1');
INSERT INTO `strategy_info` VALUES (592, 199, 252, 11, 3, 'Wget', NULL, 'admin', '2022-06-22 13:51:27', '-1', '2022-06-22 05:51:27', '1');
INSERT INTO `strategy_info` VALUES (593, 199, 252, 11, 3, 'Axis2', NULL, 'admin', '2022-06-22 13:53:14', '-1', '2022-06-22 05:53:14', '1');

SET FOREIGN_KEY_CHECKS = 1;
