/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.28(secure)
 Source Server Type    : MySQL
 Source Server Version : 80033
 Source Host           : 172.16.3.28:3306
 Source Schema         : vuln_task_center

 Target Server Type    : MySQL
 Target Server Version : 80033
 File Encoding         : 65001

 Date: 08/11/2023 20:09:05
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for databasechangelog
-- ----------------------------

CREATE TABLE IF NOT EXISTS `databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NULL DEFAULT NULL,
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
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of databasechangelog
-- ----------------------------
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-scene_score_resutl', 'mady', 'scene_score_resutl.groovy', '2023-01-06 02:44:02', 1, 'EXECUTED', NULL, 'createTable tableName=scene_score_resutl', '', NULL, '3.8.9', NULL, NULL, '2973041359');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_poc_verification', 'mady', 'vuln_engine_poc_verification.groovy', '2023-01-06 05:32:09', 6, 'EXECUTED', NULL, 'createTable tableName=vuln_engine_poc_verification', '', NULL, '3.8.9', NULL, NULL, '2983128569');
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-special_task', 'mady', 'special_task.groovy', '2023-01-06 06:16:45', 7, 'EXECUTED', NULL, 'createTable tableName=special_task', '', NULL, '3.8.9', NULL, NULL, '2985804814');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_file', 'mady', 'vuln_engine_file.groovy', '2023-01-10 01:10:36', 10, 'EXECUTED', NULL, 'createTable tableName=vuln_engine_file', '', NULL, '3.8.9', NULL, NULL, '3313034960');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine', 'mady', 'vuln_engine.groovy', '2023-01-10 01:49:02', 11, 'EXECUTED', NULL, 'createTable tableName=vuln_engine', '', NULL, '3.8.9', NULL, NULL, '3315341678');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_plugin', 'mady', 'vuln_engine_plugin.groovy', '2023-01-10 01:49:03', 12, 'EXECUTED', NULL, 'createTable tableName=vuln_engine_plugin', '', NULL, '3.8.9', NULL, NULL, '3315342116');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_poc', 'mady', 'vuln_engine_poc.groovy', '2023-01-10 01:49:03', 13, 'EXECUTED', NULL, 'createTable tableName=vuln_engine_poc', '', NULL, '3.8.9', NULL, NULL, '3315342324');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-special_task_vuln', 'mady', 'special_task_vuln.groovy', '2023-01-10 07:13:20', 14, 'EXECUTED', NULL, 'createTable tableName=special_task_vuln', '', NULL, '3.8.9', NULL, NULL, '3334799180');
INSERT INTO `databasechangelog` VALUES ('2023-01-11-create-table-special_task_file', 'mady', 'special_task_file.groovy', '2023-01-11 01:42:53', 15, 'EXECUTED', NULL, 'createTable tableName=special_task_file', '', NULL, '3.8.9', NULL, NULL, '3401372529');
INSERT INTO `databasechangelog` VALUES ('2023-01-12-create-table-special_task_history', 'mady', 'special_task_history.groovy', '2023-01-12 09:36:26', 16, 'EXECUTED', NULL, 'createTable tableName=special_task_history', '', NULL, '3.8.9', NULL, NULL, '3516184767');
INSERT INTO `databasechangelog` VALUES ('2023-03-15-create-table-enhance_poc_engine', 'tangfengxin', 'enhance_poc_engine.groovy', '2023-08-28 09:58:49', 17, 'EXECUTED', NULL, 'createTable tableName=enhance_poc_engine', '', NULL, '3.8.9', NULL, NULL, '3187929573');
INSERT INTO `databasechangelog` VALUES ('2023-3-15 enhance_poc_engine addColumn time_stamp', 'tangfengxin', 'enhance_poc_engine.groovy', '2023-08-28 09:58:49', 18, 'EXECUTED', NULL, 'addColumn tableName=enhance_poc_engine', 'add column time_stamp for table enhance_poc_engine', NULL, '3.8.9', NULL, NULL, '3187929573');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-ganged_task', 'tangfx', 'ganged_task.groovy', '2023-08-28 09:58:50', 19, 'EXECUTED', NULL, 'createTable tableName=ganged_task', '', NULL, '3.8.9', NULL, NULL, '3187931462');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-ganged_task_eng', 'tangfx', 'ganged_task_eng.groovy', '2023-08-28 09:58:50', 20, 'EXECUTED', NULL, 'createTable tableName=ganged_task_eng', '', NULL, '3.8.9', NULL, NULL, '3187931831');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-pw_sync_task', 'tangfx', 'pw_sync_task.groovy', '2023-08-28 09:58:50', 21, 'EXECUTED', NULL, 'createTable tableName=pw_sync_task', '', NULL, '3.8.9', NULL, NULL, '3187932224');
INSERT INTO `databasechangelog` VALUES ('2023-08-21-create-table-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-08-28 09:58:52', 22, 'EXECUTED', NULL, 'createTable tableName=vuln_dispose_order', '', NULL, '3.8.9', NULL, NULL, '3187933943');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_sync_task', 'tangfx', 'vuln_sync_taskv.groovy', '2023-08-28 09:58:53', 23, 'EXECUTED', NULL, 'createTable tableName=vuln_sync_task', '', NULL, '3.8.9', NULL, NULL, '3187935304');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_sync_task_lib', 'tangfx', 'vuln_sync_task_lib.groovy', '2023-08-28 09:58:54', 24, 'EXECUTED', NULL, 'createTable tableName=vuln_sync_task_lib', '', NULL, '3.8.9', NULL, NULL, '3187935625');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_verify_order', 'tangfx', 'vuln_verify_order.groovy', '2023-08-28 09:58:54', 25, 'EXECUTED', NULL, 'createTable tableName=vuln_verify_order', '', NULL, '3.8.9', NULL, NULL, '3187935942');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-08-28 09:58:54', 26, 'EXECUTED', NULL, 'createTable tableName=vuln_warning_task', '', NULL, '3.8.9', NULL, NULL, '3187936277');
INSERT INTO `databasechangelog` VALUES ('2023-08-21-create-table-poly_sync', 'tangfx', 'poly_sync.groovy', '2023-09-01 16:45:15', 27, 'EXECUTED', NULL, 'createTable tableName=poly_sync', '', NULL, '3.8.9', NULL, NULL, '3557918222');
INSERT INTO `databasechangelog` VALUES ('2023-09-01-add-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-09-01 16:45:17', 28, 'EXECUTED', NULL, 'addColumn tableName=vuln_dispose_order', '增加字段【vul_keys】、【vul_info_stat】、【asset_info_range】', NULL, '3.8.9', NULL, NULL, '3557920382');
INSERT INTO `databasechangelog` VALUES ('2023-09-25-create-table-file_upload', 'tangfx', 'file_upload.groovy', '2023-09-27 18:23:37', 29, 'EXECUTED', NULL, 'createTable tableName=file_upload', '', NULL, '3.8.9', NULL, NULL, '5810281049');
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-special_task_result', 'mady', 'special_task_result.groovy', '2023-09-27 18:23:40', 30, 'EXECUTED', NULL, 'createTable tableName=special_task_result', '', NULL, '3.8.9', NULL, NULL, '5810283535');
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-special_task_verify_result', 'mady', 'special_task_verify_result.groovy', '2023-09-27 18:23:40', 31, 'EXECUTED', NULL, 'createTable tableName=special_task_verify_result', '', NULL, '3.8.9', NULL, NULL, '5810283884');
INSERT INTO `databasechangelog` VALUES ('2023-09-12-add-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-09-27 18:23:41', 32, 'EXECUTED', NULL, 'addColumn tableName=vuln_dispose_order', '增加字段【distribute_time】', NULL, '3.8.9', NULL, NULL, '5810284696');
INSERT INTO `databasechangelog` VALUES ('2023-09-25-create-table-vuln_ganged_task', 'tangfx', 'vuln_ganged_task.groovy', '2023-09-27 18:23:43', 33, 'EXECUTED', NULL, 'createTable tableName=vuln_ganged_task', '', NULL, '3.8.9', NULL, NULL, '5810286560');
INSERT INTO `databasechangelog` VALUES ('2023-09-25-create-table-vuln_ganged_task_eng', 'tangfx', 'vuln_ganged_task_eng.groovy', '2023-09-27 18:23:43', 34, 'EXECUTED', NULL, 'createTable tableName=vuln_ganged_task_eng', '', NULL, '3.8.9', NULL, NULL, '5810286910');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-add-column-vuln_verify_order', 'tangfx', 'vuln_verify_order.groovy', '2023-09-27 18:23:44', 35, 'EXECUTED', NULL, 'addColumn tableName=vuln_verify_order', '增加字段【distribute_time】', NULL, '3.8.9', NULL, NULL, '5810287636');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_sync_task', 'tangfx', 'vuln_sync_task.groovy', '2023-10-07 17:59:57', 36, 'EXECUTED', NULL, 'createTable tableName=vuln_sync_task', '', NULL, '3.8.9', NULL, NULL, '6672846898');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_sync_task', 'tangfx', 'vuln_sync_task.groovy', '2023-10-07 17:59:58', 37, 'EXECUTED', NULL, 'modifyDataType columnName=time_stamp, tableName=vuln_sync_task', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '6672846898');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-10-08 09:12:22', 38, 'EXECUTED', NULL, 'modifyDataType columnName=time_stamp, tableName=vuln_warning_task', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '6727590608');
INSERT INTO `databasechangelog` VALUES ('2023-09-19-add-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-10-08 09:12:23', 39, 'EXECUTED', NULL, 'addColumn tableName=vuln_warning_task', '增加字段【vul_keys】、【vul_info_stat】、【asset_info_range】', NULL, '3.8.9', NULL, NULL, '6727590608');
INSERT INTO `databasechangelog` VALUES ('2023-09-20-add-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-10-08 09:12:23', 40, 'EXECUTED', NULL, 'addColumn tableName=vuln_warning_task', '增加字段【distribute_time】', NULL, '3.8.9', NULL, NULL, '6727590608');
INSERT INTO `databasechangelog` VALUES ('2023-09-21-add-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-10-08 09:12:23', 41, 'EXECUTED', NULL, 'addColumn tableName=vuln_warning_task', '增加字段【asset_ownerinfo】', NULL, '3.8.9', NULL, NULL, '6727590608');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-10-08 09:13:41', 42, 'EXECUTED', NULL, 'modifyDataType columnName=time_stamp, tableName=vuln_dispose_order', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '6727669378');
INSERT INTO `databasechangelog` VALUES ('2023-09-21-add-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-10-08 09:13:41', 43, 'EXECUTED', NULL, 'addColumn tableName=vuln_dispose_order', '增加字段【asset_ownerinfo】', NULL, '3.8.9', NULL, NULL, '6727669378');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_verify_order', 'tangfx', 'vuln_verify_order.groovy', '2023-10-08 09:13:44', 44, 'EXECUTED', NULL, 'modifyDataType columnName=time_stamp, tableName=vuln_verify_order', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '6727672031');
INSERT INTO `databasechangelog` VALUES ('2023-10-09-create-table-order_response', 'tangfx', 'order_response.groovy', '2023-10-10 20:00:12', 45, 'EXECUTED', NULL, 'createTable tableName=order_response', '', NULL, '3.8.9', NULL, NULL, '6939257157');
INSERT INTO `databasechangelog` VALUES ('2023-10-10-create-table-order_response_vuln', 'tangfx', 'order_response_vuln.groovy', '2023-10-10 20:00:13', 46, 'EXECUTED', NULL, 'createTable tableName=order_response_vuln', '', NULL, '3.8.9', NULL, NULL, '6939257627');
INSERT INTO `databasechangelog` VALUES ('2023-10-10-create-table-order_vuln_inst', 'tangfx', 'order_vuln_inst.groovy', '2023-10-10 20:00:13', 47, 'EXECUTED', NULL, 'createTable tableName=order_vuln_inst', '', NULL, '3.8.9', NULL, NULL, '6939258153');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-special_task_resources', 'mady', 'special_task_resources.groovy', '2023-10-10 20:00:15', 48, 'EXECUTED', NULL, 'createTable tableName=special_task_resources', '', NULL, '3.8.9', NULL, NULL, '6939260149');
INSERT INTO `databasechangelog` VALUES ('2023-10-11-add-column-order_response', 'tangfx', 'order_response.groovy', '2023-10-12 13:32:01', 49, 'EXECUTED', NULL, 'addColumn tableName=order_response', '增加字段【response_state】', NULL, '3.8.9', NULL, NULL, '7088763413');
INSERT INTO `databasechangelog` VALUES ('2023-10-10-create-table-order_response_vuln_inst', 'tangfx', 'order_response_vuln_inst.groovy', '2023-10-12 13:32:02', 50, 'EXECUTED', NULL, 'createTable tableName=order_response_vuln_inst', '', NULL, '3.8.9', NULL, NULL, '7088764278');
INSERT INTO `databasechangelog` VALUES ('2023-10-11-add-column-file_upload', 'tangfx', 'file_upload.groovy', '2023-10-12 14:47:55', 51, 'EXECUTED', NULL, 'addColumn tableName=file_upload', '增加字段【status_code,status_text,received_resp_time,resp_time_stamp】', NULL, '3.8.9', NULL, NULL, '7093316866');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-asset_mapping_relat', 'mady', 'asset_mapping_relat.groovy', '2023-10-17 14:14:08', 52, 'EXECUTED', NULL, 'createTable tableName=asset_mapping_relat', '', NULL, '3.8.9', NULL, NULL, '7523281157');
INSERT INTO `databasechangelog` VALUES ('2023-10-16-create-table-security_dev_hash', 'tangfx', 'security_dev_hash.groovy', '2023-10-17 14:14:11', 54, 'EXECUTED', NULL, 'createTable tableName=security_dev_hash', '', NULL, '3.8.9', NULL, NULL, '7523286207');
INSERT INTO `databasechangelog` VALUES ('2023-10-16-create-table-security_dev_register_history', 'tangfx', 'security_dev_register_history.groovy', '2023-10-17 14:14:12', 55, 'EXECUTED', NULL, 'createTable tableName=security_dev_register_history', '', NULL, '3.8.9', NULL, NULL, '7523286504');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-special_task_asset', 'mady', 'special_task_asset.groovy', '2023-10-17 14:14:12', 56, 'EXECUTED', NULL, 'createTable tableName=special_task_asset', '', NULL, '3.8.9', NULL, NULL, '7523287236');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-poly_sync', 'tangfx', 'poly_sync.groovy', '2023-10-18 20:45:27', 57, 'EXECUTED', NULL, 'modifyDataType columnName=time_stamp, tableName=poly_sync', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '7633159836');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-pw_sync_task', 'tangfx', 'pw_sync_task.groovy', '2023-10-18 20:45:28', 58, 'EXECUTED', NULL, 'modifyDataType columnName=time_stamp, tableName=pw_sync_task', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '7633160446');
INSERT INTO `databasechangelog` VALUES ('2023-10-17-add-column-vuln_sync_task_lib', 'tangfx', 'vuln_sync_task_lib.groovy', '2023-10-19 09:37:31', 59, 'EXECUTED', NULL, 'addColumn tableName=vuln_sync_task_lib', '增加字段【vul_id】,【cve_id】,【vul_level】', NULL, '3.8.9', NULL, NULL, '7679483010');
INSERT INTO `databasechangelog` VALUES ('2023-10-25-create-table-data_file', 'tangfx', 'data_file.groovy', '2023-10-25 20:44:23', 60, 'EXECUTED', NULL, 'createTable tableName=data_file', '', NULL, '3.8.9', NULL, NULL, '8237885581');
INSERT INTO `databasechangelog` VALUES ('2023-10-23-create-table-test_data_req_data', 'Done', 'test_data_req_data.groovy', '2023-10-25 20:44:28', 61, 'EXECUTED', NULL, 'createTable tableName=test_data_req_data', '', NULL, '3.8.9', NULL, NULL, '8237891091');
INSERT INTO `databasechangelog` VALUES ('2023-10-25-add-column-vuln_sync_task', 'tangfx', 'vuln_sync_task.groovy', '2023-10-25 20:44:31', 62, 'EXECUTED', NULL, 'addColumn tableName=vuln_sync_task', '增加字段【data_file_id】,【name】,【vul_level】', NULL, '3.8.9', NULL, NULL, '8237893772');
INSERT INTO `databasechangelog` VALUES ('2023-10-17-create-table-report_assets', 'mady', 'report_assets.groovy', '2023-10-26 22:37:33', 63, 'EXECUTED', NULL, 'createTable tableName=report_assets', '', NULL, '3.8.9', NULL, NULL, '8331074183');
INSERT INTO `databasechangelog` VALUES ('2023-10-28-add-column-eng_hash', 'yc', 'order_response_vuln_inst.groovy', '2023-10-28 21:59:50', 64, 'EXECUTED', NULL, 'addColumn tableName=order_response', '增加字段【eng_hash】', NULL, '3.8.9', NULL, NULL, '8501607791');
INSERT INTO `databasechangelog` VALUES ('2023-10-28-modify-column-test_data_req_data', 'Done', 'test_data_req_data.groovy', '2023-10-28 21:59:54', 65, 'EXECUTED', NULL, 'modifyDataType columnName=data, tableName=test_data_req_data', '修改字段【data】建议字段类型为longblob', NULL, '3.8.9', NULL, NULL, '8501611652');

-- ----------------------------
-- Table structure for asset_mapping_relat
-- ----------------------------

CREATE TABLE IF NOT EXISTS `asset_mapping_relat`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `superior_column_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `asset_column_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for classify
-- ----------------------------

CREATE TABLE IF NOT EXISTS `classify`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '分类名称',
  `sort` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '页面排序',
  `remarks` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for classify_version
-- ----------------------------

CREATE TABLE IF NOT EXISTS `classify_version`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `classify_id` bigint(0) UNSIGNED NOT NULL COMMENT '分类ID',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '版本名称',
  `icon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '图标',
  `remarks` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1704683374145355779 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for databasechangeloglock
-- ----------------------------

CREATE TABLE IF NOT EXISTS `databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for operate_task_center
-- ----------------------------

CREATE TABLE IF NOT EXISTS `operate_task_center`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `order_type` int(0) NULL DEFAULT NULL COMMENT '一级指令类别',
  `order_subType` int(0) NULL DEFAULT NULL COMMENT '二级指令类别，工单或任务类型',
  `time_stamp` varchar(0) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '时间戳',
  `proc_time` varchar(0) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '处置生效的起止时间，超时应返回结果',
  `vul_range` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '通用产品漏洞范围',
  `vul_info_range` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '系统漏洞范围',
  `tsk_req_params` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '请求任务参数',
  `vul_tkt_req_params` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '产品漏洞工单请求参数',
  `vul_info_tkt_rsp_params` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '系统漏洞工单响应参数',
  `vul_tkt_rsp_params` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '产品漏洞工单响应参数',
  `vul_info_tkt_req_params` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '系统漏洞工单请求参数',
  `data` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附加数据',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for operate_task_range
-- ----------------------------

CREATE TABLE IF NOT EXISTS `operate_task_range`  (
  `id` int(0) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for order_vuln_inst
-- ----------------------------

CREATE TABLE IF NOT EXISTS `order_vuln_inst`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `response_vuln_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT 'order_response_vuln主键',
  `response_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '工单回传ID',
  `lcl_order_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '本地工单ID',
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞部侧编号',
  `org_vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞的基线化外部发布编号',
  `vul_info_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统漏洞ID',
  `vul_info_stat` tinyint(0) NULL DEFAULT NULL COMMENT '系统漏洞/口令状态',
  `lv_rsn` tinyint(0) NULL DEFAULT NULL COMMENT '未修复原因',
  `remed_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统漏洞修复耗时；格式为：“数值+单位”，其中数值：数字 单位：日/周/月',
  `asset_id` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报送资产ID',
  `asset_lcl_id` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '本地资产ID',
  `asset_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产本地名称',
  `vul_addr_type` tinyint(0) NULL DEFAULT NULL COMMENT '脆弱性实例网络协议类型1 – IPv4;2 – IPv6;3 – HTTP;4 – N/A （无效）;5 – 其他',
  `vul_net_addr` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '脆弱实例所在的网络层地址,取决于网络协议类型，可为IP地址或者URL。IP为标准格式，URL包括http/https，端口，域名，子域名，文件和参数，参数取值等',
  `vul_trans_proto` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '脆弱性实例传输协议类型',
  `vul_port` smallint(0) NULL DEFAULT NULL COMMENT '所在端口',
  `vul_svc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务名称',
  `transfer_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '当前状态的时间戳',
  `is_access` tinyint(0) NULL DEFAULT NULL COMMENT '网络位置0-内网 1-互联网',
  `unit_type` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '网络单元类型',
  `vul_inst_cpe` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件CPE',
  `vul_inst_vendor` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件厂商',
  `vul_inst_class` tinyint(0) NULL DEFAULT NULL COMMENT '组件大类',
  `vul_inst_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件名称',
  `vul_inst_ver` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件型号版本',
  `vul_inst_run_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件系统安装路径',
  `vul_inst_file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所在文件名称路径',
  `vul_inst_file_loc` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所在文件行号',
  `vul_inst_os_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件操作系统类型',
  `vul_inst_os_name_ver` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件操作系统发行型号及版本',
  `vul_inst_os_vendor` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件操作系统发行厂商',
  `vul_inst_os_cpe` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件操作系统相关CPE',
  `vul_inst_dev_name_ver` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件硬件设备型号',
  `vul_inst_dev_vendor` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件硬件设备厂商',
  `vul_inst_dev_cpe` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件硬件系统相关CPE',
  `asset_ownerinfo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产责任人的联系方式：邮箱和电话，“，”分隔',
  `vul_prior_val` double(5, 2) NULL DEFAULT NULL COMMENT '处置优先级评分[0,100]，-1代表NA',
  `vul_prior_lvl` tinyint(0) NULL DEFAULT NULL COMMENT '脆弱性实例本地处置评级，参考附录A码表',
  `vul_prior_mid` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评级的优先级模型标识',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for poly_sync
-- ----------------------------

CREATE TABLE IF NOT EXISTS `poly_sync`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `data_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别',
  `data_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `dev_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备唯一标识(Hash): 将IspCode 、OrgCode、设备MAC字符串拼接后取SHA256摘要',
  `dec_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备IP',
  `perd_type` tinyint(0) NULL DEFAULT NULL COMMENT '协商业务类型',
  `syc_perd` int(0) NULL DEFAULT NULL COMMENT '同步周期（小时，范围1~7200）',
  `syc_num` int(0) NULL DEFAULT NULL COMMENT '每周期同步产品漏洞数量上限（个，1~100000）',
  `rept_perd` int(0) NULL DEFAULT NULL COMMENT '上报周期（小时，范围1~3600）上报周期（小时，范围1~3600）',
  `rept_num` int(0) NULL DEFAULT NULL COMMENT '每周期上报产品漏洞数量上限（个，1~50000）',
  `sync_source` tinyint(0) NULL DEFAULT NULL COMMENT '策略同步发起方，0-省侧，1-部侧',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for pw_sync_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `pw_sync_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` tinyint(0) NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `tsk_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `trans_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '应用层事务号',
  `rng` tinyint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` tinyint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `tsk_scn` tinyint(0) NULL DEFAULT NULL COMMENT '任务场景',
  `tsk_vul_num` tinyint(0) NULL DEFAULT NULL COMMENT '任务相关本地产品漏洞范围数量',
  `tsk_ast_num` tinyint(0) NULL DEFAULT NULL COMMENT '任务相关资产范围规模数量',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '任务处理方式',
  `tsk_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `pw_num` int(0) NULL DEFAULT NULL COMMENT '口令字典个数',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1718088344339681283 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for scan_node
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_node`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `classify_id` bigint(0) UNSIGNED NOT NULL COMMENT '分类ID',
  `version_id` bigint(0) UNSIGNED NOT NULL COMMENT '版本ID',
  `flow_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '编排流程ID',
  `name` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '节点名称',
  `url` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '节点url',
  `scan_range` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描范围',
  `type` varchar(4) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描节点类型：1，内网；2，外网。',
  `eng_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部侧下发任务需要的字段：1.主机扫描器；2.WEB扫描器；4.POC引擎；8.弱口令工具；0.其他。多个值用逗号分割',
  `state` varchar(4) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描节点是否可以：1，可用；0，不可用。',
  `username` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描节点用户名（比如：绿盟或者安恒的用户名）',
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描节点密码（比如：绿盟或者安恒的密码）',
  `province_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描节点归属省ID',
  `city_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描节点归属市ID',
  `max_task_count` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '最大任务数量',
  `current_task_count` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '当前任务数量',
  `max_task_ip_count` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '单次任务最大并发数量',
  `plug_ins_ver` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '插件库版本号,无效填N/A',
  `time_stamp` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '插件库版本更新时间戳',
  `eng_vul_num` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞数',
  `plug_ins` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '可检测漏洞数',
  `pocs` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '原理漏洞数',
  `exps` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '可利用原理漏洞数',
  `cpu` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'CPU使用率（单位：%）',
  `disk` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '磁盘使用率（单位：%）',
  `memory` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '内存使用率（单位：%）',
  `remarks` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  `neg_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部侧下发任务需要的字段：1.主机扫描器；2.WEB扫描器；4.POC引擎；8.弱口令工具；0.其他。多个值用逗号分割',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1721344639681605635 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '部侧下发任务需要的字段：1.主机扫描器；2.WEB扫描器；4.POC引擎；8.弱口令工具；0.其他。多个值用逗号分割' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `scanner_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描器ID，如果自己指定扫描器的话，这里记录。不指定为空。（计划为漏扫和弱口令时有效）',
  `classify_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '分类（厂商）ID',
  `scene_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '场景ID（计划为漏扫和弱口令时有效）',
  `task_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '计划名称',
  `task_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '计划类型：漏洞扫描（vuln_scan）、弱口令扫描（weak_password_scan）、基线扫描（base_line_scan）、端口扫描（port_scan）、资产发现（asset_find_scan）',
  `task_state` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '计划状态：未开始（0）、启动（1）、暂停（2）、完成（3）',
  `execute_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '执行类型：定期（1）、周期（2）',
  `start_time` datetime(0) NULL DEFAULT NULL COMMENT '计划开始时间',
  `end_time` datetime(0) NULL DEFAULT NULL COMMENT '计划结束时间',
  `execute_cron` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '周期计划执行的cron',
  `scan_ip` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '扫描IP',
  `scan_ip_query_map` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '查询scan_ip的条件map',
  `scan_port` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描端口',
  `org` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门，多个时使用英文逗号分割',
  `org_exposed` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '暴露面资产部门，多个时使用英文逗号分割',
  `org_ip` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ip专线资产部门，多个时使用英文逗号分割',
  `department` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '科室，多个时使用英文逗号分割',
  `business` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '专业，多个时使用英文逗号分割',
  `business_system` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '业务系统，多个时使用英文逗号分割',
  `select_ip` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '选择的资产IP，多个时使用英文逗号分割',
  `input_ip` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '手动输入的IP，多个时候使用英文逗号分割',
  `file_ip` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '上传扫描的TXT文件里的ip（下发任务时不用再去下载文件），多个时使用英文逗号分割',
  `file_path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '上传扫描的TXT文件路径',
  `network_cloud` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否扫描网络云设备：1是；0否',
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '计划责任人，根据此人的部门、科室、专业匹配扫描器',
  `built_in_task` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否是内置任务（不在任务列表中显示）：1是，0否',
  `flag` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标识计划的类型：1.修复检验；2.暴露面资产检验；3.ip专线资产检验。',
  `remarks` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1719642385764560899 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '是否网络云设备：1是；0否' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task_lm
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task_lm`  (
  `task_id` bigint(0) UNSIGNED NOT NULL COMMENT '主计划ID',
  `template_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞模板：默认值为0，即自动匹配扫描；或弱口令的密码字典id',
  `service_type` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '服务类型：SNMP|SMB|RDP 等等....',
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
  `srv_vul_detect` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描是否启用OpenSSH版本扫描：启用1，不启用0',
  `port_strategy` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '端口策略：value为四选一,standard(标准端口扫描)、fast(快速端口扫描)、user(指定端口扫描)、allports(全端口扫描)',
  `port_strategy_userports` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '指定端口列表：若port_strategy为user有此标签否则无,value为一个或多个端口用逗号分隔'
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '指定端口列表：若port_strategy为user有此标签否则无,value为一个或多个端口用逗号分隔' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task_lm_baseline
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task_lm_baseline`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '节点ID',
  `industry` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模板行业',
  `uuid` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'uuid',
  `class_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模板类型,如操作系统，数据库等',
  `name` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '配置模板名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1564890487183454211 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task_lm_baseline_param
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task_lm_baseline_param`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `baseline_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '基线列表ID',
  `quote` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `display` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `type_field` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1564891869391171586 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task_lm_pwd
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task_lm_pwd`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `template_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `protocol` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `description` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1638491226409082884 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task_lm_report
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task_lm_report`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `survey_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `plan_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '1：开始下载，2：下载中，3：已完成，4：上传完成  ，5：异常',
  `progress` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `error_msg` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `upload_path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1642764763835682819 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task_survey
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task_survey`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` bigint(0) UNSIGNED NOT NULL COMMENT '扫描计划ID',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务状态：未开始（0）、执行中（1）、已完成（2）、失败（3）、暂停（4）',
  `previous_fire_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '上一次执行时间，格式：yyyy-MM-dd HH:mm:ss',
  `next_fire_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '下一次执行时间，格式：yyyy-MM-dd HH:mm:ss',
  `execute_time` datetime(0) NULL DEFAULT NULL COMMENT '本次执行时间',
  `end_time` datetime(0) NULL DEFAULT NULL COMMENT '本次结束时间',
  `es_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'es存储计划结果id',
  `scan_ip_total` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '本次计划扫描ip总数（计划为漏扫和弱口令时有效）',
  `scan_ip_count` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '本次计划已扫描ip数量（计划为漏扫和弱口令时有效）',
  `process` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '计划执行进度',
  `download_report` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '计划列表点击下载报告：0：未点击（计划新增成功时，默认即为0）；1：已点击（控制页面不能再点击下载）；下载成功后为一个完整的路径，比如：/home/sftp/upload/test.zip',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1719651865026605058 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scan_task_trx_pwd
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scan_task_trx_pwd`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `node_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `template_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `protocol` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '如：ftp、oracle...',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'type的值，1,user；2,pwd；3,userPwd',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `description` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1633421861116493826 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scanner
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scanner`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `node_id` bigint(0) UNSIGNED NOT NULL COMMENT '节点ID',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '扫描器名称',
  `login_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '责任人，登录的loginName',
  `org` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '部门',
  `department` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '科室',
  `business` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '专业',
  `remarks` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1693444505458647042 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scene
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scene`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '场景名称',
  `priority_level` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '场景优先级：1最高；2较高；3普通；4较低；5最低',
  `start_time` datetime(0) NULL DEFAULT NULL COMMENT '场景开始时间',
  `start_task_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '开始计划ID',
  `end_time` datetime(0) NULL DEFAULT NULL COMMENT '场景结束时间',
  `end_task_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结束计划ID',
  `org` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '部门，多个时使用英文逗号分割',
  `department` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '科室，多个时使用英文逗号分割',
  `business` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '专业，多个时使用英文逗号分割',
  `business_system` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '业务系统，多个时使用英文逗号分割',
  `select_ip` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '选择的资产IP，多个时使用英文逗号分割',
  `input_ip` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '手动输入的IP，多个时候使用英文逗号分割',
  `file_ip` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '上传扫描的TXT文件里的ip（下发任务时不用再去下载文件），多个时使用英文逗号分割',
  `file_path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '上传扫描的TXT文件路径',
  `node_list` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `scan_frequency` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描频次，为cron表达式',
  `scan_frequency_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '扫描频次名称，供前台展示用',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '场景状态：1已开始；2未开始；3已过期；0为默认办公场景',
  `remarks` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1658745532609519618 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for scene_score_resutl
-- ----------------------------

CREATE TABLE IF NOT EXISTS `scene_score_resutl`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `province_code_label` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `operator_code_label` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `platform_label` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `scene_label` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `score` int(0) NULL DEFAULT NULL,
  `platform` bigint(0) NULL DEFAULT NULL,
  `scene_instance` bigint(0) NULL DEFAULT NULL,
  `scene_instance_label` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `score_json` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for workbench_data_report_config
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_data_report_config`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `sync_mode` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '同步方式（auto自动，manual手动）',
  `sms_remind` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '短信提醒（0不开启，1开启）',
  `email_remind` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '邮件提醒（0不开启，1开启）',
  `message_remind` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '站内信提醒（0不开启，1开启）',
  `sync_cycle` bigint(0) NOT NULL COMMENT '同步周期（小时，范围1~7200）',
  `sync_num` bigint(0) NOT NULL COMMENT '每周期同步产品漏洞数量上限（个，1~100000）',
  `report_cycle` bigint(0) NOT NULL COMMENT '上报周期（小时，范围1~3600）',
  `report_num` bigint(0) NOT NULL COMMENT '每周期上报产品漏洞数量上限（个，1~50000）',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_data_report_filter
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_data_report_filter`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `label` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '标签',
  `filter_field_category` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '过滤字段大类',
  `filter_field` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '过滤字段',
  `operators` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '比较方式',
  `filter_value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '阈值',
  `enable` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '1' COMMENT '0不可用，1可用',
  `matching_num` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '过滤条件匹配条数',
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '备注',
  `notes` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '前端用于展示的记录',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 119 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_platform_data
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_platform_data`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `type` int(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` int(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` int(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `file_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件文件名称',
  `file_path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件文件路径',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_platform_event
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_platform_event`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `type` int(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` int(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` int(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `eventInfo_req_rarams` varchar(2000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '平台事件上报请求',
  `dev_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备唯一标识(Hash)',
  `event_id` int(0) NULL DEFAULT NULL COMMENT '参考事件码表定义',
  `event_source` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '事件标识，填写设备唯一标识Hash',
  `event_description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '事件描述',
  `event_args` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '事件参数',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_platform_log
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_platform_log`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `type` int(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` int(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` int(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `dev_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备唯一标识(Hash)',
  `product` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '产品',
  `login_ip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户IP',
  `dev_ip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备IP',
  `dev_type` int(0) NULL DEFAULT NULL COMMENT '设备自定日志类型[1:249]',
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '日志内容',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_platform_poly_sync
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_platform_poly_sync`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` int(0) UNSIGNED NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `data_type` int(0) NOT NULL COMMENT '一级数据类型',
  `data_sub_type` int(0) NOT NULL COMMENT '二级数据类型',
  `time_stamp` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '签名',
  `dev_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '设备唯一标识',
  `dec_ip` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '设备IP',
  `syc_perd` int(0) NOT NULL COMMENT '同步周期（小时，范围1~7200）',
  `syc_num` int(0) NOT NULL COMMENT '每周期同步产品漏洞数量上限（个，1~100000）',
  `rept_perd` int(0) NOT NULL COMMENT '上报周期（小时，范围1~3600）',
  `rept_num` int(0) NOT NULL COMMENT '每周期上报产品漏洞数量上限（个，1~50000）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_platform_status
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_platform_status`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `type` int(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` int(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` int(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `dev_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备唯一标识(Hash)',
  `event_ip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备IP',
  `dev_type` int(0) NULL DEFAULT NULL COMMENT '设备类型',
  `token` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '登陆令牌',
  `devInfo_obj` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备信息实例',
  `monit_data_obj` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '监控数据实例',
  `work_order_data_obj` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '工单数据实例',
  `tas_sta_obj` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务统计实例',
  `net_traffic_obj` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '接口流量实例',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_poc_engine
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_poc_engine`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `time_stamp` timestamp(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '时间戳',
  `is_public` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否发布',
  `dev_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '增强组件hash',
  `category` int(0) UNSIGNED NULL DEFAULT NULL COMMENT '同步历史的类别,1为引擎,2为插件',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `rsp_msg` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '响应描述信息',
  `rsp_status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '响应状态',
  `rsp_code` int(0) UNSIGNED NULL DEFAULT NULL COMMENT '响应状态码',
  `rsp_data` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '响应数据信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_poly_sync
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_poly_sync`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `dev_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备唯一标识',
  `dec_ip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备IP',
  `syc_perd` int(0) NULL DEFAULT NULL COMMENT '同步周期（小时，范围1~7200）',
  `syc_num` int(0) NULL DEFAULT NULL COMMENT '每周期同步产品漏洞数量上限（个，1~100000）',
  `rept_perd` int(0) NULL DEFAULT NULL COMMENT '上报周期（小时，范围1~3600）',
  `rept_num` int(0) NULL DEFAULT NULL COMMENT '每周期上报产品漏洞数量上限（个，1~50000）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_product_vuln_info
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_product_vuln_info`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `vul_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞名称',
  `vul_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞编号，部侧核准',
  `lcl_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '下级本地编号',
  `pub_date` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发布时间',
  `pub_org` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发布组织',
  `vul_stat` int(0) NULL DEFAULT NULL COMMENT '产品漏洞状态',
  `vul_type` int(0) NULL DEFAULT NULL COMMENT '漏洞类型GB/T 30279-2020分\r\n类，参考附录产品漏洞分类码\r\n表',
  `vul_level` int(0) NULL DEFAULT NULL COMMENT '脆弱性级别，参考附录码表',
  `asset_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '影响资产类型（CPE格式）',
  `vul_desc` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞原理描述',
  `remed` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修复建议说明',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_system_vuln_info
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_system_vuln_info`  (
  `id` bigint(0) NOT NULL DEFAULT 0,
  `vul_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞编号，部侧核准',
  `cve` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'cve',
  `vul_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞名称',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  `pw_dictInst_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '口令实例编号',
  `vul_info_stat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '系统漏洞/口令状态',
  `asset_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `asset_lcl_id` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `asset_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞所在的资产名称',
  `ip_type` int(0) NULL DEFAULT NULL COMMENT '0-IPv4 1-IPv6',
  `asset_ip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '适用主机类型系统漏洞，漏洞\r\n所在IP地址',
  `vul_proto` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '适用主机类型系统漏洞，漏洞\r\n关联协议\r\n例：SSH，HTTPS',
  `vul_port` int(0) NULL DEFAULT NULL COMMENT '适用主机类型系统漏洞，漏洞\r\n关联端口\r\n例：3389',
  `vul_svc` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '适用主机类型系统漏洞，漏洞\r\n关联服务应用名称，如：\r\nnginx, lighthttpd',
  `cpu` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'CPU厂商和型号，使用“，” 分隔',
  `storages` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `chip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '交换芯片厂商和型号使用 “，”分隔',
  `os` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型及其版本使用“，”分隔',
  `middle_ware` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '中间件名称，名称及其版本使 用“，”分隔',
  `databass` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `asset_ownerinfo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资产责任人的联系方式：邮箱\r\n和电话，“，”分隔',
  `unit_view` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'Json文本。其他分类视角，例 如unitViewDim:组织架构,分\r\n类例如 unitViewClass1:研发 部,unitViewClass1.1:研发1 组',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = 'cve' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `vul_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞名称',
  `vul_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞编号，部侧核准',
  `lcl_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '下级本地编号',
  `pub_date` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发布时间',
  `pub_org` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发布组织CNCERT:*,MVMS:*,CITSEC:*,CNCERT:*,MITRE:*,CVSS:*',
  `cnnvd` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'cnnvd',
  `cve` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'cve',
  `vul_stat` int(0) NULL DEFAULT NULL COMMENT '产品漏洞状态：参考附录码表',
  `vul_type` int(0) NULL DEFAULT NULL COMMENT '漏洞类型GB/T 30279-2020分类，参考附录产品漏洞分类码表',
  `vul_level` int(0) NULL DEFAULT NULL COMMENT '脆弱性级别，参考附录码表',
  `asset_type` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `vul_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `remed` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '工单id(产品漏洞同步任务或上传任务)',
  `order_type` int(0) NULL DEFAULT NULL COMMENT '类型(1:同步,2:上传)',
  `create_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 42434 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = 'cnnvd' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_business_statistics
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_business_statistics`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `data_type` bigint(0) NOT NULL COMMENT '一级数据类型(1 – 业务统计；2 – 设备管理)',
  `data_sub_type` bigint(0) NOT NULL COMMENT '二级数据类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `src_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '发送方角色',
  `dst_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '接收方角色',
  `proc_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '处置生效的起止时间(精确到 秒)，采用YmdHis(Y = 年,m=月,d=日,H=时,i=分,s=秒)的格式，起止时间使用“-”连接例如: 20210515121022-20210519121022',
  `local_total` bigint(0) NULL DEFAULT NULL COMMENT '本地工单总数',
  `local_tbd` bigint(0) NULL DEFAULT NULL COMMENT '本地待办工单数量',
  `task_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务类型',
  `task_num` bigint(0) NULL DEFAULT NULL COMMENT '任务数量',
  `num_vulInfo` bigint(0) NULL DEFAULT NULL COMMENT '本地系统漏洞数量',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_order
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_order`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` bigint(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` bigint(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` bigint(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `src_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '发送方角色',
  `dst_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '接收方角色',
  `proc_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '处置生效的起止时间(精确到 秒)，采用YmdHis(Y = 年,m=月,d=日,H=时,i=分,s=秒)的格式，起止时间使用“-”连接例如: 20210515121022-20210519121022',
  `vul_range` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT 'vulRange使用 SQL的 Where 查询构造模式定义查询条件与解析,同时该参数使用 base64进行编码。例如: vulRange = base64_encode(\'(assetType like \"windows%\" and vulLevel = 1) and (vulType = 1 or vulType = 6)\'); 其中编码过程需要支持比较运\r\n算符和逻辑运算符，参考附录码表。查询字段定义参考vulKeys参数内容。',
  `pw_dict_range` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'pwDictRange使用 SQL的Where 查询构造模式进行构造 查询条件与解析,同时该参数使 用 base64进行编码。例如: pwDictRange = base64_encode(‘(pwDicType = 1)’);其中编码过程需要支持比较运算符和逻辑运算符,查询条件为pwDictKeys',
  `file_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件文件名称',
  `file_path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件文件路径',
  `src_vul_stat` bigint(0) NULL DEFAULT NULL COMMENT '系统漏洞工单待处置源状 态，参考系统漏洞状态码 表',
  `dst_vul_stat` bigint(0) NULL DEFAULT NULL COMMENT '系统漏洞工单待处置目标状态，参考系统漏洞状态码表',
  `proc_method` bigint(0) NULL DEFAULT NULL COMMENT '系统漏洞工单的处理方式，参考工单处置方式码表',
  `tsk_priority` bigint(0) NULL DEFAULT NULL COMMENT '任务优先级:1，紧急；2，普通；3，一般',
  `tkt_sla` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '对批量对象的处置覆盖率 和超时比例要求，“，” 隔开（百分比）',
  `tsk_info` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `distribute_stat` bigint(0) NULL DEFAULT 0 COMMENT '派单状态（0:未派发, 1:已派发）',
  `scan_task_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '扫描任务id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 188 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_order_result
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_order_result`  (
  `result_order_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  `order_result_stat` int(0) NOT NULL DEFAULT 0 COMMENT '工单结果状态（0未接收，1已接受）',
  `order_result_time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '接收到工单结果的时间戳',
  `return_stat` int(0) NOT NULL DEFAULT 0 COMMENT '上报状态（0待上报，1已上报）',
  `return_mode` int(0) NULL DEFAULT NULL COMMENT '上报方式（0自动，1手动）',
  `return_time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '上报的时间戳',
  `vuln_num` int(0) NULL DEFAULT NULL COMMENT '待上报漏洞数量',
  `filter_vuln_num` int(0) NULL DEFAULT NULL COMMENT '过滤的漏洞数量',
  `filter_labels` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '生效的过滤条件',
  PRIMARY KEY (`result_order_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_order_result_asset
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_order_result_asset`  (
  `result_asset_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `result_order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '工单结果id',
  `result_vuln_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞结果id',
  `vuln_id_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'id类型（vuln  pwd）',
  `asset_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '影响资产id',
  `asset_ip` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资产IP',
  `asset_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资产类型',
  `asset_group_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '业务系统id',
  `asset_org_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '组织机构id',
  `import_level` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资产重要等级',
  `filter_hit_stat` int(0) NULL DEFAULT 0 COMMENT '过滤状态（0未被过滤，1被过滤）',
  `filter_mode` int(0) NULL DEFAULT 0 COMMENT '过滤方式（0自动，1手动上报，2手动过滤）',
  `return_stat` int(0) NULL DEFAULT 0 COMMENT '上报状态（0待上报，1已上报）',
  `filter_labels` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '生效的过滤条件',
  PRIMARY KEY (`result_asset_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_order_result_vuln
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_order_result_vuln`  (
  `result_vuln_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `result_order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '工单结果id',
  `vuln_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞编号，部侧核准/口令字典id',
  `vuln_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞名称/口令字典名称',
  `vuln_id_type` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'id类型（vuln  pwd）',
  `vuln_type` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞类型GB/T 30279-2020分类，参考附录产品漏洞分类码表',
  `vuln_level` int(0) NULL DEFAULT NULL COMMENT '脆弱性级别，参考附录码表',
  `filter_hit_stat` int(0) NULL DEFAULT 0 COMMENT '过滤状态（0未被过滤，1被过滤）',
  `filter_mode` int(0) NULL DEFAULT NULL COMMENT '过滤方式（0自动，1手动上报，2手动过滤）',
  `return_stat` int(0) NULL DEFAULT 0 COMMENT '上报状态（0未上报，1已上报）',
  `risk_points` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞风险值',
  `assets_num` int(0) NULL DEFAULT NULL COMMENT '待上报的影响资产数量',
  `filter_assets_num` int(0) NULL DEFAULT NULL COMMENT '过滤的资产数量',
  `filter_labels` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '生效的过滤条件',
  PRIMARY KEY (`result_vuln_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_order_return
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_order_return`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` bigint(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` bigint(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` bigint(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `src_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '发送方角色',
  `src_tkt_procer` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '处置人信息描述，格式如下：（电子邮件地址，姓名，电话），无内容项填写 “NA”',
  `src_tkt_procer_dept` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '处置人所属部门信息描述',
  `dst_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '接收方角色',
  `dst_vul_info_stat` bigint(0) NULL DEFAULT NULL COMMENT '系统漏洞工单待处置目标状态，如无则与工单请求 一致，参考系统漏洞状态码表',
  `suc_vul_info_num` bigint(0) NULL DEFAULT NULL COMMENT '处置到达目标状态的系统漏洞实例个数',
  `suc_vul_info_seqs` varchar(5000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `tkt_result` bigint(0) NULL DEFAULT NULL COMMENT '工单处置结果： 0- 全部成功；0- 部分失败；2-全部失败',
  `tkt_info` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `vul_num` bigint(0) NULL DEFAULT NULL COMMENT '返回的产品漏洞数据个数',
  `file_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件文件名称',
  `file_path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '附件文件路径',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` bigint(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` bigint(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` bigint(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `src_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '发送方角色',
  `dst_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '接收方角色',
  `tsk_req_params` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务请求',
  `tsk_priority` bigint(0) NULL DEFAULT NULL COMMENT '任务优先级:1，紧急；2，普通；3，一般',
  `trans_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '应用层事务号，为多个任务标识同属一个事务。用于大范围数据拆分多次 处理，如漏洞库同步，大范围漏洞预警等；',
  `rng` bigint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` bigint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `proc_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '处置生效的起止时间(精确到 秒)，采用YmdHis(Y = 年,m=月,d=日,H=时,i=分,s=秒)的格式，起止时间使用“-”连接例如: 20210515121022-20210519121022',
  `tsk_scn` bigint(0) NULL DEFAULT NULL COMMENT '任务场景: 0-数据同步； 1-工单配套，事务号为工单编号；2-通告预警；3-其他',
  `tsk_info` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `vul_range` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT 'vulRange使用 SQL的 Where 查询构造模式定义查询条件与解析,同时该参数使用 base64进行编码。例如: vulRange = base64_encode(\'(assetType like \"windows%\" and vulLevel = 1) and (vulType = 1 or vulType = 6)\'); 其中编码过程需要支持比较运\r\n算符和逻辑运算符，参考附录码表。查询字段定义参考vulKeys参数内容。',
  `vul_num` int(0) UNSIGNED NULL DEFAULT NULL COMMENT '产品漏洞数量',
  `vul_lst` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '产品漏洞列表',
  `update_num` int(0) NULL DEFAULT NULL COMMENT '修改产品漏洞/口令字典数据数量',
  `add_num` int(0) NULL DEFAULT NULL COMMENT '添加产品漏洞/口令字典数据数量',
  `pw_dict_num` int(0) UNSIGNED NULL DEFAULT NULL COMMENT '口令字段数量',
  `pw_dict_lst` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '口令字典列表',
  `distribute_stat` bigint(0) NULL DEFAULT 0 COMMENT '派单状态（0:未派发, 1:已派发）',
  `scan_task_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '扫描任务id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 303 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '修改产品漏洞/口令字典数据数量' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_task_list
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_task_list`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `vuln_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '漏洞编号，部侧核准',
  `pw_dict_id` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '口令字典ID',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_vuln_task_upload
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_vuln_task_upload`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` bigint(0) NOT NULL COMMENT '类型1，指令下发；2，主动上报',
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '指令ID；表示该消息的唯一标识；指令下发：该ID为通信行业主管部门平台生成，全局唯一。\r\n主动上报：该ID为企业侧平台自主编码，企业内唯一。',
  `isp_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '省份',
  `order_type` bigint(0) NOT NULL COMMENT '一级指令类别',
  `order_sub_type` bigint(0) NOT NULL COMMENT '二级指令类别,工单或任务类型',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '发出指令时的时间戳',
  `sign` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '签名',
  `src_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '发送方角色',
  `dst_tkt_role` bigint(0) NULL DEFAULT NULL COMMENT '接收方角色',
  `tsk_req_params` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务请求',
  `tsk_priority` bigint(0) NULL DEFAULT NULL COMMENT '任务优先级:1，紧急；2，普通；3，一般',
  `trans_id` bigint(0) NULL DEFAULT NULL COMMENT '应用层事务号，为多个任务标识同属一个事务。用于大范围数据拆分多次 处理，如漏洞库同步，大范围漏洞预警等；',
  `rng` bigint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` bigint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `proc_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '处置生效的起止时间(精确到 秒)，采用YmdHis(Y = 年,m=月,d=日,H=时,i=分,s=秒)的格式，起止时间使用“-”连接例如: 20210515121022-20210519121022',
  `tsk_scn` bigint(0) NULL DEFAULT NULL COMMENT '任务场景: 0-数据同步； 1-工单配套，事务号为工单编号；2-通告预警；3-其他',
  `tsk_info` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `vul_num` bigint(0) NULL DEFAULT NULL COMMENT '返回的产品漏洞数据个数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for workbench_web_vuln_info
-- ----------------------------

CREATE TABLE IF NOT EXISTS `workbench_web_vuln_info`  (
  `id` int(0) NOT NULL,
  `system_vuln_id` int(0) NULL DEFAULT NULL COMMENT '系统漏洞ID',
  `asset_url` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '于网站类系统漏洞包括http/https，端\r\n口，域名，子域名，文件和参\r\n数，参数取值等',
  `is_access` int(0) NULL DEFAULT NULL COMMENT '0-内网 1-互联网',
  `open_source` int(0) NULL DEFAULT NULL COMMENT '是否采用开源框架',
  `components` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '开源组件名称列表，csv格式',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

SET FOREIGN_KEY_CHECKS = 1;
