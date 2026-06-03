/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.29
 Source Server Type    : MySQL
 Source Server Version : 50647
 Source Host           : 172.16.3.29:3306
 Source Schema         : asset_brace

 Target Server Type    : MySQL
 Target Server Version : 50647
 File Encoding         : 65001

 Date: 19/05/2022 13:41:03
*/
CREATE DATABASE IF NOT EXISTS `asset_brace`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE asset_brace;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for brace_asset_manufacturer
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_asset_manufacturer`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '厂家名称',
  `export_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '厂商名称(导出模板专用)',
  `status` bigint(20) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态',
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型图标',
  `is_status` tinyint(4) NULL DEFAULT 0 COMMENT '逻辑删除状态0, 1',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `manufactor_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '厂商编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1516964895700742147 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '厂商编码' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of brace_asset_manufacturer
-- ----------------------------
INSERT INTO `brace_asset_manufacturer` VALUES (1, '华为路由器', 'mfr_华为路由器', 1, NULL, NULL, 1, 'system', '2021-03-04 02:55:47', 'admin', '2021-03-19 17:18:34', '-1', NULL);
INSERT INTO `brace_asset_manufacturer` VALUES (2, '华为交换机', 'mfr_华为交换机', 1, NULL, NULL, 0, 'system', '2021-03-04 02:55:47', 'admin', '2022-05-19 10:19:49', '0', NULL);
INSERT INTO `brace_asset_manufacturer` VALUES (3, '通用服务器', 'mfr_通用服务器', 1, NULL, NULL, 0, 'system', '2021-03-04 02:55:47', 'admin', '2022-05-19 10:19:50', '0', NULL);
INSERT INTO `brace_asset_manufacturer` VALUES (4, '华为防火墙', 'mfr_华为防火墙', 1, NULL, NULL, 1, 'admin', '2021-06-04 09:38:31', '-1', '2021-06-04 01:38:31', '1', NULL);
INSERT INTO `brace_asset_manufacturer` VALUES (10001, 'Oracle厂商(中国)', 'mfr_Oracle厂商(中国)', 0, 'Oracle', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:51', '0', 'Oracle');
INSERT INTO `brace_asset_manufacturer` VALUES (10002, 'IBM(中国)有限公司', 'mfr_IBM(中国)有限公司', 0, 'IBM', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:51', '0', 'IBM');
INSERT INTO `brace_asset_manufacturer` VALUES (10003, 'SUN微系统有限公司', 'mfr_SUN微系统有限公司', 0, 'Sun', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:52', '0', 'Sun');
INSERT INTO `brace_asset_manufacturer` VALUES (10004, '惠普(中国)有限公司', 'mfr_惠普(中国)有限公司', 0, 'HP', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'HP');
INSERT INTO `brace_asset_manufacturer` VALUES (10005, '微软公司', 'mfr_微软公司', 0, 'Microsoft', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'Microsoft');
INSERT INTO `brace_asset_manufacturer` VALUES (10006, '红帽子', 'mfr_红帽子', 0, 'RedHat', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'RedHat');
INSERT INTO `brace_asset_manufacturer` VALUES (10007, 'Juniper网络公司', 'mfr_Juniper网络公司', 0, 'Juniper', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'Juniper');
INSERT INTO `brace_asset_manufacturer` VALUES (10008, '思科(中国)有限公司', 'mfr_思科(中国)有限公司', 0, 'Cisco', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'Cisco');
INSERT INTO `brace_asset_manufacturer` VALUES (10009, '华为技术有限公司', 'mfr_华为技术有限公司', 0, 'Huawei', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'Huawei');
INSERT INTO `brace_asset_manufacturer` VALUES (10010, '中兴通讯股份有限公司', 'mfr_中兴通讯股份有限公司', 0, 'ZTE', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'ZTE');
INSERT INTO `brace_asset_manufacturer` VALUES (10011, '亚信科技(中国)有限公司', 'mfr_亚信科技(中国)有限公司', 0, 'AsiaInfo', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'AsiaInfo');
INSERT INTO `brace_asset_manufacturer` VALUES (10012, '神州泰岳', 'mfr_神州泰岳', 0, 'cscj', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'cscj');
INSERT INTO `brace_asset_manufacturer` VALUES (10013, '亿阳信通', 'mfr_亿阳信通', 0, 'boco', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:54', '0', 'boco');
INSERT INTO `brace_asset_manufacturer` VALUES (10014, '神州数码思特奇', 'mfr_神州数码思特奇', 0, 'DC-SI_TECH', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'DC-SI_TECH');
INSERT INTO `brace_asset_manufacturer` VALUES (10015, 'Novell', 'mfr_Novell', 0, 'Novell', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Novell');
INSERT INTO `brace_asset_manufacturer` VALUES (10016, 'Teredata', 'mfr_Teredata', 0, 'Teredata', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Teredata');
INSERT INTO `brace_asset_manufacturer` VALUES (10017, '德讯科技股份', 'mfr_德讯科技股份', 0, 'Datcent', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Datcent');
INSERT INTO `brace_asset_manufacturer` VALUES (10018, '德讯科技', 'mfr_德讯科技', 0, 'dexun', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'dexun');
INSERT INTO `brace_asset_manufacturer` VALUES (10020, 'ubuntu', 'mfr_ubuntu', 0, 'ubuntu', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'ubuntu');
INSERT INTO `brace_asset_manufacturer` VALUES (10021, '华三通信技术有限公司', 'mfr_华三通信技术有限公司', 0, 'H3C', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'H3C');
INSERT INTO `brace_asset_manufacturer` VALUES (10022, '南大通用数据技术有限公司', 'mfr_南大通用数据技术有限公司', 0, 'GBASE', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'GBASE');
INSERT INTO `brace_asset_manufacturer` VALUES (10023, 'MongoDB Inc', 'mfr_MongoDB Inc', 0, 'MongoDB', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'MongoDB');
INSERT INTO `brace_asset_manufacturer` VALUES (10024, '加州大学伯克利分校', 'mfr_加州大学伯克利分校', 0, 'PostgreSQL数据库', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'PostgreSQL数据库');
INSERT INTO `brace_asset_manufacturer` VALUES (10026, '上海新炬网络技术有限公司', 'mfr_上海新炬网络技术有限公司', 0, 'SNC_NET', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'SNC_NET');
INSERT INTO `brace_asset_manufacturer` VALUES (10027, '阿里云计算有限公司', 'mfr_阿里云计算有限公司', 0, 'ALIYUN', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'ALIYUN');
INSERT INTO `brace_asset_manufacturer` VALUES (10028, '社区企业操作系统', 'mfr_社区企业操作系统', 0, 'CentOS', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'CentOS');
INSERT INTO `brace_asset_manufacturer` VALUES (10075, '爱立信', 'mfr_爱立信', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Ericsson');
INSERT INTO `brace_asset_manufacturer` VALUES (11115, 'NCR', 'mfr_NCR', 0, 'NCR', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'NCR');
INSERT INTO `brace_asset_manufacturer` VALUES (160459, 'Sybase', 'mfr_Sybase', 0, 'Sybase', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Sybase');
INSERT INTO `brace_asset_manufacturer` VALUES (160460, 'SqlServer', 'mfr_SqlServer', 0, 'SqlServer', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'SqlServer');
INSERT INTO `brace_asset_manufacturer` VALUES (160461, 'Pivotal', 'mfr_Pivotal', 0, 'Pivotal', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Pivotal');
INSERT INTO `brace_asset_manufacturer` VALUES (160462, '浩瀚', 'mfr_浩瀚', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'HAOHAN');
INSERT INTO `brace_asset_manufacturer` VALUES (1339408723004750000, 'CheckPoint', 'mfr_CheckPoint', 0, 'CheckPoint', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'CheckPoint');
INSERT INTO `brace_asset_manufacturer` VALUES (1339409167998590000, '烽火', 'mfr_烽火', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'FengHuo');
INSERT INTO `brace_asset_manufacturer` VALUES (1339489992491060000, 'Informix数据库', 'mfr_Informix数据库', 0, 'Informix数据库', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Informix');
INSERT INTO `brace_asset_manufacturer` VALUES (1339492492646690000, '瞻博网络', 'mfr_瞻博网络', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'Juniper');
INSERT INTO `brace_asset_manufacturer` VALUES (1339495078611260000, 'SUSE', 'mfr_SUSE', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:55', '0', 'SUSE');
INSERT INTO `brace_asset_manufacturer` VALUES (1339495579398580000, '天融信', 'mfr_天融信', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Topsec');
INSERT INTO `brace_asset_manufacturer` VALUES (1436175469220352001, '锐捷', 'mfr_锐捷', 0, 'NULL', NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Ruijie');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011732147720193, 'Zhidakang', 'mfr_Zhidakang', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Zhidakang');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011733523451905, '诺基亚', 'mfr_诺基亚', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Nokia');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011736509796353, 'Greenplum', 'mfr_Greenplum', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Greenplum');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011739710050305, '贝尔', 'mfr_贝尔', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Beier');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011744009211905, 'AOTIAN', 'mfr_AOTIAN', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'AOTIAN');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011745770819585, 'Spur', 'mfr_Spur', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Spur');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011746387382273, 'NetScreen', 'mfr_NetScreen', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'NetScreen');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011748467757057, '迈普', 'mfr_迈普', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Maipu');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011748945907713, 'Guoren', 'mfr_Guoren', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Guoren');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011751282135041, 'RedBack', 'mfr_RedBack', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'RedBack');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011753609973761, 'Bangxun', 'mfr_Bangxun', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Bangxun');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011761398796289, 'NX', 'mfr_NX', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'NX');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011761797255169, 'Ber', 'mfr_Ber', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Ber');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011775684595713, 'Lianxin', 'mfr_Lianxin', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Lianxin');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011778528333825, '绿盟', 'mfr_绿盟', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'LM');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011779505606657, 'Kate', 'mfr_Kate', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Kate');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011781338517505, '百卓', 'mfr_百卓', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Byzoro');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011782374510593, '京信', 'mfr_京信', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'Jingxin');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011787885826049, 'YaMu', 'mfr_YaMu', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:56', '0', 'YaMu');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011788254924801, 'IPS', 'mfr_IPS', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'IPS');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011794185670657, '中国普天信息产业股份有限公司', 'mfr_中国普天信息产业股份有限公司', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'PuTian');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011803912261633, 'Feita', 'mfr_Feita', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Feita');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011813152313345, 'Aling', 'mfr_Aling', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Aling');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011813672407041, 'Xinyoutong', 'mfr_Xinyoutong', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Xinyoutong');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011814519656449, '阿尔卡特', 'mfr_阿尔卡特', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'AERKATE');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011818797846529, 'Honghao', 'mfr_Honghao', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Honghao');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011822958596097, 'CGSL', 'mfr_CGSL', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'CGSL');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011823940063233, 'MingHua', 'mfr_MingHua', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'MingHua');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011832110567425, 'DDOS', 'mfr_DDOS', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'DDOS');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011833272389633, 'ARRAY', 'mfr_ARRAY', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'ARRAY');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011849961525249, 'Dptech', 'mfr_Dptech', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Dptech');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011853195333633, 'LVS', 'mfr_LVS', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'LVS');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011857624518657, 'SMS', 'mfr_SMS', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'SMS');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011863022587905, 'Balancer', 'mfr_Balancer', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Balancer');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011869959966721, 'KT', 'mfr_KT', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'KT');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011870400368641, 'F5', 'mfr_F5', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'F5');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011885642469377, 'NuoXi', 'mfr_NuoXi', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'NuoXi');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011886623936513, 'DDI', 'mfr_DDI', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'DDI');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011887420854273, '虹信', 'mfr_虹信', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Hongxin');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011890256203777, 'Linux', 'mfr_Linux', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Linux');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011891938119681, 'BoRuiDe', 'mfr_BoRuiDe', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'BoRuiDe');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011896539271169, 'Xinlian', 'mfr_Xinlian', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'Xinlian');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011897571069953, 'ATCA', 'mfr_ATCA', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:57', '0', 'ATCA');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011899273957377, '中太', 'mfr_中太', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Zhongtai');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011900041515009, 'Alpine', 'mfr_Alpine', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Alpine');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011904374231041, 'Jiesai', 'mfr_Jiesai', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Jiesai');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011910019764225, 'Freebsd', 'mfr_Freebsd', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Freebsd');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011911684902913, 'Alcatel', 'mfr_Alcatel', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Alcatel');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011912397934593, '大唐', 'mfr_大唐', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'DATANG');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011912859308033, '恒为', 'mfr_恒为', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Embedway');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011913626865665, 'Guorui', 'mfr_Guorui', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Guorui');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011914193096705, 'Accelink', 'mfr_Accelink', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Accelink');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011920920760321, 'GaoSi', 'mfr_GaoSi', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'GaoSi');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011924246843393, 'AC', 'mfr_AC', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'AC');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011925748404225, 'Sanyuanda', 'mfr_Sanyuanda', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Sanyuanda');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011929879793665, 'CPS', 'mfr_CPS', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'CPS');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011930592825345, 'SOLARIS', 'mfr_SOLARIS', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'SOLARIS');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011941951000577, 'Weifa', 'mfr_Weifa', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Weifa');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011942479482881, 'Netgear', 'mfr_Netgear', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Netgear');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011946837364737, 'Fortinet', 'mfr_Fortinet', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Fortinet');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011948460560385, 'Dcits', 'mfr_Dcits', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Dcits');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011951266549761, 'fsd', 'mfr_fsd', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'fsd');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011961030889473, 'GUANGXUN', 'mfr_GUANGXUN', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'GUANGXUN');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011964981923841, 'Scounix', 'mfr_Scounix', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Scounix');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011965506211841, 'Enatel', 'mfr_Enatel', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Enatel');
INSERT INTO `brace_asset_manufacturer` VALUES (1438011972783329281, 'Moto', 'mfr_Moto', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:58', '0', 'Moto');
INSERT INTO `brace_asset_manufacturer` VALUES (1448196848723578881, 'LinkTrust', 'mfr_LinkTrust', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'LinkTrust');
INSERT INTO `brace_asset_manufacturer` VALUES (1448196852804636673, 'Norte', 'mfr_Norte', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'Norte');
INSERT INTO `brace_asset_manufacturer` VALUES (1448196856810196993, 'Telesyn', 'mfr_Telesyn', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'Telesyn');
INSERT INTO `brace_asset_manufacturer` VALUES (1448196857909104641, 'Leadsec', 'mfr_Leadsec', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'Leadsec');
INSERT INTO `brace_asset_manufacturer` VALUES (1448196858609553409, 'Debian', 'mfr_Debian', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'Debian');
INSERT INTO `brace_asset_manufacturer` VALUES (1448196863126818817, 'LENOVO', 'mfr_LENOVO', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'LENOVO');
INSERT INTO `brace_asset_manufacturer` VALUES (1448591581409071105, '中新赛克', 'mfr_中新赛克', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'ZHONGXINSAIKE');
INSERT INTO `brace_asset_manufacturer` VALUES (1448591603034902529, '安耐特', 'mfr_安耐特', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'ANT');
INSERT INTO `brace_asset_manufacturer` VALUES (1450644067613212674, 'KVM厂商', 'mfr_KVM厂商', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'KVM');
INSERT INTO `brace_asset_manufacturer` VALUES (1459080000648265729, 'VMware', 'mfr_VMware', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', 'VMware');
INSERT INTO `brace_asset_manufacturer` VALUES (1460454975917539330, '博瑞得', 'mfr_博瑞得', 0, NULL, NULL, 0, '-1', '2022-04-20 02:45:01', 'admin', '2022-05-19 10:19:59', '0', '博瑞得');
INSERT INTO `brace_asset_manufacturer` VALUES (1516964895700742146, 'test1018', 'mfr_test1018', 1, NULL, NULL, 1, 'admin', '2022-04-21 10:19:50', 'admin', '2022-04-21 11:41:28', '1', '10192611');

-- ----------------------------
-- Table structure for brace_asset_model
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_asset_model`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '型号名称',
  `export_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '型号名称(模板导出专用)',
  `manufacturer_id` bigint(20) UNSIGNED NOT NULL COMMENT '厂商ID(外键)',
  `status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '状态',
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型图标',
  `is_status` tinyint(4) NULL DEFAULT 0 COMMENT '逻辑删除状态0, 1',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `model_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '型号编码',
  `asset_type_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1460461463709011974 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资产类型编码' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of brace_asset_model
-- ----------------------------
INSERT INTO `brace_asset_model` VALUES (1, 'S5720', 'm_S5720', 2, 1, NULL, NULL, 0, 'system', '2021-03-04 02:55:47', 'admin', '2022-05-19 12:22:40', '2', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (2, 'Linux', 'm_Linux', 3, 1, '1', NULL, 0, 'system', '2021-03-04 02:55:47', 'admin', '2022-05-19 12:22:40', '4', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (6, 'Microsoft', 'm_Microsoft', 3, NULL, NULL, NULL, 0, 'admin', '2021-04-20 12:39:46', 'admin', '2022-05-19 12:22:40', '2', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (7, 'Eudemon1000E', 'm_Eudemon1000E', 1400627995823943681, NULL, NULL, NULL, 0, 'admin', '2021-06-04 09:39:17', 'admin', '2022-05-19 12:22:40', '2', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (11, 'AX3', 'm_AX3', 1, NULL, NULL, NULL, 1, 'admin', '2021-07-12 11:02:09', '-1', '2021-07-12 11:05:30', '1', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (13, 'WS5200', 'm_WS5200', 1, NULL, NULL, NULL, 1, 'admin', '2021-07-12 11:04:48', '-1', '2021-07-12 11:08:09', '1', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (14, 'AX2Pro', 'm_AX2Pro', 1, NULL, NULL, NULL, 1, 'admin', '2021-07-12 11:05:12', '-1', '2021-07-12 11:08:33', '1', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (15, 'WS5108', 'm_WS5108', 1, NULL, NULL, NULL, 1, 'admin', '2021-07-12 11:05:39', '-1', '2021-07-12 11:09:00', '1', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (16, 'T71001', 'm_T71001', 1, NULL, NULL, NULL, 1, 'admin', '2021-07-12 11:06:29', 'admin', '2021-08-03 16:54:05', '3', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (17, 'AA4', 'm_AA4', 1, NULL, NULL, NULL, 1, 'admin', '2022-01-17 10:10:16', '-1', '2022-01-17 02:11:51', '1', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (18, '测试型号', 'm_测试型号', 1482906772245712897, NULL, NULL, NULL, 1, 'admin', '2022-01-17 10:45:11', '-1', '2022-01-17 02:46:46', '1', NULL, NULL);
INSERT INTO `brace_asset_model` VALUES (10011, 'Solaris', 'm_Solaris', 10003, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'solaris', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (10021, 'HpUnix', 'm_HpUnix', 10004, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'hpunix', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (10022, 'Vertica', 'm_Vertica', 10004, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'Vertica', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (10023, 'Greenplum', 'm_Greenplum', 160461, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'Greenplum', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (10031, 'Windows', 'm_Windows', 10005, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'windows', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (10041, 'RedHat', 'm_RedHat', 10006, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'redHat', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (10051, 'SuSE', 'm_SuSE', 10015, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'suse', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (10101, 'Oracle', 'm_Oracle', 10001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'Oracle', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (10102, 'DB2', 'm_DB2', 10002, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'DB2', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (10103, 'Teredata', 'm_Teredata', 10016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', 'Teredata', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (10201, '2600', 'm_2600', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', '2600', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10202, '2800', 'm_2800', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', '2800', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10203, '3600', 'm_3600', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', '3600', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10204, '3700', 'm_3700', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:40', '0', '3700', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10205, '4500', 'm_4500', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '4500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10206, '7200', 'm_7200', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '7200', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10207, '7300', 'm_7300', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '7300', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10301, 'R2600', 'm_R2600', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', 'R2600', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10302, 'R3600', 'm_R3600', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', 'R3600', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10304, 'AR2800', 'm_AR2800', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', 'AR2800', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10305, 'AR4600', 'm_AR4600', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', 'AR4600', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10306, 'NE40', 'm_NE40', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', 'NE40', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10401, '2900', 'm_2900', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '2900', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10402, '3500', 'm_3500', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '3500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10403, '3700', 'm_3700', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '3700', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10404, '4000', 'm_4000', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '4000', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10405, '4500', 'm_4500', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '4500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10406, 'CISCO6500', 'm_CISCO6500', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '6500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10501, '3000', 'm_3000', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '3000', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10502, '3500', 'm_3500', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '3500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10503, '5600', 'm_5600', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '5600', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10504, '6500', 'm_6500', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:41', '0', '6500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10505, '8500', 'm_8500', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', '8500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10506, 'S9312', 'm_S9312', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'S9312', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10507, 'S93', 'm_S93', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'S93', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10601, 'PIX', 'm_PIX', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'PIX', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (10602, 'N7000', 'm_N7000', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'N7000', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (10701, 'Eudemon', 'm_Eudemon', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'E300', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (10801, 'AIUAP', 'm_AIUAP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'AIUAP', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (11001, 'HABASS', 'm_HABASS', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'HABASS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (11101, 'HABOSS', 'm_HABOSS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'HABOSS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (11501, 'HABOMC', 'm_HABOMC', 10013, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'HABOMC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (12000, 'FWSM', 'm_FWSM', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'FWSM', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (12010, 'netscreen', 'm_netscreen', 10007, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'netscreen', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (12020, 'HAESOP', 'm_HAESOP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'HAESOP', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (12030, 'EX', 'm_EX', 10007, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:42', '0', 'EX', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (14001, 'ubuntu', 'm_ubuntu', 10020, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:43', '0', 'ubuntu', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (15001, 'M9000', 'm_M9000', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:43', '0', 'M9000', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (15101, 'SR8800', 'm_SR8800', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:43', '0', 'SR8800', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (19999, 'JTNGBASSNEW', 'm_JTNGBASSNEW', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:44', '0', 'JTNGBASSNEW', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20000, 'JTBASS', 'm_JTBASS', 11115, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:44', '0', 'JTBASS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20001, 'JTNGKVM', 'm_JTNGKVM', 10018, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:44', '0', 'JTNGKVM', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20002, 'JTNGBAM', 'm_JTNGBAM', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:44', '0', 'JTNGBAM', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20003, 'JTNGCSP', 'm_JTNGCSP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:44', '0', 'JTNGCSP', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20004, 'JTNGVGOP', 'm_JTNGVGOP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:44', '0', 'JTNGVGOP', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20005, 'JTNGXHZW', 'm_JTNGXHZW', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:44', '0', 'JTNGXHZW', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20033, 'JTNGBOMC', 'm_JTNGBOMC', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGBOMC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20045, 'JTNGJZJF', 'm_JTNGJZJF', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGJZJF', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20055, 'JTNGJLWZ', 'm_JTNGJLWZ', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGJLWZ', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20056, 'JTNGDZPT', 'm_JTNGDZPT', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGDZPT', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20057, 'JTNGNRJF', 'm_JTNGNRJF', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGNRJF', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20058, 'JTNGECOP', 'm_JTNGECOP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGECOP', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20059, 'JTNGNNXDSJ', 'm_JTNGNNXDSJ', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGNNXDSJ', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20064, 'JTNGUSIM', 'm_JTNGUSIM', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGUSIM', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20067, 'JTNGBBOSS', 'm_JTNGBBOSS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGBBOSS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20069, 'JTNGWZW', 'm_JTNGWZW', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGWZW', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20070, 'JTNGTYMH', 'm_JTNGTYMH', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGTYMH', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20071, 'JTNGLTEBOSS', 'm_JTNGLTEBOSS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGLTEBOSS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20078, 'JTNGSIMS', 'm_JTNGSIMS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGSIMS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20079, 'JTNGBDC', 'm_JTNGBDC', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGBDC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20080, 'LogAudit', 'm_LogAudit', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'LogAudit', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20081, 'CTBOSS', 'm_CTBOSS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'CTBOSS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20082, 'JTNGHGPT', 'm_JTNGHGPT', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:45', '0', 'JTNGHGPT', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20083, 'JTNGLMP', 'm_JTNGLMP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGLMP', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20084, 'JTNGSYJZJF_EJDS', 'm_JTNGSYJZJF_EJDS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYJZJF_EJDS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20085, 'JTNGIOP', 'm_JTNGIOP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGIOP', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20086, 'JTNGBDKHGZJZPC', 'm_JTNGBDKHGZJZPC', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGBDKHGZJZPC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20087, 'JTNGCSVC', 'm_JTNGCSVC', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGCSVC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20088, 'JTNGHWJZJFHADOOP3', 'm_JTNGHWJZJFHADOOP3', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGHWJZJFHADOOP3', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20091, 'JTNGSPTL', 'm_JTNGSPTL', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSPTL', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20092, 'JTNGPAAS', 'm_JTNGPAAS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGPAAS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20093, 'JTNGDTS', 'm_JTNGDTS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGDTS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20094, 'JTNGSYJZJF', 'm_JTNGSYJZJF', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYJZJF', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20095, 'JTNGSYJZJF_QDF', 'm_JTNGSYJZJF_QDF', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYJZJF_QDF', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20096, 'JTNGSYJZJF_RZF', 'm_JTNGSYJZJF_RZF', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYJZJF_RZF', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20098, 'JTNGSYJZJF_RZS', 'm_JTNGSYJZJF_RZS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYJZJF_RZS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20110, 'JTNGJTTS', 'm_JTNGJTTS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGJTTS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20111, 'JTNGDQAP1', 'm_JTNGDQAP1', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGDQAP1', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20112, 'JTNGDQAP2', 'm_JTNGDQAP2', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGDQAP2', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20113, 'JTNGDQAP3', 'm_JTNGDQAP3', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGDQAP3', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20114, 'JTNGSMC', 'm_JTNGSMC', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSMC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20115, 'JTNGZBPT', 'm_JTNGZBPT', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGZBPT', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20116, 'JTNGHZWBGL', 'm_JTNGHZWBGL', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGHZWBGL', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20117, 'JTNGSYHCCJ', 'm_JTNGSYHCCJ', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYHCCJ', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20118, 'JTNGSYHCZHJQS', 'm_JTNGSYHCZHJQS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYHCZHJQS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20119, 'JTNGSYHUCJ', 'm_JTNGSYHUCJ', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:46', '0', 'JTNGSYHUCJ', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20120, 'JTNGSYHUZHJQS', 'm_JTNGSYHUZHJQS', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGSYHUZHJQS', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20121, 'JTNGYJQD', 'm_JTNGYJQD', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGYJQD', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20122, 'JTNGPCC', 'm_JTNGPCC', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGPCC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20123, 'JTNGZHZC', 'm_JTNGZHZC', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGZHZC', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20124, 'JTNGYZWH', 'm_JTNGYZWH', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGYZWH', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20125, 'JTNGNKYY', 'm_JTNGNKYY', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGNKYY', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20126, 'JTNGZHSJ', 'm_JTNGZHSJ', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGZHSJ', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (20127, 'JTNGXQGL', 'm_JTNGXQGL', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'JTNGXQGL', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (160465, 'Sybase', 'm_Sybase', 160459, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'Sybase', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (160466, 'SqlServer', 'm_SqlServer', 160460, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'SqlServer', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (160467, 'GBase', 'm_GBase', 10022, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'GBase', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (160469, 'MongoDB', 'm_MongoDB', 10023, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'MongoDB', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (160470, 'PostgreSQL数据库', 'm_PostgreSQL数据库', 10024, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'PostgreSQL', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (160472, 'N7010', 'm_N7010', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'N7010', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (160473, 'AMW', 'm_AMW', 10026, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'AMW', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (160480, 'AliLinux', 'm_AliLinux', 10027, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'AliLinux', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (160500, 'CentOS', 'm_CentOS', 10028, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'CentOS', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (600000, 'IAP30', 'm_IAP30', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'IAP30', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (600001, 'SMP', 'm_SMP', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:47', '0', 'SMP', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (600002, 's5120', 'm_s5120', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 's5120', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (600003, 's5500', 'm_s5500', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 's5500', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (600004, 's12516', 'm_s12516', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 's12516', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (600005, 'n7018', 'm_n7018', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'n7018', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (600006, 'n7718', 'm_n7718', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'n7718', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (600007, '汇聚', 'm_汇聚', 160462, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'Gateway', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1330796108047460000, 'GSM', 'm_GSM', 1330795889608110000, NULL, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'GSM', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1330807660911690000, 'ESM', 'm_ESM', 1330795889608110000, NULL, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'ESM', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1339407948815920000, 'APG', 'm_APG', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'APG', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1339408181629160000, 'APG2', 'm_APG2', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'APG2', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1339408310281040000, 'SGSN_R5', 'm_SGSN_R5', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'SGSN_R5', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1339408397417710000, 'SGSN_R8', 'm_SGSN_R8', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'SGSN_R8', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1339408962339290000, 'Firewall', 'm_Firewall', 1339408723004750000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'Firewall', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1339409260080340000, 'Switch交换机', 'm_Switch交换机', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339410877261360000, 'Switch交换机', 'm_Switch交换机', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339411320075010000, 'Switch交换机', 'm_Switch交换机', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339412534640540000, 'Sgsn', 'm_Sgsn', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'Sgsn', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339412691570430000, 'Router', 'm_Router', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'Router', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339453449766570000, 'MSC_server', 'm_MSC_server', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'MSC_server', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339453539126210000, 'LSTP', 'm_LSTP', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:48', '0', 'LSTP', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339453711990260000, 'Hlr', 'm_Hlr', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'Hlr', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339488465439560000, 'AIX主机', 'm_AIX主机', 10002, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'aix', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1339492068363480000, 'Informix', 'm_Informix', 1339489992491060000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'Informix', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339492581326860000, '防火墙', 'm_防火墙', 1339492492646690000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'Firewall', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339492711207670000, '路由器', 'm_路由器', 1339492492646690000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'Router', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339493240243630000, 'MySql', 'm_MySql', 10001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'MySql', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1339495148060550000, 'suse主机', 'm_suse主机', 1339495078611260000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'suse主机', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1339495643105860000, '防火墙', 'm_防火墙', 1339495579398580000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'Firewall', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339495868058970000, '路由器', 'm_路由器', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'Router', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1339495956579750000, '交换机', 'm_交换机', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1342018364285450000, 'AIX', 'm_AIX', 10001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', '10001', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1380090080366141442, 'EulerOS', 'm_EulerOS', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'EulerOS', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1380090637038362625, 'NewStart', 'm_NewStart', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'NewStart', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1436175452321501184, 'WLANAC', 'm_WLANAC', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011730583244800, 'RNC', 'm_RNC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:49', '0', 'RNC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011732823003136, 'WLANAC', 'm_WLANAC', 1438011732147720193, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011733695418368, 'Nokia', 'm_Nokia', 1438011733523451905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Nokia', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011735184396288, 'Switch', 'm_Switch', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011736702734336, 'Greenplum', 'm_Greenplum', 1438011736509796353, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Greenplum', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1438011737130553344, 'DNS9816', 'm_DNS9816', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'DNS9816', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011737549983744, 'RNC', 'm_RNC', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'RNC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011739202539520, '路由器', 'm_路由器', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011739999457280, 'WLANAC', 'm_WLANAC', 1438011739710050305, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011741345828864, '防火墙', 'm_防火墙', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011742671228928, 'GPRS-DNS', 'm_GPRS-DNS', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'GPRS-DNS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011743736582144, '路由器', 'm_路由器', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011744197955584, 'AC', 'm_AC', 1438011744009211905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011744898404352, 'XN-OTN', 'm_XN-OTN', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'XN-OTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011745414303744, 'AC', 'm_AC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011745980534784, 'Server', 'm_Server', 1438011745770819585, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Server', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011746513211392, '防火墙', 'm_防火墙', 1438011746387382273, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011747033305088, 'BSC', 'm_BSC', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'BSC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011747670839296, 'MGW', 'm_MGW', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'MGW', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011748153184256, 'AC', 'm_AC', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'AC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011749063348224, 'AC', 'm_AC', 1438011748945907713, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011749952540672, 'HSS', 'm_HSS', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'HSS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011750858510311, 'Netunit', 'm_Netunit', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'Netunit', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011750858510336, 'netdevice', 'm_netdevice', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:50', '0', 'netdevice', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011751487655936, '路由器', 'm_路由器', 1438011751282135041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011751970000896, '36changdu', 'm_36changdu', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', '36changdu', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011752943079424, 'LMT-Enhanced', 'm_LMT-Enhanced', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'LMT-Enhanced', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011753886797824, 'WLANAC', 'm_WLANAC', 1438011753609973761, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011754587246592, 'MSS', 'm_MSS', 1438011733523451905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'MSS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011755606462464, 'Switch', 'm_Switch', 10013, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011757472927744, 'PTN', 'm_PTN', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'PTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011759029014528, 'WLANAC', 'm_WLANAC', 1438011912397934593, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011759758823424, 'WLANAC', 'm_WLANAC', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011761096806400, 'HS', 'm_HS', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'HS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011761537208320, 'Nsn', 'm_Nsn', 1438011761398796289, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'Nsn', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011761948250112, 'AC', 'm_AC', 1438011761797255169, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011762397040640, '防火墙', 'm_防火墙', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011763286233088, 'IMS-SBC', 'm_IMS-SBC', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'IMS-SBC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011763781160960, 'DPI', 'm_DPI', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'DPI', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011764196397056, 'GNF-OMC', 'm_GNF-OMC', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'GNF-OMC', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011765635043328, 'SAU-WarnWs', 'm_SAU-WarnWs', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'SAU-WarnWs', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011766796865536, 'RNC', 'm_RNC', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'RNC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011767396651008, 'Switch', 'm_Switch', 1436175469220352001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011767954493440, 'ISBG', 'm_ISBG', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'ISBG', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011768394895360, '防火墙', 'm_防火墙', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011768885628928, 'M2000', 'm_M2000', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'M2000', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011769292476416, 'Gateway', 'm_Gateway', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'Gateway', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011769724489728, 'OCEANBASE', 'm_OCEANBASE', 10027, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'OCEANBASE', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1438011770307497984, 'TMC', 'm_TMC', 1438011770156503041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'TMC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011770747899904, 'PON', 'm_PON', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'PON', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011771213467648, 'WLANAC', 'm_WLANAC', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:51', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011771628703744, 'Solaris', 'm_Solaris', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Solaris', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011772199129088, 'OMC', 'm_OMC', 1438011733523451905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'OMC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011772597587968, '路由器', 'm_路由器', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011773495169024, 'Netunit', 'm_Netunit', 1438011733523451905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011773960736768, 'Netunit', 'm_Netunit', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011775390994432, 'FIREWALL', 'm_FIREWALL', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'FIREWALL', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011775802036224, 'WLANAC', 'm_WLANAC', 1438011775684595713, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011777802719232, 'Zte', 'm_Zte', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Zte', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011778670940160, 'WAF', 'm_WAF', 1438011778528333825, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'WAF', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011779123924992, 'RBI', 'm_RBI', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'RBI', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011779635630080, 'Netunit', 'm_Netunit', 1438011779505606657, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011780084420608, 'TDD-U31', 'm_TDD-U31', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'TDD-U31', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011780608708608, '防火墙', 'm_防火墙', 1436175469220352001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011781581787136, 'Gateway', 'm_Gateway', 1438011781338517505, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Gateway', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011782529699840, 'WLANAC', 'm_WLANAC', 1438011782374510593, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011784136118272, 'HuiJu', 'm_HuiJu', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'HuiJu', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011784702349312, 'G9', 'm_G9', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'G9', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011785125974016, '防火墙', 'm_防火墙', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011786250047488, 'LTE-Nastar', 'm_LTE-Nastar', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'LTE-Nastar', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011787147628544, '防火墙', 'm_防火墙', 1438011849961525249, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011787613196288, 'AC', 'm_AC', 1438011912397934593, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011788053598208, 'SmartTAP-V590', 'm_SmartTAP-V590', 1438011787885826049, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'SmartTAP-V590', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011788523360256, 'Gateway', 'm_Gateway', 1438011788254924801, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'Gateway', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011788955373568, 'FIREWALL', 'm_FIREWALL', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:52', '0', 'FIREWALL', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011789412552704, 'Aster', 'm_Aster', 10002, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'Aster', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1438011791199326208, 'CG', 'm_CG', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'CG', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011791690059776, 'Newstart', 'm_Newstart', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'Newstart', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011792226930688, 'OMC', 'm_OMC', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'OMC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011792734441472, 'R8MSC', 'm_R8MSC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'R8MSC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011793120317440, 'HSS', 'm_HSS', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'HSS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011793506193408, 'WANGYOU', 'm_WANGYOU', 10013, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'WANGYOU', 'kayle_application');
INSERT INTO `brace_asset_model` VALUES (1438011793938206720, 'PON', 'm_PON', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'PON', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011794428940288, 'Netunit', 'm_Netunit', 1438011794185670657, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011795020337152, 'HLR-2', 'm_HLR-2', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'HLR-2', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011795959861248, '路由器', 'm_路由器', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'Router', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011796366708736, 'MGCF', 'm_MGCF', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'MGCF', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011796857442304, 'U2000', 'm_U2000', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'U2000', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011797285261312, 'Huawei', 'm_Huawei', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'Huawei', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011797847298048, 'OTNM', 'm_OTNM', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'OTNM', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011798400946176, 'EMA', 'm_EMA', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'EMA', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011800036724736, 'IPS', 'm_IPS', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'IPS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011800959471616, 'SqlServer', 'm_SqlServer', 10005, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'SqlServer', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1438011803006291968, 'SMAP', 'm_SMAP', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'SMAP', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011803614466048, 'GGSN', 'm_GGSN', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'GGSN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011804021313536, '防火墙', 'm_防火墙', 1438011803912261633, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011804461715456, 'G6', 'm_G6', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:53', '0', 'G6', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011806508535808, '路由器', 'm_路由器', 1436175469220352001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011806902800384, 'SGSN', 'm_SGSN', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'SGSN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011807351590912, 'Switch', 'm_Switch', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011807745855488, 'JZ', 'm_JZ', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'JZ', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011808693768192, 'Switch', 'm_Switch', 1438011849961525249, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011809138364416, 'CGW', 'm_CGW', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'CGW', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011812036628480, 'BSC6000', 'm_BSC6000', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'BSC6000', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011812539944960, 'Netunit', 'm_Netunit', 1438011739710050305, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011813341057024, '路由器', 'm_路由器', 1438011813152313345, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011813894705152, 'WLANAC', 'm_WLANAC', 1438011813672407041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011814637096960, '路由器', 'm_路由器', 1438011814519656449, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Router', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011815593398272, 'MGCF', 'm_MGCF', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'MGCF', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011816121880576, '防火墙', 'm_防火墙', 1438011733523451905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011816545505280, 'XG-SDH', 'm_XG-SDH', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'XG-SDH', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011818986590208, 'WLANAC', 'm_WLANAC', 1438011818797846529, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011819510878208, 'SDH', 'm_SDH', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'SDH', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011820030971904, '5G', 'm_5G', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', '5G', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011820613980160, 'BSC', 'm_BSC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'BSC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011821180211200, 'CHF', 'm_CHF', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'CHF', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011821947768832, 'NETNUMET', 'm_NETNUMET', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'NETNUMET', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011823155728384, 'UNIX', 'm_UNIX', 1438011822958596097, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'UNIX', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011823596130304, '路由器', 'm_路由器', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011824116224000, 'WLAN-AC', 'm_WLAN-AC', 1438011823940063233, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'WLAN-AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011826846715904, '路由器', 'm_路由器', 1438011885642469377, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011827710742528, 'DRA', 'm_DRA', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:54', '0', 'DRA', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011828612517888, 'Netunit', 'm_Netunit', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011829652705280, 'VOLTEAP', 'm_VOLTEAP', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'VOLTEAP', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011830218936320, 'LTE', 'm_LTE', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'LTE', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011831787606016, 'WLANAC', 'm_WLANAC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011832282533888, 'DDOS', 'm_DDOS', 1438011832110567425, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'DDOS', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011833482104832, 'ARRAY', 'm_ARRAY', 1438011833272389633, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'ARRAY', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011836602667008, '3800', 'm_3800', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', '3800', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011837047263232, '3grnc', 'm_3grnc', 1438011813672407041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', '3grnc', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011840935383040, 'VIG', 'm_VIG', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'VIG', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011842445332480, 'WLANAC', 'm_WLANAC', 1438011748945907713, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011843519074304, 'Netunit', 'm_Netunit', 1438011778528333825, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011843963670528, 'Euler', 'm_Euler', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'Euler', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011844827697152, 'FIREWALL', 'm_FIREWALL', 1436175469220352001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'FIREWALL', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011847017123840, 'AC', 'm_AC', 1438011753609973761, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011847843401728, 'IOG', 'm_IOG', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'IOG', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011848904560640, 'Dingzhi', 'm_Dingzhi', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'Dingzhi', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011849374322688, 'huadan', 'm_huadan', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'huadan', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011850758443008, 'EZ-PTN', 'm_EZ-PTN', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'EZ-PTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011851542777856, 'XN-SDH', 'm_XN-SDH', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'XN-SDH', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011851978985472, 'Sgsn', 'm_Sgsn', 1438011885642469377, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'Sgsn', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011852469719040, 'UAP', 'm_UAP', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'UAP', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011853304385536, 'LVS', 'm_LVS', 1438011853195333633, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'LVS', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011854805946368, 'IGGSN', 'm_IGGSN', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'IGGSN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011855191822336, '3G', 'm_3G', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', '3G', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011855577698304, '路由器', 'm_路由器', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011856034877440, 'EDB', 'm_EDB', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:55', '0', 'EDB', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011856378810368, 'UPF', 'm_UPF', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'UPF', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011856856961024, 'SMF', 'm_SMF', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'SMF', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011857330917376, 'iGWB', 'm_iGWB', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'iGWB', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011857729376256, 'SMS', 'm_SMS', 1438011857624518657, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'SMS', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011859457429504, 'LTE', 'm_LTE', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'LTE', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011860845744128, 'Linux', 'm_Linux', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'Linux', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011861885931520, 'IMS', 'm_IMS', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'IMS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011862779318272, 'BSC', 'm_BSC', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'BSC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011863253274624, 'Balancer', 'm_Balancer', 1438011863022587905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'Balancer', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011864725475328, 'HS-OTN', 'm_HS-OTN', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'HS-OTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011865581113344, 'Volte', 'm_Volte', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'Volte', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011867233669120, 'MGW', 'm_MGW', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'MGW', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011868416462848, 'HW', 'm_HW', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'HW', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011870069018624, 'mscserver', 'm_mscserver', 1438011869959966721, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'mscserver', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011870576529408, 'F5', 'm_F5', 1438011870400368641, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'F5', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011871008542720, 'SCP', 'm_SCP', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'SCP', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011872753373184, 'DPI', 'm_DPI', 1438011770156503041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'DPI', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011873122471936, '36ali', 'm_36ali', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', '36ali', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011873478987776, 'VOLTE', 'm_VOLTE', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'VOLTE', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011874288488448, 'Linux', 'm_Linux', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'Linux', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011876008153088, 'OTN', 'm_OTN', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:56', '0', 'OTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011876616327168, 'OTNM-PTN', 'm_OTNM-PTN', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'OTNM-PTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011877585211392, 'MTAS', 'm_MTAS', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'MTAS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011878839308288, 'UV', 'm_UV', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'UV', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011879275515904, 'DWDM', 'm_DWDM', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'DWDM', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011881427193856, 'Lstp', 'm_Lstp', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'Lstp', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011881867595776, 'MENGWANG', 'm_MENGWANG', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'MENGWANG', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011882740011008, 'SGSN-R8', 'm_SGSN-R8', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'SGSN-R8', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011884388372480, 'OMC', 'm_OMC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'OMC', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011885827018752, 'MGW', 'm_MGW', 1438011885642469377, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'MGW', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011886774931456, 'Netunit', 'm_Netunit', 1438011886623936513, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011887731232768, 'WLANAC', 'm_WLANAC', 1438011887420854273, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011888943386624, 'Netunit', 'm_Netunit', 1438011849961525249, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011890377838592, 'Linux', 'm_Linux', 1438011890256203777, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'Linux', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011891648712704, 'UNIX', 'm_UNIX', 1339495078611260000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'UNIX', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011892084920320, 'Switch', 'm_Switch', 1438011891938119681, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011892554682368, 'Linux', 'm_Linux', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'Linux', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011894244986880, 'PTN-EMS', 'm_PTN-EMS', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'PTN-EMS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011895851405312, 'ENUMDNS', 'm_ENUMDNS', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'ENUMDNS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011896199532544, 'EZ-PON', 'm_EZ-PON', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'EZ-PON', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011896782540800, 'WLANAC', 'm_WLANAC', 1438011896539271169, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:57', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011897709481984, 'ATCA', 'm_ATCA', 1438011897571069953, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'ATCA', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011898078580736, 'Extreme Switch', 'm_Extreme Switch', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Extreme Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011899395592192, 'WLANAC', 'm_WLANAC', 1438011899273957377, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011900133789696, 'Switch', 'm_Switch', 1438011900041515009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011901882814464, '防火墙', 'm_防火墙', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011902381936640, '36lasha', 'm_36lasha', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', '36lasha', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011903577313280, 'AC', 'm_AC', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011904504254464, 'WLANAC', 'm_WLANAC', 1438011904374231041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011908551757824, 'OMA', 'm_OMA', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'OMA', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011910195924992, 'UNIX', 'm_UNIX', 1438011910019764225, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'UNIX', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011910703435776, 'Msc', 'm_Msc', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Msc', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011911785566208, 'Switch', 'm_Switch', 1438011911684902913, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011912578289664, 'RNC', 'm_RNC', 1438011912397934593, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'RNC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011912976748544, 'Gateway', 'm_Gateway', 1438011912859308033, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Gateway', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011913844969472, 'Guorui', 'm_Guorui', 1438011913626865665, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Guorui', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011914356674560, 'Gateway', 'm_Gateway', 1438011914193096705, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Gateway', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011918194462720, 'ENUMDNS', 'm_ENUMDNS', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'ENUMDNS', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011919561805824, 'MME', 'm_MME', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'MME', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011920367112192, 'U2000-03', 'm_U2000-03', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'U2000-03', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011921134669824, 'GaoSi', 'm_GaoSi', 1438011920920760321, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'GaoSi', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1438011921499574272, 'OSTA', 'm_OSTA', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'OSTA', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011921898033152, 'HG-PON', 'm_HG-PON', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'HG-PON', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011923093409792, 'OAMclient', 'm_OAMclient', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'OAMclient', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011923567366144, 'CSCF', 'm_CSCF', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'CSCF', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011924322340864, 'AC', 'm_AC', 1438011924246843393, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011925870039040, 'WLANAC', 'm_WLANAC', 1438011925748404225, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011928311123968, 'NGN', 'm_NGN', 1438011733523451905, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'NGN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011929061904384, 'Switch', 'm_Switch', 1438011748467757057, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011929418420224, '100G-OTN', 'm_100G-OTN', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', '100G-OTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011929686855680, 'SBC', 'm_SBC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:58', '0', 'SBC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011929976262656, 'CPS', 'm_CPS', 1438011929879793665, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'CPS', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011930307612672, 'MRFP', 'm_MRFP', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'MRFP', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011930676711424, 'UNIX', 'm_UNIX', 1438011930592825345, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'UNIX', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011937291128832, 'XN-PON', 'm_XN-PON', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'XN-PON', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011937693782016, 'IMGW', 'm_IMGW', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'IMGW网元', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011938050297856, 'Huijushebei', 'm_Huijushebei', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'Huijushebei', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011938490699776, 'DDOS', 'm_DDOS', 1438011849961525249, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'DDOS', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011938889158656, 'SBC', 'm_SBC', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'SBC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011940373942272, 'GGSN', 'm_GGSN', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'GGSN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011940822732800, 'WLANAC', 'm_WLANAC', 1436175469220352001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011942173298688, 'WLANAC', 'm_WLANAC', 1438011941951000577, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011942714363904, 'WLANAC', 'm_WLANAC', 1438011942479482881, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011944236896256, 'DNS', 'm_DNS', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'DNS', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011945298055168, 'HG-OTN', 'm_HG-OTN', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'HG-OTN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011946006892544, 'Server', 'm_Server', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'Server', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011947089022976, '防火墙', 'm_防火墙', 1438011946837364737, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011947894329344, 'AMF', 'm_AMF', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'AMF', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011948666081280, 'Dcits', 'm_Dcits', 1438011948460560385, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'Dcits', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011949202952192, 'RNC', 'm_RNC', 1438011885642469377, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'RNC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011949739823104, '防火墙', 'm_防火墙', 1438011778528333825, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1438011950184419328, 'suse', 'm_suse', 1339495078611260000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'suse', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011950847119360, 'EZ', 'm_EZ', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'EZ', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011951467876352, 'fsd', 'm_fsd', 1438011951266549761, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'fsd', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011953376284672, 'AC', 'm_AC', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011956555567104, 'HSTP', 'm_HSTP', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'HSTP', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011957998407680, 'Switch', 'm_Switch', 1438011739710050305, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011958908571648, 'UNIX', 'm_UNIX', 10020, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'UNIX', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011961236410368, 'Switch', 'm_Switch', 1438011961030889473, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011961731338240, 'trx', 'm_trx', 1339495579398580000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:22:59', '0', 'trx', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011963908182016, 'TeraData', 'm_TeraData', 10016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'TeraData', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1438011965111947264, 'Unix', 'm_Unix', 1438011964981923841, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Unix', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011965657206784, 'Switch', 'm_Switch', 1438011965506211841, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011966173106176, 'MSCGMC', 'm_MSCGMC', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'MSCGMC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011969515966464, 'WH5', 'm_WH5', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'WH5', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011970468073472, 'SAU-frame', 'm_SAU-frame', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'SAU-frame', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011970916864000, 'LMT', 'm_LMT', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'LMT', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011972556836864, 'Linux', 'm_Linux', 10010, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Linux', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011972904964096, 'WLANAC', 'm_WLANAC', 1438011972783329281, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'WLANAC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011973429252096, 'MEO', 'm_MEO', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'MEO', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011974830149632, 'GPRS', 'm_GPRS', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'GPRS', NULL);
INSERT INTO `brace_asset_model` VALUES (1438011976059080704, 'Linux', 'm_Linux', 1339409167998590000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Linux', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1438011978449833984, 'Switch', 'm_Switch', 1438011948460560385, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1438011979380969472, 'SGSN', 'm_SGSN', 10075, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'SGSN', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1438011980626677760, 'CC08', 'm_CC08', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'CC08', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1448196849323364352, '防火墙', 'm_防火墙', 1448196848723578881, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1448196849994452992, 'SIWF', 'm_SIWF', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'SIWF', NULL);
INSERT INTO `brace_asset_model` VALUES (1448196850573266944, 'OLB-ARRAY', 'm_OLB-ARRAY', 1438011833272389633, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'OLB-ARRAY', NULL);
INSERT INTO `brace_asset_model` VALUES (1448196851093360640, 'VOLTA', 'm_VOLTA', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'VOLTA', NULL);
INSERT INTO `brace_asset_model` VALUES (1448196851642814464, 'OLB-F5', 'm_OLB-F5', 1438011870400368641, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'OLB-F5', NULL);
INSERT INTO `brace_asset_model` VALUES (1448196852993380352, 'Norte', 'm_Norte', 1448196852804636673, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Norte', NULL);
INSERT INTO `brace_asset_model` VALUES (1448196857045078016, 'Switch', 'm_Switch', 1448196856810196993, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:00', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1448196858093654016, '防火墙', 'm_防火墙', 1448196857909104641, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1448196858798297088, 'Debian', 'm_Debian', 1448196858609553409, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'Debian', NULL);
INSERT INTO `brace_asset_model` VALUES (1448196863282008064, '防火墙', 'm_防火墙', 1448196863126818817, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'Firewall', 'kayle_securitydevice');
INSERT INTO `brace_asset_model` VALUES (1448196864385110016, 'GBase', 'm_GBase', 10009, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'GBase', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1448196865970556928, 'MongoDB', 'm_MongoDB', 10023, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'MongoDB', 'kayle_database');
INSERT INTO `brace_asset_model` VALUES (1448196869133062144, 'Switch', 'm_Switch', 1438011751282135041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'Switch', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1448591573427310592, 'Bgate', 'm_Bgate', 1438011899273957377, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'Bgate', NULL);
INSERT INTO `brace_asset_model` VALUES (1448591574698184704, 'AC', 'm_AC', 1438011782374510593, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'AC', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1448591577315430400, '路由器', 'm_路由器', 1438011748467757057, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'Route', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1448591578586304512, 'BSC', 'm_BSC', 1438011885642469377, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'BSC', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1448591579483885568, 'Netunit', 'm_Netunit', 1438011814519656449, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'Netunit', 'kayle_unitdevice');
INSERT INTO `brace_asset_model` VALUES (1448591581635563520, 'FZ001', 'm_FZ001', 1448591581409071105, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'FZ001', NULL);
INSERT INTO `brace_asset_model` VALUES (1448591582847717376, 'WS6100', 'm_WS6100', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'WS6100', NULL);
INSERT INTO `brace_asset_model` VALUES (1448591595816505344, 'unix', 'm_unix', 10002, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'unix', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1448591598437945344, '7600', 'm_7600', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', '7600', NULL);
INSERT INTO `brace_asset_model` VALUES (1448591599268417536, 'IOS', 'm_IOS', 10008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'IOS', NULL);
INSERT INTO `brace_asset_model` VALUES (1448591600916779008, 's12516', 'm_s12516', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 's12516', NULL);
INSERT INTO `brace_asset_model` VALUES (1448591603152343040, 'SWITCH', 'm_SWITCH', 1448591603034902529, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'SWITCH', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1450644215095152641, 'KVM主机', 'm_KVM主机', 1450644067613212674, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'KVM-UNIX', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1450644332663865345, 'KVM网络设备', 'm_KVM网络设备', 1450644067613212674, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'KVM-NETDEV', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1451363817488535552, 'F5000-M', 'm_F5000-M', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'F5000-M', NULL);
INSERT INTO `brace_asset_model` VALUES (1451363818549694464, 'M9016-V', 'm_M9016-V', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'M9016-V', NULL);
INSERT INTO `brace_asset_model` VALUES (1459080518971965442, 'ESXi', 'm_ESXi', 1459080000648265729, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', 'ESXi', 'kayle_host');
INSERT INTO `brace_asset_model` VALUES (1460461184200593409, '博瑞得汇聚交换机', 'm_博瑞得汇聚交换机', 1460454975917539330, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:01', '0', '博瑞得汇聚交换机', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1460461463709011970, '光迅汇聚交换机', 'm_光迅汇聚交换机', 1460454975917539330, 0, NULL, NULL, 0, '-1', '2022-04-20 02:47:54', 'admin', '2022-05-19 12:23:02', '0', '光迅汇聚交换机', 'kayle_netdevice');
INSERT INTO `brace_asset_model` VALUES (1460461463709011971, 'test1032', 'm_test1032', 1516964895700742146, NULL, NULL, NULL, 1, 'admin', '2022-04-21 10:33:02', '-1', '2022-04-21 02:33:01', '1', '1030', NULL);
INSERT INTO `brace_asset_model` VALUES (1460461463709011972, 'test1035', 'm_test1035', 1516964895700742146, NULL, NULL, NULL, 1, 'admin', '2022-04-21 10:35:58', 'admin', '2022-04-21 11:38:56', '4', '1035', 'asset_interchanger');
INSERT INTO `brace_asset_model` VALUES (1460461463709011973, 'test1139', 'm_test1139', 1516964895700742146, NULL, NULL, NULL, 1, 'admin', '2022-04-21 11:40:04', 'admin', '2022-04-21 11:40:18', '2', '113911', 'asset_interchanger,asset_router,asset_firewall,asset_wireless,asset_networked_storage,asset_load,asset_aaaa,asset_test_t,asset_test_ee,asset_test_aa');

-- ----------------------------
-- Table structure for brace_asset_rack
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_asset_rack`  (
  `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `room_id` bigint(20) UNSIGNED NOT NULL COMMENT '机房ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '机柜名称',
  `number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机柜编号',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机柜位置',
  `size` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机柜大小',
  `in_use` tinyint(4) NULL DEFAULT NULL COMMENT '是否使用0为f1为t',
  `asset_count` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产数',
  `institutional` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组织机构',
  `person` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '责任人',
  `phone_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机柜联系电话',
  `two_dimension_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '二维码',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机柜图标',
  `is_status` tinyint(4) NULL DEFAULT 0 COMMENT '逻辑删除状态0, 1',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for brace_asset_room
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_asset_room`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '机房名称',
  `number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '机房编号',
  `phone_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `linkman` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机房所在省',
  `city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机房所在市',
  `district` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机房所在区',
  `location` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机房位置',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '机房图标',
  `is_status` tinyint(4) NULL DEFAULT 0 COMMENT '逻辑删除状态0, 1',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for brace_asset_type
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_asset_type`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资产类型名称',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资产类型编码',
  `parent_id` bigint(20) UNSIGNED NOT NULL COMMENT '父节点ID',
  `status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '状态',
  `is_host_infosts` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '是否显示主机信息',
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型图标',
  `is_status` tinyint(4) NULL DEFAULT 0 COMMENT '逻辑删除状态0, 1',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 133 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of brace_asset_type
-- ----------------------------
INSERT INTO `brace_asset_type` VALUES (1, '服务器', '1', 0, 1, 0, NULL, 'icon iconfont iconhost1', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-03 10:51:08', '2');
INSERT INTO `brace_asset_type` VALUES (2, '网络产品', '2', 0, 1, 0, NULL, 'icon iconfont iconinternet', 0, NULL, '2021-03-01 05:57:15', 'admin', '2022-01-10 17:06:08', '1');
INSERT INTO `brace_asset_type` VALUES (3, '中间件', '3', 0, 1, 1, NULL, 'icon iconfont iconascription', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (4, '办公外设', '4', 0, 1, 0, NULL, 'icon iconfont iconrouter_2', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (5, '安全设备', '5', 0, 1, 0, NULL, 'icon iconfont iconAudit_management', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (6, '个人终端', '6', 0, 1, 0, NULL, 'icon iconfont iconhost', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (7, '企业Web应用', '7', 0, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (8, '安全产品', '8', 0, 1, 0, NULL, 'icon iconfont iconSecurity_threats', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (9, '物联网设备', '9', 0, 1, 0, NULL, 'icon iconfont iconRouter', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (10, '支撑系统', '10', 0, 1, 0, NULL, 'icon iconfont iconKafka', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (11, 'Linux主机', 'asset_linux', 1, 1, 0, NULL, 'icon iconfont iconAssets', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 14:39:15', '3');
INSERT INTO `brace_asset_type` VALUES (12, 'Windows主机', 'asset_windows', 1, 1, 0, NULL, 'icon iconfont iconwindows', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (13, '交换机', 'asset_interchanger', 2, 1, 0, NULL, 'icon iconfont iconSwitch', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (14, '路由器', 'asset_router', 2, 1, 0, NULL, 'icon iconfont iconRouter', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (15, '防火墙', 'asset_firewall', 2, 1, 0, NULL, 'icon iconfont iconfirewall', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (16, '无线网络', 'asset_wireless', 2, 1, 0, NULL, 'icon iconfont iconrouter_2', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (17, '网络存储', 'asset_networked_storage', 2, 1, 0, NULL, 'icon iconfont iconSwitch', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (18, 'oracle数据库', 'asset_oracle', 3, 1, 1, NULL, 'icon iconfont iconoracle', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (19, 'mysql数据库', 'asset_mysql', 3, 1, 1, NULL, 'icon iconfont iconmysql1', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (20, 'tomcat服务器', 'asset_tomcat', 3, 1, 1, NULL, 'icon iconfont icontomcat', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (21, 'kafaka服务', 'asset_kafaka', 3, 1, 1, NULL, 'icon iconfont iconKafka', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (22, 'activeMq服务', 'asset_activemq', 3, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (23, 'MongoDB', 'asset_mongodb', 3, 1, 1, NULL, 'icon iconfont iconAssets', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (24, 'HBase', 'asset_hbase', 3, 1, 1, NULL, 'icon iconfont iconmysql', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (25, 'SQLServer', 'asset_sqlserver', 3, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (26, 'ElasticSearch', 'asset_elasticsearch', 3, 1, 1, NULL, 'icon iconfont iconKafka', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (27, 'Redis', 'asset_redis', 3, 1, 1, NULL, 'icon iconfont iconAssets', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (28, 'ldap', 'asset_ldap', 3, 1, 1, NULL, 'icon iconfont iconoracle', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (29, 'weblogic', 'asset_weblogic', 3, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (30, '打印机', 'asset_printer', 4, 1, 0, NULL, 'icon iconfont iconPrinter', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (31, '投影仪', 'asset_projector', 4, 1, 0, NULL, 'icon iconfont iconHardware', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (32, '智能电视', 'asset_tv', 4, 1, 0, NULL, 'icon iconfont iconmiddleware', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (33, 'ids', 'asset_ids', 5, 1, 0, NULL, 'icon iconfont iconHardware', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (34, 'waf', 'asset_waf', 5, 1, 0, NULL, 'icon iconfont iconSecurity_threats', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (35, '防病毒', 'asset_novirus', 5, 1, 0, NULL, 'icon iconfont iconLoophole', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (36, 'ddos', 'asset_ddos', 5, 1, 0, NULL, 'icon iconfont iconsafe', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (37, 'pc', 'asset_pc', 6, 1, 0, NULL, 'icon iconfont iconmiddleware', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (38, 'PAD', 'asset_pad', 6, 1, 0, NULL, 'icon iconfont iconSwitch', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (39, '手机', 'asset_phone', 6, 1, 0, NULL, 'icon iconfont iconhost', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (40, '企业资源计划系统', 'asset_erp', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (41, '办公自动化系统', 'asset_oa', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (42, '财务管理系统', 'asset_fms', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (43, '人力资源管理系统', 'asset_hrm', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (44, '客户关系管理系统', 'asset_crm', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (45, '供应链管理系统', 'asset_scm', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (46, '项目管理系统', 'asset_pm', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (47, '电子邮件系统', 'asset_email', 7, 1, 1, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (48, '网络安全', 'asset_network_security', 8, 1, 0, NULL, 'icon iconfont iconsafe', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (49, '终端安全', 'asset_terminal_security', 8, 1, 0, NULL, 'icon iconfont iconSecurity_threats', 0, NULL, '2021-03-01 05:57:16', 'admin', '2021-07-01 17:08:06', '0');
INSERT INTO `brace_asset_type` VALUES (50, '应用安全', 'asset_application_security', 8, 1, 0, NULL, 'icon iconfont iconsafe', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (51, '数据安全', 'asset_data', 8, 1, 0, NULL, 'icon iconfont iconservice', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (52, '身份与访问控制', 'asset_identity', 8, 1, 0, NULL, 'icon iconfont iconAudit_management', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (53, '安全管理', 'asset_security_management', 8, 1, 0, NULL, 'icon iconfont iconsafe', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (54, '视频监控', 'asset_video', 9, 1, 0, NULL, 'icon iconfont iconascription', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (55, '语音视频', 'asset_voice', 9, 1, 0, NULL, 'icon iconfont iconmiddleware', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (56, '脚本语言', 'asset_scripting', 10, 1, 0, NULL, 'icon iconfont icontomcat', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (57, '开发框架', 'asset_development', 10, 1, 0, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (58, '虚拟化', 'asset_vm', 10, 1, 0, NULL, 'icon iconfont iconKafka', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (59, '大数据处理', 'asset_big', 10, 1, 0, NULL, 'icon iconfont iconhost1', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (60, '人工智能', 'asset_ai', 10, 1, 0, NULL, 'icon iconfont iconAudit_management', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (61, '负载均衡器', 'asset_load', 2, 1, 0, NULL, 'icon iconfont iconManufactor', 0, NULL, '2021-03-01 05:57:16', 'system', '2021-03-01 14:43:56', '1');
INSERT INTO `brace_asset_type` VALUES (107, '应急处置', '11', 0, 1, 0, NULL, 'icon iconfont iconSecurity_threats', 0, NULL, '2021-03-01 05:57:16', 'admin', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (108, 'WEB站点', 'asset_web_site', 107, 1, 0, NULL, 'icon iconfont iconinternet', 0, NULL, '2021-03-01 05:57:16', 'admin', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (109, 'IPTV', 'asset_iptv', 107, 1, 0, NULL, 'icon iconfont iconLoophole', 0, NULL, '2021-03-01 05:57:16', 'admin', '2021-03-01 05:57:16', '-1');
INSERT INTO `brace_asset_type` VALUES (112, 'Web资产', 'asset_webbusiness', 7, 1, 1, NULL, 'icon iconfont iconhost', 0, 'admin', '2021-03-01 05:57:15', 'admin', '2022-04-12 10:59:02', '0');
INSERT INTO `brace_asset_type` VALUES (114, 'PostgreSQL数据库', 'asset_postgresql', 3, 1, 1, NULL, 'icon iconfont iconhost', 0, 'admin', '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (119, '业务系统', 'asset_ywxt', 10, 1, 1, NULL, 'icon iconfont iconhost', 1, 'admin', '2021-03-01 05:57:15', 'system', '2021-03-01 05:57:15', '-1');
INSERT INTO `brace_asset_type` VALUES (124, 'test组织机构', 'asset_aaaa', 2, 1, 1, '12313', 'icon iconfont iconhost', 1, 'admin', '2021-03-01 05:57:15', 'admin', '2022-01-10 17:06:08', '1');
INSERT INTO `brace_asset_type` VALUES (125, 'test组织机构', 'asset_aaaa', 2, 1, 1, 'sf', 'icon iconfont iconhost', 1, 'admin', '2021-03-01 05:57:15', 'admin', '2022-01-10 17:06:08', '1');
INSERT INTO `brace_asset_type` VALUES (126, 'test组织机构', 'asset_aaaa', 2, 1, 1, NULL, 'icon iconfont iconhost', 0, 'admin', '2021-03-01 05:57:15', 'admin', '2022-01-10 17:06:08', '1');
INSERT INTO `brace_asset_type` VALUES (127, '测试222', 'asset_test_t', 2, 1, 1, NULL, 'icon iconfont iconhost', 0, 'admin', '2021-03-01 05:57:15', 'admin', '2022-01-10 17:06:08', '1');
INSERT INTO `brace_asset_type` VALUES (128, '测试333', 'asset_test_ee', 2, 1, 1, NULL, 'icon iconfont iconascription', 0, 'admin', '2021-03-01 05:57:15', 'admin', '2022-01-10 17:06:08', '1');
INSERT INTO `brace_asset_type` VALUES (129, 'test组织机构', 'asset_a', 1, 1, 1, 'dsf', 'icon iconfont iconhost', 1, 'admin', '2021-03-01 05:57:15', 'system', '2021-03-03 10:51:08', '2');
INSERT INTO `brace_asset_type` VALUES (130, 'test组织机构', 'asset_aaaa', 1, 1, 1, NULL, 'icon iconfont iconhost', 1, 'admin', '2021-03-01 05:57:15', 'system', '2021-03-03 10:51:08', '2');
INSERT INTO `brace_asset_type` VALUES (131, '测试44', 'asset_test_aa', 2, 1, 1, NULL, 'icon iconfont iconhost', 0, 'admin', '2021-03-01 05:57:15', 'admin', '2022-01-10 17:06:08', '1');
INSERT INTO `brace_asset_type` VALUES (132, 'ceshi7788', '12', 0, 1, 1, NULL, 'icon iconfont iconhost', 1, 'admin', '2022-04-13 15:18:44', '', '2022-04-13 07:18:44', '0');

-- ----------------------------
-- Table structure for brace_asset_version
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_asset_version`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '版本名称',
  `export_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '版本名称(模板导出专用)',
  `major` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '主版本',
  `minor` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '小版本',
  `model_id` bigint(20) UNSIGNED NOT NULL COMMENT '型号',
  `status` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '状态',
  `remarks` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `icon` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型图标',
  `is_status` tinyint(4) NULL DEFAULT 0 COMMENT '逻辑删除状态0, 1',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `version_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '版本编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1516989994986303490 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '版本编码' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of brace_asset_version
-- ----------------------------
INSERT INTO `brace_asset_version` VALUES (1, 'V200R011C10SPC600', 'v_V200R011C10SPC600', 'V200R011C10SPC600', 'V200R011C10SPC600', 1, 1, NULL, NULL, 0, 'system', '2021-03-04 02:55:47', 'admin', '2022-05-19 12:23:45', '9', NULL);
INSERT INTO `brace_asset_version` VALUES (2, 'CentOS', 'v_CentOS', 'V21.x', 'V21.x', 2, 1, NULL, NULL, 0, 'system', '2021-03-04 02:55:47', 'admin', '2022-05-19 12:23:45', '2', NULL);
INSERT INTO `brace_asset_version` VALUES (10101, 'Solaris9', 'v_Solaris9', '', '', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'solaris9');
INSERT INTO `brace_asset_version` VALUES (10102, 'Solaris10', 'v_Solaris10', '', '', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'solaris10');
INSERT INTO `brace_asset_version` VALUES (10103, 'Solaris7', 'v_Solaris7', '', '', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'solaris7');
INSERT INTO `brace_asset_version` VALUES (10104, 'Solaris8', 'v_Solaris8', '', '', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'solaris8');
INSERT INTO `brace_asset_version` VALUES (10105, 'Solaris11', 'v_Solaris11', '', '', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:45', '0', 'solaris11');
INSERT INTO `brace_asset_version` VALUES (10106, 'Solaris11.2', 'v_Solaris11.2', '', '', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:45', '0', 'solaris11.2');
INSERT INTO `brace_asset_version` VALUES (10201, 'HP_UX', 'v_HP_UX', '', '', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'hpunix');
INSERT INTO `brace_asset_version` VALUES (10202, 'HP-UX11.23', 'v_HP-UX11.23', '', '', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'HP-UX11.23');
INSERT INTO `brace_asset_version` VALUES (10204, 'HP-UX11.11_trust', 'v_HP-UX11.11_trust', '', '', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'HP-UX11.11_trust');
INSERT INTO `brace_asset_version` VALUES (10205, 'HP-UX11.23_trust', 'v_HP-UX11.23_trust', '', '', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'HP-UX11.23_trust');
INSERT INTO `brace_asset_version` VALUES (10206, 'HP-UX11.31_trust', 'v_HP-UX11.31_trust', '', '', 10021, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'HP-UX11.31_trust');
INSERT INTO `brace_asset_version` VALUES (10207, 'Vertica7.0', 'v_Vertica7.0', '', '', 10022, 0, 'Vertica数据库7.0版本', NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Vertica7.0');
INSERT INTO `brace_asset_version` VALUES (10208, 'Greenplum4.3', 'v_Greenplum4.3', '', '', 10023, 0, 'Greenplum数据库4.3版本', NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Greenplum4.3');
INSERT INTO `brace_asset_version` VALUES (10209, 'VerticaStoredProcedure', 'v_VerticaStoredProcedure', '', '', 10022, 0, 'Vertica数据库存储过程版本', NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'VerticaStoredProcedure');
INSERT INTO `brace_asset_version` VALUES (10301, 'Windows2000', 'v_Windows2000', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Windows2000');
INSERT INTO `brace_asset_version` VALUES (10302, 'Windows2003', 'v_Windows2003', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Windows2003');
INSERT INTO `brace_asset_version` VALUES (10303, 'Windows2008', 'v_Windows2008', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Windows2008');
INSERT INTO `brace_asset_version` VALUES (10304, 'Windows2003-en', 'v_Windows2003-en', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Windows2003-en');
INSERT INTO `brace_asset_version` VALUES (10305, 'Windows2008-en', 'v_Windows2008-en', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Windows2008-en');
INSERT INTO `brace_asset_version` VALUES (10306, 'Windows2000-en', 'v_Windows2000-en', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:45', '0', 'Windows2000-en');
INSERT INTO `brace_asset_version` VALUES (10308, 'windows2012', 'v_windows2012', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'windows2012');
INSERT INTO `brace_asset_version` VALUES (10309, 'windows2012-en', 'v_windows2012-en', '', '', 10031, 0, 'windows2012英文', NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'windows2012-en');
INSERT INTO `brace_asset_version` VALUES (10401, 'Oracle8i', 'v_Oracle8i', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'Oracle8i');
INSERT INTO `brace_asset_version` VALUES (10402, 'Oracle9i', 'v_Oracle9i', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'Oracle9i');
INSERT INTO `brace_asset_version` VALUES (10403, 'Oracle10g', 'v_Oracle10g', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'Oracle10g');
INSERT INTO `brace_asset_version` VALUES (10404, 'Oracle11g', 'v_Oracle11g', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'Oracle11g');
INSERT INTO `brace_asset_version` VALUES (10405, 'Oracle12c', 'v_Oracle12c', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'Oracle12c');
INSERT INTO `brace_asset_version` VALUES (10501, 'DB2', 'v_DB2', '', '', 10102, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'DB2');
INSERT INTO `brace_asset_version` VALUES (10601, '2611', 'v_2611', '', '', 10201, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '2611');
INSERT INTO `brace_asset_version` VALUES (10602, '2621', 'v_2621', '', '', 10201, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '2621');
INSERT INTO `brace_asset_version` VALUES (10603, '2621XM', 'v_2621XM', '', '', 10201, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '2621XM');
INSERT INTO `brace_asset_version` VALUES (10611, '2821', 'v_2821', '', '', 10202, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '2821');
INSERT INTO `brace_asset_version` VALUES (10621, '3640', 'v_3640', '', '', 10203, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '3640');
INSERT INTO `brace_asset_version` VALUES (10631, '3745', 'v_3745', '', '', 10204, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '3745');
INSERT INTO `brace_asset_version` VALUES (10651, '7206', 'v_7206', '', '', 10206, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '7206');
INSERT INTO `brace_asset_version` VALUES (10661, '7340', 'v_7340', '', '', 10207, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', '7340');
INSERT INTO `brace_asset_version` VALUES (10701, 'R2630', 'v_R2630', '', '', 10301, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'R2630');
INSERT INTO `brace_asset_version` VALUES (10702, 'R2631', 'v_R2631', '', '', 10301, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'R2631');
INSERT INTO `brace_asset_version` VALUES (10703, 'R3680', 'v_R3680', '', '', 10302, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:46', '0', 'R3680');
INSERT INTO `brace_asset_version` VALUES (10704, 'R3680E', 'v_R3680E', '', '', 10302, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:46', '0', 'R3680E');
INSERT INTO `brace_asset_version` VALUES (10705, 'AR2880', 'v_AR2880', '', '', 10304, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'AR2880');
INSERT INTO `brace_asset_version` VALUES (10706, 'AR4620', 'v_AR4620', '', '', 10305, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:46', '0', 'AR4620');
INSERT INTO `brace_asset_version` VALUES (10707, 'AR4640', 'v_AR4640', '', '', 10305, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:46', '0', 'AR4640');
INSERT INTO `brace_asset_version` VALUES (10708, 'AR4680', 'v_AR4680', '', '', 10305, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:46', '0', 'AR4680');
INSERT INTO `brace_asset_version` VALUES (10709, 'NE40-4', 'v_NE40-4', '', '', 10306, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', 'NE40-4');
INSERT INTO `brace_asset_version` VALUES (10710, 'NE40E-8', 'v_NE40E-8', '', '', 10306, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', 'NE40E-8');
INSERT INTO `brace_asset_version` VALUES (10801, '2950', 'v_2950', '', '', 10401, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', '2950');
INSERT INTO `brace_asset_version` VALUES (10811, '3560', 'v_3560', '', '', 10402, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '3560');
INSERT INTO `brace_asset_version` VALUES (10821, '3750', 'v_3750', '', '', 10403, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', '3750');
INSERT INTO `brace_asset_version` VALUES (10831, '4006', 'v_4006', '', '', 10404, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', '4006');
INSERT INTO `brace_asset_version` VALUES (10841, '4507', 'v_4507', '', '', 10405, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', '4507');
INSERT INTO `brace_asset_version` VALUES (10851, '6509', 'v_6509', '', '', 10406, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', '6509');
INSERT INTO `brace_asset_version` VALUES (10852, '6513', 'v_6513', '', '', 10406, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', '6513');
INSERT INTO `brace_asset_version` VALUES (10883, 'AIIAP2.0', 'v_AIIAP2.0', '', '', 10801, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', 'IAP');
INSERT INTO `brace_asset_version` VALUES (10890, 'Teredata', 'v_Teredata', '', '', 10103, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:47', '0', 'Teredata');
INSERT INTO `brace_asset_version` VALUES (10901, '3026', 'v_3026', '', '', 10501, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '3026');
INSERT INTO `brace_asset_version` VALUES (10911, '3526', 'v_3526', '', '', 10502, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '3526');
INSERT INTO `brace_asset_version` VALUES (10912, '3528', 'v_3528', '', '', 10502, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '3528');
INSERT INTO `brace_asset_version` VALUES (10913, '3552', 'v_3552', '', '', 10502, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '3552');
INSERT INTO `brace_asset_version` VALUES (10921, '5624', 'v_5624', '', '', 10503, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '5624');
INSERT INTO `brace_asset_version` VALUES (10931, '6503', 'v_6503', '', '', 10504, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '6503');
INSERT INTO `brace_asset_version` VALUES (10941, '8505', 'v_8505', '', '', 10505, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '8505');
INSERT INTO `brace_asset_version` VALUES (10942, '8508', 'v_8508', '', '', 10505, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '8508');
INSERT INTO `brace_asset_version` VALUES (10943, '8512', 'v_8512', '', '', 10505, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '8512');
INSERT INTO `brace_asset_version` VALUES (10951, '9306', 'v_9306', '', '', 10506, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', '9306');
INSERT INTO `brace_asset_version` VALUES (10952, 'S9312', 'v_S9312', '', '', 10506, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:47', '0', 'S9312');
INSERT INTO `brace_asset_version` VALUES (10961, 'V100R003C00SPC200', 'v_V100R003C00SPC200', '', '', 10507, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'V100R003C00SPC200');
INSERT INTO `brace_asset_version` VALUES (11001, 'PIX501', 'v_PIX501', '', '', 10601, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'PIX501');
INSERT INTO `brace_asset_version` VALUES (11002, 'PIX515E', 'v_PIX515E', '', '', 10601, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'PIX515E');
INSERT INTO `brace_asset_version` VALUES (11003, 'PIX520', 'v_PIX520', '', '', 10601, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'PIX520');
INSERT INTO `brace_asset_version` VALUES (11004, 'PIX525', 'v_PIX525', '', '', 10601, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'PIX525');
INSERT INTO `brace_asset_version` VALUES (11005, 'PIX535', 'v_PIX535', '', '', 10601, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'PIX535');
INSERT INTO `brace_asset_version` VALUES (11010, '7000', 'v_7000', '', '', 10602, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', '7000');
INSERT INTO `brace_asset_version` VALUES (11101, 'E200', 'v_E200', '', '', 10701, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'E200');
INSERT INTO `brace_asset_version` VALUES (11102, 'E300', 'v_E300', '', '', 10701, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'E300');
INSERT INTO `brace_asset_version` VALUES (11103, 'E500', 'v_E500', '', '', 10701, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'E500');
INSERT INTO `brace_asset_version` VALUES (11104, 'E1000', 'v_E1000', '', '', 10701, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'E1000');
INSERT INTO `brace_asset_version` VALUES (11105, 'E8080', 'v_E8080', '', '', 10701, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'E8080');
INSERT INTO `brace_asset_version` VALUES (11106, 'E8000', 'v_E8000', '', '', 10701, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'E8000');
INSERT INTO `brace_asset_version` VALUES (11201, 'AIUAP1.0', 'v_AIUAP1.0', '', '', 10801, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'AIUAPCOMMON');
INSERT INTO `brace_asset_version` VALUES (11321, 'NGBASS', 'v_NGBASS', '', '', 11001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:48', '0', 'HANGBASS');
INSERT INTO `brace_asset_version` VALUES (11401, 'NGBOSS', 'v_NGBOSS', '', '', 11101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'HANGBOSS');
INSERT INTO `brace_asset_version` VALUES (11521, 'NGBOMC', 'v_NGBOMC', '', '', 11501, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'HANGBOMC');
INSERT INTO `brace_asset_version` VALUES (11602, 'RedHatLinux4', 'v_RedHatLinux4', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'linuxas4');
INSERT INTO `brace_asset_version` VALUES (11603, 'Linux9', 'v_Linux9', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'Linux9');
INSERT INTO `brace_asset_version` VALUES (11604, 'RedHatLinux3', 'v_RedHatLinux3', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:48', '0', 'linuxAS3');
INSERT INTO `brace_asset_version` VALUES (11605, 'RedHatLinux5.1', 'v_RedHatLinux5.1', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS5.1');
INSERT INTO `brace_asset_version` VALUES (11606, 'RedHatLinux5.3', 'v_RedHatLinux5.3', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS5.3');
INSERT INTO `brace_asset_version` VALUES (11607, 'RedHatLinux5.4', 'v_RedHatLinux5.4', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS5.4');
INSERT INTO `brace_asset_version` VALUES (11608, 'RedHatLinux5.5', 'v_RedHatLinux5.5', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS5.5');
INSERT INTO `brace_asset_version` VALUES (11609, 'RedHatLinux5.7', 'v_RedHatLinux5.7', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS5.7');
INSERT INTO `brace_asset_version` VALUES (11610, 'RedHatLinux6', 'v_RedHatLinux6', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS6');
INSERT INTO `brace_asset_version` VALUES (11611, 'RedHatLinux6.1', 'v_RedHatLinux6.1', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS6.1');
INSERT INTO `brace_asset_version` VALUES (11612, 'RedHatLinux6.2', 'v_RedHatLinux6.2', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS6.2');
INSERT INTO `brace_asset_version` VALUES (11613, 'RedHatLinux6.5', 'v_RedHatLinux6.5', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS6.5');
INSERT INTO `brace_asset_version` VALUES (11614, 'RedHatLinux7.1', 'v_RedHatLinux7.1', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:49', '0', 'linuxAS7.1');
INSERT INTO `brace_asset_version` VALUES (11616, 'RedHatLinux7.3', 'v_RedHatLinux7.3', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'linux9');
INSERT INTO `brace_asset_version` VALUES (11618, '分流器', 'v_分流器', '', '', 600007, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'Shunt');
INSERT INTO `brace_asset_version` VALUES (1330795267324390000, '1', 'v_1', '', '', 14001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', NULL);
INSERT INTO `brace_asset_version` VALUES (1330795669604280000, '2247', 'v_2247', '', '', 10205, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', NULL);
INSERT INTO `brace_asset_version` VALUES (1330796145540340000, 'V1', 'v_V1', '', '', 1330796108047460000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', NULL);
INSERT INTO `brace_asset_version` VALUES (1330800772075760000, '网络设备V1.0', 'v_网络设备V1.0', '', '', 1330800616689380000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'cgjNetDevice1');
INSERT INTO `brace_asset_version` VALUES (1330800801633030000, '数据库V1.0', 'v_数据库V1.0', '', '', 1330800522430790000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'cgjDatabase1');
INSERT INTO `brace_asset_version` VALUES (1330800835904680000, '网元设备V1.0', 'v_网元设备V1.0', '', '', 1330800572481420000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'cgjNetUnit1');
INSERT INTO `brace_asset_version` VALUES (1330800913507700000, '应用系统V1.0', 'v_应用系统V1.0', '', '', 1330800655239230000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'cgjApp1');
INSERT INTO `brace_asset_version` VALUES (1330800950669230000, '安全设备V1.0', 'v_安全设备V1.0', '', '', 1330800727272210000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'cgjSafety1');
INSERT INTO `brace_asset_version` VALUES (1331919882358200000, 'v2.0', 'v_v2.0', '', '', 1330796108047460000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:49', '0', '1');
INSERT INTO `brace_asset_version` VALUES (1332232280783710000, 'v1.0', 'v_v1.0', '', '', 1330807660911690000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:49', '0', 'v1');
INSERT INTO `brace_asset_version` VALUES (1339399291126550000, 'SqlServer', 'v_SqlServer', '', '', 160466, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'SqlServer');
INSERT INTO `brace_asset_version` VALUES (1339408075462930000, 'AP', 'v_AP', '', '', 1339407948815920000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'AP');
INSERT INTO `brace_asset_version` VALUES (1339408133675680000, 'CP', 'v_CP', '', '', 1339407948815920000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'CP');
INSERT INTO `brace_asset_version` VALUES (1339408251179110000, 'AP2', 'v_AP2', '', '', 1339408181629160000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'AP');
INSERT INTO `brace_asset_version` VALUES (1339408349111910000, 'SGSN_R5', 'v_SGSN_R5', '', '', 1339408310281040000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'SGSN_R5');
INSERT INTO `brace_asset_version` VALUES (1339409064676110000, '防火墙V1.0', 'v_防火墙V1.0', '', '', 1339408962339290000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1339409327747050000, '2008', 'v_2008', '', '', 1339409260080340000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', '2008mfb');
INSERT INTO `brace_asset_version` VALUES (1339409327747050011, 'AC', 'v_AC', '', '', 1339409167998590011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1339410994219530000, 'S3600_V605', 'v_S3600_V605', '', '', 1339410877261360000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'S3600 V605');
INSERT INTO `brace_asset_version` VALUES (1339411370394070000, 'S9306', 'v_S9306', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'S9306');
INSERT INTO `brace_asset_version` VALUES (1339411868077570000, 'S5648', 'v_S5648', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'S5648');
INSERT INTO `brace_asset_version` VALUES (1339412609156550000, 'Sgsn', 'v_Sgsn', '', '', 1339412534640540000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'Sgsn');
INSERT INTO `brace_asset_version` VALUES (1339412776253430000, 'Quidway-NE20-8', 'v_Quidway-NE20-8', '', '', 1339412691570430000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'Quidway NE20-8');
INSERT INTO `brace_asset_version` VALUES (1339413739114630000, 'VRP3.3', 'v_VRP3.3', '', '', 1339412691570430000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'VRP3.3');
INSERT INTO `brace_asset_version` VALUES (1339413790129950000, 'VRP5', 'v_VRP5', '', '', 1339412691570430000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'VRP5');
INSERT INTO `brace_asset_version` VALUES (1339453495505450000, 'OSTA2.0', 'v_OSTA2.0', '', '', 1339453449766570000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'OSTA2.0');
INSERT INTO `brace_asset_version` VALUES (1339453635561650000, 'LSTP', 'v_LSTP', '', '', 1339453539126210000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'LSTP');
INSERT INTO `brace_asset_version` VALUES (1339453750582050000, 'Smu', 'v_Smu', '', '', 1339453711990260000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'Smu');
INSERT INTO `brace_asset_version` VALUES (1339453784857900000, 'SMU(V9R6)', 'v_SMU(V9R6)', '', '', 1339453711990260000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'SMU(V9R6)');
INSERT INTO `brace_asset_version` VALUES (1339489670104270000, 'aix4.0', 'v_aix4.0', '', '', 1339488465439560000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:50', '0', 'aix4.0');
INSERT INTO `brace_asset_version` VALUES (1339492336450800000, 'Informix', 'v_Informix', '', '', 1339492068363480000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'Informix');
INSERT INTO `brace_asset_version` VALUES (1339492617553060000, 'JunOS', 'v_JunOS', '', '', 1339492581326860000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'JunOS');
INSERT INTO `brace_asset_version` VALUES (1339492654966250000, 'netscreen', 'v_netscreen', '', '', 1339492581326860000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'netscreen');
INSERT INTO `brace_asset_version` VALUES (1339492739322090000, 'M10I', 'v_M10I', '', '', 1339492711207670000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'M10I');
INSERT INTO `brace_asset_version` VALUES (1339493046185760000, 'Windows_ad', 'v_Windows_ad', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'Windows_ad');
INSERT INTO `brace_asset_version` VALUES (1339493308451400000, 'Oracle', 'v_Oracle', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:50', '0', 'Oracle');
INSERT INTO `brace_asset_version` VALUES (1339495187512170000, 'linux', 'v_linux', '', '', 1339495148060550000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'linux');
INSERT INTO `brace_asset_version` VALUES (1339495294202680000, 'solaris', 'v_solaris', '', '', 10011, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'solaris');
INSERT INTO `brace_asset_version` VALUES (1339495398141730000, 'Sybase', 'v_Sybase', '', '', 160465, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'Sybase');
INSERT INTO `brace_asset_version` VALUES (1339495734235500000, 'Firewall_v1.0', 'v_Firewall_v1.0', '', '', 1339495643105860000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1339495903278540000, 'M6000', 'v_M6000', '', '', 1339495868058970000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'M6000');
INSERT INTO `brace_asset_version` VALUES (1339495997402910000, '3906', 'v_3906', '', '', 1339495956579750000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', '3906');
INSERT INTO `brace_asset_version` VALUES (1339497049066040000, 'ZXR_10', 'v_ZXR_10', '', '', 1339495956579750000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'ZXR 10');
INSERT INTO `brace_asset_version` VALUES (1339497154657640000, 'ZXR_10T40G', 'v_ZXR_10T40G', '', '', 1339495956579750000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'ZXR 10T40G');
INSERT INTO `brace_asset_version` VALUES (1340202688721710000, 'AIX5.0', 'v_AIX5.0', '', '', 1339488465439560000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', 'aix5.0');
INSERT INTO `brace_asset_version` VALUES (1342018517528540000, 'Aix5.1', 'v_Aix5.1', '', '', 1342018364285450000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:04', 'admin', '2022-05-19 12:23:51', '0', '10002');
INSERT INTO `brace_asset_version` VALUES (1380090427893587969, 'EulerOS-release-2.0', 'v_EulerOS-release-2.0', '', '', 1380090080366141442, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:51', '0', 'EulerOS-release-2.0');
INSERT INTO `brace_asset_version` VALUES (1380091091726082049, 'CGSL-release-5.04', 'v_CGSL-release-5.04', '', '', 1380090637038362625, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:51', '0', 'CGSL-release-5.04');
INSERT INTO `brace_asset_version` VALUES (1380136882592243713, '6w100', 'v_6w100', '', '', 15001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', '6w100');
INSERT INTO `brace_asset_version` VALUES (1424635639613153282, '7', 'v_7', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', '7');
INSERT INTO `brace_asset_version` VALUES (1426081983397572610, 'CentOS6', 'v_CentOS6', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'CentOS6');
INSERT INTO `brace_asset_version` VALUES (1435589459264425986, 'MySql', 'v_MySql', '', '', 1339493240243630000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'MySql');
INSERT INTO `brace_asset_version` VALUES (1436175452325576705, 'WLANAC', 'v_WLANAC', '', '', 1436175452321501184, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:51', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011731708067841, 'RNC', 'v_RNC', '', '', 1438011730583244800, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'RNC');
INSERT INTO `brace_asset_version` VALUES (1438011733205434370, '0sp4', 'v_0sp4', '', '', 1438011732823003136, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', '0sp4');
INSERT INTO `brace_asset_version` VALUES (1438011733985574913, 'CDS', 'v_CDS', '', '', 1438011733695418368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'CDS');
INSERT INTO `brace_asset_version` VALUES (1438011735424221185, 'NXOS', 'v_NXOS', '', '', 1438011735184396288, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'NXOS');
INSERT INTO `brace_asset_version` VALUES (1438011736854478849, 'Greenplum', 'v_Greenplum', '', '', 1438011736702734336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'Greenplum');
INSERT INTO `brace_asset_version` VALUES (1438011737320046593, 'DNS9816', 'v_DNS9816', '', '', 1438011737130553344, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'DNS9816');
INSERT INTO `brace_asset_version` VALUES (1438011737903054850, 'RNC', 'v_RNC', '', '', 1438011737549983744, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'RNC');
INSERT INTO `brace_asset_version` VALUES (1438011739463335937, 'M6000', 'v_M6000', '', '', 1438011739202539520, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'M6000');
INSERT INTO `brace_asset_version` VALUES (1438011740318973954, '4.2', 'v_4.2', '', '', 1438011739999457280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', '4.2');
INSERT INTO `brace_asset_version` VALUES (1438011741623402498, 'ASA', 'v_ASA', '', '', 1438011741345828864, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:51', '0', 'ASA');
INSERT INTO `brace_asset_version` VALUES (1438011742797807617, 'GPRS-DNS', 'v_GPRS-DNS', '', '', 1438011742671228928, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'GPRS-DNS');
INSERT INTO `brace_asset_version` VALUES (1438011743846383618, 'AR46-80', 'v_AR46-80', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'AR46-80');
INSERT INTO `brace_asset_version` VALUES (1438011744496500738, 'AC', 'v_AC', '', '', 1438011744197955584, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011745083703298, 'XN-OTN', 'v_XN-OTN', '', '', 1438011744898404352, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'XN-OTN');
INSERT INTO `brace_asset_version` VALUES (1438011745607991297, 'AC', 'v_AC', '', '', 1438011745414303744, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011746132279297, 'S5', 'v_S5', '', '', 1438011745980534784, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'S5');
INSERT INTO `brace_asset_version` VALUES (1438011746715287553, 'Firewall', 'v_Firewall', '', '', 1438011746513211392, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011747226992642, 'BSC', 'v_BSC', '', '', 1438011747033305088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'BSC');
INSERT INTO `brace_asset_version` VALUES (1438011747814195201, 'MGW', 'v_MGW', '', '', 1438011747670839296, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'MGW');
INSERT INTO `brace_asset_version` VALUES (1438011748275568642, 'AC', 'v_AC', '', '', 1438011748153184256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011749181538305, 'Wm2004', 'v_Wm2004', '', '', 1438011749063348224, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'Wm2004');
INSERT INTO `brace_asset_version` VALUES (1438011749638717442, 'Switch', 'v_Switch', '', '', 1438011735184396288, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011750091702273, 'HSS', 'v_HSS', '', '', 1438011749952540672, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:02', 'admin', '2022-05-19 12:23:52', '0', 'HSS');
INSERT INTO `brace_asset_version` VALUES (1438011750544687105, 'S3528', 'v_S3528', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'S3528');
INSERT INTO `brace_asset_version` VALUES (1438011751136083969, 'Ggsn', 'v_Ggsn', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'Ggsn');
INSERT INTO `brace_asset_version` VALUES (1438011751656177666, 'Route', 'v_Route', '', '', 1438011751487655936, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011752318877698, '36changdu', 'v_36changdu', '', '', 1438011751970000896, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', '36changdu');
INSERT INTO `brace_asset_version` VALUES (1438011753296150529, 'LMT-Enhanced', 'v_LMT-Enhanced', '', '', 1438011752943079424, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'LMT-Enhanced');
INSERT INTO `brace_asset_version` VALUES (1438011754143399938, 'WLANAC', 'v_WLANAC', '', '', 1438011753886797824, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011754734796802, 'MSS', 'v_MSS', '', '', 1438011754587246592, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'MSS');
INSERT INTO `brace_asset_version` VALUES (1438011756030836738, 'Firewall', 'v_Firewall', '', '', 1438011755606462464, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011757792444417, 'XN', 'v_XN', '', '', 1438011757472927744, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'XN');
INSERT INTO `brace_asset_version` VALUES (1438011759361114114, 'MX400-III', 'v_MX400-III', '', '', 1438011759029014528, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'MX400-III');
INSERT INTO `brace_asset_version` VALUES (1438011759881207809, 'enter-access', 'v_enter-access', '', '', 1438011759758823424, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'enter-access');
INSERT INTO `brace_asset_version` VALUES (1438011760338386946, 'S3552', 'v_S3552', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:52', '0', 'S3552');
INSERT INTO `brace_asset_version` VALUES (1438011761252745217, 'SDH', 'v_SDH', '', '', 1438011761096806400, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'SDH');
INSERT INTO `brace_asset_version` VALUES (1438011761642815490, 'GGSN', 'v_GGSN', '', '', 1438011761537208320, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'GGSN');
INSERT INTO `brace_asset_version` VALUES (1438011762171297793, '5100', 'v_5100', '', '', 1438011761948250112, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', '5100');
INSERT INTO `brace_asset_version` VALUES (1438011762561368066, 'Firewall', 'v_Firewall', '', '', 1438011762397040640, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011762955632642, 'Switch', 'v_Switch', '', '', 1339410877261360000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011763479920641, 'IMS-SBC', 'v_IMS-SBC', '', '', 1438011763286233088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'IMS-SBC');
INSERT INTO `brace_asset_version` VALUES (1438011763941294082, 'DPI', 'v_DPI', '', '', 1438011763781160960, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'DPI');
INSERT INTO `brace_asset_version` VALUES (1438011764452999169, 'GNF-OMC', 'v_GNF-OMC', '', '', 1438011764196397056, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'GNF-OMC');
INSERT INTO `brace_asset_version` VALUES (1438011765287665666, 'WLANAC', 'v_WLANAC', '', '', 1438011759029014528, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011765807759361, 'SAU-WarnWs', 'v_SAU-WarnWs', '', '', 1438011765635043328, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'SAU-WarnWs');
INSERT INTO `brace_asset_version` VALUES (1438011766462070711, 'SAEGW', 'v_SAEGW', '', '', 1438011750858510311, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'SAEGW');
INSERT INTO `brace_asset_version` VALUES (1438011766462070785, 'SAEGW', 'v_SAEGW', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'SAEGW');
INSERT INTO `brace_asset_version` VALUES (1438011766982164481, 'RNC', 'v_RNC', '', '', 1438011766796865536, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'RNC');
INSERT INTO `brace_asset_version` VALUES (1438011767577755649, 'Switch', 'v_Switch', '', '', 1438011767396651008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011768034934786, 'ISBG', 'v_ISBG', '', '', 1438011767954493440, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'ISBG');
INSERT INTO `brace_asset_version` VALUES (1438011768622137345, 'Firewall', 'v_Firewall', '', '', 1438011768394895360, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011769012207618, 'TMP', 'v_TMP', '', '', 1438011768885628928, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'TMP');
INSERT INTO `brace_asset_version` VALUES (1438011769465192449, 'ME60', 'v_ME60', '', '', 1438011769292476416, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'ME60');
INSERT INTO `brace_asset_version` VALUES (1438011769985286145, '2.3.2.0', 'v_2.3.2.0', '', '', 1438011769724489728, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', '2.3.2.0');
INSERT INTO `brace_asset_version` VALUES (1438011770438270977, 'TMC', 'v_TMC', '', '', 1438011770307497984, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:53', '0', 'TMC');
INSERT INTO `brace_asset_version` VALUES (1438011770962558978, 'PON', 'v_PON', '', '', 1438011770747899904, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'PON');
INSERT INTO `brace_asset_version` VALUES (1438011771348434945, 'WLANAC', 'v_WLANAC', '', '', 1438011771213467648, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011771868528641, 'Solaris', 'v_Solaris', '', '', 1438011771628703744, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Solaris');
INSERT INTO `brace_asset_version` VALUES (1438011772262793217, 'OMC', 'v_OMC', '', '', 1438011772199129088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'OMC');
INSERT INTO `brace_asset_version` VALUES (1438011772719972353, 'Route', 'v_Route', '', '', 1438011772597587968, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011773634330626, 'SGSN', 'v_SGSN', '', '', 1438011773495169024, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'SGSN');
INSERT INTO `brace_asset_version` VALUES (1438011774087315458, 'M2000', 'v_M2000', '', '', 1438011773960736768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'M2000');
INSERT INTO `brace_asset_version` VALUES (1438011774477385730, 'Postgresql', 'v_Postgresql', '', '', 160470, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Postgresql');
INSERT INTO `brace_asset_version` VALUES (1438011775131697154, 'S2403', 'v_S2403', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'S2403');
INSERT INTO `brace_asset_version` VALUES (1438011775525961730, 'FIREWALL', 'v_FIREWALL', '', '', 1438011775390994432, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'FIREWALL');
INSERT INTO `brace_asset_version` VALUES (1438011775983140866, 'WLANAC', 'v_WLANAC', '', '', 1438011775802036224, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011776507428866, 'S2406', 'v_S2406', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'S2406');
INSERT INTO `brace_asset_version` VALUES (1438011776960413697, 'Hlr', 'v_Hlr', '', '', 1339453711990260000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Hlr');
INSERT INTO `brace_asset_version` VALUES (1438011777941880833, 'Zte 3G', 'v_Zte 3G', '', '', 1438011777802719232, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Zte 3G');
INSERT INTO `brace_asset_version` VALUES (1438011778793324545, 'WAF', 'v_WAF', '', '', 1438011778670940160, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'WAF');
INSERT INTO `brace_asset_version` VALUES (1438011779187589122, 'RBI', 'v_RBI', '', '', 1438011779123924992, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'RBI');
INSERT INTO `brace_asset_version` VALUES (1438011779837706242, 'Spatial', 'v_Spatial', '', '', 1438011779635630080, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Spatial');
INSERT INTO `brace_asset_version` VALUES (1438011780290691074, 'TDD-U31', 'v_TDD-U31', '', '', 1438011780084420608, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'TDD-U31');
INSERT INTO `brace_asset_version` VALUES (1438011780680761346, 'Firewall', 'v_Firewall', '', '', 1438011780608708608, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011781725143041, 'Shunt', 'v_Shunt', '', '', 1438011781581787136, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Shunt');
INSERT INTO `brace_asset_version` VALUES (1438011782178127874, 'HG', 'v_HG', '', '', 1438011757472927744, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'HG');
INSERT INTO `brace_asset_version` VALUES (1438011782635307010, '12V2', 'v_12V2', '', '', 1438011782529699840, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', '12V2');
INSERT INTO `brace_asset_version` VALUES (1438011783750991873, 'Sgsn', 'v_Sgsn', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'Sgsn');
INSERT INTO `brace_asset_version` VALUES (1438011784334000130, 'HuiJu', 'v_HuiJu', '', '', 1438011784136118272, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:54', '0', 'HuiJu');
INSERT INTO `brace_asset_version` VALUES (1438011784791179265, 'Mgw', 'v_Mgw', '', '', 1438011784702349312, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'Mgw');
INSERT INTO `brace_asset_version` VALUES (1438011785382576129, 'E200', 'v_E200', '', '', 1438011785125974016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'E200');
INSERT INTO `brace_asset_version` VALUES (1438011785839755265, '8808', 'v_8808', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', '8808');
INSERT INTO `brace_asset_version` VALUES (1438011786372431873, 'LTE-Nastar', 'v_LTE-Nastar', '', '', 1438011786250047488, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'LTE-Nastar');
INSERT INTO `brace_asset_version` VALUES (1438011786758307841, 'ATS-MRFP', 'v_ATS-MRFP', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'ATS-MRFP');
INSERT INTO `brace_asset_version` VALUES (1438011787274207233, 'Firewall', 'v_Firewall', '', '', 1438011787147628544, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011787727192066, 'AC', 'v_AC', '', '', 1438011787613196288, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011788121456641, '3.0.9', 'v_3.0.9', '', '', 1438011788053598208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', '3.0.9');
INSERT INTO `brace_asset_version` VALUES (1438011788645744642, 'IPS', 'v_IPS', '', '', 1438011788523360256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'IPS');
INSERT INTO `brace_asset_version` VALUES (1438011789035814913, 'FIREWALL', 'v_FIREWALL', '', '', 1438011788955373568, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'FIREWALL');
INSERT INTO `brace_asset_version` VALUES (1438011789690126337, 'Aster', 'v_Aster', '', '', 1438011789412552704, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'Aster');
INSERT INTO `brace_asset_version` VALUES (1438011790214414338, 'SGSN', 'v_SGSN', '', '', 1438011761537208320, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'SGSN');
INSERT INTO `brace_asset_version` VALUES (1438011790994554881, 'VRP1.7', 'v_VRP1.7', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'VRP1.7');
INSERT INTO `brace_asset_version` VALUES (1438011791388819458, 'CG', 'v_CG', '', '', 1438011791199326208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'CG');
INSERT INTO `brace_asset_version` VALUES (1438011791984410625, 'Newstart', 'v_Newstart', '', '', 1438011791690059776, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'Newstart');
INSERT INTO `brace_asset_version` VALUES (1438011792437395458, 'Solaris', 'v_Solaris', '', '', 1438011792226930688, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'Solaris');
INSERT INTO `brace_asset_version` VALUES (1438011792827465729, 'R8MSC', 'v_R8MSC', '', '', 1438011792734441472, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'R8MSC');
INSERT INTO `brace_asset_version` VALUES (1438011793225924610, 'HSS', 'v_HSS', '', '', 1438011793120317440, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'HSS');
INSERT INTO `brace_asset_version` VALUES (1438011793615994881, '2.0', 'v_2.0', '', '', 1438011793506193408, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', '2.0');
INSERT INTO `brace_asset_version` VALUES (1438011794064785410, 'HS', 'v_HS', '', '', 1438011793938206720, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'HS');
INSERT INTO `brace_asset_version` VALUES (1438011794651987970, 'RNC', 'v_RNC', '', '', 1438011794428940288, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'RNC');
INSERT INTO `brace_asset_version` VALUES (1438011795113361410, 'HLR-2', 'v_HLR-2', '', '', 1438011795020337152, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'HLR-2');
INSERT INTO `brace_asset_version` VALUES (1438011795570540545, 'S3500', 'v_S3500', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'S3500');
INSERT INTO `brace_asset_version` VALUES (1438011796094828545, 'Router', 'v_Router', '', '', 1438011795959861248, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'Router');
INSERT INTO `brace_asset_version` VALUES (1438011796484898817, 'MGCF', 'v_MGCF', '', '', 1438011796366708736, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'MGCF');
INSERT INTO `brace_asset_version` VALUES (1438011797067907074, '1.0', 'v_1.0', '', '', 1438011796857442304, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', '1.0');
INSERT INTO `brace_asset_version` VALUES (1438011797457977346, 'UPCF', 'v_UPCF', '', '', 1438011797285261312, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'UPCF');
INSERT INTO `brace_asset_version` VALUES (1438011798049374210, 'OTNM', 'v_OTNM', '', '', 1438011797847298048, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:55', '0', 'OTNM');
INSERT INTO `brace_asset_version` VALUES (1438011798506553345, 'EMA', 'v_EMA', '', '', 1438011798400946176, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'EMA');
INSERT INTO `brace_asset_version` VALUES (1438011799697735682, 'Firewall', 'v_Firewall', '', '', 1438011785125974016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011800213635074, 'T9008S', 'v_T9008S', '', '', 1438011800036724736, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'T9008S');
INSERT INTO `brace_asset_version` VALUES (1438011800540790786, 'CGSN', 'v_CGSN', '', '', 1438011773960736768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'CGSN');
INSERT INTO `brace_asset_version` VALUES (1438011801060884482, '2005', 'v_2005', '', '', 1438011800959471616, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', '2005');
INSERT INTO `brace_asset_version` VALUES (1438011802302398465, 'WH', 'v_WH', '', '', 1438011793938206720, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'WH');
INSERT INTO `brace_asset_version` VALUES (1438011802692468738, '2000', 'v_2000', '', '', 160466, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', '2000');
INSERT INTO `brace_asset_version` VALUES (1438011803220951042, 'SMAP', 'v_SMAP', '', '', 1438011803006291968, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'SMAP');
INSERT INTO `brace_asset_version` VALUES (1438011803741044738, 'GGSN', 'v_GGSN', '', '', 1438011803614466048, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'GGSN');
INSERT INTO `brace_asset_version` VALUES (1438011804068200449, 'Firewall', 'v_Firewall', '', '', 1438011804021313536, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011804521185281, 'G6', 'v_G6', '', '', 1438011804461715456, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'G6');
INSERT INTO `brace_asset_version` VALUES (1438011804974170113, 'CG', 'v_CG', '', '', 1438011773495169024, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'CG');
INSERT INTO `brace_asset_version` VALUES (1438011805435543553, 'V200r', 'v_V200r', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'V200r');
INSERT INTO `brace_asset_version` VALUES (1438011805834002434, 'RedHatLinux6', 'v_RedHatLinux6', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'RedHatLinux6');
INSERT INTO `brace_asset_version` VALUES (1438011806224072706, 'PCRF', 'v_PCRF', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'PCRF');
INSERT INTO `brace_asset_version` VALUES (1438011806622531586, 'Route', 'v_Route', '', '', 1438011806508535808, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011807012601857, 'SGSN', 'v_SGSN', '', '', 1438011806902800384, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'SGSN');
INSERT INTO `brace_asset_version` VALUES (1438011807406866433, 'Switch', 'v_Switch', '', '', 1438011807351590912, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011807935348737, 'PON', 'v_PON', '', '', 1438011807745855488, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'PON');
INSERT INTO `brace_asset_version` VALUES (1438011808392527874, 'AR28-31', 'v_AR28-31', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'AR28-31');
INSERT INTO `brace_asset_version` VALUES (1438011808778403841, 'Probe3000', 'v_Probe3000', '', '', 1438011808693768192, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Probe3000');
INSERT INTO `brace_asset_version` VALUES (1438011809243971585, 'CGW', 'v_CGW', '', '', 1438011809138364416, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'CGW');
INSERT INTO `brace_asset_version` VALUES (1438011810091220993, 'Eudemon', 'v_Eudemon', '', '', 1438011785125974016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Eudemon');
INSERT INTO `brace_asset_version` VALUES (1438011810422571009, 'Vrp1.7', 'v_Vrp1.7', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Vrp1.7');
INSERT INTO `brace_asset_version` VALUES (1438011810879750145, 'Ac', 'v_Ac', '', '', 1438011748153184256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Ac');
INSERT INTO `brace_asset_version` VALUES (1438011811274014721, 'Firewall', 'v_Firewall', '', '', 1339495956579750000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011811664084994, 'Switch', 'v_Switch', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011812117069826, 'BSC6000', 'v_BSC6000', '', '', 1438011812036628480, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'BSC6000');
INSERT INTO `brace_asset_version` VALUES (1438011812637163521, 'HSTP', 'v_HSTP', '', '', 1438011812539944960, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'HSTP');
INSERT INTO `brace_asset_version` VALUES (1438011813023039489, 'MSC', 'v_MSC', '', '', 1438011733695418368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'MSC');
INSERT INTO `brace_asset_version` VALUES (1438011813484412930, 'Route', 'v_Route', '', '', 1438011813341057024, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011813937397762, 'WLANAC', 'v_WLANAC', '', '', 1438011813894705152, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011814327468033, 'WLANAC', 'v_WLANAC', '', '', 1438011759758823424, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:56', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011814717538305, 'Router', 'v_Router', '', '', 1438011814637096960, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'Router');
INSERT INTO `brace_asset_version` VALUES (1438011815707394050, 'MGCF', 'v_MGCF', '', '', 1438011815593398272, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'MGCF');
INSERT INTO `brace_asset_version` VALUES (1438011816302985217, 'Firewall', 'v_Firewall', '', '', 1438011816121880576, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011816764358657, 'XG-SDH', 'v_XG-SDH', '', '', 1438011816545505280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'XG-SDH');
INSERT INTO `brace_asset_version` VALUES (1438011817351561218, 'VRP3.3', 'v_VRP3.3', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'VRP3.3');
INSERT INTO `brace_asset_version` VALUES (1438011817741631490, 'V2.0', 'v_V2.0', '', '', 1438011744197955584, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'V2.0');
INSERT INTO `brace_asset_version` VALUES (1438011818198810626, 'FW', 'v_FW', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'FW');
INSERT INTO `brace_asset_version` VALUES (1438011819113168897, 'V1.2', 'v_V1.2', '', '', 1438011818986590208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'V1.2');
INSERT INTO `brace_asset_version` VALUES (1438011819704565762, 'ES', 'v_ES', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'ES');
INSERT INTO `brace_asset_version` VALUES (1438011820220465153, '5G', 'v_5G', '', '', 1438011820030971904, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', '5G');
INSERT INTO `brace_asset_version` VALUES (1438011820807667713, 'BSC', 'v_BSC', '', '', 1438011820613980160, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'BSC');
INSERT INTO `brace_asset_version` VALUES (1438011821529088001, 'Switch', 'v_Switch', '', '', 1438011821180211200, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011822049181697, 'U31', 'v_U31', '', '', 1438011821947768832, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'U31');
INSERT INTO `brace_asset_version` VALUES (1438011823290695681, 'UNIX', 'v_UNIX', '', '', 1438011823155728384, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'UNIX');
INSERT INTO `brace_asset_version` VALUES (1438011823743680513, 'Route', 'v_Route', '', '', 1438011823596130304, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011824196665346, 'WLAN-AC', 'v_WLAN-AC', '', '', 1438011824116224000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'WLAN-AC');
INSERT INTO `brace_asset_version` VALUES (1438011824725147650, 'VRP5', 'v_VRP5', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'VRP5');
INSERT INTO `brace_asset_version` VALUES (1438011825178132482, '2017', 'v_2017', '', '', 160466, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', '2017');
INSERT INTO `brace_asset_version` VALUES (1438011826163793921, 'S3', 'v_S3', '', '', 1438011745980534784, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'S3');
INSERT INTO `brace_asset_version` VALUES (1438011826553864193, 'SAEGW', 'v_SAEGW', '', '', 1438011812539944960, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'SAEGW');
INSERT INTO `brace_asset_version` VALUES (1438011827145261057, 'Route', 'v_Route', '', '', 1438011826846715904, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011827472416769, 'M', 'v_M', '', '', 1438011759758823424, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'M');
INSERT INTO `brace_asset_version` VALUES (1438011827866681345, 'DRA', 'v_DRA', '', '', 1438011827710742528, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'DRA');
INSERT INTO `brace_asset_version` VALUES (1438011828776845313, 'Volte', 'v_Volte', '', '', 1438011828612517888, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'Volte');
INSERT INTO `brace_asset_version` VALUES (1438011829296939009, 'Me60', 'v_Me60', '', '', 1438011745414303744, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'Me60');
INSERT INTO `brace_asset_version` VALUES (1438011829754118145, 'VOLTEAP', 'v_VOLTEAP', '', '', 1438011829652705280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'VOLTEAP');
INSERT INTO `brace_asset_version` VALUES (1438011830408429569, 'OMC', 'v_OMC', '', '', 1438011830218936320, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'OMC');
INSERT INTO `brace_asset_version` VALUES (1438011830928523266, '4sp4', 'v_4sp4', '', '', 1438011732823003136, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', '4sp4');
INSERT INTO `brace_asset_version` VALUES (1438011831381508097, 'SBC', 'v_SBC', '', '', 1438011773960736768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'SBC');
INSERT INTO `brace_asset_version` VALUES (1438011831905796097, 'V5', 'v_V5', '', '', 1438011831787606016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'V5');
INSERT INTO `brace_asset_version` VALUES (1438011832430084097, 'DDOS', 'v_DDOS', '', '', 1438011832282533888, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'DDOS');
INSERT INTO `brace_asset_version` VALUES (1438011833021480962, 'IBCF', 'v_IBCF', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'IBCF');
INSERT INTO `brace_asset_version` VALUES (1438011833671598081, 'ARRAY', 'v_ARRAY', '', '', 1438011833482104832, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'ARRAY');
INSERT INTO `brace_asset_version` VALUES (1438011835819081730, 'YC', 'v_YC', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:57', '0', 'YC');
INSERT INTO `brace_asset_version` VALUES (1438011836737634306, '3800', 'v_3800', '', '', 1438011836602667008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', '3800');
INSERT INTO `brace_asset_version` VALUES (1438011837131898882, '3grnc', 'v_3grnc', '', '', 1438011837047263232, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', '3grnc');
INSERT INTO `brace_asset_version` VALUES (1438011837526163457, 'RNC', 'v_RNC', '', '', 1438011828612517888, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'RNC');
INSERT INTO `brace_asset_version` VALUES (1438011838054645761, 'S9312', 'v_S9312', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'S9312');
INSERT INTO `brace_asset_version` VALUES (1438011839283576833, 'ANM2000', 'v_ANM2000', '', '', 1438011793938206720, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'ANM2000');
INSERT INTO `brace_asset_version` VALUES (1438011839740755969, 'Switch', 'v_Switch', '', '', 1438011808693768192, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011840327958529, 'Sgsn', 'v_Sgsn', '', '', 1438011773960736768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Sgsn');
INSERT INTO `brace_asset_version` VALUES (1438011841045184514, 'VIG', 'v_VIG', '', '', 1438011840935383040, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'VIG');
INSERT INTO `brace_asset_version` VALUES (1438011842605465602, 'B', 'v_B', '', '', 1438011842445332480, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'B');
INSERT INTO `brace_asset_version` VALUES (1438011843066839041, 'Fw', 'v_Fw', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Fw');
INSERT INTO `brace_asset_version` VALUES (1438011843649847297, '5G', 'v_5G', '', '', 1438011843519074304, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', '5G');
INSERT INTO `brace_asset_version` VALUES (1438011844035723266, 'Euler', 'v_Euler', '', '', 1438011843963670528, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Euler');
INSERT INTO `brace_asset_version` VALUES (1438011844941692929, 'FIREWALL', 'v_FIREWALL', '', '', 1438011844827697152, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'FIREWALL');
INSERT INTO `brace_asset_version` VALUES (1438011845340151809, '4', 'v_4', '', '', 1438011739999457280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', '4');
INSERT INTO `brace_asset_version` VALUES (1438011846711689218, 'V100r', 'v_V100r', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'V100r');
INSERT INTO `brace_asset_version` VALUES (1438011847164674050, 'AC', 'v_AC', '', '', 1438011847017123840, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011848024506370, 'CP', 'v_CP', '', '', 1438011847843401728, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'CP');
INSERT INTO `brace_asset_version` VALUES (1438011849077276674, 'Dingzhi', 'v_Dingzhi', '', '', 1438011848904560640, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Dingzhi');
INSERT INTO `brace_asset_version` VALUES (1438011849463152642, 'huadan', 'v_huadan', '', '', 1438011849374322688, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'huadan');
INSERT INTO `brace_asset_version` VALUES (1438011849857417218, 'M', 'v_M', '', '', 1438011842445332480, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'M');
INSERT INTO `brace_asset_version` VALUES (1438011850843078658, 'EZ-PTN', 'v_EZ-PTN', '', '', 1438011850758443008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'EZ-PTN');
INSERT INTO `brace_asset_version` VALUES (1438011851228954626, 'UDG', 'v_UDG', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'UDG');
INSERT INTO `brace_asset_version` VALUES (1438011851681939457, 'XN-SDH', 'v_XN-SDH', '', '', 1438011851542777856, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'XN-SDH');
INSERT INTO `brace_asset_version` VALUES (1438011852134924289, 'Sgsn', 'v_Sgsn', '', '', 1438011851978985472, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Sgsn');
INSERT INTO `brace_asset_version` VALUES (1438011852655017986, 'UAP', 'v_UAP', '', '', 1438011852469719040, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'UAP');
INSERT INTO `brace_asset_version` VALUES (1438011853435158530, 'LVS', 'v_LVS', '', '', 1438011853304385536, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'LVS');
INSERT INTO `brace_asset_version` VALUES (1438011853762314242, 'Route', 'v_Route', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011854932525058, 'IGGSN', 'v_IGGSN', '', '', 1438011854805946368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'IGGSN');
INSERT INTO `brace_asset_version` VALUES (1438011855322595330, 'OMC', 'v_OMC', '', '', 1438011855191822336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'OMC');
INSERT INTO `brace_asset_version` VALUES (1438011855653945345, 'Route', 'v_Route', '', '', 1438011855577698304, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011856111124482, 'EDB', 'v_EDB', '', '', 1438011856034877440, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:58', '0', 'EDB');
INSERT INTO `brace_asset_version` VALUES (1438011856505389058, 'UPF', 'v_UPF', '', '', 1438011856378810368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'UPF');
INSERT INTO `brace_asset_version` VALUES (1438011856958373890, 'SMF', 'v_SMF', '', '', 1438011856856961024, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'SMF');
INSERT INTO `brace_asset_version` VALUES (1438011857419747330, 'iGWB', 'v_iGWB', '', '', 1438011857330917376, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'iGWB');
INSERT INTO `brace_asset_version` VALUES (1438011857876926466, 'SMS', 'v_SMS', '', '', 1438011857729376256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'SMS');
INSERT INTO `brace_asset_version` VALUES (1438011858266996738, 'PTN', 'v_PTN', '', '', 1438011761096806400, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'PTN');
INSERT INTO `brace_asset_version` VALUES (1438011859055525889, 'PCF', 'v_PCF', '', '', 1438011807351590912, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'PCF');
INSERT INTO `brace_asset_version` VALUES (1438011859646922753, 'OMC', 'v_OMC', '', '', 1438011859457429504, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'OMC');
INSERT INTO `brace_asset_version` VALUES (1438011860561281026, 'VIQ', 'v_VIQ', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'VIQ');
INSERT INTO `brace_asset_version` VALUES (1438011861081374722, 'Linux', 'v_Linux', '', '', 1438011860845744128, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'Linux');
INSERT INTO `brace_asset_version` VALUES (1438011861542748161, 'GGSN', 'v_GGSN', '', '', 1438011773495169024, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'GGSN');
INSERT INTO `brace_asset_version` VALUES (1438011861991538690, 'IMS', 'v_IMS', '', '', 1438011861885931520, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'IMS');
INSERT INTO `brace_asset_version` VALUES (1438011862897508354, 'BSC', 'v_BSC', '', '', 1438011862779318272, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'BSC');
INSERT INTO `brace_asset_version` VALUES (1438011863350493186, 'Balancer', 'v_Balancer', '', '', 1438011863253274624, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'Balancer');
INSERT INTO `brace_asset_version` VALUES (1438011864206131202, 'telnet', 'v_telnet', '', '', 1438011759758823424, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'telnet');
INSERT INTO `brace_asset_version` VALUES (1438011865049186305, 'HS-OTN', 'v_HS-OTN', '', '', 1438011864725475328, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'HS-OTN');
INSERT INTO `brace_asset_version` VALUES (1438011865963544577, 'Volte', 'v_Volte', '', '', 1438011865581113344, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'Volte');
INSERT INTO `brace_asset_version` VALUES (1438011866479443969, 'Zte 5G', 'v_Zte 5G', '', '', 1438011777802719232, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'Zte 5G');
INSERT INTO `brace_asset_version` VALUES (1438011867460911105, 'MGW', 'v_MGW', '', '', 1438011867233669120, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'MGW');
INSERT INTO `brace_asset_version` VALUES (1438011867985199105, 'BSC', 'v_BSC', '', '', 1438011733695418368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'BSC');
INSERT INTO `brace_asset_version` VALUES (1438011868509487106, 'SGSN', 'v_SGSN', '', '', 1438011868416462848, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'SGSN');
INSERT INTO `brace_asset_version` VALUES (1438011868962471938, 'MME', 'v_MME', '', '', 1438011773495169024, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'MME');
INSERT INTO `brace_asset_version` VALUES (1438011870199791618, 'mscserver', 'v_mscserver', '', '', 1438011870069018624, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'mscserver');
INSERT INTO `brace_asset_version` VALUES (1438011870656970754, 'F5', 'v_F5', '', '', 1438011870576529408, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'F5');
INSERT INTO `brace_asset_version` VALUES (1438011871114149889, 'SCP', 'v_SCP', '', '', 1438011871008542720, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'SCP');
INSERT INTO `brace_asset_version` VALUES (1438011871567134721, 'NE40E', 'v_NE40E', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'NE40E');
INSERT INTO `brace_asset_version` VALUES (1438011872024313857, 'Quidway NE20-8', 'v_Quidway NE20-8', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:23:59', '0', 'Quidway NE20-8');
INSERT INTO `brace_asset_version` VALUES (1438011872414384130, 'WH', 'v_WH', '', '', 1438011757472927744, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:00', '0', 'WH');
INSERT INTO `brace_asset_version` VALUES (1438011872867368962, 'DPI', 'v_DPI', '', '', 1438011872753373184, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:00', '0', 'DPI');
INSERT INTO `brace_asset_version` VALUES (1438011873194524674, '36ali', 'v_36ali', '', '', 1438011873122471936, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:03', '0', '36ali');
INSERT INTO `brace_asset_version` VALUES (1438011873584594946, 'VOLTE', 'v_VOLTE', '', '', 1438011873478987776, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:03', '0', 'VOLTE');
INSERT INTO `brace_asset_version` VALUES (1438011874364735490, 'EULER', 'v_EULER', '', '', 1438011874288488448, 1, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'EULER');
INSERT INTO `brace_asset_version` VALUES (1438011874889023490, 'NE40', 'v_NE40', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'NE40');
INSERT INTO `brace_asset_version` VALUES (1438011875279093761, 'V10sw', 'v_V10sw', '', '', 1438011748153184256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'V10sw');
INSERT INTO `brace_asset_version` VALUES (1438011876201840641, 'WH', 'v_WH', '', '', 1438011876008153088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'WH');
INSERT INTO `brace_asset_version` VALUES (1438011876730322946, 'OTNM-PTN', 'v_OTNM-PTN', '', '', 1438011876616327168, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'OTNM-PTN');
INSERT INTO `brace_asset_version` VALUES (1438011877317525506, 'Switch', 'v_Switch', '', '', 1339495956579750000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011877774704642, 'MTAS', 'v_MTAS', '', '', 1438011877585211392, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'MTAS');
INSERT INTO `brace_asset_version` VALUES (1438011878231883777, 'B', 'v_B', '', '', 1438011818986590208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:04', '0', 'B');
INSERT INTO `brace_asset_version` VALUES (1438011878554845186, 'S3600-V605', 'v_S3600-V605', '', '', 1339410877261360000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'S3600-V605');
INSERT INTO `brace_asset_version` VALUES (1438011879012024321, 'UV', 'v_UV', '', '', 1438011878839308288, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'UV');
INSERT INTO `brace_asset_version` VALUES (1438011879536312322, 'EG', 'v_EG', '', '', 1438011879275515904, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'EG');
INSERT INTO `brace_asset_version` VALUES (1438011880387756034, 'ubuntu', 'v_ubuntu', '', '', 14001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'ubuntu');
INSERT INTO `brace_asset_version` VALUES (1438011881239199746, 'Vrp5', 'v_Vrp5', '', '', 1438011739202539520, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Vrp5');
INSERT INTO `brace_asset_version` VALUES (1438011881566355458, 'Lstp', 'v_Lstp', '', '', 1438011881427193856, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Lstp');
INSERT INTO `brace_asset_version` VALUES (1438011882027728898, 'WEICETAI', 'v_WEICETAI', '', '', 1438011881867595776, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'WEICETAI');
INSERT INTO `brace_asset_version` VALUES (1438011882413604865, 'M', 'v_M', '', '', 1438011818986590208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'M');
INSERT INTO `brace_asset_version` VALUES (1438011882874978305, 'SGSN-R8', 'v_SGSN-R8', '', '', 1438011882740011008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'SGSN-R8');
INSERT INTO `brace_asset_version` VALUES (1438011884120686593, 'Switch', 'v_Switch', '', '', 1339409260080340000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011884506562561, 'OMC', 'v_OMC', '', '', 1438011884388372480, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'OMC');
INSERT INTO `brace_asset_version` VALUES (1438011885026656258, 'Oracle11', 'v_Oracle11', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Oracle11');
INSERT INTO `brace_asset_version` VALUES (1438011885488029698, 'WH3', 'v_WH3', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'WH3');
INSERT INTO `brace_asset_version` VALUES (1438011886012317698, '1.0', 'v_1.0', '', '', 1438011885827018752, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', '1.0');
INSERT INTO `brace_asset_version` VALUES (1438011886469496833, 'Firewall', 'v_Firewall', '', '', 1438011741345828864, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011886922481665, 'Netunit', 'v_Netunit', '', '', 1438011886774931456, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Netunit');
INSERT INTO `brace_asset_version` VALUES (1438011887832645633, 'WLANAC', 'v_WLANAC', '', '', 1438011887731232768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011889124491266, 'Netunit', 'v_Netunit', '', '', 1438011888943386624, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Netunit');
INSERT INTO `brace_asset_version` VALUES (1438011889703305218, 'MME', 'v_MME', '', '', 1438011812539944960, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'MME');
INSERT INTO `brace_asset_version` VALUES (1438011890093375490, 'V3392', 'v_V3392', '', '', 1438011887731232768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'V3392');
INSERT INTO `brace_asset_version` VALUES (1438011890487640065, 'Linux', 'v_Linux', '', '', 1438011890377838592, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Linux');
INSERT INTO `brace_asset_version` VALUES (1438011891729154049, '12', 'v_12', '', '', 1438011891648712704, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', '12');
INSERT INTO `brace_asset_version` VALUES (1438011892316356609, 'Switch', 'v_Switch', '', '', 1438011892084920320, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011892643512321, 'Linux', 'v_Linux', '', '', 1438011892554682368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Linux');
INSERT INTO `brace_asset_version` VALUES (1438011894015049729, 'SBC', 'v_SBC', '', '', 1438011828612517888, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'SBC');
INSERT INTO `brace_asset_version` VALUES (1438011894350594049, 'PTN-EMS', 'v_PTN-EMS', '', '', 1438011894244986880, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'PTN-EMS');
INSERT INTO `brace_asset_version` VALUES (1438011894740664321, 'NPU', 'v_NPU', '', '', 1438011732823003136, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'NPU');
INSERT INTO `brace_asset_version` VALUES (1438011895910875137, 'ENUMDNS', 'v_ENUMDNS', '', '', 1438011895851405312, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'ENUMDNS');
INSERT INTO `brace_asset_version` VALUES (1438011896296751106, 'EZ-PON', 'v_EZ-PON', '', '', 1438011896199532544, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'EZ-PON');
INSERT INTO `brace_asset_version` VALUES (1438011896892342274, 'WLANAC', 'v_WLANAC', '', '', 1438011896782540800, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011897873809410, 'ATCA', 'v_ATCA', '', '', 1438011897709481984, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'ATCA');
INSERT INTO `brace_asset_version` VALUES (1438011898196770817, 'Alpine3804', 'v_Alpine3804', '', '', 1438011898078580736, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', 'Alpine3804');
INSERT INTO `brace_asset_version` VALUES (1438011898586841089, '36naqu', 'v_36naqu', '', '', 1339409260080340000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:05', '0', '36naqu');
INSERT INTO `brace_asset_version` VALUES (1438011899568308225, 'M', 'v_M', '', '', 1438011899395592192, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'M');
INSERT INTO `brace_asset_version` VALUES (1438011899895463937, 'S8505', 'v_S8505', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'S8505');
INSERT INTO `brace_asset_version` VALUES (1438011900285534209, 'Switch', 'v_Switch', '', '', 1438011900133789696, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011901455745025, 'MSC SERVER', 'v_MSC SERVER', '', '', 1438011797285261312, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'MSC SERVER');
INSERT INTO `brace_asset_version` VALUES (1438011901975838721, 'Firewall', 'v_Firewall', '', '', 1438011901882814464, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011902764367873, '36lasha', 'v_36lasha', '', '', 1438011902381936640, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', '36lasha');
INSERT INTO `brace_asset_version` VALUES (1438011903221547010, 'B', 'v_B', '', '', 1438011899395592192, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'B');
INSERT INTO `brace_asset_version` VALUES (1438011903674531841, '6504', 'v_6504', '', '', 1438011903577313280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', '6504');
INSERT INTO `brace_asset_version` VALUES (1438011904131710977, '2012', 'v_2012', '', '', 10031, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', '2012');
INSERT INTO `brace_asset_version` VALUES (1438011904593084418, 'WLANAC', 'v_WLANAC', '', '', 1438011904504254464, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011906161754113, 'Nexus770', 'v_Nexus770', '', '', 1438011735184396288, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Nexus770');
INSERT INTO `brace_asset_version` VALUES (1438011906618933249, 'V7', 'v_V7', '', '', 1438011843519074304, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'V7');
INSERT INTO `brace_asset_version` VALUES (1438011906874785794, 'NE80', 'v_NE80', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'NE80');
INSERT INTO `brace_asset_version` VALUES (1438011907134832641, 'DX86', 'v_DX86', '', '', 1438011782529699840, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'DX86');
INSERT INTO `brace_asset_version` VALUES (1438011907914973186, 'MSC SERVER', 'v_MSC SERVER', '', '', 1438011733695418368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'MSC SERVER');
INSERT INTO `brace_asset_version` VALUES (1438011908628004866, 'OMA', 'v_OMA', '', '', 1438011908551757824, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'OMA');
INSERT INTO `brace_asset_version` VALUES (1438011909290704898, 'new', 'v_new', '', '', 1339495956579750000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'new');
INSERT INTO `brace_asset_version` VALUES (1438011909806604290, 'Windows', 'v_Windows', '', '', 1438011792226930688, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Windows');
INSERT INTO `brace_asset_version` VALUES (1438011910456721410, 'FREEBSD', 'v_FREEBSD', '', '', 1438011910195924992, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'FREEBSD');
INSERT INTO `brace_asset_version` VALUES (1438011910783877121, 'AP', 'v_AP', '', '', 1438011910703435776, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'AP');
INSERT INTO `brace_asset_version` VALUES (1438011911178141698, 'AC', 'v_AC', '', '', 1438011749063348224, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011911572406273, 'V10', 'v_V10', '', '', 1438011748153184256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'V10');
INSERT INTO `brace_asset_version` VALUES (1438011911895367681, 'Switch', 'v_Switch', '', '', 1438011911785566208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011912222523393, 'R11', 'v_R11', '', '', 1438011768885628928, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'R11');
INSERT INTO `brace_asset_version` VALUES (1438011912675508225, 'RNC', 'v_RNC', '', '', 1438011912578289664, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'RNC');
INSERT INTO `brace_asset_version` VALUES (1438011913069772801, 'Shunt', 'v_Shunt', '', '', 1438011912976748544, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Shunt');
INSERT INTO `brace_asset_version` VALUES (1438011913992519682, 'Guorui', 'v_Guorui', '', '', 1438011913844969472, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Guorui');
INSERT INTO `brace_asset_version` VALUES (1438011914449698817, 'Shunt', 'v_Shunt', '', '', 1438011914356674560, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Shunt');
INSERT INTO `brace_asset_version` VALUES (1438011915762515969, 'DPX17000', 'v_DPX17000', '', '', 1438011808693768192, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'DPX17000');
INSERT INTO `brace_asset_version` VALUES (1438011916618153986, '908', 'v_908', '', '', 1438011748153184256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', '908');
INSERT INTO `brace_asset_version` VALUES (1438011917016612865, 'U2000-04', 'v_U2000-04', '', '', 1438011796857442304, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'U2000-04');
INSERT INTO `brace_asset_version` VALUES (1438011917540900866, 'Router', 'v_Router', '', '', 1339495868058970000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'Router');
INSERT INTO `brace_asset_version` VALUES (1438011917868056577, '3G RNC', 'v_3G RNC', '', '', 1438011733695418368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', '3G RNC');
INSERT INTO `brace_asset_version` VALUES (1438011918325235714, 'ENUMDNS', 'v_ENUMDNS', '', '', 1438011918194462720, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:06', '0', 'ENUMDNS');
INSERT INTO `brace_asset_version` VALUES (1438011919751299073, 'MME', 'v_MME', '', '', 1438011919561805824, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'MME');
INSERT INTO `brace_asset_version` VALUES (1438011920468525057, 'U2000-03', 'v_U2000-03', '', '', 1438011920367112192, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'U2000-03');
INSERT INTO `brace_asset_version` VALUES (1438011921252859905, 'GaoSiDb', 'v_GaoSiDb', '', '', 1438011921134669824, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'GaoSiDb');
INSERT INTO `brace_asset_version` VALUES (1438011921647124482, 'OSTA', 'v_OSTA', '', '', 1438011921499574272, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'OSTA');
INSERT INTO `brace_asset_version` VALUES (1438011922033000449, 'HG-PON', 'v_HG-PON', '', '', 1438011921898033152, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'HG-PON');
INSERT INTO `brace_asset_version` VALUES (1438011922490179586, 'S8512', 'v_S8512', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'S8512');
INSERT INTO `brace_asset_version` VALUES (1438011923274514434, 'OAMclient', 'v_OAMclient', '', '', 1438011923093409792, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'OAMclient');
INSERT INTO `brace_asset_version` VALUES (1438011923794608130, 'CSCF', 'v_CSCF', '', '', 1438011923567366144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'CSCF');
INSERT INTO `brace_asset_version` VALUES (1438011924125958145, 'X86', 'v_X86', '', '', 1438011732823003136, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'X86');
INSERT INTO `brace_asset_version` VALUES (1438011924386004994, 'Switch', 'v_Switch', '', '', 1438011924322340864, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011926009200642, 'B', 'v_B', '', '', 1438011925870039040, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'B');
INSERT INTO `brace_asset_version` VALUES (1438011927309434881, 'NE80E', 'v_NE80E', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'NE80E');
INSERT INTO `brace_asset_version` VALUES (1438011928416731137, 'NGN', 'v_NGN', '', '', 1438011928311123968, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'NGN');
INSERT INTO `brace_asset_version` VALUES (1438011928676777985, 'M2000', 'v_M2000', '', '', 1438011768885628928, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'M2000');
INSERT INTO `brace_asset_version` VALUES (1438011929133957121, 'Switch', 'v_Switch', '', '', 1438011929061904384, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011929461112833, '100G-OTN', 'v_100G-OTN', '', '', 1438011929418420224, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', '100G-OTN');
INSERT INTO `brace_asset_version` VALUES (1438011929725353986, 'SBC', 'v_SBC', '', '', 1438011929686855680, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'SBC');
INSERT INTO `brace_asset_version` VALUES (1438011930115424257, 'CPS', 'v_CPS', '', '', 1438011929976262656, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'CPS');
INSERT INTO `brace_asset_version` VALUES (1438011930371276801, 'MRFP', 'v_MRFP', '', '', 1438011930307612672, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'MRFP');
INSERT INTO `brace_asset_version` VALUES (1438011930761347073, 'UNIX', 'v_UNIX', '', '', 1438011930676711424, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'UNIX');
INSERT INTO `brace_asset_version` VALUES (1438011931222720513, 'AGCF', 'v_AGCF', '', '', 1438011828612517888, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'AGCF');
INSERT INTO `brace_asset_version` VALUES (1438011931554070530, 'AC', 'v_AC', '', '', 1438011903577313280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:07', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011932468428801, 'DNPU', 'v_DNPU', '', '', 1438011782529699840, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'DNPU');
INSERT INTO `brace_asset_version` VALUES (1438011932996911105, 'SZ', 'v_SZ', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'SZ');
INSERT INTO `brace_asset_version` VALUES (1438011933319872514, 'V2.3', 'v_V2.3', '', '', 1438011842445332480, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'V2.3');
INSERT INTO `brace_asset_version` VALUES (1438011935534465025, 'Route', 'v_Route', '', '', 1438011739202539520, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'Route');
INSERT INTO `brace_asset_version` VALUES (1438011935928729601, 'WLANAC', 'v_WLANAC', '', '', 1438011782529699840, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011936515932161, 'M', 'v_M', '', '', 1438011925870039040, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'M');
INSERT INTO `brace_asset_version` VALUES (1438011937426096130, 'XN-PON', 'v_XN-PON', '', '', 1438011937291128832, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'XN-PON');
INSERT INTO `brace_asset_version` VALUES (1438011937816166401, 'IMGW', 'v_IMGW', '', '', 1438011937693782016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'IMGW');
INSERT INTO `brace_asset_version` VALUES (1438011938202042370, 'Huijushebei', 'v_Huijushebei', '', '', 1438011938050297856, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'Huijushebei');
INSERT INTO `brace_asset_version` VALUES (1438011938663415810, 'DDOS', 'v_DDOS', '', '', 1438011938490699776, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'DDOS');
INSERT INTO `brace_asset_version` VALUES (1438011939053486082, 'SBC', 'v_SBC', '', '', 1438011938889158656, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'SBC');
INSERT INTO `brace_asset_version` VALUES (1438011939577774081, 'WH2', 'v_WH2', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'WH2');
INSERT INTO `brace_asset_version` VALUES (1438011940550852609, 'GGSN', 'v_GGSN', '', '', 1438011940373942272, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'GGSN');
INSERT INTO `brace_asset_version` VALUES (1438011941012226049, 'WLANAC', 'v_WLANAC', '', '', 1438011940822732800, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011942249545730, 'WLANAC', 'v_WLANAC', '', '', 1438011942173298688, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011942836748289, 'WLANAC', 'v_WLANAC', '', '', 1438011942714363904, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011944342503425, 'DNS', 'v_DNS', '', '', 1438011944236896256, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'DNS');
INSERT INTO `brace_asset_version` VALUES (1438011945386885121, 'HG-OTN', 'v_HG-OTN', '', '', 1438011945298055168, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'HG-OTN');
INSERT INTO `brace_asset_version` VALUES (1438011946104111105, 'V5', 'v_V5', '', '', 1438011946006892544, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'V5');
INSERT INTO `brace_asset_version` VALUES (1438011946628399106, '5G', 'v_5G', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', '5G');
INSERT INTO `brace_asset_version` VALUES (1438011947349819394, 'Firewall', 'v_Firewall', '', '', 1438011947089022976, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011948331286530, 'AMF', 'v_AMF', '', '', 1438011947894329344, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'AMF');
INSERT INTO `brace_asset_version` VALUES (1438011948788465666, 'Dcits', 'v_Dcits', '', '', 1438011948666081280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'Dcits');
INSERT INTO `brace_asset_version` VALUES (1438011949501497346, 'RNC', 'v_RNC', '', '', 1438011949202952192, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'RNC');
INSERT INTO `brace_asset_version` VALUES (1438011949962870785, 'Firewall', 'v_Firewall', '', '', 1438011949739823104, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1438011950420049921, 'linux', 'v_linux', '', '', 1438011950184419328, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:08', '0', 'linux');
INSERT INTO `brace_asset_version` VALUES (1438011951007252482, 'OTN', 'v_OTN', '', '', 1438011950847119360, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'OTN');
INSERT INTO `brace_asset_version` VALUES (1438011951720284162, 'fsd', 'v_fsd', '', '', 1438011951467876352, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'fsd');
INSERT INTO `brace_asset_version` VALUES (1438011953561583617, 'Old', 'v_Old', '', '', 1438011953376284672, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Old');
INSERT INTO `brace_asset_version` VALUES (1438011954668879874, 'AC', 'v_AC', '', '', 1438011761948250112, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'AC');
INSERT INTO `brace_asset_version` VALUES (1438011956757643265, 'HSTP', 'v_HSTP', '', '', 1438011956555567104, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'HSTP');
INSERT INTO `brace_asset_version` VALUES (1438011957550366721, 'UEG', 'v_UEG', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'UEG');
INSERT INTO `brace_asset_version` VALUES (1438011958141763585, 'Switch', 'v_Switch', '', '', 1438011957998407680, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011958598942722, 'S3026', 'v_S3026', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'S3026');
INSERT INTO `brace_asset_version` VALUES (1438011958989012994, 'UNIX', 'v_UNIX', '', '', 1438011958908571648, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'UNIX');
INSERT INTO `brace_asset_version` VALUES (1438011959773347842, '2960', 'v_2960', '', '', 10401, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', '2960');
INSERT INTO `brace_asset_version` VALUES (1438011960356356098, 'VRP3.3', 'v_VRP3.3', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'VRP3.3');
INSERT INTO `brace_asset_version` VALUES (1438011960813535233, 'Vrp5', 'v_Vrp5', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Vrp5');
INSERT INTO `brace_asset_version` VALUES (1438011961404932097, 'Switch', 'v_Switch', '', '', 1438011961236410368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011961996328962, 'trx', 'v_trx', '', '', 1438011961731338240, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'trx');
INSERT INTO `brace_asset_version` VALUES (1438011962386399234, 'NE5000E', 'v_NE5000E', '', '', 1438011743736582144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'NE5000E');
INSERT INTO `brace_asset_version` VALUES (1438011964290613249, 'TeraData', 'v_TeraData', '', '', 1438011963908182016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'TeraData');
INSERT INTO `brace_asset_version` VALUES (1438011964743598082, 'Cg', 'v_Cg', '', '', 1438011773960736768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Cg');
INSERT INTO `brace_asset_version` VALUES (1438011965263691778, 'Unix', 'v_Unix', '', '', 1438011965111947264, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Unix');
INSERT INTO `brace_asset_version` VALUES (1438011965855088641, 'Switch', 'v_Switch', '', '', 1438011965657206784, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011966320656385, 'OMC', 'v_OMC', '', '', 1438011966173106176, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'OMC');
INSERT INTO `brace_asset_version` VALUES (1438011967037882370, 'GGSN', 'v_GGSN', '', '', 1438011868416462848, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'GGSN');
INSERT INTO `brace_asset_version` VALUES (1438011967495061505, 'OTN', 'v_OTN', '', '', 1438011797847298048, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'OTN');
INSERT INTO `brace_asset_version` VALUES (1438011968212287490, 'Sgsnilmt', 'v_Sgsnilmt', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'Sgsnilmt');
INSERT INTO `brace_asset_version` VALUES (1438011968610746369, 'VOLTETAS', 'v_VOLTETAS', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'VOLTETAS');
INSERT INTO `brace_asset_version` VALUES (1438011969193754625, 'WH', 'v_WH', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'WH');
INSERT INTO `brace_asset_version` VALUES (1438011969718042625, 'SDH', 'v_SDH', '', '', 1438011969515966464, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'SDH');
INSERT INTO `brace_asset_version` VALUES (1438011970171027457, 'M', 'v_M', '', '', 1438011739999457280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:09', '0', 'M');
INSERT INTO `brace_asset_version` VALUES (1438011970565292033, 'SAU-frame', 'v_SAU-frame', '', '', 1438011970468073472, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'SAU-frame');
INSERT INTO `brace_asset_version` VALUES (1438011971089580034, 'UGW', 'v_UGW', '', '', 1438011970916864000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'UGW');
INSERT INTO `brace_asset_version` VALUES (1438011971412541442, 'Linux', 'v_Linux', '', '', 1438011874288488448, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'Linux');
INSERT INTO `brace_asset_version` VALUES (1438011972654055425, 'Linux', 'v_Linux', '', '', 1438011972556836864, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'Linux');
INSERT INTO `brace_asset_version` VALUES (1438011973107040257, 'WLANAC', 'v_WLANAC', '', '', 1438011972904964096, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'WLANAC');
INSERT INTO `brace_asset_version` VALUES (1438011973572608002, 'MEO', 'v_MEO', '', '', 1438011973429252096, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'MEO');
INSERT INTO `brace_asset_version` VALUES (1438011974029787138, 'S3328', 'v_S3328', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'S3328');
INSERT INTO `brace_asset_version` VALUES (1438011974939951105, 'OMC', 'v_OMC', '', '', 1438011974830149632, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'OMC');
INSERT INTO `brace_asset_version` VALUES (1438011975392935938, 'B', 'v_B', '', '', 1438011739999457280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'B');
INSERT INTO `brace_asset_version` VALUES (1438011975724285954, 'HG', 'v_HG', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'HG');
INSERT INTO `brace_asset_version` VALUES (1438011976118550530, 'Linux', 'v_Linux', '', '', 1438011976059080704, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'Linux');
INSERT INTO `brace_asset_version` VALUES (1438011976575729665, 'TRE', 'v_TRE', '', '', 10101, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'TRE');
INSERT INTO `brace_asset_version` VALUES (1438011978677075969, 'Switch', 'v_Switch', '', '', 1438011978449833984, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1438011979062951937, 'EG', 'v_EG', '', '', 1438011876008153088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'EG');
INSERT INTO `brace_asset_version` VALUES (1438011979528519682, 'SGSN', 'v_SGSN', '', '', 1438011979380969472, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'SGSN');
INSERT INTO `brace_asset_version` VALUES (1438011979918589953, 'S6503', 'v_S6503', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'S6503');
INSERT INTO `brace_asset_version` VALUES (1438011980900057089, 'CC08', 'v_CC08', '', '', 1438011980626677760, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'CC08');
INSERT INTO `brace_asset_version` VALUES (1438011981814415361, 'S6506', 'v_S6506', '', '', 1339411320075010000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'S6506');
INSERT INTO `brace_asset_version` VALUES (1438011982342897665, 'Msc', 'v_Msc', '', '', 1438011784702349312, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'Msc');
INSERT INTO `brace_asset_version` VALUES (1438011982925905921, 'EZ', 'v_EZ', '', '', 1438011819510878208, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'EZ');
INSERT INTO `brace_asset_version` VALUES (1438011983383085057, 'MSC', 'v_MSC', '', '', 1339453449766570000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'MSC');
INSERT INTO `brace_asset_version` VALUES (1438011983844458498, 'MGW', 'v_MGW', '', '', 1438011733695418368, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:10', '0', 'MGW');
INSERT INTO `brace_asset_version` VALUES (1438011984691707906, 'Vrp7', 'v_Vrp7', '', '', 1438011785125974016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Vrp7');
INSERT INTO `brace_asset_version` VALUES (1438011985153081345, 'VRP3', 'v_VRP3', '', '', 1438011775390994432, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'VRP3');
INSERT INTO `brace_asset_version` VALUES (1438011985803198466, 'Vrp5', 'v_Vrp5', '', '', 1438011785125974016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Vrp5');
INSERT INTO `brace_asset_version` VALUES (1438011986973409281, '5330', 'v_5330', '', '', 1339495643105860000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', '5330');
INSERT INTO `brace_asset_version` VALUES (1438011987824852993, 'F3210P12', 'v_F3210P12', '', '', 1438011762397040640, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'F3210P12');
INSERT INTO `brace_asset_version` VALUES (1448196849600040962, 'Firewall', 'v_Firewall', '', '', 1448196849323364352, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1448196850208215042, 'SIWF', 'v_SIWF', '', '', 1448196849994452992, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'SIWF');
INSERT INTO `brace_asset_version` VALUES (1448196850761863170, 'OLB-ARRAY', 'v_OLB-ARRAY', '', '', 1448196850573266944, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'OLB-ARRAY');
INSERT INTO `brace_asset_version` VALUES (1448196851260985345, 'VOLTA', 'v_VOLTA', '', '', 1448196851093360640, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'VOLTA');
INSERT INTO `brace_asset_version` VALUES (1448196851969822721, 'OLB-F5', 'v_OLB-F5', '', '', 1448196851642814464, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'OLB-F5');
INSERT INTO `brace_asset_version` VALUES (1448196852577996802, 'MGW', 'v_MGW', '', '', 1339407948815920000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'MGW');
INSERT INTO `brace_asset_version` VALUES (1448196853286834178, 'OLB-NORTEL', 'v_OLB-NORTEL', '', '', 1448196852993380352, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'OLB-NORTEL');
INSERT INTO `brace_asset_version` VALUES (1448196854247329793, 'Db2V9.7', 'v_Db2V9.7', '', '', 10102, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Db2V9.7');
INSERT INTO `brace_asset_version` VALUES (1448196854700314625, 'Db2V10.1', 'v_Db2V10.1', '', '', 10102, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Db2V10.1');
INSERT INTO `brace_asset_version` VALUES (1448196855128133634, 'Db2V11.1', 'v_Db2V11.1', '', '', 10102, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Db2V11.1');
INSERT INTO `brace_asset_version` VALUES (1448196855614672897, 'Db2V10.5', 'v_Db2V10.5', '', '', 10102, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Db2V10.5');
INSERT INTO `brace_asset_version` VALUES (1448196856155738114, 'Informix11', 'v_Informix11', '', '', 1339492068363480000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Informix11');
INSERT INTO `brace_asset_version` VALUES (1448196856650665986, 'Informix12', 'v_Informix12', '', '', 1339492068363480000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Informix12');
INSERT INTO `brace_asset_version` VALUES (1448196857246257154, 'Switch', 'v_Switch', '', '', 1448196857045078016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1448196857690853378, 'SybaseASE11', 'v_SybaseASE11', '', '', 160465, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'SybaseASE11');
INSERT INTO `brace_asset_version` VALUES (1448196858206752770, 'Firewall', 'v_Firewall', '', '', 1448196858093654016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:11', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1448196858517131265, 'SybaseASE12', 'v_SybaseASE12', '', '', 160465, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'SybaseASE12');
INSERT INTO `brace_asset_version` VALUES (1448196858949144578, 'Debian8', 'v_Debian8', '', '', 1448196858798297088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'Debian8');
INSERT INTO `brace_asset_version` VALUES (1448196859372769281, 'SybaseASE15', 'v_SybaseASE15', '', '', 160465, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'SybaseASE15');
INSERT INTO `brace_asset_version` VALUES (1448196859733479425, 'Debian9', 'v_Debian9', '', '', 1448196858798297088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'Debian9');
INSERT INTO `brace_asset_version` VALUES (1448196860131938305, 'SybaseASE16', 'v_SybaseASE16', '', '', 160465, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'SybaseASE16');
INSERT INTO `brace_asset_version` VALUES (1448196860542980097, 'ubuntu15', 'v_ubuntu15', '', '', 14001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'ubuntu15');
INSERT INTO `brace_asset_version` VALUES (1448196860966604802, '2019', 'v_2019', '', '', 160466, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', '2019');
INSERT INTO `brace_asset_version` VALUES (1448196861453144065, 'ubuntu16', 'v_ubuntu16', '', '', 14001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'ubuntu16');
INSERT INTO `brace_asset_version` VALUES (1448196861918711810, 'MySQL4', 'v_MySQL4', '', '', 1339493240243630000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'MySQL4');
INSERT INTO `brace_asset_version` VALUES (1448196862518497282, 'ubuntu17', 'v_ubuntu17', '', '', 14001, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'ubuntu17');
INSERT INTO `brace_asset_version` VALUES (1448196862887596033, 'MySQL5', 'v_MySQL5', '', '', 1339493240243630000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'MySQL5');
INSERT INTO `brace_asset_version` VALUES (1448196863504158721, 'Firewall', 'v_Firewall', '', '', 1448196863282008064, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'Firewall');
INSERT INTO `brace_asset_version` VALUES (1448196864062001154, 'MySQL5.5', 'v_MySQL5.5', '', '', 1339493240243630000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'MySQL5.5');
INSERT INTO `brace_asset_version` VALUES (1448196864552734722, 'GBase', 'v_GBase', '', '', 1448196864385110016, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'GBase');
INSERT INTO `brace_asset_version` VALUES (1448196865156714498, 'N7000', 'v_N7000', '', '', 10602, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'N7000');
INSERT INTO `brace_asset_version` VALUES (1448196865718751234, 'CentOS7.6', 'v_CentOS7.6', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'CentOS7.6');
INSERT INTO `brace_asset_version` VALUES (1448196866100432897, 'MongoDB', 'v_MongoDB', '', '', 1448196865970556928, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'MongoDB');
INSERT INTO `brace_asset_version` VALUES (1448196866389839874, 'CentOS5.3', 'v_CentOS5.3', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'CentOS5.3');
INSERT INTO `brace_asset_version` VALUES (1448196866960265217, 'CentOS5.5', 'v_CentOS5.5', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'CentOS5.5');
INSERT INTO `brace_asset_version` VALUES (1448196867430027265, 'CentOS5.6', 'v_CentOS5.6', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'CentOS5.6');
INSERT INTO `brace_asset_version` VALUES (1448196867920760835, 'CentOS6.5', 'v_CentOS6.5', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:12', '0', 'CentOS6.5');
INSERT INTO `brace_asset_version` VALUES (1448196867920760836, 'CentOS6.3', 'v_CentOS6.3', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'CentOS6.3');
INSERT INTO `brace_asset_version` VALUES (1448196868470214658, 'Debian', 'v_Debian', '', '', 1448196858798297088, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'Debian');
INSERT INTO `brace_asset_version` VALUES (1448196869292298241, 'Switch', 'v_Switch', '', '', 1448196869133062144, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'Switch');
INSERT INTO `brace_asset_version` VALUES (1448196869921443841, 'E60', 'v_E60', '', '', 10701, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'E60');
INSERT INTO `brace_asset_version` VALUES (1448196870714167297, '4G', 'v_4G', '', '', 1438011750858510336, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', '4G');
INSERT INTO `brace_asset_version` VALUES (1448196871385255937, 'SUSE10', 'v_SUSE10', '', '', 1438011950184419328, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'SUSE10');
INSERT INTO `brace_asset_version` VALUES (1448196872463192065, 'SUSE11', 'v_SUSE11', '', '', 1380090080366141442, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'SUSE11');
INSERT INTO `brace_asset_version` VALUES (1448591571804000257, 'FH-AC2400', 'v_FH-AC2400', '', '', 1438011887731232768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'FH-AC2400');
INSERT INTO `brace_asset_version` VALUES (1448591573909540865, 'gate1030', 'v_gate1030', '', '', 1448591573427310592, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'gate1030');
INSERT INTO `brace_asset_version` VALUES (1448591574979088385, 'AC2400', 'v_AC2400', '', '', 1448591574698184704, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'AC2400');
INSERT INTO `brace_asset_version` VALUES (1448591577793466369, 'MP3900', 'v_MP3900', '', '', 1448591577315430400, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'MP3900');
INSERT INTO `brace_asset_version` VALUES (1448591579001425921, 'BSC', 'v_BSC', '', '', 1448591578586304512, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'BSC');
INSERT INTO `brace_asset_version` VALUES (1448591579915784194, 'KATECLIENT', 'v_KATECLIENT', '', '', 1448591579483885568, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'KATECLIENT');
INSERT INTO `brace_asset_version` VALUES (1448591581140520962, 'LotcLinxu10', 'v_LotcLinxu10', '', '', 1438011860845744128, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'LotcLinxu10');
INSERT INTO `brace_asset_version` VALUES (1448591582260400129, 'FZ100', 'v_FZ100', '', '', 1448591581635563520, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'FZ100');
INSERT INTO `brace_asset_version` VALUES (1448591583342530562, 'WX6108E', 'v_WX6108E', '', '', 1448591582847717376, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'WX6108E');
INSERT INTO `brace_asset_version` VALUES (1448591585502597122, 'CentOS5', 'v_CentOS5', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'CentOS5');
INSERT INTO `brace_asset_version` VALUES (1448591588325363714, 'CentOS8', 'v_CentOS8', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'CentOS8');
INSERT INTO `brace_asset_version` VALUES (1448591590518984706, '222', 'v_222', '', '', 160500, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', '222');
INSERT INTO `brace_asset_version` VALUES (1448591591936659458, 'WinFIOL7.0', 'v_WinFIOL7.0', '', '', 1438011773960736768, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'WinFIOL7.0');
INSERT INTO `brace_asset_version` VALUES (1448591592750354434, 'Informix10', 'v_Informix10', '', '', 1339492068363480000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'Informix10');
INSERT INTO `brace_asset_version` VALUES (1448591593467580418, 'Informix9', 'v_Informix9', '', '', 1339492068363480000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'Informix9');
INSERT INTO `brace_asset_version` VALUES (1448591594159640578, 'SUSE12', 'v_SUSE12', '', '', 1438011950184419328, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'SUSE12');
INSERT INTO `brace_asset_version` VALUES (1448591594990227411, 'SUSE11', 'v_SUSE11', '', '', 1438011950184419328, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'SUSE11');
INSERT INTO `brace_asset_version` VALUES (1448591595011084290, 'SUSE9', 'v_SUSE9', '', '', 1438011950184419328, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'SUSE9');
INSERT INTO `brace_asset_version` VALUES (1448591595560538114, 'MC8K-Z700', 'v_MC8K-Z700', '', '', 1438011739999457280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'MC8K-Z700');
INSERT INTO `brace_asset_version` VALUES (1448591596051271681, 'LotcLinux', 'v_LotcLinux', '', '', 1448591595816505344, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'LotcLinux');
INSERT INTO `brace_asset_version` VALUES (1448591596617502721, 'aix7.0', 'v_aix7.0', '', '', 1339488465439560000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'aix7.0');
INSERT INTO `brace_asset_version` VALUES (1448591597447974913, 'aix6.0', 'v_aix6.0', '', '', 1339488465439560000, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'aix6.0');
INSERT INTO `brace_asset_version` VALUES (1448591598165200897, 'RedHatLinux7', 'v_RedHatLinux7', '', '', 10041, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'RedHatLinux7');
INSERT INTO `brace_asset_version` VALUES (1448591598836289538, '7609', 'v_7609', '', '', 1448591598437945344, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', '7609');
INSERT INTO `brace_asset_version` VALUES (1448591599654178817, 'IOS12', 'v_IOS12', '', '', 1448591599268417536, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:13', '0', 'IOS12');
INSERT INTO `brace_asset_version` VALUES (1448591600388182018, 'W908-A10000', 'v_W908-A10000', '', '', 1438011759758823424, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'W908-A10000');
INSERT INTO `brace_asset_version` VALUES (1448591601440952322, 'H3C', 'v_H3C', '', '', 1448591600916779008, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'H3C');
INSERT INTO `brace_asset_version` VALUES (1448591602091069442, 'WX6100EWPX', 'v_WX6100EWPX', '', '', 1448591582847717376, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'WX6100EWPX');
INSERT INTO `brace_asset_version` VALUES (1448591602925735937, 'MC8K-Z900', 'v_MC8K-Z900', '', '', 1438011739999457280, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'MC8K-Z900');
INSERT INTO `brace_asset_version` VALUES (1448591603324194818, 'S2600', 'v_S2600', '', '', 1448591603152343040, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'S2600');
INSERT INTO `brace_asset_version` VALUES (1450663540468273153, 'KVM-UNIX1', 'v_KVM-UNIX1', '', '', 1450644215095152641, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'KVM-UNIX1');
INSERT INTO `brace_asset_version` VALUES (1450663594897756162, 'KVM-NETDEV1', 'v_KVM-NETDEV1', '', '', 1450644332663865345, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'KVM-NETDEV1');
INSERT INTO `brace_asset_version` VALUES (1451363818134429698, 'R9616P28', 'v_R9616P28', '', '', 1451363817488535552, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'R9616P28');
INSERT INTO `brace_asset_version` VALUES (1451363818948124673, 'F9153P23', 'v_F9153P23', '', '', 1451363818549694464, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'F9153P23');
INSERT INTO `brace_asset_version` VALUES (1459080666393362434, '6.7-U3', 'v_6.7-U3', '', '', 1459080518971965442, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', '6.7-U3');
INSERT INTO `brace_asset_version` VALUES (1460461374659743746, 'optiway_expII_V1.5.6', 'v_optiway_expII_V1.5.6', '', '', 1460461184200593409, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', 'optiway_expII_V1.5.6');
INSERT INTO `brace_asset_version` VALUES (1460461556721897474, '10g_tap-rootfs-1.0.5', 'v_10g_tap-rootfs-1.0.5', '', '', 1460461463709011970, 0, NULL, NULL, 0, '-1', '2022-04-20 02:50:03', 'admin', '2022-05-19 12:24:14', '0', '10g_tap-rootfs-1.0.5');
INSERT INTO `brace_asset_version` VALUES (1516975803026042881, 'vtest1103', 'v_vtest1103', '', '', 1460461463709011972, 1, NULL, '', 1, 'admin', '2022-04-21 11:03:10', 'admin', '2022-04-21 11:39:10', '1', '1103111');
INSERT INTO `brace_asset_version` VALUES (1516989994986303489, 'test', 'v_test', '', '', 17, 1, NULL, '', 1, 'admin', '2022-04-21 11:59:34', '', '2022-04-21 03:59:33', '0', '1103');

-- ----------------------------
-- Table structure for brace_probe
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_probe`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `domain_id` bigint(20) NULL DEFAULT NULL COMMENT '安全域ID',
  `ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '探针IP',
  `hostname` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '主机名称',
  `hwaddr` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '硬件地址',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '1: 资产，2: 其他',
  `probe_province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `user_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '账号',
  `root_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '特权账号',
  `root_pwd` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '特权密码',
  `asset_port` bigint(20) NULL DEFAULT NULL COMMENT '端口',
  `root_prompt` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '特权提示符',
  `pass_word` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `protocol` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '协议类型',
  `prompt` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '登录提示符',
  `asset_manufacturer` bigint(20) NULL DEFAULT NULL COMMENT '厂商',
  `asset_model` bigint(20) NULL DEFAULT NULL COMMENT '型号',
  `asset_version` bigint(20) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1448474931728392194 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '版本' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for brace_probe_domain
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_probe_domain`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` bigint(20) NULL DEFAULT NULL COMMENT '名称',
  `ips` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '管理范围',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for brace_probe_heartbeat
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brace_probe_heartbeat`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `probe_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '探针ID',
  `system_mem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统内存',
  `system_cpu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统CPU',
  `process_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '进程名',
  `process_mem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '进程内存',
  `process_cpu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '进程cpu',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 112 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for conver_asset_type
-- ----------------------------
CREATE TABLE IF NOT EXISTS `conver_asset_type`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `field_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `field_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `conver_source` int(255) NULL DEFAULT NULL COMMENT '0:4a 1:合规',
  `asset_type_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of conver_asset_type
-- ----------------------------
INSERT INTO `conver_asset_type` VALUES (1, 'typeCode', 'kayle_host_linux', 0, 11);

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
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of databasechangelog
-- ----------------------------
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_probe', 'yc@vtc.com.cn', 'brace_probe.groovy', '2021-03-01 05:53:36', 7, 'EXECUTED', '8:ffeea580f51cdb51b99a93545e7926c5', 'createTable tableName=brace_probe', '', NULL, '3.8.9', NULL, NULL, '4578015769');
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_probe_domain', 'yc@vtc.com.cn', 'brace_probe_domain.groovy', '2021-03-01 05:53:37', 8, 'EXECUTED', '8:3c23c479743541fe468fe96c9f11a6cd', 'createTable tableName=brace_probe_domain', '', NULL, '3.8.9', NULL, NULL, '4578015931');
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_probe_heartbeat', 'yc@vtc.com.cn', 'brace_probe_heartbeat.groovy', '2021-03-01 05:53:37', 9, 'EXECUTED', '8:1bf32e06b87787ee6511bc671e8474ac', 'createTable tableName=brace_probe_heartbeat', '', NULL, '3.8.9', NULL, NULL, '4578016072');
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_asset_manufacturer', 'yc@vtc.com.cn', 'brace_asset_manufacturer.groovy', '2021-03-31 09:12:06', 10, 'EXECUTED', '8:557314dd806ab68eea0bb3f4f6b369e9', 'createTable tableName=brace_asset_manufacturer', '', NULL, '3.8.9', NULL, NULL, '7181906726');
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_asset_model', 'yc@vtc.com.cn', 'brace_asset_model.groovy', '2021-03-31 09:12:06', 11, 'EXECUTED', '8:a2fc17b54425e804fe7f322d9d3885e8', 'createTable tableName=brace_asset_model', '', NULL, '3.8.9', NULL, NULL, '7181909326');
INSERT INTO `databasechangelog` VALUES ('2020-03-24-brace_asset_rack', 'yc@vtc.com.cn', 'brace_asset_rack.groovy', '2021-03-31 09:12:07', 12, 'EXECUTED', '8:44a0215d3904f706f26b074dd8567a20', 'createTable tableName=brace_asset_rack', '', NULL, '3.8.9', NULL, NULL, '7181909710');
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_asset_room', 'yc@vtc.com.cn', 'brace_asset_room.groovy', '2021-03-31 09:12:07', 13, 'EXECUTED', '8:02959170d55f85ebd6030cebce33001a', 'createTable tableName=brace_asset_room', '', NULL, '3.8.9', NULL, NULL, '7181910056');
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_asset_type', 'yc@vtc.com.cn', 'asset_type.groovy', '2021-03-31 09:12:07', 14, 'EXECUTED', '8:a0dd92392d474baaff615eac21876332', 'createTable tableName=brace_asset_type', '', NULL, '3.8.9', NULL, NULL, '7181910352');
INSERT INTO `databasechangelog` VALUES ('2020-10-10-brace_asset_version', 'yc@vtc.com.cn', 'brace_asset_version.groovy', '2021-03-31 09:12:08', 15, 'EXECUTED', '8:54a06a9786156480ddb36b7b2efb0ab7', 'createTable tableName=brace_asset_version', '', NULL, '3.8.9', NULL, NULL, '7181910629');
INSERT INTO `databasechangelog` VALUES ('2022-04-19-brace_asset_manufacturer', 'tangfx@mvtech.com.cn', 'brace_asset_manufacturer.groovy', '2022-04-19 09:09:11', 16, 'EXECUTED', NULL, 'addColumn tableName=brace_asset_manufacturer', '', NULL, '3.8.9', NULL, NULL, '0359351600');
INSERT INTO `databasechangelog` VALUES ('2022-04-19-brace_asset_model', 'tangfx@mvtech.com.cn', 'brace_asset_model.groovy', '2022-04-19 09:09:12', 17, 'EXECUTED', NULL, 'addColumn tableName=brace_asset_model; addColumn tableName=brace_asset_model', '', NULL, '3.8.9', NULL, NULL, '0359352121');
INSERT INTO `databasechangelog` VALUES ('2022-04-19-brace_asset_version', 'tangfx@mvtech.com.cn', 'brace_asset_version.groovy', '2022-04-19 09:09:13', 18, 'EXECUTED', NULL, 'addColumn tableName=brace_asset_version', '', NULL, '3.8.9', NULL, NULL, '0359353222');
INSERT INTO `databasechangelog` VALUES ('2022-04-12-brace_probe-add-column', 'yc', 'brace_probe.groovy', '2022-04-25 07:01:56', 19, 'EXECUTED', NULL, 'addColumn tableName=brace_probe', '', NULL, '3.8.9', NULL, NULL, '0870114925');

-- ----------------------------
-- Table structure for databasechangeloglock
-- ----------------------------
CREATE TABLE IF NOT EXISTS `databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of databasechangeloglock
-- ----------------------------
INSERT INTO `databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for brace_channel
-- ----------------------------
CREATE TABLE `brace_channel` (
  `channel_id` int(11) NOT NULL AUTO_INCREMENT,
  `deleted` tinyint(4) NOT NULL COMMENT '逻辑删除',
  `channel_code` char(64) NOT NULL COMMENT '指令通道编号',
  `channel_source` tinyint(4) NOT NULL COMMENT '指令通道来源',
  `channel_status` tinyint(4) NOT NULL COMMENT '指令通道状态',
  `channel_address` varchar(255) NOT NULL COMMENT '指令通道地址',
  `channel_account` varchar(255) NOT NULL COMMENT '指令通道账号',
  `channel_password` varchar(255) NOT NULL COMMENT '指令通道密码',
  `channel_protocol` varchar(255) NOT NULL COMMENT '指令通道连接协议',
  `channel_name` varchar(255) NOT NULL COMMENT '指令通道名称',
  `remark` varchar(18000) DEFAULT NULL COMMENT '指令通道备注',
  `create_user` varchar(255) DEFAULT NULL COMMENT '创建者',
  `update_user` varchar(255) DEFAULT NULL COMMENT '修改者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `channel_port` mediumint(9) DEFAULT NULL COMMENT '指令通道端口号',
  `channel_prompt` char(64) DEFAULT NULL COMMENT '指令通道端命令提示符',
  PRIMARY KEY (`channel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='指令通道端命令提示符';

--
-- Dumping data for table `brace_channel`
--
INSERT INTO `brace_channel` VALUES (1,0,'10',10,1,'10.126.17.146','cmcc','28a252efdec4507e7ed87e2319248bbd','SSH2','10.126.17.146:22',NULL,'yc',NULL,'2023-05-19 15:15:35',NULL,22,'$,#');


SET FOREIGN_KEY_CHECKS = 1;
