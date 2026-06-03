/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.28(secure)
 Source Server Type    : MySQL
 Source Server Version : 80033
 Source Host           : 172.16.3.28:3306
 Source Schema         : vuln_report_center

 Target Server Type    : MySQL
 Target Server Version : 80033
 File Encoding         : 65001

 Date: 08/11/2023 20:06:33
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
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-scene_score_resutl', 'mady', 'scene_score_resutl.groovy', '2023-01-06 02:44:02', 1, 'EXECUTED', '8:087d658738dd089f05122ccc4328477b', 'createTable tableName=scene_score_resutl', '', NULL, '3.8.9', NULL, NULL, '2973041359');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_poc_verification', 'mady', 'vuln_engine_poc_verification.groovy', '2023-01-06 05:32:09', 6, 'EXECUTED', '8:ba6213f481770a0ecbab5baa4a0a585d', 'createTable tableName=vuln_engine_poc_verification', '', NULL, '3.8.9', NULL, NULL, '2983128569');
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-special_task', 'mady', 'special_task.groovy', '2023-01-06 06:16:45', 7, 'EXECUTED', '8:d6f92102bb4e58968e5ff27c8daa531c', 'createTable tableName=special_task', '', NULL, '3.8.9', NULL, NULL, '2985804814');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_file', 'mady', 'vuln_engine_file.groovy', '2023-01-10 01:10:36', 10, 'EXECUTED', '8:d808dc2cc25841fe99fcfd607349d17e', 'createTable tableName=vuln_engine_file', '', NULL, '3.8.9', NULL, NULL, '3313034960');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine', 'mady', 'vuln_engine.groovy', '2023-01-10 01:49:02', 11, 'EXECUTED', '8:508f1015c53b331edd78ec8617065d96', 'createTable tableName=vuln_engine', '', NULL, '3.8.9', NULL, NULL, '3315341678');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_plugin', 'mady', 'vuln_engine_plugin.groovy', '2023-01-10 01:49:03', 12, 'EXECUTED', '8:99dd8c02e1083f6350905bcb6e6b52b8', 'createTable tableName=vuln_engine_plugin', '', NULL, '3.8.9', NULL, NULL, '3315342116');
INSERT INTO `databasechangelog` VALUES ('2023-01-05-create-table-vuln_engine_poc', 'mady', 'vuln_engine_poc.groovy', '2023-01-10 01:49:03', 13, 'EXECUTED', '8:e765ac23d57fb74947c75637581db3a1', 'createTable tableName=vuln_engine_poc', '', NULL, '3.8.9', NULL, NULL, '3315342324');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-special_task_vuln', 'mady', 'special_task_vuln.groovy', '2023-01-10 07:13:20', 14, 'EXECUTED', '8:3287f6d49903818619df94c56246223b', 'createTable tableName=special_task_vuln', '', NULL, '3.8.9', NULL, NULL, '3334799180');
INSERT INTO `databasechangelog` VALUES ('2023-01-11-create-table-special_task_file', 'mady', 'special_task_file.groovy', '2023-01-11 01:42:53', 15, 'EXECUTED', '8:01412c3a3ddbb7bd9692056808390319', 'createTable tableName=special_task_file', '', NULL, '3.8.9', NULL, NULL, '3401372529');
INSERT INTO `databasechangelog` VALUES ('2023-01-12-create-table-special_task_history', 'mady', 'special_task_history.groovy', '2023-01-12 09:36:26', 16, 'EXECUTED', '8:d355d1e9c47c8f4d7d8c79557a439390', 'createTable tableName=special_task_history', '', NULL, '3.8.9', NULL, NULL, '3516184767');
INSERT INTO `databasechangelog` VALUES ('2023-03-15-create-table-enhance_poc_engine', 'tangfengxin', 'enhance_poc_engine.groovy', '2023-08-21 11:10:07', 17, 'EXECUTED', '8:a644f127672068ab0253fe2d6cca70f3', 'createTable tableName=enhance_poc_engine', '', NULL, '3.8.9', NULL, NULL, '2587403297');
INSERT INTO `databasechangelog` VALUES ('2023-3-15 enhance_poc_engine addColumn time_stamp', 'tangfengxin', 'enhance_poc_engine.groovy', '2023-08-21 11:10:07', 18, 'EXECUTED', '8:d8a21408bdbe95bd982ed817f0b8b814', 'addColumn tableName=enhance_poc_engine', 'add column time_stamp for table enhance_poc_engine', NULL, '3.8.9', NULL, NULL, '2587403297');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-ganged_task', 'tangfx', 'ganged_task.groovy', '2023-09-01 15:33:34', 19, 'EXECUTED', NULL, 'createTable tableName=ganged_task', '', NULL, '3.8.9', NULL, NULL, '3553613606');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-ganged_task_eng', 'tangfx', 'ganged_task_eng.groovy', '2023-09-01 15:33:34', 20, 'EXECUTED', NULL, 'createTable tableName=ganged_task_eng', '', NULL, '3.8.9', NULL, NULL, '3553613936');
INSERT INTO `databasechangelog` VALUES ('2023-08-21-create-table-poly_sync', 'tangfx', 'poly_sync.groovy', '2023-09-01 15:33:35', 21, 'EXECUTED', '8:1dc673423df22497698a20444d1d3796', 'createTable tableName=poly_sync', '', NULL, '3.8.9', NULL, NULL, '3553614251');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-pw_sync_task', 'tangfx', 'pw_sync_task.groovy', '2023-09-01 15:33:35', 22, 'EXECUTED', '8:cfdf4378eb6abaf0a10f7bc3a85e2c41', 'createTable tableName=pw_sync_task', '', NULL, '3.8.9', NULL, NULL, '3553614999');
INSERT INTO `databasechangelog` VALUES ('2023-08-21-create-table-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-09-01 15:33:36', 23, 'EXECUTED', '8:a2507aa52e00692b7190f305f73b5ca4', 'createTable tableName=vuln_dispose_order', '', NULL, '3.8.9', NULL, NULL, '3553616127');
INSERT INTO `databasechangelog` VALUES ('2023-09-01-add-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-09-01 15:33:36', 24, 'EXECUTED', '8:c1025207ae7443a0efc60f24cdc242f6', 'addColumn tableName=vuln_dispose_order', '增加字段【vul_keys】、【vul_info_stat】、【asset_info_range】', NULL, '3.8.9', NULL, NULL, '3553616127');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_sync_task', 'tangfx', 'vuln_sync_task.groovy', '2023-09-01 15:33:37', 25, 'EXECUTED', '8:05e904dcff41d930b56e7586b6ff320f', 'createTable tableName=vuln_sync_task', '', NULL, '3.8.9', NULL, NULL, '3553617181');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_verify_order', 'tangfx', 'vuln_verify_order.groovy', '2023-09-01 15:33:38', 27, 'EXECUTED', '8:41a784eeb925761d1ebecd13a3bdf200', 'createTable tableName=vuln_verify_order', '', NULL, '3.8.9', NULL, NULL, '3553617643');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-09-01 15:33:38', 28, 'EXECUTED', '8:ac692bbf11e769a789236dff6b271fd5', 'createTable tableName=vuln_warning_task', '', NULL, '3.8.9', NULL, NULL, '3553617865');
INSERT INTO `databasechangelog` VALUES ('2023-09-12-add-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-09-12 14:53:22', 29, 'EXECUTED', '8:6080268257928d2d5c2f1983046232be', 'addColumn tableName=vuln_dispose_order', '增加字段【distribute_time】', NULL, '3.8.9', NULL, NULL, '4501603568');
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-special_task_result', 'mady', 'special_task_result.groovy', '2023-09-12 17:29:52', 30, 'EXECUTED', '8:27de626c8968034cd99800461bd550fc', 'createTable tableName=special_task_result', '', NULL, '3.8.9', NULL, NULL, '4510991755');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-ganged_task', 'tangfx', 'ganged_task.groovy', '2023-09-18 16:07:36', 31, 'EXECUTED', NULL, 'modifyDataType columnName=time_stamp, tableName=ganged_task', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '5024456343');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-pw_sync_task', 'tangfx', 'pw_sync_task.groovy', '2023-09-18 16:07:37', 32, 'EXECUTED', '8:a8b774421cee60b0cfea364099018d03', 'modifyDataType columnName=time_stamp, tableName=pw_sync_task', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '5024457335');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_sync_task', 'tangfx', 'vuln_sync_task.groovy', '2023-09-18 16:07:39', 33, 'EXECUTED', '8:4a475fcc0f5bd699fb3bf8015ecdb344', 'modifyDataType columnName=time_stamp, tableName=vuln_sync_task', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '5024459587');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-09-18 16:07:39', 34, 'EXECUTED', '8:5c93176abe8d641d1db6d2abe37cb5cf', 'modifyDataType columnName=time_stamp, tableName=vuln_warning_task', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '5024460098');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-09-18 16:21:56', 35, 'EXECUTED', '8:7203c93c45934d49c1b3d8a83de76f8f', 'modifyDataType columnName=time_stamp, tableName=vuln_dispose_order', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '5025316657');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-add-column-vuln_verify_order', 'tangfx', 'vuln_verify_order.groovy', '2023-09-18 18:14:49', 36, 'EXECUTED', '8:1d6b7f7af2f7340f79639827a41e7170', 'addColumn tableName=vuln_verify_order', '增加字段【distribute_time】', NULL, '3.8.9', NULL, NULL, '5032089803');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-vuln_verify_order', 'tangfx', 'vuln_verify_order.groovy', '2023-09-18 18:14:49', 37, 'EXECUTED', '8:5cbcea8db499daf3732169edc1dcb16f', 'modifyDataType columnName=time_stamp, tableName=vuln_verify_order', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '5032089803');
INSERT INTO `databasechangelog` VALUES ('2023-09-18-modify-column-poly_sync', 'tangfx', 'poly_sync.groovy', '2023-09-19 11:44:16', 38, 'EXECUTED', '8:b7083886403ea3a321401da600a5ba40', 'modifyDataType columnName=time_stamp, tableName=poly_sync', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '5095055853');
INSERT INTO `databasechangelog` VALUES ('2023-09-19-add-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-09-19 13:27:24', 39, 'EXECUTED', '8:8a6450b88b6d5f3a29c0e8d831bfc916', 'addColumn tableName=vuln_warning_task', '增加字段【vul_keys】、【vul_info_stat】、【asset_info_range】', NULL, '3.8.9', NULL, NULL, '5101244009');
INSERT INTO `databasechangelog` VALUES ('2023-09-20-add-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-09-19 13:27:24', 40, 'EXECUTED', '8:058356d356c69eb03f138d73917ff59a', 'addColumn tableName=vuln_warning_task', '增加字段【distribute_time】', NULL, '3.8.9', NULL, NULL, '5101244009');
INSERT INTO `databasechangelog` VALUES ('2023-09-21-add-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-09-19 14:42:02', 41, 'EXECUTED', '8:7dd5e57cb47369a47f14d5e5839b8bad', 'addColumn tableName=vuln_dispose_order', '增加字段【asset_ownerinfo】', NULL, '3.8.9', NULL, NULL, '5105721895');
INSERT INTO `databasechangelog` VALUES ('2023-09-21-add-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-09-19 14:42:03', 42, 'EXECUTED', '8:f634a3b5a548aac8202531fd3fca3f2f', 'addColumn tableName=vuln_warning_task', '增加字段【asset_ownerinfo】', NULL, '3.8.9', NULL, NULL, '5105723031');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_sync_task_lib', 'tangfx', 'vuln_sync_task_lib.groovy', '2023-09-19 17:48:37', 43, 'EXECUTED', '8:c2c3ea322aea16f6165b09a562c8c89e', 'createTable tableName=vuln_sync_task_lib', '', NULL, '3.8.9', NULL, NULL, '5116917518');
INSERT INTO `databasechangelog` VALUES ('2023-01-06-create-table-special_task_verify_result', 'mady', 'special_task_verify_result.groovy', '2023-09-25 10:40:18', 44, 'EXECUTED', '8:f464664b22cfee514633b593182026c5', 'createTable tableName=special_task_verify_result', '', NULL, '3.8.9', NULL, NULL, '5609618594');
INSERT INTO `databasechangelog` VALUES ('2023-09-25-create-table-file_upload', 'tangfx', 'file_upload.groovy', '2023-09-25 10:49:37', 45, 'EXECUTED', '8:5b824a1f69a54b6e64262b19562db2ff', 'createTable tableName=file_upload', '', NULL, '3.8.9', NULL, NULL, '5610178164');
INSERT INTO `databasechangelog` VALUES ('2023-09-25-create-table-vuln_ganged_task', 'tangfx', 'vuln_ganged_task.groovy', '2023-09-26 15:48:11', 46, 'EXECUTED', '8:7a1422da2f6b03fd3e263b246ecefb69', 'createTable tableName=vuln_ganged_task', '', NULL, '3.8.9', NULL, NULL, '5714491489');
INSERT INTO `databasechangelog` VALUES ('2023-09-25-create-table-vuln_ganged_task_eng', 'tangfx', 'vuln_ganged_task_eng.groovy', '2023-09-26 16:07:13', 47, 'EXECUTED', '8:27837452da97b1bbde782846b4859977', 'createTable tableName=vuln_ganged_task_eng', '', NULL, '3.8.9', NULL, NULL, '5715633426');
INSERT INTO `databasechangelog` VALUES ('2023-10-10-create-table-order_response_vuln', 'tangfx', 'order_response_vuln.groovy', '2023-10-10 14:01:04', 49, 'EXECUTED', '8:073557e8f141d4aeb77a99ccc5f09a22', 'createTable tableName=order_response_vuln', '', NULL, '3.8.9', NULL, NULL, '6917664491');
INSERT INTO `databasechangelog` VALUES ('2023-10-10-create-table-order_response_vuln_inst', 'tangfx', 'order_response_vuln_inst.groovy', '2023-10-11 09:31:41', 51, 'EXECUTED', '8:d562171b1633b52af07831eb4aa681dc', 'createTable tableName=order_response_vuln_inst', '', NULL, '3.8.9', NULL, NULL, '6987900908');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-special_task_resources', 'mady', 'special_task_resources.groovy', '2023-10-11 09:36:31', 52, 'EXECUTED', '8:2980cfb778f8a7540f5ef1554b0f93b7', 'createTable tableName=special_task_resources', '', NULL, '3.8.9', NULL, NULL, '6988191443');
INSERT INTO `databasechangelog` VALUES ('2023-10-10-create-table-order_vuln_inst', 'tangfx', 'order_vuln_inst.groovy', '2023-10-11 15:44:50', 54, 'EXECUTED', NULL, 'createTable tableName=order_vuln_inst', '', NULL, '3.8.9', NULL, NULL, '7010289723');
INSERT INTO `databasechangelog` VALUES ('2023-10-11-add-column-file_upload', 'tangfx', 'file_upload.groovy', '2023-10-12 14:35:01', 55, 'EXECUTED', '8:829b78524affaef321fa137a0b1332fa', 'addColumn tableName=file_upload', '增加字段【status_code,status_text,received_resp_time,resp_time_stamp】', NULL, '3.8.9', NULL, NULL, '7092500978');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-special_task_asset', 'mady', 'special_task_asset.groovy', '2023-10-16 11:01:42', 57, 'EXECUTED', '8:5cb9404cb58c2c03f9b14656452f7b73', 'createTable tableName=special_task_asset', '', NULL, '3.8.9', NULL, NULL, '7425301556');
INSERT INTO `databasechangelog` VALUES ('2023-10-16-create-table-security_dev_hash', 'tangfx', 'security_dev_hash.groovy', '2023-10-16 15:02:38', 58, 'EXECUTED', '8:cda820766a6114ca8e449deaae724565', 'createTable tableName=security_dev_hash', '', NULL, '3.8.9', NULL, NULL, '7439759194');
INSERT INTO `databasechangelog` VALUES ('2023-01-10-create-table-asset_mapping_relat', 'mady', 'asset_mapping_relat.groovy', '2023-10-16 16:56:31', 59, 'EXECUTED', '8:180b820943fa2d7ec1810197d6d3f21e', 'createTable tableName=asset_mapping_relat', '', NULL, '3.8.9', NULL, NULL, '7446589146');
INSERT INTO `databasechangelog` VALUES ('2023-08-22-create-table-vuln_verification_order', 'tangfx', 'vuln_verification_order.groovy', '2023-10-16 17:13:30', 60, 'EXECUTED', NULL, 'createTable tableName=vuln_verification_order', '', NULL, '3.8.9', NULL, NULL, '7447631653');
INSERT INTO `databasechangelog` VALUES ('2023-10-16-create-table-security_dev_register_history', 'tangfx', 'security_dev_register_history.groovy', '2023-10-16 20:41:31', 61, 'EXECUTED', '8:4079793547262efbf1af6b4087e3e52b', 'createTable tableName=security_dev_register_history', '', NULL, '3.8.9', NULL, NULL, '7460091188');
INSERT INTO `databasechangelog` VALUES ('2023-10-17-create-table-report_assets', 'mady', 'report_assets.groovy', '2023-10-17 09:42:07', 62, 'EXECUTED', '8:7e5ab5be084fab68136453b6cc2ff4cd', 'createTable tableName=report_assets', '', NULL, '3.8.9', NULL, NULL, '7506926774');
INSERT INTO `databasechangelog` VALUES ('2023-10-17-add-column-vuln_sync_task_lib', 'tangfx', 'vuln_sync_task_lib.groovy', '2023-10-17 18:06:23', 63, 'EXECUTED', '8:307c0d5cabaa8e4e602bec5846596caf', 'addColumn tableName=vuln_sync_task_lib', '增加字段【vul_id】,【cve_id】,【vul_level】', NULL, '3.8.9', NULL, NULL, '7537183904');
INSERT INTO `databasechangelog` VALUES ('2023-10-18-modify-column-order_response_vuln_inst', 'tangfx', 'order_response_vuln_inst.groovy', '2023-10-20 09:19:59', 64, 'EXECUTED', NULL, 'modifyDataType columnName=unit_type, tableName=order_response_vuln_inst', '修改字段【unit_type】建议字段类型为varchar', NULL, '3.8.9', NULL, NULL, '7764798373');
INSERT INTO `databasechangelog` VALUES ('2023-10-23-create-table-test_data_req_data', 'Done', 'test_data_req_data.groovy', '2023-10-24 14:10:25', 65, 'EXECUTED', '8:7f9d3ba6b215ac1a932fa7cac9c37df4', 'createTable tableName=test_data_req_data', '', NULL, '3.8.9', NULL, NULL, '8127825285');
INSERT INTO `databasechangelog` VALUES ('2023-10-23-create-table-test_data_req_data_asset', 'Done', 'test_data_req_data_asset.groovy', '2023-10-24 14:10:25', 66, 'EXECUTED', NULL, 'createTable tableName=test_data_req_data_asset', '', NULL, '3.8.9', NULL, NULL, '8127825510');
INSERT INTO `databasechangelog` VALUES ('2023-10-25-create-table-data_file', 'tangfx', 'data_file.groovy', '2023-10-25 14:37:50', 67, 'EXECUTED', '8:cad1c700b2ff9897977822d644dbf134', 'createTable tableName=data_file', '', NULL, '3.8.9', NULL, NULL, '8215869490');
INSERT INTO `databasechangelog` VALUES ('2023-10-25-add-column-vuln_sync_task', 'tangfx', 'vuln_sync_task.groovy', '2023-10-25 15:15:00', 68, 'EXECUTED', '8:a72edb96af87a297982bf1578975bbe7', 'addColumn tableName=vuln_sync_task', '增加字段【data_file_id】,【name】,【vul_level】', NULL, '3.8.9', NULL, NULL, '8218099211');
INSERT INTO `databasechangelog` VALUES ('2023-10-28-add-column-eng_hash', 'yc', 'order_response_vuln_inst.groovy', '2023-10-28 17:11:58', 69, 'EXECUTED', '8:5cd16b6de50ae8c8a3bfd85628990faf', 'addColumn tableName=order_response', '增加字段【eng_hash】', NULL, '3.8.9', NULL, NULL, '8484318271');
INSERT INTO `databasechangelog` VALUES ('2023-10-28-modify-column-test_data_req_data', 'Done', 'test_data_req_data.groovy', '2023-10-28 21:33:13', 70, 'EXECUTED', '8:2a96c8fede88d018442a52bf5a02de01', 'modifyDataType columnName=data, tableName=test_data_req_data', '修改字段【data】建议字段类型为longblob', NULL, '3.8.9', NULL, NULL, '8499992194');
INSERT INTO `databasechangelog` VALUES ('2023-10-29-modify-column-vul_port', 'tangfx', 'order_response_vuln_inst.groovy', '2023-10-29 15:56:19', 71, 'EXECUTED', '8:860897c5ba67c85ae381ff6ef55f4233', 'modifyDataType columnName=vul_port, tableName=order_response_vuln_inst', '修改字段【vul_port】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '8566178618');
INSERT INTO `databasechangelog` VALUES ('2023-10-29-add-column-scanner_id', 'yc', 'order_response_vuln_inst.groovy', '2023-10-29 17:28:05', 72, 'EXECUTED', '8:a46ddcb6db7fb3230ee2e1562d2b7b30', 'addColumn tableName=order_response_vuln_inst', '增加字段【scanner_id】', NULL, '3.8.9', NULL, NULL, '8571684878');
INSERT INTO `databasechangelog` VALUES ('2023-10-29-modify-column-special_task_asset', 'tangfx', 'special_task_asset.groovy', '2023-10-31 17:22:33', 73, 'EXECUTED', '8:0588e5389edd80a7c833e7c70bef74cd', 'modifyDataType columnName=asset_name, tableName=special_task_asset', '修改字段【asset_name】建议字段长度', NULL, '3.8.9', NULL, NULL, '8744152671');
INSERT INTO `databasechangelog` VALUES ('2023-10-31-modify-column-vuln_dispose_order', 'tangfx', 'vuln_dispose_order.groovy', '2023-10-31 17:22:37', 74, 'EXECUTED', '8:4c5608f171dfc8db5cc0d0f0bc5d5ada', 'modifyDataType columnName=tkt_vul_num, tableName=vuln_dispose_order; modifyDataType columnName=tkt_ast_num, tableName=vuln_dispose_order', '修改字段【tkt_vul_num】【tkt_ast_num】建议字段类型为INT UNSIGNED', NULL, '3.8.9', NULL, NULL, '8744156824');
INSERT INTO `databasechangelog` VALUES ('2023-10-31-modify-column-vuln_ganged_task', 'tangfx', 'vuln_ganged_task.groovy', '2023-10-31 17:22:40', 75, 'EXECUTED', '8:6682508ee623a449f3ee11c0d9fb2f3f', 'modifyDataType columnName=tsk_vul_num, tableName=vuln_ganged_task; modifyDataType columnName=tsk_ast_num, tableName=vuln_ganged_task', '修改字段【tsk_vul_num】【tsk_ast_num】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '8744159871');
INSERT INTO `databasechangelog` VALUES ('2023-10-31-modify-column-vuln_verify_order', 'tangfx', 'vuln_verify_order.groovy', '2023-10-31 17:22:42', 76, 'EXECUTED', '8:f896c1c3d0061762bc9969f542e23f27', 'modifyDataType columnName=tkt_vul_num, tableName=vuln_verify_order', '修改字段【tkt_vul_num】建议字段类型为INT UNSIGNED', NULL, '3.8.9', NULL, NULL, '8744162491');
INSERT INTO `databasechangelog` VALUES ('2023-10-31-modify-column-vuln_warning_task', 'tangfx', 'vuln_warning_task.groovy', '2023-10-31 17:22:43', 77, 'EXECUTED', '8:06f3874d98bb53c57788310c9d8b23b2', 'modifyDataType columnName=tsk_vul_num, tableName=vuln_warning_task; modifyDataType columnName=tsk_ast_num, tableName=vuln_warning_task', '修改字段【tkt_vul_num】【tkt_ast_num】建议字段类型为INT UNSIGNED', NULL, '3.8.9', NULL, NULL, '8744163471');
INSERT INTO `databasechangelog` VALUES ('2023-11-02-modify-column-lv_rsn', 'tangfx', 'order_response_vuln_inst.groovy', '2023-11-02 09:57:55', 78, 'EXECUTED', '8:267eb16872a43acf7fd993ede91026ae', 'modifyDataType columnName=lv_rsn, tableName=order_response_vuln_inst', '修改字段【lv_rsn】建议字段类型为INT UNSIGNED', NULL, '3.8.9', NULL, NULL, '8890276361');
INSERT INTO `databasechangelog` VALUES ('2023-10-17-create-table-report_assets_detail', 'mady', 'report_assets_detail.groovy', '2023-11-03 12:55:12', 79, 'EXECUTED', '8:5e702369d0da2c24926b225f1185c9f8', 'createTable tableName=report_assets_detail', '', NULL, '3.8.9', NULL, NULL, '8987310006');
INSERT INTO `databasechangelog` VALUES ('2023-10-09-create-table-order_response', 'tangfx', 'order_response.groovy', '2023-11-03 18:24:14', 80, 'EXECUTED', '8:1e47f027567d25b92871126caa21a1c2', 'createTable tableName=order_response', '', NULL, '3.8.9', NULL, NULL, '9007053170');
INSERT INTO `databasechangelog` VALUES ('2023-10-11-add-column-order_response', 'tangfx', 'order_response.groovy', '2023-11-03 18:24:14', 81, 'EXECUTED', '8:8b2bbff768883e198d94cccb2718e12f', 'addColumn tableName=order_response', '增加字段【response_state】', NULL, '3.8.9', NULL, NULL, '9007053170');
INSERT INTO `databasechangelog` VALUES ('2023-11-06-add-column-order_response', 'tangfx', 'order_response.groovy', '2023-11-07 15:46:02', 82, 'EXECUTED', '8:682a471142f9b9fb80e997cb385ce80a', 'addColumn tableName=order_response', '增加字段【proc_method】', NULL, '3.8.9', NULL, NULL, '9343161974');
INSERT INTO `databasechangelog` VALUES ('2023-11-07-modify-column-test_data_req_data', 'tangfx', 'test_data_req_data.groovy', '2023-11-07 18:57:38', 83, 'EXECUTED', '8:0f78b7a31549ad330d3f0aacc45d213b', 'modifyDataType columnName=time_stamp, tableName=test_data_req_data', '修改字段【time_stamp】建议字段类型为TIMESTAMP', NULL, '3.8.9', NULL, NULL, '9354657737');

-- ----------------------------
-- Table structure for asset_mapping_relat
-- ----------------------------

CREATE TABLE IF NOT EXISTS `asset_mapping_relat`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `superior_column_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `asset_column_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for data_file
-- ----------------------------

CREATE TABLE IF NOT EXISTS `data_file`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `lcl_task_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '本地工单或指令id',
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '数据名称',
  `data_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '数据类型',
  `object_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联对象ID',
  `reserved` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '冗余扩展字段',
  `file_path` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件sftp路径，sftp根目录 下绝对路径，含文件名',
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT 'data属性原始数据',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `svc_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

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
-- Table structure for enhance_poc_engine
-- ----------------------------

CREATE TABLE IF NOT EXISTS `enhance_poc_engine`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `msg` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `code` int(0) NULL DEFAULT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for file_upload
-- ----------------------------

CREATE TABLE IF NOT EXISTS `file_upload`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别,部侧实际字段为data_type,漏管内部统一定义为order_type',
  `order_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别,部侧实际字段为data_sub_type,漏管内部统一定义为order_sub_type',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '时间戳',
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '签名',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件名',
  `data_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '数据类型',
  `object_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联对象ID，用于快速索引',
  `svc_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '业务类型',
  `reserved` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '冗余扩展字段',
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '内部参数,文件ftp全路径',
  `resp_time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '集团响应消息时间戳',
  `received_resp_time` timestamp(0) NULL DEFAULT NULL COMMENT '接收接口响应时间戳',
  `status_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '返回错误说明',
  `status_code` tinyint(0) NULL DEFAULT NULL COMMENT '响应报文状态',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 82 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '集团响应消息时间戳' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ganged_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `ganged_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` tinyint(0) NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间戳',
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `proc_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置时间',
  `perd` tinyint(0) NULL DEFAULT NULL COMMENT '执行周期次数',
  `unit` tinyint(0) NULL DEFAULT NULL COMMENT '单位',
  `vul_info_range` varchar(8192) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统漏洞范围',
  `tsk_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `trans_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '应用层事务号',
  `rng` tinyint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` tinyint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `tsk_scn` tinyint(0) NULL DEFAULT NULL COMMENT '任务场景',
  `tsk_vul_num` tinyint(0) NULL DEFAULT NULL COMMENT '任务相关本地产品漏洞范围数量',
  `tsk_ast_num` tinyint(0) NULL DEFAULT NULL COMMENT '任务相关资产范围规模数量',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '任务处理方式',
  `tsk_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `eng_num` tinyint(0) NULL DEFAULT NULL COMMENT '安全资源设备数量',
  `source` tinyint(0) NULL DEFAULT NULL COMMENT '指令来源（0-企业本地工单，1-部侧工单）',
  `distribute_stat` tinyint(0) NULL DEFAULT NULL COMMENT '派单状态（0:未派发, 1:已派发）',
  `return_id` bigint(0) NULL DEFAULT NULL COMMENT '回传id',
  `return_time` timestamp(0) NULL DEFAULT NULL COMMENT '回传时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ganged_task_eng
-- ----------------------------

CREATE TABLE IF NOT EXISTS `ganged_task_eng`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `eng_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '安全资源的设备HASH，下级平台上报，在平台范围内唯一',
  `eng_type` tinyint(0) NULL DEFAULT NULL COMMENT '安全资源设备类型',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for order_response
-- ----------------------------

CREATE TABLE IF NOT EXISTS `order_response`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `lcl_order_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '本地工单ID',
  `response_source` tinyint(0) NULL DEFAULT NULL COMMENT '回传数据来源 0-专项任务,1-文件导入',
  `response_state` tinyint(0) NULL DEFAULT NULL COMMENT '回传状态 0-未发送,1-发送',
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '工单的处理方式',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '时间戳',
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '签名',
  `src_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '源角色',
  `src_tkt_procer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处置人信息描述',
  `src_tkt_procer_dept` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处置人所属部门信息描述',
  `dst_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '目的角色',
  `trans_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '要求周期处置时单次返回的序号，处置周期与处置时间参数并存，以处置时间范围作为周期结束判定依据',
  `prc_vul_num` int(0) NULL DEFAULT NULL COMMENT '本次工单处置产品漏洞范围数量',
  `to_prc_ast_num` int(0) NULL DEFAULT NULL COMMENT '本次工单处置资产范围数量',
  `prc_ast_num` int(0) NULL DEFAULT NULL COMMENT '本次工单实际处置资产数量',
  `exRsnLst` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '未排查原因定义，无效全F',
  `exRsnNumLst` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '未排查原因的资产数量分布',
  `dst_vul_info_stat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '系统漏洞工单待处置目标状态',
  `suc_vul_info_num` int(0) NULL DEFAULT NULL COMMENT '处置到达目标状态的系统漏洞实例个数',
  `tkt_result` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '工单处置结果：0- 全部成功、1- 部分失败、2- 全部失败',
  `tkt_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '工单说明',
  `status_code` tinyint(0) NULL DEFAULT NULL COMMENT '响应报文状态',
  `status_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '返回错误说明',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '工单的处理方式' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for order_response_vuln
-- ----------------------------

CREATE TABLE IF NOT EXISTS `order_response_vuln`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `response_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '工单回传ID',
  `lcl_order_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '本地工单ID',
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞部侧编号',
  `eng_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '检出系统漏洞的安全设备HASH，跨级任务返回填写',
  `scanner_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扫描器id',
  `org_vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞的基线化外部发布编号',
  `vul_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞名称',
  `vul_level` tinyint(0) NULL DEFAULT NULL COMMENT '产品漏洞脆弱性级别，参考附录A码表',
  `vul_type` tinyint(0) NULL DEFAULT NULL COMMENT '漏洞类型',
  `asset_num` int(0) NULL DEFAULT NULL COMMENT '影响资产个数',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1186 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for order_response_vuln_inst
-- ----------------------------

CREATE TABLE IF NOT EXISTS `order_response_vuln_inst`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `response_vuln_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT 'order_response_vuln主键',
  `response_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '工单回传ID',
  `lcl_order_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '本地工单ID',
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞部侧编号',
  `org_vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '漏洞的基线化外部发布编号',
  `vul_info_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统漏洞ID',
  `vul_info_stat` tinyint(0) NULL DEFAULT NULL COMMENT '系统漏洞/口令状态',
  `lv_rsn` int(0) UNSIGNED NULL DEFAULT NULL,
  `remed_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统漏洞修复耗时；格式为：“数值+单位”，其中数值：数字 单位：日/周/月',
  `asset_id` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报送资产ID',
  `asset_lcl_id` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '本地资产ID',
  `asset_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产本地名称',
  `vul_addr_type` tinyint(0) NULL DEFAULT NULL COMMENT '脆弱性实例网络协议类型1 – IPv4;2 – IPv6;3 – HTTP;4 – N/A （无效）;5 – 其他',
  `vul_net_addr` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '脆弱实例所在的网络层地址,取决于网络协议类型，可为IP地址或者URL。IP为标准格式，URL包括http/https，端口，域名，子域名，文件和参数，参数取值等',
  `vul_trans_proto` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '脆弱性实例传输协议类型',
  `vul_port` int(0) UNSIGNED NULL DEFAULT NULL,
  `vul_svc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务名称',
  `transfer_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '当前状态的时间戳',
  `is_access` tinyint(0) NULL DEFAULT NULL COMMENT '网络位置0-内网 1-互联网',
  `unit_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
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
  `eng_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `scanner_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扫描器id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1713 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '扫描器id' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for order_vuln_inst
-- ----------------------------

CREATE TABLE IF NOT EXISTS `order_vuln_inst`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `response_vuln_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT 'order_response_vuln主键',
  `response_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '工单回传ID',
  `lcl_order_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '本地工单ID',
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '指令ID',
  `vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '漏洞部侧编号',
  `org_vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '漏洞的基线化外部发布编号',
  `vul_info_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '系统漏洞ID',
  `vul_info_stat` tinyint(0) NULL DEFAULT NULL COMMENT '系统漏洞/口令状态',
  `lv_rsn` tinyint(0) NULL DEFAULT NULL COMMENT '未修复原因',
  `remed_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '系统漏洞修复耗时；格式为：“数值+单位”，其中数值：数字 单位：日/周/月',
  `asset_id` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '报送资产ID',
  `asset_lcl_id` varchar(75) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '本地资产ID',
  `asset_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资产本地名称',
  `vul_addr_type` tinyint(0) NULL DEFAULT NULL COMMENT '脆弱性实例网络协议类型1 – IPv4;2 – IPv6;3 – HTTP;4 – N/A （无效）;5 – 其他',
  `vul_net_addr` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '脆弱实例所在的网络层地址,取决于网络协议类型，可为IP地址或者URL。IP为标准格式，URL包括http/https，端口，域名，子域名，文件和参数，参数取值等',
  `vul_trans_proto` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '脆弱性实例传输协议类型',
  `vul_port` smallint(0) NULL DEFAULT NULL COMMENT '所在端口',
  `vul_svc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务名称',
  `transfer_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '当前状态的时间戳',
  `is_access` tinyint(0) NULL DEFAULT NULL COMMENT '网络位置0-内网 1-互联网',
  `unit_type` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '网络单元类型',
  `vul_inst_cpe` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件CPE',
  `vul_inst_vendor` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件厂商',
  `vul_inst_class` tinyint(0) NULL DEFAULT NULL COMMENT '组件大类',
  `vul_inst_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件名称',
  `vul_inst_ver` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件型号版本',
  `vul_inst_run_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件系统安装路径',
  `vul_inst_file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所在文件名称路径',
  `vul_inst_file_loc` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所在文件行号',
  `vul_inst_os_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件操作系统类型',
  `vul_inst_os_name_ver` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件操作系统发行型号及版本',
  `vul_inst_os_vendor` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件操作系统发行厂商',
  `vul_inst_os_cpe` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件操作系统相关CPE',
  `vul_inst_dev_name_ver` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件硬件设备型号',
  `vul_inst_dev_vendor` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件硬件设备厂商',
  `vul_inst_dev_cpe` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件硬件系统相关CPE',
  `asset_ownerinfo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '资产责任人的联系方式：邮箱和电话，“，”分隔',
  `vul_prior_val` double(5, 2) NULL DEFAULT NULL COMMENT '处置优先级评分[0,100]，-1代表NA',
  `vul_prior_lvl` tinyint(0) NULL DEFAULT NULL COMMENT '脆弱性实例本地处置评级，参考附录A码表',
  `vul_prior_mid` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '评级的优先级模型标识',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for pw_sync_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `pw_sync_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '签名',
  `tsk_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `trans_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '应用层事务号',
  `rng` tinyint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` tinyint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `tsk_scn` tinyint(0) NULL DEFAULT NULL COMMENT '任务场景',
  `tsk_vul_num` int(0) NULL DEFAULT NULL COMMENT '任务相关本地产品漏洞范围数量',
  `tsk_ast_num` int(0) NULL DEFAULT NULL COMMENT '任务相关资产范围规模数量',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '任务处理方式',
  `tsk_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务备注',
  `pw_num` int(0) NULL DEFAULT NULL COMMENT '口令字典个数',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1718275877793402883 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for report_assets
-- ----------------------------

CREATE TABLE IF NOT EXISTS `report_assets`  (
  `lclID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ID` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `assetsType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `IsAccess` int(0) NULL DEFAULT NULL,
  `os` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `middleware` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `db` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `comApp` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `protocol` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `port` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `Svc` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cpu` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `memory` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `chip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `brand` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `URL` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nete` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `org` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `isp` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `start_time` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `end_time` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `asset_status` int(0) NULL DEFAULT NULL,
  `rating_level` int(0) NULL DEFAULT NULL,
  `business_system` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `assets_source` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`lclID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for report_assets_detail
-- ----------------------------

CREATE TABLE IF NOT EXISTS `report_assets_detail`  (
  `detailID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `lclID` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ID` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `assetsType` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `assetModelCode` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `assetVersionNo` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `protocol` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `port` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`detailID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for report_assets_test
-- ----------------------------

CREATE TABLE IF NOT EXISTS `report_assets_test`  (
  `lclID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ID` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `assetsType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `IsAccess` int(0) NULL DEFAULT NULL,
  `os` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `middleware` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `db` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `comApp` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `protocol` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `port` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Svc` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cpu` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `memory` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `chip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `brand` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `URL` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nete` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `org` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `isp` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `start_time` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `end_time` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `asset_status` int(0) NULL DEFAULT NULL,
  `rating_level` int(0) NULL DEFAULT NULL,
  `business_system` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `assets_source` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`lclID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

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
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for security_dev_hash
-- ----------------------------

CREATE TABLE IF NOT EXISTS `security_dev_hash`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `lcl_eng_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '本地安全资源设备id',
  `eng_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '安全资源的设备HASH，下级平台上报，在平台范围内唯一',
  `register_status` tinyint(0) NULL DEFAULT NULL COMMENT '注册状态',
  `register_time` timestamp(0) NULL DEFAULT NULL COMMENT '注册时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for security_dev_register_history
-- ----------------------------

CREATE TABLE IF NOT EXISTS `security_dev_register_history`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别,部侧实际字段为data_type,漏管内部统一定义为order_type',
  `order_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别,部侧实际字段为data_sub_type,漏管内部统一定义为order_sub_type',
  `eng_num` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '安全资源设备数量',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '时间戳',
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `status_code` tinyint(0) NULL DEFAULT NULL COMMENT '响应报文状态',
  `status_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '返回错误说明',
  `received_resp_time` timestamp(0) NULL DEFAULT NULL COMMENT '接收接口响应时间戳',
  `resp_time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '集团响应消息时间戳',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for special_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `ticket_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ticket_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `proc_method` int(0) NULL DEFAULT NULL,
  `ticket_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `tkt_sla` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `src_vul_stat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `dst_vul_stat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `process_status` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `pw` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `assets` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `vulns` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `user_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `under_send_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `scan_task_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 150 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for special_task_asset
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task_asset`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `special_task_id` bigint(0) NULL DEFAULT NULL,
  `asset_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `asset_name` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `asset_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `asset_type` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for special_task_file
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task_file`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `ticket_ids` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `vuln_ids` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `download_url` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `zip_path` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `zip_dir_path` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `data_type` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `file_path` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `file_name` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for special_task_history
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task_history`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `special_task_id` bigint(0) NULL DEFAULT NULL,
  `ticket_number` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `process_status` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `process_result` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `process_operator` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `remarks` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 215 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for special_task_resources
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task_resources`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `special_task_id` bigint(0) NULL DEFAULT NULL,
  `resources_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `resources_hash` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `resources_name` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `resources_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `scan_task_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for special_task_result
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task_result`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `special_task_id` bigint(0) NULL DEFAULT NULL,
  `pvl_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_info_stat` int(0) NULL DEFAULT NULL,
  `lv_rsn` int(0) NULL DEFAULT NULL,
  `remed_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `asset_lcl_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `resources_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_addr_type` int(0) NULL DEFAULT NULL,
  `vul_net_addr` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_trans_proto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_port` int(0) NULL DEFAULT NULL,
  `vul_svc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `transfer_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_inst_cpe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_inst_vendor` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_inst_class` int(0) NULL DEFAULT NULL,
  `vul_inst_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_inst_ver` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_inst_run_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_inst_file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_inst_file_loc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_prior_val` double NULL DEFAULT NULL,
  `vul_prior_lvl` int(0) NULL DEFAULT NULL,
  `vul_prior_mid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `echo_status` int(1) UNSIGNED ZEROFILL NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1045 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for special_task_verify_result
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task_verify_result`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `special_task_id` bigint(0) NULL DEFAULT NULL,
  `pvl_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_info_stat` int(0) NULL DEFAULT NULL,
  `dst_vul_stat` int(0) NULL DEFAULT NULL,
  `suc_vul_num` int(0) NULL DEFAULT NULL,
  `src_tkt_role` int(0) NULL DEFAULT NULL,
  `src_tkt_procer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `src_tkt_procer_dept` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `dst_tkt_role` int(0) NULL DEFAULT NULL,
  `prc_vul_num` int(0) NULL DEFAULT NULL,
  `tkt_result` int(0) NULL DEFAULT NULL,
  `tkt_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `echo_status` int(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for special_task_vuln
-- ----------------------------

CREATE TABLE IF NOT EXISTS `special_task_vuln`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `special_task_id` bigint(0) NULL DEFAULT NULL,
  `vuln_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `vul_name` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `nasl_uuid` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `bsl_vul_val` double NULL DEFAULT NULL,
  `vul_cve` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `vuln_no` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 165 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for test_data_req_data
-- ----------------------------

CREATE TABLE IF NOT EXISTS `test_data_req_data`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `tst_type` tinyint(0) NULL DEFAULT NULL,
  `log_type` tinyint(0) NULL DEFAULT NULL,
  `order_id_list` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `raw_data_type` tinyint(0) NULL DEFAULT NULL,
  `proc_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `vul_info_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `data_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `object_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `svc_type` int(0) NULL DEFAULT NULL,
  `reserved` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `data` longblob NULL,
  `order_id` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `isp_code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `org_code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `order_type` int(0) NULL DEFAULT NULL,
  `order_sub_type` int(0) NULL DEFAULT NULL,
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_dispose_order
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_dispose_order`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` tinyint(0) NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `proc_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置时间',
  `proc_end_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置截止时间',
  `perd` tinyint(0) NULL DEFAULT NULL COMMENT '执行周期次数',
  `unit` tinyint(0) NULL DEFAULT NULL COMMENT '单位',
  `vul_info_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '系统漏洞范围',
  `asset_info_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产信息查询字段, 根据vulInfoRange解析',
  `asset_ownerinfo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产责任人查询字段, 根据vulInfoRange解析',
  `vul_info_stat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '系统漏洞状态,根据vulInfoRange解析',
  `vul_keys` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '产品漏洞查询字段, 根据vulInfoRange解析',
  `pw_dict_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '口令字典范围',
  `src_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '源角色',
  `dst_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '目的角色',
  `src_vul_info_stat` tinyint(0) NULL DEFAULT NULL COMMENT '系统漏洞工单待处置源状态',
  `dst_vul_info_stat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统漏洞工单待处置目标状态（int数组）',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '工单的处理方式',
  `tkt_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `tkt_vul_num` int(0) UNSIGNED NULL DEFAULT NULL,
  `tkt_ast_num` int(0) UNSIGNED NULL DEFAULT NULL,
  `tkt_sla` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '对批量对象的处置覆盖率和超时比例要求',
  `tkt_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单附加说明',
  `source` tinyint(0) NULL DEFAULT NULL COMMENT '指令来源（0-企业本地工单，1-部侧工单）',
  `distribute_stat` tinyint(0) NULL DEFAULT NULL COMMENT '派单状态（0:未派发, 1:已派发）',
  `distribute_time` timestamp(0) NULL DEFAULT NULL COMMENT '派发时间',
  `return_id` bigint(0) NULL DEFAULT NULL COMMENT '回传id',
  `return_time` timestamp(0) NULL DEFAULT NULL COMMENT '回传时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1721418729495920642 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资产责任人查询字段, 根据vulInfoRange解析' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_engine
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_engine`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `engine_category_label` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `engine_type_label` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `engine_source_label` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `is_delete` int(0) NULL DEFAULT NULL,
  `engine_name` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `engine_category` int(0) NULL DEFAULT NULL,
  `engine_type` int(0) NULL DEFAULT NULL,
  `engine_source` int(0) NULL DEFAULT NULL,
  `engine_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `engine_version` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `engine_file_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `help_file_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vuln_engine_file
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_engine_file`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `business_id` bigint(0) NULL DEFAULT NULL,
  `business_type` int(0) NULL DEFAULT NULL,
  `file_name` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `file_path` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `file_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `file_type` int(0) NULL DEFAULT NULL,
  `file_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `data_type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vuln_engine_plugin
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_engine_plugin`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `poc_id` bigint(0) NULL DEFAULT NULL,
  `engine_id` bigint(0) NULL DEFAULT NULL,
  `is_delete` int(0) NULL DEFAULT NULL,
  `plugin_name` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `plugin_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `plugin_version` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `plugin_file_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vuln_engine_poc
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_engine_poc`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `plugin_id` bigint(0) NULL DEFAULT NULL,
  `vul_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `is_delete` int(0) NULL DEFAULT NULL,
  `is_public` int(0) NULL DEFAULT NULL,
  `poc_name` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `poc_type` int(0) NULL DEFAULT NULL,
  `poc_type_label` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `poc_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `poc_source` int(0) NULL DEFAULT NULL,
  `poc_file_desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 501 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vuln_engine_poc_verification
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_engine_poc_verification`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `create_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `poc_id` bigint(0) NULL DEFAULT NULL,
  `vul_id` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `i18n_name` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `vul_type` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `vul_type_label` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `threat_level` int(0) NULL DEFAULT NULL,
  `threat_level_label` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `vul_state` int(0) NULL DEFAULT NULL,
  `vul_state_cn` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for vuln_ganged_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_ganged_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL COMMENT '时间戳',
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `proc_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置时间',
  `proc_end_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置截止时间',
  `perd` tinyint(0) NULL DEFAULT NULL COMMENT '执行周期次数',
  `unit` tinyint(0) NULL DEFAULT NULL COMMENT '单位',
  `vul_info_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '系统漏洞范围',
  `vul_keys` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '产品漏洞查询字段, 根据vulInfoRange解析',
  `vul_info_stat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '系统漏洞状态,根据vulInfoRange解析',
  `asset_info_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产信息查询字段, 根据vulInfoRange解析',
  `asset_ownerinfo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产责任人查询字段, 根据vulInfoRange解析',
  `tsk_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `trans_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '应用层事务号',
  `rng` tinyint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` tinyint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `tsk_scn` tinyint(0) NULL DEFAULT NULL COMMENT '任务场景',
  `tsk_vul_num` int(0) UNSIGNED NULL DEFAULT NULL,
  `tsk_ast_num` int(0) UNSIGNED NULL DEFAULT NULL,
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '任务处理方式',
  `tsk_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `eng_num` int(0) NULL DEFAULT NULL COMMENT '安全资源设备数量',
  `source` tinyint(0) NULL DEFAULT NULL COMMENT '指令来源（0-企业本地工单，1-部侧工单）',
  `distribute_stat` tinyint(0) NULL DEFAULT NULL COMMENT '派单状态（0:未派发, 1:已派发）',
  `distribute_time` timestamp(0) NULL DEFAULT NULL COMMENT '派发时间',
  `return_id` bigint(0) NULL DEFAULT NULL COMMENT '回传id',
  `return_time` timestamp(0) NULL DEFAULT NULL COMMENT '回传时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_ganged_task_eng
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_ganged_task_eng`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `lcl_task_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '本地任务ID',
  `lcl_eng_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '本地安全资源设备id',
  `eng_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '安全资源的设备HASH，下级平台上报，在平台范围内唯一',
  `eng_type` tinyint(0) NULL DEFAULT NULL COMMENT '安全资源设备类型',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 121 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_sync_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_sync_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) UNSIGNED NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` mediumint(0) UNSIGNED NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `tsk_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `trans_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '应用层事务号',
  `rng` tinyint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` tinyint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `tsk_scn` tinyint(0) NULL DEFAULT NULL COMMENT '任务场景',
  `tsk_vul_num` int(0) NULL DEFAULT NULL COMMENT '任务相关本地产品漏洞范围数量',
  `tsk_ast_num` int(0) NULL DEFAULT NULL COMMENT '任务相关资产范围规模数量',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '任务处理方式',
  `tsk_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `vul_num` int(0) NULL DEFAULT NULL COMMENT '产品漏洞个数',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据名称，前端列表显示文件名',
  `data_file_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT 'Primary Key',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1719312123537850370 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '数据名称，前端列表显示文件名' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_sync_task_lib
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_sync_task_lib`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `lcl_task_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '本地任务id',
  `vul_lib_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '产品漏洞知识库id',
  `vul_level` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '脆弱性级别',
  `cve_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'CVE',
  `vul_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '部侧id',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30202 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '脆弱性级别' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_verification_order
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_verification_order`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` tinyint(0) NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳',
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '签名',
  `proc_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处置时间',
  `vul_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '产品漏洞范围',
  `src_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '源角色',
  `dst_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '目的角色',
  `dst_vul_stat` tinyint(0) NULL DEFAULT NULL COMMENT '处置目标状态',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '工单的处理方式',
  `tkt_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `tkt_sla` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '对批量对象的处置覆盖率和超时比例要求',
  `tkt_vul_num` tinyint(0) NULL DEFAULT NULL COMMENT '本地产品漏洞范围数量',
  `tkt_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '工单附加说明',
  `source` tinyint(0) NULL DEFAULT NULL COMMENT '指令来源（0-企业本地工单，1-部侧工单）',
  `distribute_stat` tinyint(0) NULL DEFAULT NULL COMMENT '派单状态（0:未派发, 1:已派发）',
  `return_id` bigint(0) NULL DEFAULT NULL COMMENT '回传id',
  `return_time` timestamp(0) NULL DEFAULT NULL COMMENT '回传时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_verify_order
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_verify_order`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` tinyint(0) NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `proc_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置时间',
  `proc_end_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置截止时间',
  `vul_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '产品漏洞范围',
  `src_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '源角色',
  `dst_tkt_role` tinyint(0) NULL DEFAULT NULL COMMENT '目的角色',
  `dst_vul_stat` tinyint(0) NULL DEFAULT NULL COMMENT '处置目标状态',
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '工单的处理方式',
  `tkt_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `tkt_sla` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '对批量对象的处置覆盖率和超时比例要求',
  `tkt_vul_num` int(0) UNSIGNED NULL DEFAULT NULL,
  `tkt_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单附加说明',
  `source` tinyint(0) NULL DEFAULT NULL COMMENT '指令来源（0-企业本地工单，1-部侧工单）',
  `distribute_stat` tinyint(0) NULL DEFAULT NULL COMMENT '派单状态（0:未派发, 1:已派发）',
  `distribute_time` timestamp(0) NULL DEFAULT NULL COMMENT '派发时间',
  `return_id` bigint(0) NULL DEFAULT NULL COMMENT '回传id',
  `return_time` timestamp(0) NULL DEFAULT NULL COMMENT '回传时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1720320164488552451 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '处置截止时间' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for vuln_warning_task
-- ----------------------------

CREATE TABLE IF NOT EXISTS `vuln_warning_task`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指令ID',
  `isp_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运营商',
  `org_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `order_type` tinyint(0) NULL DEFAULT NULL COMMENT '类别',
  `order_sub_type` tinyint(0) NULL DEFAULT NULL COMMENT '子类别',
  `time_stamp` timestamp(0) NULL DEFAULT NULL,
  `sign` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '签名',
  `proc_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置时间',
  `proc_end_time` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处置截止时间',
  `perd` tinyint(0) NULL DEFAULT NULL COMMENT '执行周期次数',
  `unit` tinyint(0) NULL DEFAULT NULL COMMENT '单位',
  `vul_info_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '系统漏洞范围',
  `asset_info_range` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产信息查询字段, 根据vulInfoRange解析',
  `asset_ownerinfo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产责任人查询字段, 根据vulInfoRange解析',
  `vul_info_stat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '系统漏洞状态,根据vulInfoRange解析',
  `vul_keys` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '产品漏洞查询字段, 根据vulInfoRange解析',
  `tsk_priority` tinyint(0) NULL DEFAULT NULL COMMENT '工单优先级',
  `trans_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '应用层事务号',
  `rng` tinyint(0) NULL DEFAULT NULL COMMENT '事务中划分的任务总数',
  `seq` tinyint(0) NULL DEFAULT NULL COMMENT '本次任务在事务中的序号',
  `tsk_scn` tinyint(0) NULL DEFAULT NULL COMMENT '任务场景',
  `tsk_vul_num` int(0) UNSIGNED NULL DEFAULT NULL,
  `tsk_ast_num` int(0) UNSIGNED NULL DEFAULT NULL,
  `proc_method` tinyint(0) NULL DEFAULT NULL COMMENT '任务处理方式',
  `tsk_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务备注',
  `source` tinyint(0) NULL DEFAULT NULL COMMENT '指令来源（0-企业本地工单，1-部侧工单）',
  `distribute_stat` tinyint(0) NULL DEFAULT NULL COMMENT '派单状态（0:未派发, 1:已派发）',
  `distribute_time` timestamp(0) NULL DEFAULT NULL COMMENT '派发时间',
  `return_id` bigint(0) NULL DEFAULT NULL COMMENT '回传id',
  `return_time` timestamp(0) NULL DEFAULT NULL COMMENT '回传时间',
  `create_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1718088428741660675 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资产责任人查询字段, 根据vulInfoRange解析' ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
