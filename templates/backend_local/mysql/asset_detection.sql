/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.29
 Source Server Type    : MySQL
 Source Server Version : 50647
 Source Host           : 172.16.3.29:3306
 Source Schema         : asset_detection

 Target Server Type    : MySQL
 Target Server Version : 50647
 File Encoding         : 65001

 Date: 19/05/2022 13:41:23
*/
CREATE DATABASE IF NOT EXISTS `asset_detection`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE asset_detection;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
INSERT INTO `databasechangelog` VALUES ('2020-04-24-create-table-scan_pattern', 'other', 'scan_pattern.groovy', '2020-10-27 17:50:43', 5, 'EXECUTED', '8:8a3eea2866090b34caea963935867659', 'createTable tableName=scan_pattern', '扫描模式类型表', NULL, '3.8.0', NULL, NULL, '3792181402');
INSERT INTO `databasechangelog` VALUES ('2020-04-24-create-table-sniffing_task', 'other', 'sniffing_task.groovy', '2020-12-08 03:21:38', 13, 'EXECUTED', '8:58ef76e509c2804d59606e9fc356b005', 'createTable tableName=sniffing_task', '资产嗅探表-主键(任务实例ID)/任务编号/任务实例名称 来源于调度引擎asgard_service服务', NULL, '3.8.0', NULL, NULL, '7397693182');
INSERT INTO `databasechangelog` VALUES ('2020-04-24-create-table-sniffing_task_survey', 'other', 'sniffing_task_survey.groovy', '2020-12-08 03:21:39', 14, 'EXECUTED', '8:cd9a6c52f517bdf7c6eb60ebc62254b7', 'createTable tableName=sniffing_task_survey', '嗅探任务概况录表', NULL, '3.8.0', NULL, NULL, '7397693478');
INSERT INTO `databasechangelog` VALUES ('2021-09-01-create-table-sniffing_doubt_asset', 'yc', 'sniffing_doubt_asset.groovy', '2021-09-03 09:07:27', 15, 'EXECUTED', '8:ea07d4451432fb185b31bfc9e52c6ad8', 'createTable tableName=sniffing_doubt_asset', '', NULL, '3.8.9', NULL, NULL, '0660032028');
INSERT INTO `databasechangelog` VALUES ('2021-09-01-create-table-sniffing_resolver_result', 'yc', 'sniffing_resolver_result.groovy', '2021-09-03 09:07:31', 16, 'EXECUTED', '8:971cbf18b689b2839c9a2b2e74c3bde1', 'createTable tableName=sniffing_resolver_result', '', NULL, '3.8.9', NULL, NULL, '0660035992');
INSERT INTO `databasechangelog` VALUES ('2021-09-10-create-table-similar_fingerprint', 'yc', 'similar_fingerprint.groovy', '2021-09-10 02:36:00', 17, 'EXECUTED', '8:bf90888a5b2e0fc5aeab8079ab972a7c', 'createTable tableName=similar_fingerprint', '', NULL, '3.8.9', NULL, NULL, '1241341729');
INSERT INTO `databasechangelog` VALUES ('2021-09-10-create-table-similar_asset', 'yc', 'similar_asset.groovy', '2021-10-08 06:26:55', 18, 'EXECUTED', '8:aaf0752bb8bca4645de4751aafa68fc5', 'createTable tableName=similar_asset', '', NULL, '3.8.9', NULL, NULL, '3674383272');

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
-- Table structure for scan_pattern
-- ----------------------------
CREATE TABLE IF NOT EXISTS `scan_pattern`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '扫描模式名称',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '扫描模式类型',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `port` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '端口',
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of scan_pattern
-- ----------------------------
INSERT INTO `scan_pattern` VALUES (1, 'TOP 50', '3', '1', '7,19,21,22,25,42,53,67,69,80,102,110,113,135,139,143,179,199,443,445,465,514,548,554,587,646,993,995,1025,1026,1433,1521,1720,1723,2000,3306,3389,5060,5666,5900,6001,8000,8008,8080,8443,8888,10000,32768,49152,49154', 'TOP 50', 'admin', '2021-04-14 13:51:13', 'admin', '2022-03-25 12:39:54', '1');
INSERT INTO `scan_pattern` VALUES (2, 'TOP 100', '3', '1', '7,9,13,21,22,23,24,25,26,37,53,79,80,81,88,106,110,113,119,135,139,143,144,179,199,389,427,443,444,445,465,513,514,515,543,544,548,554,587,631,646,873,990,993,995,1025,1026,1027,1028,1029,1110,1433,1720,1723,1755,1900,2000,2001,2049,2121,2717,3000,3128,3306,3389,3986,4899,5000,5009,5051,5060,5101,5190,5357,5432,5631,5666,5800,5900,6000,6001,6646,7070,8000,8008,8009,8080,8081,8443,8888,9100,9999,10000,32768,49152,49153,49154,49155,49156,49157', 'TOP 100', 'admin', '2021-04-14 13:51:36', 'admin', '2021-06-22 17:43:31', '1');
INSERT INTO `scan_pattern` VALUES (3, 'TOP 1000', '3', '0', '1,3,6,7,9,13,17,19,20,21,22,23,24,25,30,32,37,42,43,49,53,67,68,69,70,79,80,81,82,83,84,85,86,87,88,89,99,102,106,109,110,111,113,119,123,125,135,137,138,139,143,146,161,162,163,177,179,199,211,222,254,255,259,264,280,301,306,311,340,366,389,406,416,425,427,443,444,445,456,458,464,481,497,500,512,513,514,524,541,543,544,548,553,554,555,563,568,569,587,593,616,625,631,635,636,646,648,666,667,683,687,691,700,705,711,714,720,722,726,749,765,777,783,787,800,808,843,873,880,888,898,900,901,902,911,981,987,990,992,993,995,999,1000,1001,1007,1009,1010,1011,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1046,1047,1048,1049,1050,1051,1052,1053,1054,1055,1056,1057,1058,1059,1060,1061,1062,1063,1064,1065,1066,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079,1080,1081,1082,1083,1084,1085,1086,1087,1088,1089,1090,1091,1092,1093,1094,1095,1096,1097,1098,1099,1102,1104,1105,1106,1107,1110,1111,1112,1113,1117,1119,1121,1122,1123,1126,1130,1131,1137,1141,1145,1147,1148,1151,1154,1158,1163,1164,1165,1169,1170,1174,1183,1185,1186,1192,1194,1198,1201,1213,1216,1217,1233,1234,1236,1243,1244,1245,1247,1259,1271,1277,1287,1296,1300,1309,1310,1322,1328,1334,1352,1417,1433,1434,1443,1455,1461,1492,1494,1500,1503,1521,1524,1533,1556,1580,1583,1594,1600,1641,1645,1646,1658,1666,1687,1700,1701,1717,1718,1719,1720,1723,1731,1755,1761,1782,1801,1805,1807,1812,1813,1839,1862,1863,1875,1900,1914,1935,1947,1971,1974,1981,1984,1998,1999,2000,2001,2002,2003,2004,2005,2006,2007,2008,2009,2013,2020,2021,2023,2030,2033,2034,2038,2040,2041,2042,2045,2046,2047,2048,2049,2065,2068,2082,2083,2099,2100,2103,2105,2106,2111,2115,2119,2121,2126,2135,2140,2144,2160,2170,2179,2181,2190,2196,2200,2222,2251,2260,2288,2301,2323,2366,2381,2382,2393,2399,2401,2492,2500,2504,2522,2525,2557,2583,2601,2604,2607,2638,2701,2710,2717,2725,2800,2801,2809,2811,2869,2875,2909,2920,2967,2998,3000,3003,3005,3006,3011,3013,3017,3024,3030,3050,3052,3071,3077,3128,3129,3150,3168,3210,3211,3221,3260,3268,3283,3300,3306,3311,3312,3322,3323,3324,3333,3351,3367,3369,3370,3371,3389,3404,3476,3493,3517,3527,3546,3551,3580,3659,3689,3690,3700,3703,3737,3766,3784,3800,3809,3814,3826,3827,3851,3869,3871,3878,3880,3889,3905,3914,3918,3920,3945,3971,3986,3995,3996,3998,4000,4001,4002,4003,4004,4005,4045,4060,4092,4111,4125,4129,4224,4242,4279,4321,4343,4443,4444,4445,4449,4550,4567,4590,4662,4848,4899,4998,5000,5001,5002,5003,5009,5030,5033,5050,5054,5060,5080,5087,5100,5101,5120,5190,5200,5214,5221,5225,5269,5280,5298,5321,5357,5400,5401,5402,5405,5414,5431,5440,5500,5510,5544,5550,5555,5560,5566,5569,5631,5632,5633,5666,5678,5718,5730,5742,5800,5801,5810,5815,5822,5825,5850,5859,5862,5877,5900,5901,5902,5903,5906,5910,5915,5922,5925,5950,5952,5959,5960,5961,5962,5984,5987,5988,5998,5999,6000,6001,6002,6003,6004,6005,6006,6009,6025,6059,6100,6106,6112,6123,6129,6156,6267,6346,6389,6379,6400,6502,6510,6543,6547,6565,6566,6580,6646,6666,6667,6668,6670,6671,6689,6692,6699,6711,6776,6779,6788,6792,6839,6881,6883,6901,6969,6970,7000,7001,7002,7004,7007,7019,7025,7070,7100,7103,7106,7200,7300,7301,7306,7307,7308,7323,7402,7435,7443,7496,7512,7625,7626,7627,7676,7741,7777,7778,7800,7911,7920,7937,7999,8000,8001,8007,8008,8009,8010,8021,8031,8042,8045,8069,8080,8081,8082,8083,8084,8085,8086,8087,8088,8089,8093,8099,8180,8192,8193,8200,8222,8254,8290,8291,8300,8333,8383,8400,8402,8440,8441,8442,8443,8444,8445,8446,8447,8448,8449,8450,8500,8600,8649,8651,8654,8701,8800,8873,8888,8899,8994,9000,9001,9002,9009,9010,9040,9050,9071,9080,9081,9090,9099,9100,9101,9102,9110,9200,9207,9220,9290,9300,9400,9401,9402,9415,9418,9485,9500,9502,9535,9575,9593,9594,9618,9666,9872,9873,9874,9875,9876,9877,9898,9900,9917,9929,9943,9968,9989,9998,9999,10000,10001,10002,10003,10009,10012,10024,10067,10082,10167,10180,10215,10243,10566,10616,10621,10626,10628,10778,11000,11110,11211,11967,11223,12000,12076,12174,12223,12265,12345,12346,12361,13223,13456,13722,13782,14000,14238,14441,15000,15002,15003,15660,15742,16000,16012,16016,16018,16080,16113,16969,16992,17027,17877,17988,18040,18101,18988,19101,19191,19283,19315,19350,19780,19801,19842,20000,20001,20005,20031,20034,20221,20828,21554,21571,22222,22939,23456,23502,24444,24800,25734,26214,26274,27000,27017,27018,27352,27355,27374,27715,28201,30000,30100,30303,30718,30951,30999,31038,31337,31338,31339,31666,32768,32769,32770,32771,32772,32773,32774,32775,32776,32777,32778,32779,32780,32781,32782,32783,32784,33333,33354,33899,34324,34571,34572,35500,38292,40193,40412,40421,40422,40423,40426,40911,41511,42510,43210,44176,44442,44445,44501,45100,48080,49152,49153,49154,49155,49156,49157,49158,49159,49160,49163,49165,49167,49175,49400,49999,50000,50001,50002,50006,50030,50070,50300,50389,50500,50505,50636,50766,50800,51103,51493,52673,52822,52848,52869,53001,54045,54328,54321,55055,55555,55600,56737,57294,57797,58080,60020,60443,61466,61532,61900,62078,63331,64623,64680,65000,65129,65389', 'TOP 1000', 'admin', '2021-04-14 05:53:14', 'admin', '2021-06-23 09:39:39', '1');
INSERT INTO `scan_pattern` VALUES (4, '常见高危端口', '3', '1', '20,21,22,23,2425,53,69,80,81,82,83,84,85,86,87,88,89,110,111,137,139,143,161,389,443,445,512,513,514,873,1194,1352,1433,1521,1500,1723,2049,2082,2083,2181,2601,2604,3128,3312,3311,3306,3389,3690,4848,5000,5432,5900,5900,5901,5902,5984,6379,7001,7002,7778,8000,8069,8080,8081,8082,8083,8084,8085,8086,8087,8088,8089,8440,8441,8442,8443,8444,8445,8446,8447,8448,8449,8450,9080,9081,9090,9200,9300,11211,27017,27018,50070,50030', '常见高危端口', 'admin', '2021-04-14 05:54:11', 'admin', '2021-04-14 05:54:11', '1');
INSERT INTO `scan_pattern` VALUES (5, '工控系统标准端口', '3', '1', '80,102,443,502,1089,1090,1091,2222,4000,4840,20000,34962,34962,34964,34980,44808,44818,47808', '工控系统标准端口', 'admin', '2021-04-14 05:54:21', 'admin', '2021-04-14 05:54:21', '1');
INSERT INTO `scan_pattern` VALUES (6, '常见流媒体端口', '3', '1', '80,554,1755,3389,4040', '常见流媒体端口', 'admin', '2021-04-14 05:54:22', 'admin', '2021-04-14 05:54:22', '1');
INSERT INTO `scan_pattern` VALUES (7, 'VPN设备常见端口', '3', '1', '49,80,443,500,888,1701,1723,4949,4500,6060,50000', 'VPN设备常见端口', 'admin', '2021-04-14 05:54:23', 'admin', '2021-04-14 05:54:23', '1');
INSERT INTO `scan_pattern` VALUES (8, '交换机路由器常用端口号', '3', '1', '1,7,19,21,22,23,25,31,42,53,67,69,79,80,99,102,109,110,113,119,135,137,138,139,143,161,177,389,443,356', '交换机路由器常用端口号', 'admin', '2021-04-14 05:55:28', 'admin', '2021-04-14 05:55:28', '1');
INSERT INTO `scan_pattern` VALUES (9, '网络摄像头常见端口', '3', '1', '80,110,443,554,2000,34567,3702,37777,37778,5000,8000,8080,8091,8899', '网络摄像头常见端口', 'admin', '2021-04-14 05:55:43', 'admin', '2021-04-14 05:55:43', '1');
INSERT INTO `scan_pattern` VALUES (10, '数据库', '3', '1', '1433,1521,1583,2100,2049,3050,3306,3351,5000,5432,5433,5601,5984,6082,6379,7474,8080,8088,8089,8098,8471,9000,9160,9200,9300,9471,11211,15672,19888,27017,27019,27080,28017,50000,50070,50090', '数据库', 'admin', '2021-04-14 05:56:02', 'admin', '2021-04-14 05:56:02', '1');
INSERT INTO `scan_pattern` VALUES (32, '全面扫描', '1', '1', '1:65535', '全面扫描，端口为1:65535', 'admin', '2020-12-15 19:28:36', 'admin', '2020-12-22 10:47:04', '1');
INSERT INTO `scan_pattern` VALUES (33, '快速扫描', '2', '1', '21,22,23,25,53,80,110,123,161,162,443,554,1234,1433,1521,3306,3389,5060,5432,6379,7001,8009,8080,8088,8089,8443,9090,9999,11211,27017,12', '快速扫描，为常用端口', 'admin', '2020-12-15 19:29:09', 'admin', '2020-12-22 10:42:09', '1');

-- ----------------------------
-- Table structure for similar_asset
-- ----------------------------
CREATE TABLE IF NOT EXISTS `similar_asset`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `doubt_asset_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '未知资产ID',
  `doubt_asset_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '未知资产IP',
  `scene` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '场景',
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `similarity` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相似度',
  `percentage` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '百分比',
  `asset_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产ID',
  `asset_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产IP',
  `asset_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型',
  `asset_clam_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '责任人',
  `business_system` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务系统',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for similar_fingerprint
-- ----------------------------
CREATE TABLE IF NOT EXISTS `similar_fingerprint`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `result_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相似资产的数据ID',
  `asset_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相似资产IP',
  `dobut_asset_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '未知资产ID',
  `dobut_asset_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '未知资产IP',
  `fingerprint_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '指纹数据',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for sniffing_doubt_asset
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sniffing_doubt_asset`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `asset_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型',
  `asset_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产名称',
  `asset_ip` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产IP',
  `source` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备来源 ',
  `stage` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备所处阶段',
  `claim` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否认领',
  `asset_status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备状态',
  `inet4_address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备IPv4 Adderss',
  `asset_mac_address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备Mac Adderss',
  `asset_provincename` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省',
  `asset_city_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '市',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for sniffing_resolver_result
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sniffing_resolver_result`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `asset_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产类型',
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `asset_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产IP',
  `doubt_asset_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '未知资产IP',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `similarity` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相似度',
  `asset_clam_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '责任人',
  `business_system` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务系统',
  `percentage` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '百分比',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for sniffing_task
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sniffing_task`  (
  `task_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务编号(主任务定义编号)',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `exe_status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'ENABLE' COMMENT '任务状态。ENABLE(启动), DISABLE(暂停), FINISHED(完成)',
  `task_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '计划类型，唯一标示该类计划',
  `drive_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '驱动类型(ICMP嗅探 or nmap嗅探)',
  `mode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扫描模式(若选择ICMP嗅探则有，快速扫描、全面扫描和用户自定义扫描)',
  `scan_ip` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '扫描目标IP(扫描的IP段)',
  `scan_ip_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '扫描目标IP文件(选择批量扫描时的Excel文件，格式.xlsx)',
  `scan_port` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '扫描端口(用户自定义时可以设置扫描端口，多个端口有逗号分隔)',
  `is_deep` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否深度嗅探',
  `token` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'token',
  `user_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户IP',
  `probe_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `probe_mac` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `probe_province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `exe_type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行类型 周期 定时任务',
  `start_date` datetime(0) NULL DEFAULT NULL COMMENT '开始时间[备选字段]',
  `end_date` datetime(0) NULL DEFAULT NULL COMMENT '结束时间[备选字段]',
  `exe_cron` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行表达式[备选字段]',
  `remarks` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述[备选字段]',
  PRIMARY KEY (`task_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1526757550936756227 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for sniffing_task_survey
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sniffing_task_survey`  (
  `task_surve_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `sniffing_task_id` bigint(20) UNSIGNED NOT NULL COMMENT '任务ID',
  `es_index` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'es索引',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务状态:(1, ENABLE);(2, DISABLE);(3, FINISHED).',
  `previous_fire_date` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '上一次执行时间',
  `next_fire_date` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '下一次次执行时间',
  `exe_date` datetime(0) NULL DEFAULT NULL COMMENT '计划执行时间',
  `exe_count` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '批量扫描文件IP时的执行次数，同时归类子计划',
  PRIMARY KEY (`task_surve_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1526757551771422723 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

SET FOREIGN_KEY_CHECKS = 1;
