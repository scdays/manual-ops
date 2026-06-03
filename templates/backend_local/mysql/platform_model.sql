/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.3.28(secure)
 Source Server Type    : MySQL
 Source Server Version : 80033
 Source Host           : 172.16.3.28:3306
 Source Schema         : platform_model

 Target Server Type    : MySQL
 Target Server Version : 80033
 File Encoding         : 65001

 Date: 08/11/2023 20:11:08
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for basic_business
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_business`  (
  `business_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `business_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务系统名称',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'URL',
  `belong_res` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属业务系统id',
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户ID',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '责任人姓名',
  `user_tel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '责任人联系电话',
  `mail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `org_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属组织结构id',
  `factory_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '厂家',
  `system_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统类型（数据字典code）',
  `org_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组织机构名称',
  `region_id` bigint(0) NULL DEFAULT NULL COMMENT '所属省份',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '系统编码',
  `business_org_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业务主管部门',
  `operation_org_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '运维部门',
  `grading_filing` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1',
  PRIMARY KEY (`business_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_business
-- ----------------------------
INSERT INTO `basic_business` VALUES (1, '互联网资产', '123', '1552197321255170049', 'tangfengxin', '汤凤欣', '', NULL, NULL, 'f3eb2fd0-e9f8-11eb-8159-237b31858f0b', '2b86b8b0-e9f9-11eb-8159-237b31858f0b', NULL, 0, NULL, '1', '1', '1');
INSERT INTO `basic_business` VALUES (9, '网络安全室', NULL, '102', 'zhangmingfeng', '张明峰', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2');
INSERT INTO `basic_business` VALUES (10, '智慧家庭室', '123', '6', 'tangfengxin', '', '', NULL, NULL, 'f3eb2fd0-e9f8-11eb-8159-237b31858f0b', '2b86b8b0-e9f9-11eb-8159-237b31858f0b', NULL, 0, NULL, '1', '1', '3');
INSERT INTO `basic_business` VALUES (11, 'test', '/chart/portal', '1556550655156031490', 'tangfengxin', '汤凤欣', '', NULL, NULL, 'faec8d60-e9f8-11eb-8159-237b31858f0b', '2b86b8b0-e9f9-11eb-8159-237b31858f0b', NULL, 1, '0282', '1', '1', '1');
INSERT INTO `basic_business` VALUES (12, '集团态势感知', NULL, '1529696031702941698', 'xiefei', '谢飞', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2');
INSERT INTO `basic_business` VALUES (13, '十三地市', NULL, '1530080202220806146', 'gaotong', '高桐', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2');
INSERT INTO `basic_business` VALUES (14, 'test11', NULL, '1558010442473435137', 'admin', 'admin', '', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, '1');
INSERT INTO `basic_business` VALUES (15, 'test22', NULL, '1558011480760807425', 'admin', 'admin', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2');
INSERT INTO `basic_business` VALUES (16, 'test', NULL, '1571763192206094338', 'admin', 'admin', '', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, '1');
INSERT INTO `basic_business` VALUES (17, 'test2', NULL, '1571765818154876929', 'admin', 'admin', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1');
INSERT INTO `basic_business` VALUES (18, 'test3', NULL, '1571766211718979585', 'admin', 'admin', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1');
INSERT INTO `basic_business` VALUES (19, '承载网室', NULL, '3', 'yc', '叶辰', 'NXZjN0Uxc3d5VFlMOWJuUWZuNTFydz09', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1529634965623046145', '1');
INSERT INTO `basic_business` VALUES (20, '资产管理平台', NULL, '1671332179448856577', 'madaoyong', '马道永', '12333', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1');
INSERT INTO `basic_business` VALUES (21, 'aaa', NULL, '1671332395463901185', 'test', 'test', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1');

-- ----------------------------
-- Table structure for basic_data_dic
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_data_dic`  (
  `dic_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(0) NULL DEFAULT NULL COMMENT '父级ID',
  `category_id` bigint(0) NULL DEFAULT NULL COMMENT '字典类型主键',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字典名称',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字典值',
  `status` int(0) NULL DEFAULT NULL COMMENT '状态',
  `is_read_only` int(0) NULL DEFAULT NULL COMMENT '只读状态0是可以修改，1是不能修改的',
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`dic_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4118 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_data_dic
-- ----------------------------
INSERT INTO `basic_data_dic` VALUES (9, 0, 14, 'input', 'input', 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (10, 0, 14, 'select', 'select', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (11, 0, 14, 'radio', 'radio', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (12, 0, 15, '系统', '系统', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (13, 0, 15, '属性', '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (14, 0, 14, '业务系统参照', 'reference-businessSystem', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (15, 0, 3, '18U-1000x600x600', '18', 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (16, 0, 3, '24U-1200x600x600', '24', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (17, 0, 3, '27U-1400x600x600', '27', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (18, 0, 3, '32U-1800x600x600', '32', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (19, 0, 3, '37U-1800x600x600', '37', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (20, 0, 3, '42U-2000x600x600', '42', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (21, 0, 5, '月初一月执行一次', '0 0 0 1 */1 ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (22, 0, 5, '月中一月执行一次', '0 0 0 15 */1 ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (23, 0, 5, '月末一月执行一次', '0 0 0 L */1 ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (24, 0, 6, '一天执行一次', '0 0 0 */1 * ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (25, 0, 7, '一小时执行一次', '0 0  */1 * * ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (26, 0, 8, '5分钟执行一次', '0 */5 * * * ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (27, 0, 8, '15分钟执行一次', '0 */15 * * * ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (28, 0, 8, '30分钟执行一次', '0 */30 * * * ?', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (29, 0, 9, '定期执行', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (30, 0, 9, '周期执行', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (31, 0, 10, '安全事件', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (32, 0, 10, '路由/交换', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (33, 0, 11, 'ROUTER', 'ROUTER', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (34, 0, 12, 'ARP', 'ARP', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (35, 0, 16, '全部', 'GLOBAL', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (36, 0, 16, '部分', 'PART', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (37, 0, 17, '全部', 'GLOBAL', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (38, 0, 17, '部分', 'PART', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (39, 0, 17, '自定义', 'CUSTOM', 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (40, 0, 18, '必须运行', 'NESSENTIAL', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (41, 0, 18, '禁止运行', 'NONESSENTIAL', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (44, 0, 19, '一列', 'col_1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (45, 0, 19, '两列', 'col_2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (46, 0, 19, '三列', 'col_3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (47, 0, 19, '自定义', 'col_custom', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (48, 0, 20, '左对齐', 'left', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (49, 0, 20, '右对齐', 'right', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (50, 0, 20, '居中对齐', 'center', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (53, 0, 22, '系统扫描', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (54, 0, 22, '用户扫描', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (55, NULL, 24, '快速嗅探', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (56, NULL, 24, '深度嗅探', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (57, NULL, 22, '快速扫描', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (58, 0, 14, 'checkbox', 'checkbox', 1, NULL, 'string', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (59, NULL, 26, '漏洞', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (60, NULL, 26, '告警', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (61, NULL, 26, '资产发现', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (62, 0, 18, '忽略', 'IGNORE', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (63, NULL, 27, '未完成', 'RUNNING', 0, NULL, NULL, NULL, NULL, 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (64, NULL, 27, '已完成', 'COMPLETED', 1, NULL, 'string', NULL, NULL, 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (65, NULL, 27, '失败', 'FAILED', 1, 1, 'string', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (66, 0, 14, 'password', 'password', 1, 0, 'string', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3042, NULL, 370, '资产新增审核', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3043, NULL, 370, '资产变更审核', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3044, NULL, 370, '资产认领审核', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3045, NULL, 370, '资产白名单审核', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3046, NULL, 370, '资产退网审核', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3076, 22200, 373, '1231234444', '44112C04-2F86-465F-BE42-29C57B88850E', 0, NULL, '111', 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3077, 22200, 373, '111', '5DC30652-4736-4591-A7C6-44C0A7BE2925', 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3079, 0, 382, '机房', '{\'/computerRoomUi/getProperty\',\'Room\'}', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3080, 1011, 381, '222', '222', 0, NULL, '222', 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3111, 1011, 382, '123', '9745ACAA-96B8-4185-8012-C92684980A08', 0, 0, '123123', 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3133, 0, 386, 'ip12', 'ip', 1, NULL, '1211312', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (3135, 0, 386, 'ip12', 'ip1', 0, NULL, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3316, 66, 20, 'qweqwe', '9F02C866-311C-4CA8-8E68-4A9B47B6E96F', 0, 0, 'qwe', 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3319, NULL, 396, '核心', '0F5316D5-CA61-4658-824D-', 0, NULL, 'string', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (3321, NULL, 402, '第一个', 'D0DE7D6C-A9A0-40AC-A8B3-A10E81765E0E', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3323, NULL, 404, 'bb', '41CC7266-61ED-403A-983E-C7E03285AAB2', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3325, NULL, 407, 'cc', '9FA9680E-5962-42B3-8F4E-44CA196F496F', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3326, NULL, 407, 'dd', '0923D805-98AB-4389-B881-D5ED242E7FE6', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3328, 66, 407, 'test01', 'E020F79D-0913-49C6-A367-18A3243C21CB', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3329, NULL, 407, 'aa', '5C6CB0F2-A68E-45B7-AAA5-5EC791DC1602', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3330, 66, 407, 'ab', '6F27CCE8-DBC2-42FF-995C-DA902B1FC4C4', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3331, 18, 27, '11', '32EB033F-A63A-4BEF-A473-D13A283D8BBC', 0, 0, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3340, NULL, 405, '8979/', '997/', 1, 0, '979/', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3341, NULL, 405, '89879', '89779', 1, 0, '97879', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3342, NULL, 405, '99555', '6444868', 1, 0, '886', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3343, NULL, 405, '98564', '6488666488', 1, 0, '264', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3347, NULL, 14, '部门参照', 'reference-organizationStructure', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3348, NULL, 14, '人员参照', 'reference-personnelReference', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3349, NULL, 418, '登录采集', 'direct', 1, 0, NULL, NULL, '2020-12-22 08:27:02', NULL, '2020-12-22 08:27:02');
INSERT INTO `basic_data_dic` VALUES (3350, NULL, 418, 'Agent采集', 'agent', NULL, NULL, NULL, NULL, '2020-12-22 08:27:31', NULL, '2020-12-22 08:27:31');
INSERT INTO `basic_data_dic` VALUES (3351, 0, 397, 'JDBC', 'JDBC', 1, NULL, '', 'admin', '2020-06-15 07:05:13', 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (3352, 0, 397, 'SSH1', 'SSH1', 1, NULL, '', 'admin', '2020-06-15 07:03:09', 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (3353, 0, 397, 'SSH2', 'SSH2', 1, NULL, '', 'admin', '2020-06-15 07:04:26', 'admin', '2020-06-15 07:07:20');
INSERT INTO `basic_data_dic` VALUES (3354, 0, 397, 'WIN_SSH2', 'WIN_SSH2', 1, NULL, '', 'admin', '2020-06-15 07:04:47', 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (3355, 0, 397, 'TELNET', 'TELNET', 1, NULL, '', 'admin', '2020-06-15 07:05:00', 'admin', NULL);
INSERT INTO `basic_data_dic` VALUES (3356, NULL, 421, 'IDC服务器', '97959510-FA6F-46F7-927A-F6360B7009EC', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3357, NULL, 421, '失陷主机', 'AC33FED9-C8CF-43EB-B816-0EF7F1224FF8', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3358, NULL, 420, '远控', '6E0C69BB-4240-4D5F-BBFC-FCDE2D4241BF', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3359, NULL, 420, '僵尸网络', 'F8B82217-51FB-41DE-A69F-6810690FCDF3', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3360, NULL, 420, '劫持', 'BF125FB6-B4E6-4F7C-9E65-B9A165029F42', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3361, NULL, 420, '钓鱼', '8A11678E-86E3-406C-AD17-94E5E5D4069D', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3362, NULL, 420, '恶意软件', 'FA2297DC-3F9F-4DF5-8C2A-715CD0C4AC50', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3363, NULL, 420, '扫描', '4C5EBC22-2BEF-4FDF-98F2-76018B8F1A5A', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3364, NULL, 420, '傀儡机', 'E81ACF3F-80A5-4C67-95BB-8F8F8845857B', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3365, NULL, 420, '垃圾邮件', 'D9A3628B-B39F-4F67-BDF8-C3A86368C7A6', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3366, NULL, 420, '可疑', '4ACF9010-C758-4939-95AF-E31707B374A2', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3367, NULL, 420, '失陷主机', 'FF8C2070-4614-478A-A41A-933682BC1319', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3368, NULL, 420, '暴力破解', '3BDADC19-BDE5-4B3B-A62D-41CAB4912D36', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3369, NULL, 420, '代理', 'C4006E9A-FABA-4D54-BE4B-5998A4287E30', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3370, NULL, 420, '安全机构接管C2', '23E083DF-93F0-44AB-8642-C036169307F6', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3371, NULL, 420, 'DDoS攻击', 'D2C0D429-3591-40C4-A52E-53545B7E9D03', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3372, NULL, 420, '弱口令攻击', '3E013120-0CC7-4F67-87B0-F51C1F179E86', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3373, NULL, 420, '连接Webshell', 'C06D0525-8418-45CE-85E6-2E0ABCD9A0B9', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3374, NULL, 420, 'XSS攻击', '5E14A1DE-01AC-4FD3-B88B-295F5D24F229', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3375, NULL, 420, 'SQL注入', '92667744-20D8-485D-A613-0CDDA43B14A2', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3376, NULL, 420, '注入攻击', 'D053F49D-451F-47EF-8D1A-8B07745721A0', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3377, NULL, 420, '恶意网站', 'C02556C2-98CB-4A46-A01A-65BB17286405', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3378, NULL, 420, '恶意IP', '818E74C1-B1F1-43B3-ACBD-DD88B54FF166', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3379, NULL, 420, '蜜罐捕获', 'E7D6D158-EFC5-4A80-937C-1A526F702BDE', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3380, NULL, 420, 'APT', 'A3E7DF98-9049-43A6-994E-EC5A274BF52B', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3381, NULL, 420, '其他', '9920E408-E897-4B3F-BFDC-FF3DC4923B75', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3382, NULL, 419, '无效', '0', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3383, NULL, 419, '有效', '11', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3384, NULL, 422, '资产类型缓存', 'System:AssetType', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3385, NULL, 422, '数据字典缓存', 'System:DicClassCode:', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3386, NULL, 422, '资源组缓存', 'System:Group', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3387, NULL, 422, '部门缓存', 'System:Org', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3388, NULL, 422, '区域缓存', 'System:Region', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3389, NULL, 422, '规则缓存', 'System:RuleTypeCode:', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3390, NULL, 422, '用户信息缓存', 'System:User', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3391, NULL, 422, '机柜信息缓存', 'Asset:Cabinet', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3392, NULL, 422, '厂商信息缓存', 'Asset:Mabufactor', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3393, NULL, 422, '型号信息缓存', 'Asset:Model', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3394, NULL, 422, '机房信息缓存', 'Asset:Room', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3395, NULL, 422, '版本信息缓存', 'Asset:Version', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3396, NULL, 422, '表单信息缓存', 'Form:modelIndex:', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3397, NULL, 423, '新增', 'add', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3398, NULL, 423, '资产发现', 'sniffing', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3399, NULL, 424, '威胁情报IP', 'threat_ip', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3400, NULL, 424, '威胁情报域名', 'threat_domain', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3401, NULL, 424, '威胁情报Hash', 'threat_hash', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3402, NULL, 424, '威胁情报Url', 'threat_url', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3404, NULL, 14, '时间控件', 'date-picker', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3405, NULL, 425, '省网', 'PB', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3406, NULL, 425, '城域网', 'MB', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3407, NULL, 426, 'javascript', 'javascript', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3408, NULL, 426, 'css', 'css', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3409, NULL, 426, 'link', 'link', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3410, NULL, 426, 'img', 'img', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3411, NULL, 426, 'action', 'action', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3412, NULL, 426, 'url', 'url', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3414, NULL, 394, '等于', 'is', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3415, NULL, 394, '不等于', 'isNot', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3416, NULL, 394, '包含在', 'isOneOf', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3417, NULL, 394, '不包含在', 'isNotOneOf', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3418, NULL, 394, '介于', 'isBetween', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3419, NULL, 394, '不介于', 'isNotBetween', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3420, NULL, 394, '存在', 'exists', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3421, NULL, 394, '不存在', 'doesNotExists', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3422, NULL, 394, '模糊', 'like', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3423, NULL, 26, '一件处置', '4', 1, 1, NULL, NULL, '2021-01-20 09:16:25', NULL, '2021-01-20 09:16:25');
INSERT INTO `basic_data_dic` VALUES (3426, NULL, 427, '网站关键字', '黑龙江移动,hljchinamobile,hljmobile,中国移动,Vulnerability', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3428, NULL, 428, '高危行为', 'high_level', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3429, NULL, 428, '中危行为', 'middle_level', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3430, NULL, 428, '低危行为', 'low_level', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3431, NULL, 429, '集团', 'group', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3432, NULL, 429, '省端', 'province', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3433, NULL, 429, '区域', 'area', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3434, NULL, 429, 'IT公司', 'it', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3435, NULL, 429, '资产分组', 'asset_group', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3436, NULL, 430, '网页反篡改', 'waf', 1, 0, NULL, NULL, '2021-02-07 06:38:37', NULL, '2021-02-07 06:38:37');
INSERT INTO `basic_data_dic` VALUES (3437, NULL, 430, '短彩反控制', 'sms', 1, 0, NULL, NULL, '2021-02-07 06:38:52', NULL, '2021-02-07 06:38:52');
INSERT INTO `basic_data_dic` VALUES (3438, NULL, 430, 'CDN反劫持', 'cdn', 1, 0, NULL, NULL, '2021-02-07 06:39:04', NULL, '2021-02-07 06:39:04');
INSERT INTO `basic_data_dic` VALUES (3439, NULL, 430, 'DNS反劫持', 'dns', 1, 0, NULL, NULL, '2021-02-07 06:39:18', NULL, '2021-02-07 06:39:18');
INSERT INTO `basic_data_dic` VALUES (3440, NULL, 430, 'DDos反攻击', 'ddos', 1, 0, NULL, NULL, '2021-02-07 06:39:33', NULL, '2021-02-07 06:39:33');
INSERT INTO `basic_data_dic` VALUES (3441, NULL, 430, '快速处置', 'simple', 1, 0, NULL, NULL, '2021-02-07 06:39:51', NULL, '2021-02-07 06:39:51');
INSERT INTO `basic_data_dic` VALUES (3442, NULL, 430, '近源处置', 'proximal', 1, 0, NULL, NULL, '2021-02-07 06:40:54', NULL, '2021-02-07 06:40:54');
INSERT INTO `basic_data_dic` VALUES (3443, NULL, 431, '黑洞路由', 'black_hole', 1, 0, NULL, NULL, '2021-02-07 06:41:14', NULL, '2021-02-07 06:41:14');
INSERT INTO `basic_data_dic` VALUES (3444, NULL, 431, 'REST接口', 'rest', 1, 0, NULL, NULL, '2021-02-07 06:41:24', NULL, '2021-02-07 06:41:24');
INSERT INTO `basic_data_dic` VALUES (3445, NULL, 431, '嵌入界面', 'iframe', 1, 0, NULL, NULL, '2021-02-07 06:41:41', NULL, '2021-02-07 06:41:41');
INSERT INTO `basic_data_dic` VALUES (3446, NULL, 28, '资产', '1', 1, 0, NULL, NULL, '2021-02-25 07:07:08', NULL, '2021-02-25 07:07:08');
INSERT INTO `basic_data_dic` VALUES (3447, NULL, 28, '一件处置', '2', 1, 0, NULL, NULL, '2021-02-25 07:08:08', NULL, '2021-02-25 07:08:08');
INSERT INTO `basic_data_dic` VALUES (3448, NULL, 28, '漏洞', '3', 1, 0, NULL, NULL, '2021-02-25 07:08:31', NULL, '2021-02-25 07:08:31');
INSERT INTO `basic_data_dic` VALUES (3449, NULL, 28, '安全事件', '4', 1, 0, NULL, NULL, '2021-02-25 07:08:48', NULL, '2021-02-25 07:08:48');
INSERT INTO `basic_data_dic` VALUES (3450, NULL, 29, '高危', '1', 1, 0, NULL, NULL, '2021-02-25 07:49:55', NULL, '2021-02-25 07:49:55');
INSERT INTO `basic_data_dic` VALUES (3451, NULL, 29, '中危', '2', 1, 0, NULL, NULL, '2021-02-25 07:50:14', NULL, '2021-02-25 07:50:14');
INSERT INTO `basic_data_dic` VALUES (3452, NULL, 29, '低危', '3', 1, 0, NULL, NULL, '2021-02-25 07:50:29', NULL, '2021-02-25 07:50:29');
INSERT INTO `basic_data_dic` VALUES (3454, NULL, 433, '安全管控平台', '1', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3455, NULL, 421, '暂无', '97959510-FA6F-46F7-927A-F6360B7009EE', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3456, NULL, 420, '暂无', '6E0C69BB-4240-4D5F-BBFC-FCDE2D4241BB', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3457, NULL, 420, '鱼叉攻击', 'F8B82217-51FB-41DE-A69F-6810690FCDFF', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3458, NULL, 421, 'WIRTE团伙', '97959510-FA6F-46F7-927A-F6360B7009CC', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3459, NULL, 421, '远控', '97959510-FA6F-46F7-927A-F6360B700CCC', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3460, NULL, 434, '移动集团暴露面', 'gw', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3461, NULL, 434, '工信部顶级备案', 'ml', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3462, NULL, 434, '安全评估及符合性评测', 'saca', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3463, NULL, 431, '近源检索', 'routing_table', 1, 0, NULL, NULL, '2021-02-07 06:41:14', NULL, '2021-02-07 06:41:14');
INSERT INTO `basic_data_dic` VALUES (3464, NULL, 14, '资产参照', 'reference-jumpMachine', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3465, NULL, 8, '1分钟执行一次', '0 */1 * * * ?', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3466, NULL, 14, 'textarea', 'textarea', 1, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3467, NULL, 435, 'postgre数据库', 'postgre', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3468, NULL, 435, 'elasticsearch', 'aleiye', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3469, NULL, 436, 'assetInfoDb', 'assetInfoDb', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3470, NULL, 436, 'assetFingerDb', 'assetFingerDb', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3471, NULL, 436, 'assetDiscoveryDb', 'assetDiscovery', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3472, NULL, 436, 'assetFingerDatabase', 'assetFingerDatabase', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3473, NULL, 436, 'assetRiskDb', 'assetRiskDb', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3474, NULL, 436, 'threatModelDb', 'threatModelDb', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3475, NULL, 436, 'emerDb', 'emerDb', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3476, NULL, 437, 'BIBI地图', 'bibimap', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3478, NULL, 437, '环比图', 'link_relative_ratio', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3479, NULL, 437, '叠加图', 'barNormal', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3480, NULL, 437, '柱状图', 'column', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3483, NULL, 437, '饼状图', 'pie', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3484, NULL, 437, '列表', 'asset_grid', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3485, NULL, 437, 'TOP图', 'top', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3486, NULL, 437, '线形图', 'line', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3487, NULL, 437, '同比图', 'year_on_year', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3488, NULL, 438, '文本类型', 'string', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3489, NULL, 438, '整型', 'int', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3490, NULL, 438, '浮点型', 'double', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3491, NULL, 435, 'mysql数据库', 'mysql', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3492, NULL, 435, 'oracle数据库', 'oracle', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3493, NULL, 439, 'scam_yz', 'scam_yz', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3494, NULL, 440, 'oracle连接1', 'Oracle_collection1', 1, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3495, 0, 441, '话务网管系统', '话务网管系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3496, 0, 441, 'OMC', 'OMC', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3497, 0, 441, '数据综合网管系统', '数据综合网管系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3498, 0, 441, '传输综合网管', '传输综合网管', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3499, 0, 441, '安全管控网管', '安全管控网管', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3500, 0, 441, '传输干线ENS系统', '传输干线ENS系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3501, 0, 441, '传输干线其他', '传输干线其他', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3502, 0, 441, 'IMS', 'IMS', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3503, 0, 441, '智能网', '智能网', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3504, 0, 441, '彩铃', '彩铃', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3505, 0, 441, '省网部分核心交换网', '省网部分核心交换网', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3506, 0, 441, '电路域地市本地网', '电路域地市本地网', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3507, 0, 441, '诺西VAP', '诺西VAP', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3508, 0, 441, '短消息网-梦网网关', '短消息网-梦网网关', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3509, 0, 441, '短消息网-行业网管', '短消息网-行业网管', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3510, 0, 441, 'LBS', 'LBS', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3511, 0, 441, '华为彩信', '华为彩信', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3512, 0, 441, '中兴彩信', '中兴彩信', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3513, 0, 441, '中兴VAP', '中兴VAP', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3514, 0, 441, 'MISC', 'MISC', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3515, 0, 441, '短消息网-华为', '短消息网-华为', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3516, 0, 441, '短消息网-中兴', '短消息网-中兴', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3517, 0, 441, '短消息网-短信融合网关', '短消息网-短信融合网关', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3518, 0, 441, 'CACHE', 'CACHE', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3519, 0, 441, 'CNNET城域网核心', 'CNNET城域网核心', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3520, 0, 441, 'DNS', 'DNS', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3521, 0, 441, '七号信令系统', '七号信令系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3522, 0, 441, 'CNNET省网骨干', 'CNNET省网骨干', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3523, 0, 441, 'CNNET国干及其他', 'CNNET国干及其他', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3524, 0, 442, '漏洞信息', 'vuln', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3525, 0, 442, '弱口令信息', 'weak', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3526, 0, 436, 'safetyLevelDb', 'safetyLevelDb', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3527, 0, 424, '威胁情报email', 'threat_email', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3528, 0, 431, 'BGP Flowspec', 'bgp_flowspec', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3529, 0, 443, '百度', 'f3eb2fd0-e9f8-11eb-8159-237b31858f0b', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3530, 0, 443, '360', 'faec8d60-e9f8-11eb-8159-237b31858f0b', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3531, 0, 444, '自研', '258f02f0-e9f9-11eb-8159-237b31858f0b', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3532, 0, 444, '第三方合作开发', '2b86b8b0-e9f9-11eb-8159-237b31858f0b', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3533, 0, 440, 'testdb', 'testdb', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3534, 0, 445, '私有地址', 'private_address', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3535, 0, 445, '公有地址', 'public_address', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3536, 0, 446, '中国移动通信集团黑龙江有限公司', '中国移动通信集团黑龙江有限公司', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3537, 0, 447, '未整改', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3538, 0, 447, '整改中', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3539, 0, 447, '待验证', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3540, 0, 447, '整改完成', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3541, 0, 447, '整改失败', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3542, 0, 448, 'TCP SYN Flood', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3543, 0, 448, 'UDP Flood', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3544, 0, 448, 'ICMP Flood', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3545, 0, 448, 'SYN-ACK Flood', '6', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3546, 0, 448, 'FIN Flood', '7', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3547, 0, 448, 'IP Fragment Flood', '8', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3548, 0, 448, 'ACK Flood', '13', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3549, 0, 448, 'CC Flood', '15', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3550, 0, 448, 'HTTP Flood', '14', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3551, 0, 448, 'DNS Flood', '16', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3552, 0, 448, 'IP Total Flow Attack', '31', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3553, 0, 436, 'cloverDb', 'cloverDb', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3554, 0, 436, 'assetBraceDb', 'assetBraceDb', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3555, 0, 449, '绿盟漏扫', 'lm_module', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3556, 0, 449, '拓扑扩展', 'Topology_Module', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3557, 0, 436, 'chartOperationModelDb', 'chartOperationModelDb', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3558, 0, 29, '紧急', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3559, 0, 26, '域名', '5', 1, NULL, NULL, NULL, '2022-01-10 08:06:10', NULL, '2022-01-10 08:06:10');
INSERT INTO `basic_data_dic` VALUES (3560, 0, 450, '科室1', '001', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3561, 0, 450, '科室2', '002', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3562, 0, 451, 'CVSS3_N', '0.0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3563, 0, 451, 'CVSS3_L', '0.22', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3564, 0, 450, '科室3', '03', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3565, 0, 451, 'CVSS3_H', '0.56', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3568, 0, 452, 'CVSS2_N', '0.0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3569, 0, 452, 'CVSS2_P', '0.275', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3570, 0, 452, 'CVSS2_C', '0.66', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3571, 0, 433, '漏洞信息', '0f853500-95da-11ec-bf90-7fdc82e67470', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3572, 0, 453, '未定义', 'CVSS3_X', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3573, 0, 453, '未经证实', 'CVSS3_U', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3574, 0, 453, '概念验证', 'CVSS3_P', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3575, 0, 453, '功能性', 'CVSS3_F', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3576, 0, 453, '高', 'CVSS3_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3577, 0, 453, '未经证实', 'CVSS2_U', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3578, 0, 453, '概念验证', 'CVSS2_POC', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3579, 0, 453, '功能性', 'CVSS2_F', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3580, 0, 453, '高', 'CVSS2_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3581, 0, 453, '未定义', 'CVSS2_ND', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3582, 0, 454, '网络', 'CVSS3_AV_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3583, 0, 454, '相邻', 'CVSS3_AV_A', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3584, 0, 454, '本地', 'CVSS3_AV_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3585, 0, 454, '物理', 'CVSS3_AV_P', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3586, 0, 454, '低', 'CVSS3_AC_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3587, 0, 454, '高', 'CVSS3_AC_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3589, 0, 454, '无', 'CVSS3_PR_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3590, 0, 454, '低', 'CVSS3_PR_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3591, 0, 454, '高', 'CVSS3_PR_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3592, 0, 454, '不需要', 'CVSS3_UI_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3593, 0, 454, '需要', 'CVSS3_UI_R', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3594, 0, 454, '网络', 'CVSS2_AV_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3595, 0, 454, '相邻网络', 'CVSS2_AV_A', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3596, 0, 454, '本地', 'CVSS2_AV_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3597, 0, 454, '高', 'CVSS2_AC_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3598, 0, 454, '中', 'CVSS2_AC_M', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3599, 0, 454, '低', 'CVSS2_AC_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3600, 0, 454, '多个', 'CVSS2_Au_M', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3601, 0, 454, '单人', 'CVSS2_Au_S', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3602, 0, 454, '无', 'CVSS2_Au_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3603, 0, 455, '未定义', 'CVSS3_X', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3604, 0, 455, '官方修复', 'CVSS3_O', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3605, 0, 455, '临时修复', 'CVSS3_T', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3606, 0, 455, '解决方法', 'CVSS3_W', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3607, 0, 455, '不可用', 'CVSS3_U', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3608, 0, 455, '官方修复', 'CVSS2_OF', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3609, 0, 455, '临时修复', 'CVSS2_TF', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3610, 0, 455, '解决方法', 'CVSS2_W', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3611, 0, 455, '不可用', 'CVSS2_U', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3612, 0, 455, '未定义', 'CVSS2_ND', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3613, 0, 454, '不变', 'CVSS3_S_U', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3614, 0, 454, '改变', 'CVSS3_S_C', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3615, 0, 397, 'RDP', 'RDP', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3616, 0, 456, '工单指令', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3617, 0, 456, '任务指令', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3618, 0, 458, '产品漏洞验证工单', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3619, 0, 458, '产品漏洞省级核验工单', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3620, 0, 458, '系统漏洞处置工单', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3621, 0, 458, '系统漏洞省级核验工单', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3622, 0, 458, '产品漏洞预警任务', '101', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3623, 0, 458, '产品漏洞同步任务', '102', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3624, 0, 458, '口令字典同步任务', '103', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3625, 0, 459, '未验证（初始提交）', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3626, 0, 459, '已验证有效', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3627, 0, 459, '已验证无效', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3628, 0, 459, '已核验有效', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3629, 0, 459, '已核验无效', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3630, 0, 460, '缓冲区越界', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3631, 0, 460, '跨站脚本', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3632, 0, 460, '不当输入校验', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3633, 0, 460, '敏感信息泄露', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3634, 0, 460, '越界访问', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3635, 0, 460, 'SQL注入', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3636, 0, 460, '释放后使用', '6', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3637, 0, 460, '整数溢出', '7', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3638, 0, 460, 'CSRF跨站', '8', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3639, 0, 460, '路径遍历', '9', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3640, 0, 460, 'Shell注入', '10', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3641, 0, 460, '越界写入', '11', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3642, 0, 460, '无效认证', '12', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3643, 0, 460, '空指针释放', '13', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3644, 0, 460, '错误授权', '14', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3645, 0, 460, '非法文件上传', '15', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3646, 0, 460, '非法XML实体', '16', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3647, 0, 460, '代码注入', '17', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3648, 0, 460, '硬编码凭证', '18', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3649, 0, 460, '不受控资源消耗', '19', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3650, 0, 460, '资源未释放', '20', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3651, 0, 460, '非信任数据反序列化', '22', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3652, 0, 460, '无效权限管理', '23', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3653, 0, 460, '证书无效更新', '24', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3654, 0, 461, '潜在预警', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3655, 0, 461, '初始发现', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3656, 0, 461, '已验证有效', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3657, 0, 461, '已验证误报', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3658, 0, 461, '已验证忽略', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3659, 0, 461, '已修复', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3660, 0, 461, '核验修复', '6', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3661, 0, 462, '紧急', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3662, 0, 462, '普通', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3663, 0, 462, '一般', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3664, 0, 463, '全部成功', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3665, 0, 463, '部分成功', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3666, 0, 463, '全部失败', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3667, 0, 464, '超级管理员', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3668, 0, 464, '安全审计管理员', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3669, 0, 464, '操作员', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3670, 0, 464, '审核员', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3671, 0, 464, '技术员', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3672, 0, 464, '检查员', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3673, 0, 465, '业务统计', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3674, 0, 465, '设备管理', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3675, 0, 466, '工单数据表', '201', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3676, 0, 466, '任务数据表', '202', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3677, 0, 466, '系统漏洞表', '203', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3678, 0, 467, '下级平台注册', '201', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3679, 0, 467, '下级平台登录验证下级平台登录验证', '202', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3680, 0, 467, '下级平台事件上报', '203', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3681, 0, 467, '下级平台状态消息上报', '204', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3682, 0, 467, '下级平台日志上报', '205', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3683, 0, 467, '下级平台文件上传', '206', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3684, 0, 468, '设备离线', 'offline', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3685, 0, 468, '设备正常', 'normal', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3686, 0, 468, '设备异常', 'abnormal', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3687, 0, 468, '设备重启中', 'rebooting', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3688, 0, 468, '设备升级中', 'upgrading', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3689, 0, 468, '未知状态', 'unknown', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3690, 0, 468, '设备被禁用', 'disabled', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3691, 0, 468, '设备删除', 'removed', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3693, 0, 469, '硬件设备', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3694, 0, 469, '虚拟设备', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3695, 0, 470, '中国移动（省公司）', 'CMCC', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3696, 0, 470, '中国联通（省公司）', 'CUCC', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3697, 0, 470, '中国电信（省公司）', 'CTC', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3698, 0, 471, '北京', '110000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3699, 0, 471, '天津', '120000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3700, 0, 471, '河北', '130000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3701, 0, 471, '山西', '140000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3702, 0, 471, '内蒙古', '150000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3703, 0, 471, '辽宁', '210000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3704, 0, 471, '吉林', '220000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3705, 0, 471, '黑龙江', '230000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3706, 0, 471, '上海', '310000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3707, 0, 471, '江苏', '320000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3708, 0, 471, '浙江', '330000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3709, 0, 471, '安徽', '340000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3710, 0, 471, '福建', '350000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3711, 0, 471, '江西', '360000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3712, 0, 471, '山东', '370000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3713, 0, 471, '河南', '410000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3714, 0, 471, '湖北', '420000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3715, 0, 471, '湖南', '430000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3716, 0, 471, '广东', '440000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3717, 0, 471, '广西', '450000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3718, 0, 471, '海南', '460000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3719, 0, 471, '重庆', '500000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3720, 0, 471, '四川', '510000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3721, 0, 471, '贵州', '520000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3722, 0, 471, '云南', '530000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3723, 0, 471, '西藏', '540000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3724, 0, 471, '陕西', '610000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3725, 0, 471, '甘肃', '620000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3726, 0, 471, '青海', '630000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3727, 0, 471, '宁夏', '640000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3728, 0, 471, '新疆', '650000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3729, 0, 471, '台湾', '710000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3730, 0, 471, '香港', '810000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3731, 0, 471, '澳门', '820000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3732, 0, 471, '境外', '990000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3734, 0, 472, '工单指令', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3735, 0, 472, '任务指令', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3749, 0, 473, 'ACL策略信息', 'dce_security_acl', 1, NULL, '数通设备ACL策略信息', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3750, 0, 473, '域间包过滤信息', 'dce_security_ipf', 1, NULL, '数通设备域间策略信息', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3751, 0, 30, '高危', '1', 1, NULL, NULL, NULL, '2022-04-21 04:53:26', NULL, '2022-04-21 04:53:26');
INSERT INTO `basic_data_dic` VALUES (3752, 0, 30, '中危', '2', 1, NULL, NULL, NULL, '2022-04-21 04:55:33', NULL, '2022-04-21 04:55:33');
INSERT INTO `basic_data_dic` VALUES (3753, 0, 30, '低危', '3', 1, NULL, NULL, NULL, '2022-04-21 04:55:51', NULL, '2022-04-21 04:55:51');
INSERT INTO `basic_data_dic` VALUES (3755, 0, 474, 'VIP1', 'vip_1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3756, 0, 474, 'VIP2', 'vip_2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3757, 0, 474, 'VIP3', 'vip_3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3758, 0, 474, 'VIP4', 'vip_4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3759, 0, 474, 'VIP5', 'vip_5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3760, 0, 471, '全国', '000000', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3761, 0, 464, '系统管理员', '6', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3762, 0, 464, '资产责任人', '8', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3763, 0, 470, '中国电信（集团公司）', 'CT', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3764, 0, 470, '中国联通（集团公司）', 'CU', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3765, 0, 470, '中国移动（集团公司）', 'CM', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3766, 0, 454, '无', 'CVSS3_C_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3767, 0, 454, '低', 'CVSS3_C_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3768, 0, 454, '高', 'CVSS3_C_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3769, 0, 454, '无', 'CVSS3_I_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3770, 0, 454, '低', 'CVSS3_I_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3771, 0, 454, '高', 'CVSS3_I_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3772, 0, 454, '无', 'CVSS3_A_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3773, 0, 454, '低', 'CVSS3_A_L', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3774, 0, 454, '高', 'CVSS3_A_H', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3775, 0, 454, '无', 'CVSS2_C_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3776, 0, 454, '部分', 'CVSS2_C_P', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3777, 0, 454, '全部', 'CVSS2_C_C', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3778, 0, 454, '无', 'CVSS2_I_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3779, 0, 454, '部分', 'CVSS2_I_P', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3780, 0, 454, '全部', 'CVSS2_I_C', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3781, 0, 454, '无', 'CVSS2_A_N', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3782, 0, 454, '部分', 'CVSS2_A_P', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3783, 0, 454, '全部', 'CVSS2_A_C', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3784, 0, 458, '产品漏洞上传任务', '104', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3785, 0, 458, '口令字典上传任务', '105', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3786, 0, 475, '无漏洞', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3787, 0, 475, '提示', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3788, 0, 475, '低', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3789, 0, 475, '中', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3790, 0, 475, '高', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3791, 0, 475, '极高', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3792, 0, 460, '非法搜索范围', '21', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3793, 0, 461, '核验未修复', '7', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3794, 0, 476, '漏洞备案', '1', 1, NULL, NULL, NULL, '2022-06-24 02:53:19', NULL, '2022-06-24 02:53:19');
INSERT INTO `basic_data_dic` VALUES (3795, 0, 476, '漏洞扫描', '2', 1, NULL, NULL, NULL, '2022-06-24 02:54:03', NULL, '2022-06-24 02:54:03');
INSERT INTO `basic_data_dic` VALUES (3796, 0, 476, '产品漏洞纳管', '3', 1, NULL, NULL, NULL, '2022-06-24 02:54:54', NULL, '2022-06-24 02:54:54');
INSERT INTO `basic_data_dic` VALUES (3797, 0, 476, '产品漏洞分类定级', '4', 1, NULL, NULL, NULL, '2022-06-24 02:55:34', NULL, '2022-06-24 02:55:34');
INSERT INTO `basic_data_dic` VALUES (3798, 0, 436, 'vulnVerificationVpt', 'vulnVerificationVpt', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3800, 0, 477, '1级', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3801, 0, 477, '2级', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3802, 0, 477, '3级', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3803, 0, 478, '有方案（实施中），有具体时间的', '1', 1, NULL, NULL, NULL, '2022-09-17 02:50:44', NULL, '2022-09-17 02:50:44');
INSERT INTO `basic_data_dic` VALUES (3804, 0, 478, '无补丁，且无临时解决方案', '2', 1, NULL, NULL, NULL, '2022-09-17 02:51:43', NULL, '2022-09-17 02:51:43');
INSERT INTO `basic_data_dic` VALUES (3805, 0, 478, '仅有临时解决方案（厂家承诺临时解决方案有效性，不影响正常业务，维护单位认可）', '3', 1, NULL, NULL, NULL, '2022-09-17 02:52:44', NULL, '2022-09-17 02:52:44');
INSERT INTO `basic_data_dic` VALUES (3806, 0, 478, '整改后，部分用户无法正常使用，影响用户数', '4', 1, NULL, NULL, NULL, '2022-09-17 02:53:08', NULL, '2022-09-17 02:53:08');
INSERT INTO `basic_data_dic` VALUES (3807, 0, 478, '有预期时间点', '5', 1, NULL, NULL, NULL, '2022-09-17 02:53:44', NULL, '2022-09-17 02:53:44');
INSERT INTO `basic_data_dic` VALUES (3808, 0, 478, '无预期时间点', '6', 1, NULL, NULL, NULL, '2022-09-17 02:54:09', NULL, '2022-09-17 02:54:09');
INSERT INTO `basic_data_dic` VALUES (3809, 0, 478, '已有有“上云”等规划（时间', '7', 1, NULL, NULL, NULL, '2022-09-17 02:54:30', NULL, '2022-09-17 02:54:30');
INSERT INTO `basic_data_dic` VALUES (3810, 0, 478, '无其他规划', '8', 1, NULL, NULL, NULL, '2022-09-17 02:54:52', NULL, '2022-09-17 02:54:52');
INSERT INTO `basic_data_dic` VALUES (3812, 0, 480, '一级', '1', 1, NULL, NULL, NULL, '2022-09-17 03:01:46', NULL, '2022-09-17 03:01:46');
INSERT INTO `basic_data_dic` VALUES (3813, 0, 480, '二级', '2', 1, NULL, NULL, NULL, '2022-09-17 03:02:14', NULL, '2022-09-17 03:02:14');
INSERT INTO `basic_data_dic` VALUES (3814, 0, 480, '三级', '3', 1, NULL, NULL, NULL, '2022-09-17 03:02:28', NULL, '2022-09-17 03:02:28');
INSERT INTO `basic_data_dic` VALUES (3815, NULL, 431, '封堵核查', 'routing_table_static', 1, 0, NULL, NULL, '2021-02-07 06:41:14', NULL, '2021-02-07 06:41:14');
INSERT INTO `basic_data_dic` VALUES (3816, 0, 481, '服务器', '0101', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3817, 0, 481, '路由器', '0102', 1, NULL, NULL, NULL, '2022-12-27 10:16:30', NULL, '2022-12-27 10:16:30');
INSERT INTO `basic_data_dic` VALUES (3818, 0, 481, '交换机', '0103', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3819, 0, 481, 'PLC设备', '0104', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3820, 0, 481, '存储设备', '0105', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3821, 0, 481, '负载均衡设备', '0106', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3822, 0, 481, '网络流量汇聚分流设备', '0107', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3823, 0, 481, '其他网络设备', '0199', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3824, 0, 481, '防火墙', '0201', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3825, 0, 481, '网关', '0202', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3826, 0, 481, '入侵检测与防御产品', '0203', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3827, 0, 481, '网络隔离和单向导入产品', '0204', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3828, 0, 481, '安全审计产品', '0205', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3829, 0, 481, 'VPN产品', '0206', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3830, 0, 481, '抗DDOS攻击产品', '0207', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3831, 0, 481, '网络接入控制（NAC）', '0208', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3832, 0, 481, '流量清洗设备', '0209', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3833, 0, 481, '流量分析产品', '0210', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3834, 0, 481, '终端防护/防病毒产品', '0211', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3835, 0, 481, '非法外联检测产品', '0212', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3836, 0, 481, '漏洞扫描产品', '0213', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3837, 0, 481, '移动安全产品', '0214', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3838, 0, 481, 'WEB日志安全分析系统', '0215', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3839, 0, 481, '网站安全监控系统', '0216', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3840, 0, 481, '上网行为管理系统', '0217', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3841, 0, 481, '防垃圾邮件系统', '0218', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3842, 0, 481, '数据防泄露系统（DLP）', '0219', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3843, 0, 481, '文件管理与加密产品', '0220', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3844, 0, 481, '数据脱敏系统', '0221', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3845, 0, 481, 'APT攻击检测产品', '0222', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3846, 0, 481, '堡垒机', '0223', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3847, 0, 481, '数字证书', '0224', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3848, 0, 481, '身份认证与权限管理产品（IAM）', '0225', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3849, 0, 481, '安全信息和事件管理（SIEM）', '0226', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3850, 0, 481, '密码产品', '0227', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3851, 0, 481, '威胁分析与管理产品', '0228', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3852, 0, 481, '安全运营中心（SOC）', '0229', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3853, 0, 481, '安全编排与自动化响应（SOAR）', '0230', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3854, 0, 481, '风险评估与管理产品', '0231', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3855, 0, 481, '基线安全产品', '0232', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3856, 0, 481, '其他安全产品', '0299', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3857, 0, 481, '移动电话', '0301', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3858, 0, 481, '数据终端', '0302', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3859, 0, 481, '(U)SIM卡/eSIM卡', '0303', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3860, 0, 481, '一体机', '0304', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3861, 0, 481, '帧中继设备', '0305', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3862, 0, 481, '综合业务交换系统', '0306', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3863, 0, 481, '软交换设备', '0307', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3864, 0, 481, 'IP电话网关与网守', '0308', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3865, 0, 481, '局域网管理设备', '0309', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3866, 0, 481, '数字交叉连接设备', '0310', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3867, 0, 481, 'DDN设备', '0311', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3868, 0, 481, '媒体网关设备', '0312', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3869, 0, 481, 'IMS设备', '0313', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3870, 0, 481, '电话/电脑语音卡', '0314', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3871, 0, 481, '语音信箱/信息服务系统', '0315', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3872, 0, 481, '七号信令设备', '0316', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3873, 0, 481, '信令转换设备', '0317', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3874, 0, 481, 'ISDN终端', '0318', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3875, 0, 481, '会议电视系统', '0319', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3876, 0, 481, '可视电话', '0320', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3877, 0, 481, '短消息中心', '0321', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3878, 0, 481, '2/3/4G核心网设备', '0322', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3879, 0, 481, '5G核心网元', '0323', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3880, 0, 481, '固网IMS核心网元', '0324', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3881, 0, 481, '基站系统设备', '0325', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3882, 0, 481, '5G边缘设备', '0326', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3883, 0, 481, '直放站', '0327', 1, NULL, NULL, NULL, '2022-12-27 10:23:33', NULL, '2022-12-27 10:23:33');
INSERT INTO `basic_data_dic` VALUES (3884, 0, 481, '移动数据终端设备', '0328', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3885, 0, 481, '寻呼系统设备', '0329', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3886, 0, 481, 'WAP设备', '0330', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3887, 0, 481, '局用程控交换机', '0331', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3888, 0, 481, '无线接入设备', '0332', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3889, 0, 481, 'xDSL接入设备', '0333', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3890, 0, 481, '光纤接入设备', '0334', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3891, 0, 481, '以太网接入设备', '0335', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3892, 0, 481, 'SDH光传输设备', '0336', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3893, 0, 481, 'PDH光通信设备', '0337', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3894, 0, 481, 'WDM波分复用设备', '0338', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3895, 0, 481, '无纤光传输设备', '0339', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3896, 0, 481, '城域光传送网设备', '0340', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3897, 0, 481, '光纤转换器件', '0341', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3898, 0, 481, '复用设备', '0342', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3899, 0, 481, '其他光电通信设备', '0343', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3900, 0, 481, '光传送网（OTN）设备', '0344', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3901, 0, 481, 'SDH数字微波通信设备', '0345', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3902, 0, 481, 'PDH数字微波通信设备', '0346', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3903, 0, 481, '点对多点微波设备', '0347', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3904, 0, 481, '无线扩频设备', '0348', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3905, 0, 481, '分组数字微波通信设备', '0349', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3906, 0, 481, '网管设备', '0350', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3907, 0, 481, '模拟移动通信基站', '0351', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3908, 0, 481, '数字环路设备', '0352', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3909, 0, 481, '固定智能网设备', '0353', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3910, 0, 481, '无线智能网设备', '0354', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3911, 0, 481, 'PINT设备', '0355', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3912, 0, 481, 'GPS/GLONASS设备', '0356', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3913, 0, 481, '再定时设备', '0357', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3914, 0, 481, '独立型节点从钟设备', '0358', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3915, 0, 481, '基准时钟', '0359', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3916, 0, 481, '定时分配器设备', '0360', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3917, 0, 481, '卫星通信设备', '0361', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3918, 0, 481, '计费设备', '0362', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3919, 0, 481, '其他电信设备', '0399', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3920, 0, 481, '视频监控设备', '0401', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3921, 0, 481, '语音视频设备', '0402', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3922, 0, 481, '工业控制设备', '0403', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3923, 0, 481, '车联网设备', '0404', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3924, 0, 481, '其他物联网设备', '0499', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3925, 0, 481, '打印机', '0501', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3926, 0, 481, '复印机', '0502', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3927, 0, 481, '其他办公外设', '0599', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3928, 0, 481, '企业资源计划系统（ERP）', '0601', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3929, 0, 481, '办公自动化系统（OA）', '0602', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3930, 0, 481, '财务管理系统（FMS）', '0603', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3931, 0, 481, '人力资源管理系统（HRM）', '0604', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3932, 0, 481, '客户关系管理系统（CRM）', '0605', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3933, 0, 481, '供应链管理系统（SCM）', '0606', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3934, 0, 481, '项目管理系统（PM）', '0607', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3935, 0, 481, '电子邮件系统', '0608', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3936, 0, 481, '其他应用软件（含自研和第三方开放）', '0699', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3937, 0, 481, '操作系统', '0701', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3938, 0, 481, '数据库系统', '0702', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3939, 0, 481, '中间件', '0703', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3940, 0, 481, '开发框架', '0704', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3941, 0, 481, '虚拟化软件', '0705', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3942, 0, 481, '工业软件', '0706', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3943, 0, 481, '其他基础软件', '0799', 1, NULL, NULL, NULL, '2022-12-27 10:23:34', NULL, '2022-12-27 10:23:34');
INSERT INTO `basic_data_dic` VALUES (3944, 0, 482, '系统漏洞排查', 'system_vul_screening_stage', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3945, 0, 482, '产品漏洞验证', 'product_vuln_verif_work_order', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3946, 0, 482, '产品漏洞预警', 'product_vuln_warning_task', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3947, 0, 482, '跨级联动漏洞扫描', 'cross_level_vuln_scan_task', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3949, 0, 483, '缓冲区错误', '0', 1, 1, '缓冲区错误', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3950, 0, 483, '跨站脚本', '1', 1, 1, '跨站脚本', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3951, 0, 483, '输入校验', '2', 1, 1, '输入校验', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3952, 0, 483, '信息泄漏', '3', 1, 1, '信息泄漏', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3953, 0, 483, '格式化字符串错误', '4', 1, 1, '格式化字符串错误', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3954, 0, 483, 'SQL注入', '5', 1, 1, 'SQL注入', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3955, 0, 483, '故障注入', '6', 1, 1, '故障注入', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3956, 0, 483, '缓冲区溢出', '7', 1, 1, '缓冲区溢出', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3957, 0, 483, '跨站请求伪造', '8', 1, 1, '跨站请求伪造', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3958, 0, 483, '路径遍历', '9', 1, 1, '路径遍历', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3959, 0, 483, '命令注入', '10', 1, 1, '命令注入', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3960, 0, 483, '后置链接', '11', 1, 1, '后置链接', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3961, 0, 483, '权限许可和访问控制问题', '12', 1, 1, '权限许可和访问控制问题', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3962, 0, 483, '空指针释放', '13', 1, 1, '空指针释放', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3963, 0, 483, '日志信息泄露', '14', 1, 1, '日志信息泄露', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3964, 0, 483, '未声明功能', '15', 1, 1, '未声明功能', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3965, 0, 483, '设计错误', '16', 1, 1, '设计错误', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3966, 0, 483, '代码注入', '17', 1, 1, '代码注入', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3967, 0, 483, '加密问题', '18', 1, 1, '加密问题', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3968, 0, 483, '竞争条件', '19', 1, 1, '竞争条件', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3969, 0, 483, '资源管理错误', '20', 1, 1, '资源管理错误', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3970, 0, 483, '数字错误', '21', 1, 1, '路径遍历', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3971, 0, 483, '信任管理问题', '22', 1, 1, '信任管理问题', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3972, 0, 483, '默认配置问题', '23', 1, 1, '默认配置问题', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3973, 0, 483, '处理逻辑错误', '24', 1, 1, '处理逻辑错误', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3974, 0, 483, '其他', '99', 1, 1, '其他', 'admin', '2023-07-20 17:25:15', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3975, 0, 484, '未验证', '0', 1, 1, '未验证', 'admin', '2023-07-20 17:24:48', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3976, 0, 484, '已验证有效', '1', 1, 1, '已验证有效', 'admin', '2023-07-20 17:24:48', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3977, 0, 484, '已验证无效', '2', 1, 1, '已验证无效', 'admin', '2023-07-20 17:24:48', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3978, 0, 484, '已核验有效', '3', 1, 1, '已核验有效', 'admin', '2023-07-20 17:24:48', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3979, 0, 484, '已核验无效', '4', 1, 1, '已核验无效', 'admin', '2023-07-20 17:24:48', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3980, 0, 484, '补丁发布和跟踪', '5', 1, 1, '补丁发布和跟踪', 'admin', '2023-07-20 17:24:48', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3981, 0, 484, '未正式发布', '6', 1, 1, '未正式发布', 'admin', '2023-07-20 17:24:48', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3982, 0, 485, '未知', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3983, 0, 485, '网络N', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3984, 0, 485, '邻接A', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3985, 0, 485, '本地L', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3986, 0, 485, '物理P', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3987, 0, 486, '其他', 'Others', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3988, 0, 486, '低', 'Low', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3989, 0, 486, '中', 'Medium', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3990, 0, 486, '高', 'High', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3991, 0, 486, '严重', 'Critical', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3992, 0, 395, '废弃资产', '0', 1, 0, '废弃资产', 'admin', '2023-07-25 09:57:00', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3993, 0, 395, '普通资产', '1', 1, 0, '普通资产', 'admin', '2023-07-25 09:57:00', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3994, 0, 395, '涉敏资产', '2', 1, 0, '涉敏资产', 'admin', '2023-07-25 09:57:00', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3995, 0, 395, '重要资产', '3', 1, 0, '重要资产', 'admin', '2023-07-25 09:57:00', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3996, 0, 395, '关键资产', '4', 1, 0, '关键资产', 'admin', '2023-07-25 09:57:00', NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3997, 0, 482, '系统漏洞排查核验', 'system_vuln_verif_ work_order', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3998, 0, 488, '潜在预警', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (3999, 0, 488, '初始发现', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4000, 0, 488, '已验证有效', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4001, 0, 488, '已验证误报', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4002, 0, 488, '已验证忽略', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4003, 0, 488, '已修复', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4004, 0, 488, '核验修复', '6', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4005, 0, 488, '核验未修复', '7', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4006, 0, 488, '验证失败', '8', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4007, 0, 488, '修复失败', '9', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4008, 0, 488, '核验失败', '10', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4009, 0, 489, '低危', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4010, 0, 489, '中危', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4011, 0, 489, '高危', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4012, 0, 489, '超危', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4013, 0, 482, '系统漏洞处置核验', 'ystem_vuln_disposal_verif_ work_order', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4014, 0, 487, '待执行', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4016, 0, 487, '执行中', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4017, 0, 487, '执行完毕', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4018, 0, 487, '待回传', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4019, 0, 487, '已回传', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4020, 0, 487, '归档', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4021, 0, 490, '关联分析', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4022, 0, 490, '指纹插件', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4023, 0, 490, 'POC插件', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4024, 0, 490, '漏洞扫描', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4025, 0, 490, '(人工)渗透测试', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4026, 0, 490, '(人工)本地核验', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4027, 0, 490, 'EXP漏洞利用', '6', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4028, 0, 490, '交叉扫描验证', '7', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4029, 0, 490, '其他', '99', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4030, 0, 491, '高危', 'high', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4031, 0, 491, '中危', 'medium', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4032, 0, 491, '低危', 'low', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4033, 0, 491, '信息', 'info', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4034, 0, 492, '绿盟', 'LM', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4035, 0, 492, '启明', 'QM', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4036, 0, 492, '安恒', 'AH', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4037, 0, 492, '天融信', 'TRX', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4038, 0, 493, '无修复方案', '101', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4039, 0, 493, '修复方案无效', '102', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4040, 0, 493, '修复成本过高', '103', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4041, 0, 493, '优先级未达基线', '104', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4042, 0, 493, '白名单', '105', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4043, 0, 493, '等效防护措施', '106', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4044, 0, 493, '非对外暴露资产', '107', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4045, 0, 493, '其他', '999', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4046, 0, 494, '必修', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4047, 0, 494, '缓修', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4048, 0, 494, '无害', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4049, 0, 494, '未知', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4050, 0, 495, '是', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4051, 0, 495, '否', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4054, 0, 496, '数据同步', '0', 1, NULL, '产品漏洞、口令字典上传、同步', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4055, 0, 496, '工单配套', '1', 1, NULL, '事务号为工单编号', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4056, 0, 496, '通告预警', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4057, 0, 496, '信息通告', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4058, 0, 496, '跨级联动任务', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4059, 0, 497, 'IPv4', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4060, 0, 497, 'IPv6', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4061, 0, 497, 'HTTP', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4062, 0, 497, '无效', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4063, 0, 497, '其他', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4064, 0, 498, '硬件设备', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4065, 0, 498, '操作系统', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4066, 0, 498, '中间件', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4067, 0, 498, '应用软件', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4068, 0, 499, '产品漏洞验证回传-POC 文件', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4069, 0, 499, '系统漏洞排查请求-POC 文件', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4070, 0, 499, '系统漏洞排查回传-扫描任务佐证材料', '3', 1, NULL, '包括不限 于本次工单对应任务分发策略、扫描日志、执行操 作截图证明等', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4071, 0, 499, '系统漏洞排查回传-人工核验材料', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4072, 0, 499, '系统漏洞排查回传-VPT 文件', '5', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4073, 0, 499, '产品漏洞上传同步-POC 文件', '6', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4074, 0, 499, '产品漏洞上传同步-产品漏洞列表及 POC 文件', '7', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4075, 0, 499, '口令字典上传-口令字典 JSON 数据文件', '8', 1, NULL, '格式参考pwDictLst', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4076, 0, 499, '预警测试专用资产信息数据集合', '9', 1, NULL, '其中文件内容的前两个字节为整型资产数量，集合中单个资产信息格式参照附录 A 资产信息表', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4077, 0, 499, 'VPT 测试专用系统漏洞数据集合', '10', 1, NULL, '其中文件内容参照系统漏洞信息表', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4078, 0, 499, '日志采集场景 – 平台扫描任务日志文件', '11', 1, NULL, '其中文件内容的前两个字节为整型日志数量，单条日志内容参考下级平台日志上报中的扫描任务类型日志', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4079, 0, 499, '业务统计数据上报', '12', 1, NULL, '支持常态化上报本地系统漏洞，其中文件内容包括：\n1-系统漏洞列表，参照系统漏洞信息表\n2-常态化扫描任务佐证材料。包括不限于本次工单对应扫描日志、任务分发和参数配置情况、配套截图证明等', NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4080, 0, 500, '成功', '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4081, 0, 500, '失败', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4082, 0, 501, '高危必修', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4083, 0, 501, '一定危害缓修', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4084, 0, 501, '无危害', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4085, 0, 501, '未知等级', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4086, 0, 502, '硬件设备', '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4087, 0, 502, '操作系统', '2', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4088, 0, 502, '中间件', '3', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4089, 0, 502, '应用软件', '4', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4090, 0, 503, '固定通信网', '100001', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4091, 0, 503, '移动通信网', '100002', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4092, 0, 503, '增值业务网-消息网', '100003', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4093, 0, 503, '增值业务网-智能网', '100004', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4094, 0, 503, '接入网', '100005', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4095, 0, 503, '传送网', '100006', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4096, 0, 503, 'IP承载网', '100007', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4097, 0, 503, '信令网', '100008', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4098, 0, 503, '同步网', '100009', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4099, 0, 503, '支撑网', '100010', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4100, 0, 503, '非核心生产单元', '100011', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4101, 0, 503, '网上营业厅', '100012', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4102, 0, 503, '域名服务系统', '100013', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4103, 0, 503, '互联网数据中心', '100014', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4104, 0, 503, '互联网接入服务系统', '100015', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4105, 0, 503, '互联网云服务平台', '100016', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4106, 0, 503, '互联网内容分发网络', '100017', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4107, 0, 503, '移动互联网联网应用', '100018', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4108, 0, 503, '移动定位系统', '100019', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4109, 0, 503, '信息服务业务系统', '100020', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4110, 0, 503, 'WAP网关系统', '100021', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4111, 0, 503, '大数据平台', '100022', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4112, 0, 503, '集中化安全管理系统', '100023', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4113, 0, 503, 'IPTV平台', '100024', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4114, 0, 503, 'RCS融合通信平台', '100025', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4115, 0, 503, '融合网络', '100026', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4116, 0, 503, '物联网平台', '100027', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic` VALUES (4117, 0, 503, '其他', '199999', 1, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for basic_data_dic_category
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_data_dic_category`  (
  `category_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `data_type_id` bigint(0) NULL DEFAULT NULL COMMENT '数据类型ID',
  `category_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类编码',
  `category_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类名称',
  `component_width` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件宽度',
  `component_field` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件',
  `component_field_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件类型',
  `component_length` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件长度',
  `display_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型',
  `dic_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字典类型',
  `status` int(0) NULL DEFAULT NULL COMMENT '状态',
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `is_read_only` int(0) NULL DEFAULT NULL COMMENT '只读状态0是可以修改，1是不能修改的',
  PRIMARY KEY (`category_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 504 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_data_dic_category
-- ----------------------------
INSERT INTO `basic_data_dic_category` VALUES (3, 49, 'DIC_RITTAL', '机柜大小', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (4, 49, 'DIC_AREA', '面积大小', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (5, 49, 'DIC_MONTH_CRON', '月cron表达式', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (6, 49, 'DIC_DAY_CRON', '日cron表达式', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (7, 49, 'DIC_HOUR_CRON', '小时cron表达式', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (8, 49, 'DIC_MINUTE_CRON', '分钟cron表达式', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (9, 49, 'DIC_TASK_EXE_CYCLE', '计划执行周期', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (10, 49, 'DIC_EXPLORATION_TASK_TYPE', '探索计划探索类型', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (11, 49, 'DIC_EXPLORATION_ROUTER', '探索任务路由交换', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (12, 49, 'DIC_EXPLORATION_ARP', '探索任务安全事件', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (13, 49, 'DIC_MANUFACTOR', '厂家信息', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (14, 49, 'DIC_SHOW_TYPE', '组件类型', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (15, 49, 'DIC_TYPE', '字典类型', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (16, 49, 'DIC_SELECT_SCOPE_TERM', '指纹采集策略范围', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (17, 49, 'DIC_SELECT_SCOPE_ASSET', '指纹采集资产范围', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (18, 49, 'DIC_PROCESS_TYPE', '进程类型', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (19, 49, 'DIC_LAYOUT', '栅格布局', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (20, 49, 'DIC_ALIGN', '对齐方式', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (21, 49, 'DIC_CITY', '地市', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (22, 49, 'DIC_SCAN_MODE_TYPE', '扫描模式类型', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (24, 49, 'DIC_SNIFFING_TASK_TYPE', '嗅探计划类型', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (26, 49, 'DIC_ASEET_SCOPE', '白名单作用域', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (27, 49, 'DIC_INTELLIGENCE_ANALYSIS_STEP', '分析步骤', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (28, 49, 'DIC_ASEET_STRATEGY', '策略分类(归属平台)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-02-25 07:03:45', NULL, '2021-02-25 07:03:45', NULL);
INSERT INTO `basic_data_dic_category` VALUES (29, 49, 'DIC_ASEET_STR_GROUP', '策略组(告警级别)', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, '2021-02-25 07:43:11', NULL, '2021-02-25 07:43:11', NULL);
INSERT INTO `basic_data_dic_category` VALUES (30, 49, 'DIC_VULN_RECORD_LEVEL', '漏洞级别(备案)', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, '2022-04-21 04:44:21', NULL, '2022-04-21 04:44:21', NULL);
INSERT INTO `basic_data_dic_category` VALUES (370, 49, 'DIC_ASSET_AUDIT', '审核类型', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (382, 49, 'DIC_MODEL', '补全模块', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (394, 49, 'fulltext_search_operator', '全文检索操作符', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, 'admin', NULL, 'admin', NULL, 1);
INSERT INTO `basic_data_dic_category` VALUES (395, 49, 'DIC_MajorLevel', '重要度等级', NULL, NULL, NULL, NULL, NULL, '系统', 1, '资产重要度', 'admin', NULL, NULL, NULL, 0);
INSERT INTO `basic_data_dic_category` VALUES (396, 49, 'DIC_deviceLevel', '设施等级', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, 'admin', NULL, NULL, NULL, 0);
INSERT INTO `basic_data_dic_category` VALUES (397, 49, 'DIC_PROTOCOL_TYPE', '协议类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (418, 49, 'BRAIN_GATHER_MODE', '指纹采集方式', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-12-22 08:25:09', NULL, '2020-12-22 08:25:09', NULL);
INSERT INTO `basic_data_dic_category` VALUES (419, 49, 'validStatus', '威胁情报状态', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (420, 49, 'userTag', '威胁情报用户标签', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (421, 49, 'tag', '威胁情报平台标签', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (422, 49, 'redis_keyName', '缓存数据', NULL, NULL, NULL, NULL, NULL, '系统', 1, '缓存数据key', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (423, 49, 'asset_fromName', '资产来源', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (424, NULL, 'threatType', '威胁情报类型', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (425, NULL, 'DIC_NET_TYPE', '网际类型', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (426, NULL, 'DIC_CRAW', '爬取内容', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (427, NULL, 'DIC_KEYWORDS', '网站关键字', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (428, NULL, 'behaviorType', '威胁情报行为类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (429, NULL, 'DIC_RESOURCE_GROUP_TYPE', '资源组类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, '资源组的类型', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (430, NULL, 'PLUG_CONFIG_TYPE', '处置配置类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, '一件处置配置的类型', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (431, NULL, 'PLUG_CONFIG_PATTERN', '处置配置方式', NULL, NULL, NULL, NULL, NULL, '系统', 1, '一件处置配置的方式', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (433, NULL, 'DIC_CLASS_PROFESSION', '专业', NULL, NULL, NULL, NULL, NULL, '0', 1, '', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (434, NULL, 'DIC_RECORD_TYPE', '备案类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (435, NULL, 'source_type', '数据源类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (436, NULL, 'mysql_connectionPool_type', 'mysql连接池类型', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (437, NULL, 'execute_type', '执行类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (438, NULL, 'chart_data_type', '图表字段类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (439, NULL, 'postgre_connectionPool_type', 'postgre连接池类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (440, NULL, 'oracle_connectionPool_type', 'oracle连接池类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (441, NULL, 'Dic_Class_Major', '派单专业', NULL, NULL, NULL, NULL, NULL, '属性', 1, 'emos派单专业数据', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (442, NULL, 'vulnType', '脆弱性类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (443, NULL, 'Dic_Factory_Type', '厂家信息', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (444, NULL, 'Dic_System_Type', '系统类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (445, NULL, 'DIC_ADDRESS_TYPE', '地址类型', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (446, NULL, 'Dic_Unit', '单位信息', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (447, NULL, 'status.keyword', '漏洞状态', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (448, NULL, 'DIC_DDOS_ATTACK_TYPE', 'DDOS攻击类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (449, NULL, 'Dic_Interface_module', '接口模块', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (450, NULL, 'DIC_DEPT', '科室分类', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (453, NULL, 'DIC_VULN_EXPLOIT', '漏洞利用', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (454, NULL, 'DIC_CVSS_VECTOR', 'CVSS项量', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (455, NULL, 'DIC_TEMPORAL_REPAIR_LEVEL', '时间因子之修复级别', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (456, NULL, 'DIC_VUL_ORDER_TYPE', '部级漏洞指令类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (458, NULL, 'DIC_VUL_TASK_CMD_TYPE', '部级漏洞任务指令类别', NULL, NULL, NULL, NULL, NULL, '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (459, NULL, 'DIC_VUL_PRODUCT_STATUS', '部级产品漏洞状态', NULL, NULL, NULL, NULL, NULL, '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (460, NULL, 'DIC_VUL_CWE_TYPE', '已过时_部级漏洞类型(CWE TOP25)', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (461, NULL, 'DIC_VUL_SYSTEM_STATUS', '部级系统漏洞状态', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (462, NULL, 'DIC_VUL_PRIORITY', '部级工单优先级', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (463, NULL, 'DIC_VUL_ORDER_RESULT', '部级工单处置结果', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (464, NULL, 'DIC_VUL_ROLE', '部级漏洞角色', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (465, NULL, 'DIC_VUL_DATA_TYPE', '部级漏洞数据上报类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (466, NULL, 'DIC_VUL_DATA_BUSINESS', '部级漏洞上报业务类', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (467, NULL, 'DIC_VUL_DATA_DEVICE', '部级漏洞上报设备管理类', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (468, NULL, 'DIC_VUL_DATA_DEVICE_STATUS', '部级漏洞上报设备状态', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (469, NULL, 'DIC_VUL_DATA_DEVICE_TYPE', '部级漏洞上报设备类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (470, NULL, 'DIC_VUL_ISP', '部级漏洞运营商代码表', NULL, NULL, NULL, NULL, NULL, '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (471, NULL, 'DIC_VUL_PROVINCE', '部级漏洞省份代码表', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (472, NULL, 'DIC_CLASS_DEPARTMENT', '科室', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (473, NULL, 'DCE_POLICY_TYPE', '数通策略类型', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (474, NULL, 'vuln_scan_level', '漏洞扫描等级', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (475, NULL, 'DIC_VUL_VULNERABILITY_LEVEL', '部级产品漏洞脆弱性级别', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (476, NULL, 'FLOW_APPROVE_EVENT_TYPE', '流程审批事件类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, '审批类型', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (477, NULL, 'DIC_GRADING_FILING', '定级备案', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (478, NULL, 'RECORD_UN_REASON', '报备未修复原因', NULL, NULL, NULL, NULL, NULL, '系统', 1, '漏洞备案导出需要的字段', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (480, NULL, 'RECORD_PROTECT_LEVEL', '保护级别', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, '2022-09-17 03:00:26', NULL, '2022-09-17 03:00:26', NULL);
INSERT INTO `basic_data_dic_category` VALUES (481, NULL, 'MINISTRY_ASSET_TYPE', '工信部资产大类分类', NULL, NULL, NULL, NULL, NULL, '属性', 1, '漏洞上报接口中系统漏洞影响资产信息的资产类型字典', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (482, NULL, 'enhanced_job_type', '专项任务工单类型', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (483, NULL, 'DIC_VUL_CWE_TYPE_TOP_2023', '部级漏洞类型(CWE TOP25)', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (484, NULL, 'DIC_VUL_STATUS_PRODUCT_2023', '产品漏洞状态', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (485, NULL, 'DIC_VUL_EXP_PATH_2023', '漏洞利用途径', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (486, NULL, 'DIC_VUL_VPR_2023', '漏洞基线VPR', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (487, NULL, 'DIC_VUL_SPECIALl_ORDER_STATUS', '专项任务工单状态', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (488, NULL, 'DIC_SYSTEM_VUL_STATUS_2023', '系统漏洞状态', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (489, NULL, 'DIC_SYSTEM_VUL_LEVEL_2023', '系统漏洞等级', NULL, NULL, NULL, NULL, NULL, '系统', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (490, NULL, 'DIC_VUL_DISOISAL_METHOD', '工单处置方式', NULL, NULL, NULL, NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (491, NULL, 'DIC_VULN_LEVEL', '厂商扫描器漏洞等级', NULL, NULL, NULL, NULL, NULL, '', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (492, NULL, 'DIC_SCANNER_CLASSIFY', '扫描器厂商分类', NULL, NULL, NULL, NULL, NULL, '', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (493, NULL, 'DIC_UNREPAIRED_REASONS_2023', '未修复原因', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (494, NULL, 'DIC_DISPOSAL_RATING_2023', '处置评级', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (495, NULL, 'ECHO_STATUS_2023', '专项任务回传状态', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (496, NULL, 'DIC_TASK_SCENE_2023', '任务场景', NULL, NULL, NULL, NULL, NULL, '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (497, NULL, 'DIC_VUL_ADDR_TYPE_2023', '脆弱性实例网络协议类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (498, NULL, 'DIC_VUL_ASSET_CLASS_2023', '漏洞关联资产分类', NULL, NULL, NULL, NULL, NULL, '属性', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (499, NULL, 'DIC_SVC_TYPE', '文件业务类型', NULL, NULL, NULL, NULL, NULL, '属性', 1, '部侧接口规范A.20 文件业务类型', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (500, NULL, 'DIC_VERIF_DISPOSAL_STATUS_2023', '产品漏洞验证处置状态', NULL, NULL, NULL, NULL, NULL, '1', 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (501, NULL, 'DIC_VUL_DISPOSE_GRADE', '部级处置评级', NULL, NULL, NULL, NULL, NULL, '属性', 1, 'A.24  处置评级', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (502, NULL, 'DIC_VUL_MODULE_TYPE', '部级漏洞关联资产分类(组件大类)', NULL, NULL, NULL, NULL, NULL, '属性', 1, 'A.21 漏洞关联资产分类', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_dic_category` VALUES (503, NULL, 'DIC_NETWORK_UNIT_TYPE', '部级网络单元类型', NULL, NULL, NULL, NULL, NULL, '1', 1, '部级网络单元类型', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for basic_data_type
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_data_type`  (
  `data_type_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据名称',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据类型',
  `default_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '默认值',
  `format` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据格式',
  `length` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '展示长度',
  `status` int(0) NULL DEFAULT NULL COMMENT '状态',
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  `update_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`data_type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 85 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_data_type
-- ----------------------------
INSERT INTO `basic_data_type` VALUES (49, '字节', 'byte', '0', '整数型', '8', 1, 'byte 类型用在大型数组中节约空间，主要代替整数，因为 byte 变量占用的空间只有 int 类型的四分之一', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (50, '短整型', 'short', '0', '整数型', '16', 1, 'Short 数据类型也可以像 byte 那样节省空间。一个short变量是int型变量所占空间的二分之一', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (51, '数字型', 'number', '0', '整数型', '32', 1, '一般地整型变量默认为 number类型', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (52, '长整型', 'long', '0', '整数型', '64', 1, 'L理论上不分大小写，但是若写成\"l\"容易与数字\"1\"混淆，不容易分辩。所以最好大写', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (53, '单精度浮点', 'float', '0', '浮点型', '32', 1, '浮点数不能用来表示精确的值，如货币', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (54, '双精度浮点', 'double', '0.0d', '浮点型', '64', 1, 'double类型同样不能表示精确的值，如货币', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (55, '布尔', 'boolean', 'false', '布尔型', '4', 1, '这种类型只作为一种标志来记录 true/false 情况', 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (57, '文本类型', 'text', NULL, '测试型', '10000', 0, NULL, 'admin', NULL, 'admin', NULL);
INSERT INTO `basic_data_type` VALUES (58, '日期类型', 'date', NULL, NULL, '20', 1, NULL, 'admin', NULL, NULL, NULL);
INSERT INTO `basic_data_type` VALUES (79, '密码', 'password', '9ppp', NULL, '468748', 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_type` VALUES (80, '6973657', '96799', NULL, NULL, '976996', 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_type` VALUES (81, '9+46', '641564', NULL, NULL, '/945664', 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_type` VALUES (82, '单选类型', 'select', NULL, NULL, '100', 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_type` VALUES (83, '多选类型', 'multiple', NULL, NULL, '100', 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_data_type` VALUES (84, 'IP地址', 'ip', NULL, NULL, '64', 1, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for basic_fast_menu
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_fast_menu`  (
  `fast_menu_id` bigint(0) NOT NULL,
  `menu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `menu_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单url',
  `picture_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户',
  `menu_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '功能编码',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件',
  `is_default` int(0) NULL DEFAULT 0 COMMENT '是否默认',
  `order_num` int(0) NULL DEFAULT NULL COMMENT '排序',
  `menu_id` bigint(0) NULL DEFAULT NULL COMMENT '菜单id',
  `create_user` varchar(70) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_user` varchar(70) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `data_version` bigint(0) NULL DEFAULT NULL COMMENT '版本',
  PRIMARY KEY (`fast_menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_fast_menu
-- ----------------------------
INSERT INTO `basic_fast_menu` VALUES (1353576333258633217, '全文检索', '/portraitRetrieval/fullTextRetrieval', 'solidIcon iconinternet', 'admin', '1011', NULL, 1, 1, 1348506805768851457, 'admin', '2021-01-25 13:32:01', '', NULL, 0);
INSERT INTO `basic_fast_menu` VALUES (1353576366695624705, '资产画像', '/portraitRetrieval/assetPortrait', 'solidIcon iconAssets', 'admin', '1015', NULL, 1, 2, 1348507334838358017, 'admin', '2021-01-25 13:32:09', '', NULL, 0);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816799, '网络资产攻击面', 'http://172.16.3.230:13016/attackSurface', 'wireframeicon  icon-track', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816800, 'Jenkins', 'http://172.16.3.30:8080', 'wireframeicon  icon-packup', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816891, '接口文档', 'http://172.16.3.29:7000/doc.html', 'wireframeicon  icon-cog1', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816892, '注册中心', 'http://172.16.3.29:8848/nacos', 'wireframeicon  icon-cog', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816893, 'Kibana', 'http://172.16.3.29:5601/', 'wireframeicon  icon-track', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816894, 'minio', 'http://172.16.3.28:11000', 'wireframeicon  icon-folder', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816895, 'elasticsearch-head', 'http://172.16.3.30:9300', 'wireframeicon  icon-track', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816898, '服务监控', 'http://172.16.3.28:20010/', 'wireframeicon  icon-dashboard', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1417874684548816899, '数据安全', 'http://172.16.5.3:9090/home', 'wireframeicon icon-dataBase', NULL, NULL, 'LinkToSites', 1, NULL, NULL, 'admin', '2021-07-21 23:50:42', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1645258832839917569, '资产概况', '/infoAssets/assetsProfile', 'solidIcon iconapp', NULL, NULL, NULL, 0, NULL, NULL, 'admin', '2023-04-10 10:54:08', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1645258832839917570, '草稿箱', '/assetLeak/ProcessCenter/Drafts', 'solidIcon iconManufactor', NULL, NULL, NULL, 0, NULL, NULL, 'admin', '2023-04-10 10:54:08', NULL, NULL, NULL);
INSERT INTO `basic_fast_menu` VALUES (1645258832844111874, '扫描任务管理', '/assetLeak/VulnDetectionManagement/ScanningTask', 'solidIcon iconMonitor', NULL, NULL, NULL, 0, NULL, NULL, 'admin', '2023-04-10 10:54:08', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for basic_group
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_group`  (
  `group_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '外键（clover_group表主键）',
  `priority_level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '优先级：2最高；3较高；4普通；5较低；6最低',
  `select_mode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '资产选择方式：专业、业务系统、部门、科室、自定义资产、IP目标',
  `scan_count` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扫描数量',
  `task_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扫描类型：日常办公、极速扫描',
  `scanner_mode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扫描器模式：智能分配、手动分配',
  `plug_in_scan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '插件扫描：1是，0否',
  `configure` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否显示高级配置：1是，0否',
  `execute_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否显示定期、周期计划：1是，0否',
  `input_unknown_asset` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否可以输入未知资产：1是，0否',
  `network_cloud` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否扫描网络云设备，湖北需求：1是，0否',
  `password_guessing` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否口令猜测：1是；0否'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_group
-- ----------------------------
INSERT INTO `basic_group` VALUES ('1528575943931281410', '6', '[{\"name\":\"高级搜索\",\"value\":5},{\"name\":\"输入IP\",\"value\":6}]', '10', '0', '2', '0', '0', '0', '0', '0', '0');
INSERT INTO `basic_group` VALUES ('1528576112164814850', '5', '[{\"name\":\"业务系统\",\"value\":2},{\"name\":\"高级检索\",\"value\":5},{\"name\":\"输入IP\",\"value\":6}]', '0', '0', '2', '0', '0', '0', '0', '0', NULL);
INSERT INTO `basic_group` VALUES ('1528576194117320705', '4', '[{\"name\":\"IP目标\",\"value\":6}]', '200', '0', '1', '0', '0', '0', '0', '0', NULL);
INSERT INTO `basic_group` VALUES ('1528576294558318594', '3', '[{\"name\":\"IP目标\",\"value\":6}]', '0', '0', '1', '0', '0', '0', '0', '0', NULL);
INSERT INTO `basic_group` VALUES ('1528576364972294146', '2', '[{\"name\":\"专业\",\"value\":1},{\"name\":\"业务系统\",\"value\":2},{\"name\":\"部门\",\"value\":3},{\"name\":\"科室\",\"value\":4},{\"name\":\"高级搜索\",\"value\":5},{\"name\":\"输入IP\",\"value\":6}]', '0', '1', '2', '1', '1', '1', '1', '1', '1');

-- ----------------------------
-- Table structure for basic_list_manage
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_list_manage`  (
  `id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `content` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名单内容',
  `list_type` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '1白名单2黑名单',
  `scope` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '作用域：1漏洞2告警3资产4一件处置5域名6其他',
  `status` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '名单状态,0停用 1启用',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `content_type` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '1漏洞类型2IP类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 123 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_list_manage
-- ----------------------------
INSERT INTO `basic_list_manage` VALUES (1, '1.1.1.3', 1, '2', 1, '2021-05-07 06:01:18', 'admin', '2021-05-07 06:01:18', NULL, 2);
INSERT INTO `basic_list_manage` VALUES (2, '2.2.2.2', 1, '3', 1, '2021-05-07 06:13:48', 'admin', '2021-05-07 06:13:48', NULL, 2);
INSERT INTO `basic_list_manage` VALUES (3, '3.3.3.3', 1, '4', 1, '2021-05-07 06:15:02', 'admin', '2021-05-07 06:15:02', NULL, 2);
INSERT INTO `basic_list_manage` VALUES (37, '10.10.10.11', 1, '2', 1, '2021-05-07 14:25:08', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (42, '1.1.2.10', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (43, '222.240.240.216', 1, '2', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (44, '222.240.240.216', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (45, '222.240.240.216', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (46, '172.16.3.72', 1, '2', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (47, '172.16.3.72', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (48, '172.16.3.72', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (49, '172.16.4.160', 1, '2', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (50, '172.16.4.160', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (51, '172.16.4.160', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (52, '172.16.4.157', 1, '2', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (53, '172.16.4.157', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (54, '172.16.4.157', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (55, '172.16.4.158', 1, '2', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (56, '172.16.4.158', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (57, '172.16.4.158', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (58, '172.16.2.18', 1, '2', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (59, '172.16.2.18', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (60, '172.16.2.18', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (62, '172.16.4.159', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (63, '172.16.4.159', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (64, '172.16.3.1', 1, '2', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (65, '172.16.3.1', 1, '3', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (66, '172.16.3.1', 1, '4', 1, '2021-05-07 14:25:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (67, '10.10.10.10', 1, '2', 1, '2021-05-07 14:42:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (68, '10.10.10.10', 1, '3', 1, '2021-05-07 14:42:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (69, '1.1.2.10', 1, '2', 1, '2021-05-07 14:42:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (70, '1.1.2.10', 1, '3', 1, '2021-05-07 14:42:09', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (74, '1.1.1.7', 1, '4', 1, '2021-05-07 15:15:24', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (75, '2.2.2.4', 1, '4', 1, '2021-05-07 15:15:25', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (76, '2.2.2.2', 1, '2', 1, '2021-05-07 16:38:38', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (77, '1.1.1.1', 1, '2', 0, '2021-05-07 16:40:51', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (79, '1.12.34.56', 1, '4', 1, '2021-05-07 17:06:45', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (85, '234.23.12.54', 1, '4', 1, '2021-07-07 17:25:50', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (87, '43.23.24.37', 1, '4', 1, '2021-07-07 17:28:12', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (88, '88.88.88.99', 1, '4', 1, '2021-07-07 17:30:01', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (100, '44.44.44.44', 1, '2', 1, '2021-07-07 18:14:38', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (101, '44.44.44.44', 1, '3', 1, '2021-07-07 18:21:29', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (102, '44.44.44.44', 1, '4', 1, '2021-07-07 18:24:52', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (103, '1.1.1.1', 1, '3', 1, '2021-07-07 18:24:52', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (104, '1.1.1.1', 1, '4', 1, '2021-07-07 18:24:53', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (105, '2.2.2.2', 1, '4', 1, '2021-07-07 18:24:53', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (107, '44.44.44.40', 1, '2', 1, '2021-07-08 02:47:14', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (108, '172.16.4.193', 1, '2', 0, '2021-07-08 02:49:25', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (109, '172.16.3.30', 1, '2', 1, '2021-07-08 02:49:25', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (110, '172.16.3.38', 1, '1', 1, '2022-01-05 13:35:30', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (112, 'guangxi.network-security.icu', 1, '5', 1, '2022-01-10 16:05:33', 'admin', NULL, NULL, 5);
INSERT INTO `basic_list_manage` VALUES (113, 'www.trova.com.cn', 1, '5', 1, '2022-01-10 16:06:03', 'admin', NULL, NULL, 5);
INSERT INTO `basic_list_manage` VALUES (114, 'beijing_aisainfo_231.com', 1, '5', 1, '2022-01-10 16:20:42', 'admin', NULL, NULL, 5);
INSERT INTO `basic_list_manage` VALUES (115, '10.151.204.254', 1, '1', 1, '2022-11-23 15:06:35', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (116, '1.1.12.1', 1, '4', 1, '2023-04-21 09:03:17', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (117, '1.1.12.2', 1, '4', 1, '2023-04-21 09:03:17', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (118, '1.1.12.3', 1, '4', 1, '2023-04-21 09:03:17', 'admin', NULL, NULL, 4);
INSERT INTO `basic_list_manage` VALUES (119, '172.16.3.3', 1, '2', 1, '2023-05-16 01:04:52', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (120, '172.16.4.170', 1, '2', 1, '2023-05-16 01:04:53', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (121, '172.16.4.156', 1, '2', 1, '2023-05-16 01:04:53', 'admin', NULL, NULL, 2);
INSERT INTO `basic_list_manage` VALUES (122, '172.16.3.2.1/24', 1, '4', 1, '2023-09-26 11:36:17', 'admin', NULL, NULL, 4);

-- ----------------------------
-- Table structure for basic_region
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_region`  (
  `region_id` bigint(0) NOT NULL,
  `region_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `parent_id` bigint(0) NULL DEFAULT NULL,
  `create_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  `update_user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  PRIMARY KEY (`region_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_region
-- ----------------------------
INSERT INTO `basic_region` VALUES (0, '未分配', 0, NULL, '2020-07-14 06:12:49', NULL, '2020-07-14 06:12:49');
INSERT INTO `basic_region` VALUES (1, '北京市', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2, '上海市', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3, '天津市', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4, '河北省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (16, '山西省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (17, '内蒙古省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (18, '江苏省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (19, '浙江省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (20, '安徽省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (21, '福建省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (23, '甘肃省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (24, '青海省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (25, '宁夏省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (26, '新疆省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (27, '山东省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (28, '河南省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (29, '湖北省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (30, '湖南省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (31, '广东省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (32, '广西省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (33, '海南省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (34, '重庆省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (35, '四川省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (36, '贵州省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (37, '云南省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (38, '西藏省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (39, '陕西省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (41, '辽宁省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (56, '吉林省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (66, '黑龙江省', 0, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (101, '北京(市)', 1, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (201, '上海(市)', 2, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (301, '天津(市)', 3, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (401, '石家庄市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (402, '保定市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (403, '邯郸市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (404, '衡水市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (405, '唐山市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (406, '秦皇岛市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (407, '张家口市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (408, '承德市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (409, '沧州市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (410, '廊坊市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (411, '邢台市', 4, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1601, '太原市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1602, '忻州市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1603, '大同市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1604, '朔州市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1605, '阳泉市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1606, '吕梁市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1607, '榆次市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1608, '长治市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1609, '晋城市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1610, '临汾市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1611, '运城市', 16, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1701, '呼和浩特市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1702, '包头市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1703, '集宁市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1704, '鄂尔多斯市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1705, '临河市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1706, '锡林浩特市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1707, '海拉尔市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1708, '赤峰市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1709, '乌海市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1710, '阿拉善左旗市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1711, '通辽市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1712, '乌兰浩特市', 17, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1801, '南京市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1802, '扬州市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1803, '淮安市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1804, '连云港市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1805, '徐州市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1806, '苏州市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1807, '无锡市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1808, '常州市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1809, '南通市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1810, '镇江市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1811, '盐城市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1812, '泰州市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1813, '宿迁市', 18, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1901, '杭州市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1902, '金华市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1903, '丽水市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1904, '衢州市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1905, '绍兴市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1906, '宁波市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1907, '舟山市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1908, '台州市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1909, '温州市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1910, '嘉兴市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (1911, '湖州市', 19, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2001, '合肥市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2002, '巢湖市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2003, '芜湖市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2004, '马鞍山市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2005, '六安市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2006, '安庆市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2007, '黄山市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2008, '宣城市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2009, '铜陵市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2010, '蚌埠市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2011, '滁州市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2012, '淮南市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2013, '阜阳市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2014, '亳州市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2015, '宿州市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2016, '淮北市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2101, '福州市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2102, '宁德市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2103, '南平市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2104, '莆田市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2105, '泉州市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2106, '厦门市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2107, '龙岩市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2108, '三明市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2109, '漳州市', 21, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2203, '鹰潭市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2204, '抚州市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2205, '九江市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2206, '宜春市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2207, '新余市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2208, '萍乡市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2209, '吉安市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2210, '赣州市', 22, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2301, '兰州市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2302, '白银市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2303, '临夏市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2304, '甘南市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2305, '金昌市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2306, '酒泉市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2307, '天水市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2308, '定西市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2309, '平凉市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2310, '庆阳市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2311, '陇南市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2312, '武威市', 23, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2401, '西宁市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2402, '海东市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2403, '海南市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2404, '海西市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2405, '海北市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2406, '玉树市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2407, '黄南市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2408, '果洛市', 24, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2501, '银川市', 25, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2502, '石嘴山市', 25, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2503, '吴忠市', 25, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2504, '固原市', 25, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2601, '乌鲁木齐市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2602, '克拉玛依市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2603, '石河子市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2604, '昌吉市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2605, '吐鲁番市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2606, '库尔勒市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2607, '阿克苏市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2608, '喀什市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2609, '博乐市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2610, '阿图什市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2611, '伊利市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2612, '哈密市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2613, '奎屯市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2614, '阿泰勒市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2615, '塔城市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2616, '和田市', 26, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2701, '济南市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2702, '德州市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2703, '聊城市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2704, '青岛市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2705, '淄博市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2706, '烟台市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2707, '威海市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2708, '潍坊市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2709, '滨州市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2710, '东营市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2711, '济宁市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2712, '菏泽市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2713, '秦安市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2714, '莱芜市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2715, '临西市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2716, '枣庄市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2717, '日照市', 27, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2801, '郑州市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2802, '开封市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2803, '周口市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2804, '商丘市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2805, '凌河市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2806, '许昌市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2807, '洛阳市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2808, '焦作市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2809, '三门峡市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2810, '新乡市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2811, '安阳市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2812, '鹤壁市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2813, '濮阳市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2814, '信阳市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2815, '驻马店市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2816, '平顶山市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2817, '南阳市', 28, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2901, '武汉市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2902, '宜昌市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2903, '恩施市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2904, '荆州市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2905, '江汉市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2906, '荆门市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2907, '黄石市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2908, '鄂州市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2909, '咸宁市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2910, '黄冈市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2911, '随州市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2912, '十堰市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2913, '孝感市', 29, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3001, '长沙市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3002, '常德市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3003, '岳阳市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3004, '益阳市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3005, '湘潭市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3006, '株洲市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3007, '张家界市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3008, '衡阳市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3009, '邵阳市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3010, '吉首市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3011, '怀化市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3012, '永州市', 30, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3101, '广州市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3102, '韶关市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3103, '清远市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3104, '云浮市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3105, '江门市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3106, '阳江市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3107, '佛山市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3108, '顺德市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3109, '中山市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3110, '珠海市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3111, '湛江市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3112, '茂名市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3113, '惠州市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3114, '河源市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3115, '汕尾市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3116, '汕头市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3117, '潮阳市', 31, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3201, '南宁市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3202, '玉林市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3203, '北海市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3204, '钦州市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3205, '防城港市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3206, '百色市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3207, '柳州市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3208, '桂林市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3209, '梧州市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3210, '贵港市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3211, '贺州市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3212, '河池市', 32, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3301, '海口市', 33, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3401, '重庆市', 34, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3501, '成都市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3502, '绵阳市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3503, '广元市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3504, '德阳市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3505, '乐山市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3506, '雅安市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3507, '攀枝花市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3508, '西昌市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3509, '内江市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3510, '自贡市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3511, '泸州市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3512, '宜宾市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3513, '南充市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3514, '遂宁市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3515, '广安市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3516, '达川市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3517, '巴中市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3518, '马尔康市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3519, '康定市', 35, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3601, '贵阳市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3602, '遵义市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3603, '安顺市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3604, '都匀市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3605, '铜仁市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3606, '凯里市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3607, '六盘水市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3608, '兴义市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3609, '毕节市', 36, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3701, '昆明市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3702, '玉溪市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3703, '西双版纳市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3704, '思茅市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3705, '曲靖市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3706, '昭通市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3707, '迪庆市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3708, '楚雄市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3709, '保山市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3710, '怒江市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3711, '德宏市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3712, '临沧市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3713, '红河市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3714, '文山市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3715, '大理市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3716, '丽江市', 37, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3801, '拉萨市', 38, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3802, '日喀则市', 38, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3803, '山南市', 38, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3804, '林芝市', 38, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3805, '昌都市', 38, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3806, '那曲市', 38, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3901, '西安市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3902, '延安市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3903, '榆林市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3904, '铜川市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3905, '咸阳市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3906, '宝鸡市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3907, '西安市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3908, '商洛市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3909, '安康市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3910, '汉中市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (3911, '渭南市', 39, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4101, '铁岭市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4102, '抚顺市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4103, '丹东市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4104, '锦州市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4105, '朝阳市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4106, '阜新市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4107, '葫芦岛市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4108, '本溪市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4109, '鞍山市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4110, '盘锦市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4111, '辽阳市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4112, '营口市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (4113, '大连市', 41, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5601, '长春市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5602, '吉林市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5603, '通化市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5604, '长白山市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5605, '辽源市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5606, '延吉市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5607, '四平市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5608, '白城市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (5609, '松原市', 56, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6603, '伊春市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6604, '绥化市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6605, '齐齐哈尔市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6606, '大兴安岭市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6607, '黑河市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6608, '佳木斯市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6609, '七台河市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6610, '鸡西市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6611, '鹤岗市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6612, '双鸭山市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6613, '牡丹江市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6614, '加格达奇市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (6615, '南岗区', 66, NULL, '2022-06-29 02:19:41', NULL, '2022-06-29 02:19:41');
INSERT INTO `basic_region` VALUES (6616, '省公司', 66, NULL, '2022-06-29 07:42:43', NULL, '2022-06-29 07:42:43');
INSERT INTO `basic_region` VALUES (6618, '集团组巡', 66, NULL, '2022-07-12 07:12:31', NULL, '2022-07-12 07:12:31');
INSERT INTO `basic_region` VALUES (6619, '集团内审', 66, NULL, '2022-07-12 07:12:42', NULL, '2022-07-12 07:12:42');
INSERT INTO `basic_region` VALUES (6620, '黑龙江中移通信技术工程有限公司', 66, NULL, '2022-07-12 07:12:54', NULL, '2022-07-12 07:12:54');
INSERT INTO `basic_region` VALUES (6621, '沈阳市', 41, NULL, '2022-08-03 05:47:19', NULL, '2022-08-03 05:47:19');
INSERT INTO `basic_region` VALUES (11100, '绥化市', 22200, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (20010, '池州市', 20, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (22200, '哈尔滨市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (66177, '哈尔滨数据中心', 66, NULL, '2022-07-12 07:12:24', NULL, '2022-07-12 07:12:24');
INSERT INTO `basic_region` VALUES (230600, '大庆市', 66, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (300001, '信息和产品开发中心', 66, 'qiyy', '2019-04-23 00:50:52', 'qiyy', '2019-04-23 00:50:52');
INSERT INTO `basic_region` VALUES (300002, '通信技术中心', 66, 'qiyy', '2019-04-23 00:51:21', 'qiyy', '2019-04-23 00:51:21');
INSERT INTO `basic_region` VALUES (1110022, '北林区', 22200, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');
INSERT INTO `basic_region` VALUES (2220033, '松北区', 22200, 'qiyy', '2020-06-29 15:20:44', 'qiyy', '2020-06-29 15:20:44');

-- ----------------------------
-- Table structure for basic_rule
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_rule`  (
  `rule_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `rule_type_id` bigint(0) UNSIGNED NULL DEFAULT NULL COMMENT '规则类型ID',
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则名称',
  `code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则编码',
  `content` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则内容',
  `status` int(0) NULL DEFAULT NULL COMMENT '状态',
  `remarks` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`rule_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 184 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_rule
-- ----------------------------
INSERT INTO `basic_rule` VALUES (1, 1, '必填', 'qwe', 'L14kLw==', 0, '123123', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (6, 10, '222', '222', '22', 0, '222', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (7, 10, 'aa', 'aa', 'aaa', 0, 'string', NULL, 'string', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (9, 1, '123123', 'dfsadf', 'L15hZGEkLw==', 1, '123123', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (17, 10, '444', '44', '444', 0, '4444', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (23, 2, 'dweqr', 'qwerqwer', '{\"model\":\"Room\",\"condition\":\"DIC_PROVINCE\",\"target\":\"computerLinkman\"}', 1, 'qerqwer', NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (26, 2, '222', '22', '{\"model\":\"Room\",\"condition\":\"clientip\",\"target\":\"computerName\"}', 0, '2222', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (36, 1, '规则12', 'test', 'L17mtYvor5UkLw==', 0, NULL, NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (38, 22, 'MySQL_3306', 'asset_mysql', '3306', 0, 'MySQL', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (40, 23, 'linux主机', 'asset_linux', 'linux', 0, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (41, 23, 'Windows主机', 'asset_windows', 'windows', 0, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (42, 23, '交换机', 'asset_interchange', 'switch', 0, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (43, 23, '路由器', 'asset_router', 'router', 0, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (44, 23, '防火墙', 'asset_firewall', 'firewall', 0, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (45, 23, '网络存储', 'networked_storage', 'storage', 0, NULL, NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (46, 22, 'Oracle_1521', 'asset_oracle', '1521', 0, 'Oracle', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (47, 22, 'Kafka_9092', 'asset_kafaka', '9092', 0, 'Kafka', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (48, 22, 'Tomcat_8080', 'asset_tomcat', '8080', 0, 'Tomcat', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (60, 22, 'ActiveMQ_8161', 'asset_activemq', '8161', 0, 'ActiveMQ', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (61, 22, 'MongoDB_27017', 'asset_mongodb', '27017', 0, 'MongoDB', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (62, 22, 'Redis_6379', 'asset_redis', '6379', 0, 'Redis', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (63, 22, 'HBase_60000', 'asset_hbase', '60000', 0, 'HBase', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (64, 22, 'SQLServer_1433', 'asset_sqlserver', '1433', 0, 'SQLServer', NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (65, 22, 'ElasticSearch_9200', 'asset_elasticsearch', '9200', 0, 'ElasticSearch', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (67, 22, 'Ldap_389', 'asset_ldap', '389', 0, 'Ldap', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (68, 22, 'WebLogic_7001', 'asset_weblogic', '7001', 0, 'WebLogic', NULL, 'admin', NULL, NULL);
INSERT INTO `basic_rule` VALUES (69, 24, '最大开放端口', 'max_port', '100', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (70, 24, '非常见最大开放端口', 'no_max_port', '50', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (71, 24, '非常见端口', 'no_port', '1.2342345990129299E+19', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (72, 24, '远程运维最大端口', 'dev_max_port', '3', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (73, 24, '远程运维端口类型', 'dev_port', '21,22,23,3389,5901,5902,5903,5800,5900,5000', 1, NULL, NULL, NULL, NULL, 'admin');
INSERT INTO `basic_rule` VALUES (74, 25, '异常资产告警', 'abnormal_asset_alarm', '3', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (75, 25, '资产脆弱性告警', 'asset_vuln_alarm', '0', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (76, 25, '资产开放端口告警', 'asset_port_alarm', '3', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (77, 25, '端口变化告警', 'port_change_alarm', '3', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (78, 25, '无效资产告警', 'invalid_asset_alarm', '3', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (79, 25, '资产替换告警', 'asset_rep_alarm', '0', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (80, 25, '专项漏洞告警', 'special_vuln_alarm', '0', 1, NULL, NULL, 'admin', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (81, NULL, '属性分类', 'crfvw', NULL, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (82, NULL, '朱朱', '2313132', '212', 1, '3213132', NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (83, NULL, '朱欣然', 'crfvw', '萨达', 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (84, NULL, '朱12', 'crfvw', '萨达', 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (85, NULL, '分撒打算', 'crfvw', NULL, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (88, NULL, '来啊里', '455', NULL, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (91, NULL, '测试12', 'a萨达撒', NULL, 1, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (104, 2, '阿斯顿打撒', '萨达撒', '萨达撒大苏打', 1, '21232', NULL, 'qiyy', NULL, 'qiyy');
INSERT INTO `basic_rule` VALUES (178, 27, '必须运行', 'nessential', 'nessential', 1, '', '2020-06-28 08:00:48', 'yc', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (179, 27, '禁止运行', 'nonessential', 'nonessential', 1, '', '2020-06-28 08:01:02', 'yc', NULL, 'admin');
INSERT INTO `basic_rule` VALUES (180, 28, '阈值', 'similarity_threshold', '0.3', 0, '取值范围0.0-1.0', NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (181, 29, '3.2.1. 站点信息', 'siteinfo', NULL, NULL, '不建议纳入风险等级。\n无高危、中危、低危。', NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (182, 22, 'MySQL_33060', 'asset_mysql', '33060', NULL, 'MySQL', NULL, NULL, NULL, NULL);
INSERT INTO `basic_rule` VALUES (183, 22, 'PostgreSQL_5432', 'asset_postgresql', '5432', NULL, 'PostgreSQL', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for basic_rule_type
-- ----------------------------

CREATE TABLE IF NOT EXISTS `basic_rule_type`  (
  `rule_type_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则类型名称',
  `type_code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则类型编码',
  `status` int(0) NULL DEFAULT NULL COMMENT '状态',
  `remarks` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `is_read_only` int(0) NULL DEFAULT NULL COMMENT '只读状态0是可以修改，1是不能修改的',
  PRIMARY KEY (`rule_type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of basic_rule_type
-- ----------------------------
INSERT INTO `basic_rule_type` VALUES (1, '验证规则', 'verification_rule', 1, 'string', NULL, 'qiyy', NULL, 'qiyy', 1);
INSERT INTO `basic_rule_type` VALUES (2, '补全规则', 'complete_rule', 1, 'string', NULL, 'qiyy', NULL, 'qiyy', 1);
INSERT INTO `basic_rule_type` VALUES (10, '测试规则', '234', 1, NULL, NULL, 'string', NULL, 'string', NULL);
INSERT INTO `basic_rule_type` VALUES (14, 'bbbbb', '5555', 1, 'string', NULL, 'string', NULL, 'string', 1);
INSERT INTO `basic_rule_type` VALUES (20, '规则类型2', 'test2323', 1, NULL, NULL, NULL, NULL, 'admin', 0);
INSERT INTO `basic_rule_type` VALUES (21, '端口规则', 'qqq', 1, NULL, NULL, NULL, NULL, 'admin', 0);
INSERT INTO `basic_rule_type` VALUES (22, '中间件规则', 'zjjgz', 1, '端口与中间件的关联', NULL, 'admin', NULL, NULL, 1);
INSERT INTO `basic_rule_type` VALUES (23, '资产类型分析规则', 'asset_type_rule', 1, NULL, NULL, 'admin', NULL, NULL, 1);
INSERT INTO `basic_rule_type` VALUES (24, '异常资产端口规则', 'asset_port_rule', 1, NULL, NULL, 'admin', NULL, NULL, 0);
INSERT INTO `basic_rule_type` VALUES (25, '告警策略规则', 'warning_policy_rules', 1, NULL, NULL, 'admin', NULL, NULL, 0);
INSERT INTO `basic_rule_type` VALUES (27, '资产指纹智能分析规则', 'brain_term_rule', 1, '', '2020-06-12 06:27:35', 'admin', '2020-06-12 06:28:59', NULL, 1);
INSERT INTO `basic_rule_type` VALUES (28, '未知资产分析阈值', 'intelligent_analysis', 1, NULL, NULL, NULL, '2021-03-05 22:08:03', NULL, 1);
INSERT INTO `basic_rule_type` VALUES (29, 'event风险等级', 'event_level', 1, NULL, NULL, NULL, '2021-04-09 14:47:11', NULL, 1);

-- ----------------------------
-- Table structure for category_rule_relation
-- ----------------------------

CREATE TABLE IF NOT EXISTS `category_rule_relation`  (
  `category_rule_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `category_id` bigint(0) NULL DEFAULT NULL COMMENT '字典类型ID',
  `rule_id` bigint(0) NULL DEFAULT NULL COMMENT '规则ID',
  `create_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  PRIMARY KEY (`category_rule_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 76 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of category_rule_relation
-- ----------------------------
INSERT INTO `category_rule_relation` VALUES (2, 369, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (12, 381, 1, 'qiyy', NULL);
INSERT INTO `category_rule_relation` VALUES (13, 381, 1, 'qiyy', NULL);
INSERT INTO `category_rule_relation` VALUES (37, 387, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (38, 387, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (39, 387, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (40, 387, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (41, 395, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (42, 395, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (43, 395, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (45, 395, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (46, 397, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (51, 408, 1, NULL, NULL);
INSERT INTO `category_rule_relation` VALUES (52, 408, 1, NULL, NULL);
INSERT INTO `category_rule_relation` VALUES (54, 408, 1, NULL, NULL);
INSERT INTO `category_rule_relation` VALUES (64, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (65, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (66, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (67, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (69, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (70, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (71, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (72, 386, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (73, 368, 1, 'qiyy', NULL);
INSERT INTO `category_rule_relation` VALUES (74, 407, 1, 'admin', NULL);
INSERT INTO `category_rule_relation` VALUES (75, 407, 1, 'admin', NULL);

-- ----------------------------
-- Table structure for databasechangelog
-- ----------------------------

CREATE TABLE IF NOT EXISTS `databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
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
INSERT INTO `databasechangelog` VALUES ('2020-10-26-basic_data_dic', 'other', 'basic_data_dic.groovy', '2020-11-23 15:56:54', 1, 'EXECUTED', '8:5904c99e4c3816d85c4901bf9a1a3e08', 'createTable tableName=basic_data_dic', '', NULL, '3.8.0', NULL, NULL, '6118137328');
INSERT INTO `databasechangelog` VALUES ('2020-10-26-basic_data_dic_category', 'other', 'basic_data_dic_category.groovy', '2020-11-23 15:56:54', 2, 'EXECUTED', '8:3a3dd5767b37a0271dc0dea76e681451', 'createTable tableName=basic_data_dic_category', '', NULL, '3.8.0', NULL, NULL, '6118137968');
INSERT INTO `databasechangelog` VALUES ('2020-10-26-basic_data_type', 'other', 'basic_data_type.groovy', '2020-11-23 15:56:54', 3, 'EXECUTED', '8:47b3717461defe156a24363b790d4e62', 'createTable tableName=basic_data_type', '', NULL, '3.8.0', NULL, NULL, '6118138111');
INSERT INTO `databasechangelog` VALUES ('2020-10-26-basic_rule', 'other', 'basic_rule.groovy', '2020-11-23 15:56:55', 4, 'EXECUTED', '8:e808219132fb1d533ab0e5ba7341f093', 'createTable tableName=basic_rule', '', NULL, '3.8.0', NULL, NULL, '6118138270');
INSERT INTO `databasechangelog` VALUES ('2020-10-26-basic_rule_type', 'other', 'basic_rule_type.groovy', '2020-11-23 15:56:55', 5, 'EXECUTED', '8:b393db20ba3961da1ffbb6d59af882ff', 'createTable tableName=basic_rule_type', '', NULL, '3.8.0', NULL, NULL, '6118138394');
INSERT INTO `databasechangelog` VALUES ('2020-10-26-category_rule_relation', 'other', 'category_rule_relation.groovy', '2020-11-23 15:56:55', 6, 'EXECUTED', '8:41dc2c6ae130a07c2909187e532a97b2', 'createTable tableName=category_rule_relation', '', NULL, '3.8.0', NULL, NULL, '6118138513');
INSERT INTO `databasechangelog` VALUES ('2021-5-6-basic_list_manage', 'other', 'basic_list_manage.groovy', '2021-05-07 03:18:26', 7, 'EXECUTED', '8:17b4f3228dc2d23de2f1b3d32e476f52', 'createTable tableName=basic_list_manage', '', NULL, '3.8.9', NULL, NULL, '0357468735');
INSERT INTO `databasechangelog` VALUES ('2022-05-24-create-table-basic-group', 'other', 'basic_group.groovy', '2022-05-27 02:02:49', 8, 'EXECUTED', '8:cef7b20219758f8c4b498d870fcf8b0c', 'createTable tableName=basic_group', 'clover_group表的扩展表，记录扫描的优先级、选择资产方式、扫描数量等信息', NULL, '3.8.9', NULL, NULL, '3616968293');

-- ----------------------------
-- Table structure for databasechangeloglock
-- ----------------------------

CREATE TABLE IF NOT EXISTS `databasechangeloglock`  (
  `ID` int(0) NOT NULL,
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
-- Table structure for list_department
-- ----------------------------

CREATE TABLE IF NOT EXISTS `list_department`  (
  `department_id` bigint(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `department_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '部门名称',
  `remarks` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '修改时间',
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`department_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for security_domain
-- ----------------------------

CREATE TABLE IF NOT EXISTS `security_domain`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `domain_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域名城',
  `domain_identification` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '域标识',
  `parent_id` bigint(0) NULL DEFAULT NULL COMMENT '域父节点',
  `ip_range` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '管理ip范围',
  `domain_type` tinyint(1) NOT NULL COMMENT '域类型',
  `sort` int(0) NULL DEFAULT NULL COMMENT '排序',
  `vectorgraph` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '矢量图',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `is_delete` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除',
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `create_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `update_user` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `data_version` bigint(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of security_domain
-- ----------------------------
INSERT INTO `security_domain` VALUES (1, '安全域1', '001', 0, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `security_domain` VALUES (2, '安全域2', '002', 0, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `security_domain` VALUES (3, '安全域3', '003', 0, NULL, 0, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `security_domain` VALUES (4, '安全域11', '0011', 1, NULL, 1, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `security_domain` VALUES (5, '安全域12', '0012', 2, NULL, 1, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `security_domain` VALUES (6, '安全域13', '0013', 3, NULL, 1, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `security_domain` VALUES (7, '安全域111', '00111', 4, NULL, 1, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL);

SET FOREIGN_KEY_CHECKS = 1;
