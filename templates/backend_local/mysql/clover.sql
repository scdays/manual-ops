/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.4.192(secure)
 Source Server Type    : MySQL
 Source Server Version : 80033
 Source Host           : 172.16.4.192:3306
 Source Schema         : clover

 Target Server Type    : MySQL
 Target Server Version : 80033
 File Encoding         : 65001

 Date: 08/11/2023 20:24:17
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for clover_client_auth_config
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_client_auth_config`  (
  `REQUEST_URL` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SIGN_USERNAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名标识',
  `SIGN_PASSWORD` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码标识',
  `SIGN_TOKEN` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Token标识',
  `TOKEN_TIMEOUT` decimal(20, 0) NULL DEFAULT NULL COMMENT 'tiken时效分钟：-1：一次性，0：用不过期，其他：具体分钟数',
  PRIMARY KEY (`REQUEST_URL`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '客户端认证配置表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_client_auth_config
-- ----------------------------
INSERT INTO `clover_client_auth_config` VALUES ('/screen/login', 'username', 'password', 'token', 0);
INSERT INTO `clover_client_auth_config` VALUES ('1', '', '', '', NULL);

-- ----------------------------
-- Table structure for clover_client_auth_info
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_client_auth_info`  (
  `ID` decimal(10, 0) NOT NULL,
  `REQUEST_URL` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '请求URL',
  `USERNAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用户名',
  `PASSWORD` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '密码',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '客户端认证信息表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_client_auth_info
-- ----------------------------
INSERT INTO `clover_client_auth_info` VALUES (1, '/screen/login', 'admin', '123456');

-- ----------------------------
-- Table structure for clover_dataperm
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_dataperm`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `TYPE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'USERGROUP表示用户组；SECOBJGROUP表示资源组；ORGANIZATION表示组织机构',
  `DATA_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '存储组织机构、资源组、用户组的ID',
  `ROLE_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色ID',
  `IS_AUDITOR` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否有权限：0无，1有。当使用树展示表示有此节点权限',
  `PARENT_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '父组的ID，当使用树展示表示标记组上级id',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '数据权限表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_dataperm
-- ----------------------------
INSERT INTO `clover_dataperm` VALUES ('1529747957488828417', 'SECOBJ_GROUP', '6', '1529747934436933634', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1529747977931866114', 'SECOBJ_GROUP', '5', '1529747934436933634', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1529758828822437890', 'SECOBJ_GROUP', '6', '1529749239615901698', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1531182013178617857', 'SECOBJ_GROUP', '1', '1531182013010845698', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1534102340950990850', 'SECOBJ_GROUP', '102', '1534102340649000962', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1534102340997128193', 'SECOBJ_GROUP', '1529696031702941698', '1534102340649000962', '1', '102');
INSERT INTO `clover_dataperm` VALUES ('1546712872887451650', 'SECOBJ_GROUP', '1', '1411225532689928194', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1552198549536124930', 'SECOBJ_GROUP', '1530079044097974273', '1529699978761109506', '1', '3');
INSERT INTO `clover_dataperm` VALUES ('1552198549573873665', 'SECOBJ_GROUP', '1552197321255170049', '1529699978761109506', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1552200625783713793', 'SECOBJ_GROUP', '1530079476513939457', '1529708290391048194', '1', '5');
INSERT INTO `clover_dataperm` VALUES ('1552200625825656833', 'SECOBJ_GROUP', '1552197321255170049', '1529708290391048194', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1567427115106332674', 'SECOBJ_GROUP', '3', '1567427114783371265', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1567427115269910530', 'SECOBJ_GROUP', '1530080503862566914', '1567427114783371265', '1', '1530080202220806146');
INSERT INTO `clover_dataperm` VALUES ('1572494655482392577', 'SECOBJ_GROUP', '1', '1000', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1572834801964707841', 'SECOBJ_GROUP', '1529696031702941698', '1529641542623068162', '1', '102');
INSERT INTO `clover_dataperm` VALUES ('1574592223301496833', 'SECOBJ_GROUP', '1529696031702941698', '1570710860269776897', '1', '102');
INSERT INTO `clover_dataperm` VALUES ('1578940422656901121', 'SECOBJ_GROUP', '3', '1578939124213628930', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1593498029166108673', 'SECOBJ_GROUP', '1530080503862566914', '1578943454606020609', '1', '1530080202220806146');
INSERT INTO `clover_dataperm` VALUES ('1593498029216440321', 'SECOBJ_GROUP', '1', '1578943454606020609', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1645246155216121858', 'SECOBJ_GROUP', '1', '1572035026373586946', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1648942116387909633', 'SECOBJ_GROUP', '1', '1612262658969116673', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1648942186755747841', 'SECOBJ_GROUP', '1', '1648620010118803458', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1648942186806079489', 'SECOBJ_GROUP', '1530080410656743426', '1648620010118803458', '1', '1530080202220806146');
INSERT INTO `clover_dataperm` VALUES ('1648942186852216833', 'SECOBJ_GROUP', '1530080202220806146', '1648620010118803458', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1648942224261214210', 'SECOBJ_GROUP', '1', '1565602550336090113', '1', '0');
INSERT INTO `clover_dataperm` VALUES ('1648942224315740161', 'SECOBJ_GROUP', '1530080410656743426', '1565602550336090113', '1', '1530080202220806146');
INSERT INTO `clover_dataperm` VALUES ('1648942276752928769', 'SECOBJ_GROUP', '1530080316939214849', '1529716583528300546', '1', '1530080202220806146');
INSERT INTO `clover_dataperm` VALUES ('1648942276803260418', 'SECOBJ_GROUP', '1552197321255170049', '1529716583528300546', '1', '1');
INSERT INTO `clover_dataperm` VALUES ('1648942276853592065', 'SECOBJ_GROUP', '1530011319338180610', '1529716583528300546', '1', '102');
INSERT INTO `clover_dataperm` VALUES ('1668913253838389249', 'SECOBJ_GROUP', '3', '1529714856418770945', '1', '1');

-- ----------------------------
-- Table structure for clover_dictionary
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_dictionary`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `TYPE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型编码',
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '字典名称',
  `VALUE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '字典值',
  `REMARK` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '字典描述',
  `PARENT_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '父ID',
  `SEQ` decimal(20, 0) NULL DEFAULT NULL COMMENT '显示顺序',
  `STATUS` decimal(20, 0) NULL DEFAULT NULL COMMENT '0：删除状态 1：正常状态',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  `DIC_SOURCE` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '来源' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_dictionary
-- ----------------------------
INSERT INTO `clover_dictionary` VALUES ('3', 'DIC_DATA_TYPE', '列表', '0', NULL, NULL, 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('4', 'DIC_DATA_TYPE', '树型', '1', NULL, NULL, 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42969A5DF5E14FE2E050007F0100484D', 'DIC_SCRIPT_TYPE', 'SQL脚本', 'DIC_SCRIPT_SQL', NULL, '0', 3, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('4296D67E402F3E1FE050007F01004875', 'DIC_SCRIPT_TYPE', '普通命令', 'DIC_SCRIPT_COMMON', NULL, '0', 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('4296D67E40303E1FE050007F01004875', 'DIC_SCRIPT_TYPE', 'Shell脚本', 'DIC_SCRIPT_SHELL', NULL, '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('4296D67E40313E1FE050007F01004875', 'DIC_SCRIPT_TYPE', '自定义扩展', 'DIC_SCRIPT_EXTEND', NULL, '0', 5, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42977B215779DC1AE050007F0100563F', 'DIC_SCRIPT_TYPE', '交互指令', 'DIC_SCRIPT_INTERACT', NULL, '0', 4, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F083125BE050007F01007DF0', 'DIC_DEPLOY_SERVER_PROTOCOL', 'SSH2', 'SSH2', NULL, '0', 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F084125BE050007F01007DF0', 'DIC_DEPLOY_SERVER_PROTOCOL', 'TELNET', 'TELNET', NULL, '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F086125BE050007F01007DF0', 'DIC_WAITFOR_ECHO', '系统提示符', 'DEFAULT_PROMPT', '期待回显字典值', '0', 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F087125BE050007F01007DF0', 'DIC_WAITFOR_ECHO', '输入密码提示符', 'assword:|assword：|口令:|口令：|密码:|密码：', '期待回显字典值', '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F089125BE050007F01007DF0', 'DIC_PARSER_TYPE', '正则', 'DIC_PARSER_REGEX', NULL, '0', 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F08A125BE050007F01007DF0', 'DIC_PARSER_TYPE', '脚本代码', 'DIC_PARSER_SCRIPT', NULL, '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F08C125BE050007F01007DF0', 'DIC_SWITCH_CMD', '无', NULL, '切换特权指令字典值', '0', 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F08D125BE050007F01007DF0', 'DIC_SWITCH_CMD', 'su -', 'su -', '切换特权指令字典值', '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F08E125BE050007F01007DF0', 'DIC_SWITCH_CMD', 'en', 'en', '切换特权指令字典值', '0', 3, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F08F125BE050007F01007DF0', 'DIC_SWITCH_CMD', 'enable', 'enable', '切换特权指令字典值', '0', 4, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F091125BE050007F01007DF0', 'DIC_NEXT_PAGE_PROMPT', '--- more ---', '(?i)-{1,10}s{0,5}mores{0,5}-{1,10}', '翻页提示符字典值', '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA807F092125BE050007F01007DF0', 'DIC_NEXT_PAGE_PROMPT', 'Press Enter to continue or <ctrl-z> to abort', 'Press Enter to continue or <ctrl-z> to abort', '翻页提示符字典值', '0', 3, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FAA817F087125BE050007F01007DF0', 'DIC_WAITFOR_ECHO', '配置模式提示符', ']|[Y/N]|[Y/N]:', '期待回显字典值', '0', 3, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FF4C827AA1CE44E050007F0100CA50', 'DIC_NEXT_PAGE_PROMPT', 'Input \'n\': next page, others: exit', 'Input \'n\': next page, others: exit', NULL, '0', 4, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FF4C827AA2CE44E050007F0100CA50', 'DIC_NEXT_PAGE_CMD', '空格', 'DIC_NEXT_PAGE_CMD_SPACE', '翻页指令字典值', '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FF4C827AA3CE44E050007F0100CA50', 'DIC_NEXT_PAGE_CMD', '回车', 'DIC_NEXT_PAGE_CMD_ENTER', '翻页指令字典值', '0', 3, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('42FF4C827AA4CE44E050007F0100CA50', 'DIC_NEXT_PAGE_CMD', 'n', 'n', '翻页指令字典值', '0', 4, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('43DBD76CF0F8A9B6E050007F0100A353', 'DIC_DRIVER_CLASS', 'Unix主机驱动类', 'com.botany.dioneae.gather.driver.UnixHostDriver', 'Unix主机驱动类', '0', 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('43DBD76CF0F9A9B6E050007F0100A353', 'DIC_DRIVER_CLASS', 'Windows主机驱动类', 'com.botany.dioneae.gather.driver.WinHostDriver', 'Windows主机驱动类', '0', 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('43DBD76CF0FAA9B6E050007F0100A353', 'DIC_DRIVER_CLASS', '网络设备驱动类', 'com.botany.dioneae.gather.driver.NetdeviceDriver', '网络设备驱动类', '0', 3, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('43DBD76CF0FBA9B6E050007F0100A353', 'DIC_DRIVER_CLASS', '数据库驱动类', 'com.botany.dioneae.gather.driver.DatabaseDriver', '数据库驱动类', '0', 4, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('5', 'DIC_DBDRIVER_TYPE', 'Oracle', 'oracle.jdbc.driver.OracleDriver', NULL, NULL, 1, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('6', 'DIC_DBDRIVER_TYPE', 'MySql', 'com.mysql.jdbc.Driver', NULL, NULL, 2, 1, NULL, NULL, NULL);
INSERT INTO `clover_dictionary` VALUES ('7', 'DIC_DBDRIVER_TYPE', 'PostgreSql', 'org.postgresql.Driver', NULL, NULL, 3, 1, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for clover_dictionary_type
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_dictionary_type`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型名称',
  `CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型编码',
  `REMARK` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '类型描述',
  `DATATYPE` decimal(20, 0) NULL DEFAULT NULL COMMENT '0：列表 1：树型',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '字典类型表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_dictionary_type
-- ----------------------------
INSERT INTO `clover_dictionary_type` VALUES ('1', '字典状态', 'DIC_STATUS', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('2', '数据类型', 'DIC_DATA_TYPE', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('3', '数据库驱动字典类型', 'DIC_DBDRIVER_TYPE', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42977B215777DC1AE050007F0100563F', '脚本类型', 'DIC_SCRIPT_TYPE', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FA6C0E61894A7BE050007F01007908', '部署服务器类型', 'DIC_DEPLOY_SERVER', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FAA807F082125BE050007F01007DF0', '部署服务器连接协议类型', 'DIC_DEPLOY_SERVER_PROTOCOL', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FAA807F085125BE050007F01007DF0', '期待回显字典类型', 'DIC_WAITFOR_ECHO', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FAA807F088125BE050007F01007DF0', '解析结果方式字典类型', 'DIC_PARSER_TYPE', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FAA807F08B125BE050007F01007DF0', '切换特权指令字典类型', 'DIC_SWITCH_CMD', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FAA807F090125BE050007F01007DF0', '翻页提示符字典类型', 'DIC_NEXT_PAGE_PROMPT', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FAA807F093125BE050007F01007DF0', '翻页指令字典类型', 'DIC_NEXT_PAGE_CMD', NULL, 0, NULL, NULL);
INSERT INTO `clover_dictionary_type` VALUES ('42FF4C827AA5CE44E050007F0100CA50', '设备连接驱动类', 'DIC_DRIVER_CLASS', NULL, 0, NULL, NULL);

-- ----------------------------
-- Table structure for clover_group
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_group`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户组名称',
  `CREATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `REMARK` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述信息',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户组表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_group
-- ----------------------------
INSERT INTO `clover_group` VALUES ('1528575943931281410', 'VIP1', 'admin', '2022-05-23 11:17:59', 'admin', '2023-07-31 10:05:51', '对应各地市/科室安全管理员，权限仅能支持扫描本地市/科室业务系统预先录入安全资产平台的资产', 1, NULL, NULL);
INSERT INTO `clover_group` VALUES ('1528576112164814850', 'VIP2', 'admin', '2022-05-23 11:18:39', 'admin', '2022-06-15 14:55:06', '信安部角色-可查询扫描现有系统漏洞扫描报告，支持自定义以及业务系统资产扫描，扫描优先级设置为低', 1, NULL, NULL);
INSERT INTO `clover_group` VALUES ('1528576194117320705', 'VIP3', 'admin', '2022-05-23 11:18:59', 'admin', '2022-09-01 14:28:20', '对应三同步建设厂商付费扫描，只支持自定义资产扫描，单次扫描资产小于200IP', 1, NULL, NULL);
INSERT INTO `clover_group` VALUES ('1528576294558318594', 'VIP4', 'admin', '2022-05-23 11:19:23', 'admin', '2022-06-22 16:59:48', '对外客户扫描资产，只支持自定义录入资产进行扫描，扫描任务优先级高', 1, NULL, NULL);
INSERT INTO `clover_group` VALUES ('1528576364972294146', 'VIP5', 'admin', '2022-05-23 11:19:40', 'admin', '2023-06-16 11:25:47', '安全室最高级权限，所有功能全开', 1, NULL, NULL);

-- ----------------------------
-- Table structure for clover_group_rela
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_group_rela`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `USER_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户ID',
  `GROUP_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户组ID',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户与用户组关系表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_group_rela
-- ----------------------------
INSERT INTO `clover_group_rela` VALUES ('1528576431875637250', '1000', '1528576364972294146');
INSERT INTO `clover_group_rela` VALUES ('1658653247570411521', '1529716583528300546', '1528576364972294146');
INSERT INTO `clover_group_rela` VALUES ('1668903515708882946', '1529714856418770945', '1528576112164814850');
INSERT INTO `clover_group_rela` VALUES ('1668903515721465858', '1529714856418770945', '1528575943931281410');
INSERT INTO `clover_group_rela` VALUES ('1682222945700409346', '1572035026373586946', '1528576364972294146');
INSERT INTO `clover_group_rela` VALUES ('1685834577882116097', '1529708290391048194', '1528575943931281410');

-- ----------------------------
-- Table structure for clover_group_role_rela
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_group_role_rela`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ROLE_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色ID',
  `GROUP_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用户组ID',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户组角色关联表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_group_role_rela
-- ----------------------------
INSERT INTO `clover_group_role_rela` VALUES ('1536965503753117697', '1523588226067664898', '1528576112164814850');
INSERT INTO `clover_group_role_rela` VALUES ('1539533598501830657', '1523588193020743681', '1528576294558318594');
INSERT INTO `clover_group_role_rela` VALUES ('1565225021498617857', '1528572107388829697', '1528576194117320705');
INSERT INTO `clover_group_role_rela` VALUES ('1669546785438859265', '1523588009213759489', '1528576364972294146');
INSERT INTO `clover_group_role_rela` VALUES ('1685834124037451777', '1523588288348884994', '1528575943931281410');

-- ----------------------------
-- Table structure for clover_item
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_item`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作名称',
  `STATUS` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '0表示开启，1表示关闭',
  `MENU_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '所属功能ID',
  `CODING` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作编码',
  `URL` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作URL',
  `REMARK` varchar(156) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述',
  `PICTUR_URL` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作图片的URL',
  `NUM` decimal(20, 0) NULL DEFAULT NULL COMMENT '操作排序',
  `RISK_LEVEL` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '风险等级',
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `clover_item_index_config`(`CODING`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '功能对应的操作表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_item
-- ----------------------------
INSERT INTO `clover_item` VALUES ('010101', '登陆', '1', '0101', 'login', NULL, '登陆', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('010102', '注销', '1', '0101', 'logout', NULL, '注销', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('10000005401', '修改', '1', '100000054', 'user_update', NULL, '修改', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('10000005402', '增加', '1', '100000054', 'user_add', NULL, '增加', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('10000005403', '查询', '1', '100000054', 'user_select', NULL, '查询', NULL, 0, NULL);
INSERT INTO `clover_item` VALUES ('10000005404', '关联', '1', '100000054', 'bindgroup', NULL, '关联用户组', NULL, 4, NULL);
INSERT INTO `clover_item` VALUES ('10000005405', '解锁', '1', '100000054', 'user_unlock', NULL, '解锁用户', NULL, 7, NULL);
INSERT INTO `clover_item` VALUES ('10000005406', '锁定', '1', '100000054', 'user_lock', NULL, '锁定用户', NULL, 6, NULL);
INSERT INTO `clover_item` VALUES ('10000005407', '删除', '1', '100000054', 'user_delete', NULL, '删除', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('10000005501', '删除', '1', '100000055', 'org_delete', NULL, '删除', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('10000005502', '查询', '1', '100000055', 'org_select', NULL, '查询', NULL, 0, NULL);
INSERT INTO `clover_item` VALUES ('10000005503', '增加', '1', '100000055', 'org_add', NULL, '增加', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('10000005504', '修改', '1', '100000055', 'org_update', NULL, '修改', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('10000005601', '删除', '1', '100000056', 'usergroup_delete', NULL, '删除', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('10000005602', '修改', '1', '100000056', 'usergroup_update', NULL, '修改', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('10000005603', '新增', '1', '100000056', 'usergroup_add', NULL, '新增', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('10000005604', '查询', '1', '100000056', 'usergroup_select', NULL, '查询', NULL, 0, NULL);
INSERT INTO `clover_item` VALUES ('10000005801', '禁用', '1', '100000058', 'operate_disable', NULL, '操作禁用', NULL, 9, NULL);
INSERT INTO `clover_item` VALUES ('10000005802', '修改', '1', '100000058', 'operate_update', NULL, '操作修改', NULL, 7, NULL);
INSERT INTO `clover_item` VALUES ('10000005803', '启用', '1', '100000058', 'operate_enable', NULL, '操作启用', NULL, 8, NULL);
INSERT INTO `clover_item` VALUES ('10000005804', '禁用', '1', '100000058', 'operate_disable', NULL, '操作禁用', NULL, 9, NULL);
INSERT INTO `clover_item` VALUES ('10000005805', '新增', '1', '100000058', 'operate_add', NULL, '操作新增', NULL, 6, NULL);
INSERT INTO `clover_item` VALUES ('10000005806', '删除', '1', '100000058', 'operate_delete', NULL, '操作删除', NULL, 10, NULL);
INSERT INTO `clover_item` VALUES ('10000005901', '查询', '1', '100000059', 'role_select', '/clover/v3/role/list,/v3/pub/role/', '查询', NULL, 0, NULL);
INSERT INTO `clover_item` VALUES ('10000005902', '删除', '1', '100000059', 'role_delete', NULL, '删除', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('10000005903', '修改', '1', '100000059', 'role_update', NULL, '修改', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('10000005904', '新增', '1', '100000059', 'role_add', NULL, '新增', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1622488643928846338', '同步', '0', '1612705428519198722', 'sync', NULL, '同步引擎', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1622490003105640449', '导出', '0', '1460502817902768131', 'download', NULL, '下载引擎', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1666626899309920258', '增加', '1', '1644160862379569154', 'vul_record_add', NULL, '申请备案', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1668084215125278721', '增加', '1', '1460504188836196354', 'vul_sys_scan_task_add', NULL, '新增', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1668084681208922114', '删除', '1', '1460504188836196354', 'vul_sys_scan_task_delete', NULL, '删除', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('1668084762318372865', '审批', '1', '1460504188836196354', 'vul_sys_scan_task_approva_vault', NULL, '金库审批', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('1668433387267457025', '删除', '1', '1644160862379569154', 'vul_record_delete', NULL, '删除备案', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('1668433815333928962', '增加', '1', '1460507224287555586', 'vul_lifecycle_record_add', NULL, '快速备案', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1669613770939990017', '导出', '1', '1644160862379569154', 'vul_record_report_apply', NULL, '查看报告', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('1671407255754014722', '基线', '1', '1460507224287555586', 'modify_tab_baseline', NULL, '基线选项卡', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('1671407356346007553', '弱口令选项卡', '1', '1460507224287555586', 'modify_tab_pwd', NULL, '弱口令选项卡', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('1671407565738246145', '渗透测试', '1', '1460507224287555586', 'modify_tab_penetration', NULL, '渗透测试选项卡', NULL, 4, NULL);
INSERT INTO `clover_item` VALUES ('1671408903121436674', '基线扫描', '1', '1460504188836196354', 'scan_task_baseline', NULL, '基线扫描', NULL, 4, NULL);
INSERT INTO `clover_item` VALUES ('1671408985287852033', '弱口令扫描', '1', '1460504188836196354', 'scan_task_pwd', NULL, '弱口令扫描', NULL, 5, NULL);
INSERT INTO `clover_item` VALUES ('1676846170619244545', '绿盟报告', '1', '1460504188836196354', 'vul_sys_scan_task_lvmeng', NULL, '绿盟报告选项卡', NULL, 6, NULL);
INSERT INTO `clover_item` VALUES ('1676857093572521985', '增加', '1', '020101', 'asset_info_add', NULL, '资产信息增加', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1676857168151441409', '修改', '1', '020101', 'asset_info_update', NULL, '资产信息修改', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('1676857241232994306', '删除', '1', '020101', 'asset_info_delete', NULL, '资产信息删除', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('1676857338469543937', '导入', '1', '020101', 'asset_info_import', NULL, '资产信息导入', NULL, 4, NULL);
INSERT INTO `clover_item` VALUES ('1676857423685218305', '导出', '1', '020101', 'asset_info_export', NULL, '资产信息导出', NULL, 5, NULL);
INSERT INTO `clover_item` VALUES ('1676857588240347137', '同步', '1', '020101', 'asset_info_sync_4a', NULL, '同步4A资产', NULL, 6, NULL);
INSERT INTO `clover_item` VALUES ('1680840300747812866', '扫描任务启停', '1', '1460504188836196354', 'scan_task_qt', NULL, '扫描任务启停设置', NULL, 7, NULL);
INSERT INTO `clover_item` VALUES ('1680842420507111426', '暴露面任务启停', '1', '1650422780413046785', 'scan_task_qt', NULL, '暴露面任务启停设置', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1717360738080305153', '增加', '1', '1699343732869668865', 'vul_sys_scan_task_add', NULL, '新增', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1717360896138457089', '删除', '1', '1699343732869668865', 'vul_sys_scan_task_delete', NULL, '删除', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('1717361021158076417', '审批', '1', '1699343732869668865', 'vul_sys_scan_task_approva_vault', NULL, '金库审批', NULL, 3, NULL);
INSERT INTO `clover_item` VALUES ('1717361117811617793', '基线扫描', '1', '1699343732869668865', 'scan_task_baseline', NULL, '基线扫描', NULL, 4, NULL);
INSERT INTO `clover_item` VALUES ('1717361207762661378', '弱口令扫描', '1', '1699343732869668865', 'scan_task_pwd', NULL, '弱口令扫描', NULL, 5, NULL);
INSERT INTO `clover_item` VALUES ('1717361348749996033', '绿盟报告', '1', '1699343732869668865', 'vul_sys_scan_task_lvmeng', NULL, '绿盟报告选项卡', NULL, 6, NULL);
INSERT INTO `clover_item` VALUES ('1717361451825016834', '扫描任务启停', '1', '1699343732869668865', 'scan_task_qt', NULL, '扫描任务启停设置', NULL, 7, NULL);
INSERT INTO `clover_item` VALUES ('1717362598400929794', '暴露面任务启停', '1', '1699344122528899074', 'scan_task_qt', NULL, '暴露面任务启停设置', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1717364092915331073', '增加', '1', '1703659629725769730', 'vul_sys_scan_task_add', NULL, '新增', NULL, 1, NULL);
INSERT INTO `clover_item` VALUES ('1717364154848423937', '删除', '1', '1703659629725769730', 'vul_sys_scan_task_delete', NULL, '删除', NULL, 2, NULL);
INSERT INTO `clover_item` VALUES ('1717364307328151553', '绿盟报告', '1', '1703659629725769730', 'vul_sys_scan_task_lvmeng', NULL, '绿盟报告选项卡', NULL, 6, NULL);

-- ----------------------------
-- Table structure for clover_log
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_log`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SESSION_ID` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'SESSION_ID',
  `HANDLE_PERSON_ACCOUNT` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作账号',
  `HANDLE_PERSON_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作人姓名',
  `HANDLE_ORG_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作人所属组织机构',
  `HANDLE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '操作时间',
  `USER_SOURCE_IP` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作人IP',
  `HANDLE_CODE` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作编号',
  `HANDLE_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作名',
  `OBJ_ID` varchar(1000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `OBJ_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作对象名',
  `OBJ_MENU_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作对象功能编号',
  `OBJ_MENU_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作对象功能名称',
  `HANDLE_RESULT` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作结果：0失败；1成功。',
  `HANDLE_CONTENT` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作内容',
  `OBJ_MENU_ONE_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '一级功能编号',
  `OBJ_MENU_ONE_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '一级功能名',
  `OBJ_MENU_TWO_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '二级功能编号',
  `OBJ_MENU_TWO_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '二级功能名',
  `OBJ_MENU_THREE_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '三级功能编号',
  `OBJ_MENU_THREE_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '三级功能名',
  `MASTER_ACCOUNT` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '4A主账号',
  `HANDLE_LEVEL_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '操作级别ID',
  `SERVER_IP` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '服务端ip',
  `CUS_DATA` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL COMMENT '自定义参数Json字符串',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '系统操作日志表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_log
-- ----------------------------
INSERT INTO `clover_log` VALUES ('1722228304976547841', 'b64484cf50ec580351405637db2ec2d7', 'admin', '管理员', '吉林省', '2023-11-08 20:23:18', '172.16.2.4', 'function_update', NULL, '0202', '审核管理', NULL, NULL, '成功', '组织机构 [吉林省] 中 [管理员] 于 [2023-11-08 20:23:18] 下的数据对象 [审核管理] 进行 [null]操作，描述 [null_审核管理_null 操作成功]，操作结果 [成功]', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '172.16.4.28', '{\"picturUrl\":\"solidIcon iconAudit_management\",\"num\":2,\"remark\":\"\",\"redirectPath\":\"/infoAssets/examineManage/assetsExamineManage\",\"uuid\":\"\",\"parentId\":\"2\",\"url\":\"/infoAssets/examineManage\",\"isShow\":\"0\",\"coding\":\"100202\",\"component\":\"RouteView\",\"childrootExist\":\"1\",\"name\":\"审核管理\",\"alias\":\"examineManage\",\"disabled\":false,\"id\":\"0202\",\"treePath\":\"\",\"status\":\"1\"}');
INSERT INTO `clover_log` VALUES ('1722228388854239234', '484ccd8af6e94eb1b0da7d8a9060826f', 'admin', '管理员', '吉林省', '2023-11-08 20:23:35', '172.16.2.4', 'function_update', NULL, '0202', '审核管理', NULL, NULL, '成功', '组织机构 [吉林省] 中 [管理员] 于 [2023-11-08 20:23:35] 下的数据对象 [审核管理] 进行 [null]操作，描述 [null_审核管理_null 操作成功]，操作结果 [成功]', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '172.16.4.28', '{\"picturUrl\":\"solidIcon iconAudit_management\",\"num\":2,\"remark\":\"\",\"redirectPath\":\"/infoAssets/examineManage/assetsExamineManage\",\"uuid\":\"\",\"parentId\":\"2\",\"url\":\"/infoAssets/examineManage\",\"isShow\":\"1\",\"coding\":\"100202\",\"component\":\"RouteView\",\"childrootExist\":\"1\",\"name\":\"审核管理\",\"alias\":\"examineManage\",\"disabled\":false,\"id\":\"0202\",\"treePath\":\"\",\"status\":\"1\"}');
INSERT INTO `clover_log` VALUES ('1722228430788890626', '28955092171e32b3533d77b33ec20ee7', 'admin', '管理员', '吉林省', '2023-11-08 20:23:47', '172.16.2.4', 'function_update', NULL, '1356162870350249985', '采集管理', NULL, NULL, '成功', '组织机构 [吉林省] 中 [管理员] 于 [2023-11-08 20:23:47] 下的数据对象 [采集管理] 进行 [null]操作，描述 [null_采集管理_null 操作成功]，操作结果 [成功]', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '172.16.4.28', '{\"picturUrl\":\"solidIcon iconinternet\",\"num\":2,\"redirectPath\":\"/collect/caCollect/scripts\",\"parentId\":\"9\",\"isShow\":\"0\",\"coding\":\"UNIFIED_COLLECTION_MANAGEMENT\",\"component\":\"RouteView\",\"childrootExist\":\"1\",\"name\":\"采集管理\",\"alias\":\"统一采集管理\",\"disabled\":false,\"id\":\"1356162870350249985\",\"status\":\"1\"}');

-- ----------------------------
-- Table structure for clover_menu
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_menu`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '功能名称',
  `PARENT_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '父功能ID',
  `URL` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '功能URL',
  `PICTUR_URL` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '功能图片URL',
  `STATUS` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '0表示禁用，1开启',
  `UUID` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'UUID',
  `CODING` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '功能编码',
  `REMARK` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述',
  `CHILDROOT_EXIST` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否存在子节点：0无，1有',
  `TREE_PATH` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '路径信息，采用/ID/ID',
  `NUM` decimal(20, 0) NULL DEFAULT NULL COMMENT '功能排序',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  `REDIRECT_PATH` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '自动重定向地址',
  `IS_SHOW` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否显示该菜单',
  `ALIAS` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '功能别名',
  `COMPONENT` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'component组件',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '功能表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_menu
-- ----------------------------
INSERT INTO `clover_menu` VALUES ('0101', '系统首页', '1', '/home', 'solidIcon iconhome', '1', '', '100101', '', '1', '', 1, NULL, NULL, NULL, '1', 'systemHome', 'Home');
INSERT INTO `clover_menu` VALUES ('0200', '资产概况', '2', '/infoAssets/assetsProfile', 'solidIcon iconapp', '1', NULL, '100203', NULL, '0', NULL, 0, NULL, NULL, '', '1', 'assetsProfile', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0201', '资产管理', '2', '/infoAssets/assetsManage', 'solidIcon iconasset_management', '1', '', '100201', '', '1', '', 1, NULL, NULL, '/infoAssets/assetsManage/assetsInfoManage', '1', 'assetsManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020101', '资产信息管理', '0201', '/infoAssets/assetsManage/assetsInfoManage', 'solidIcon iconcode', '1', '', '10020101', '', '1', '', 1, NULL, NULL, NULL, '1', 'assetsInfoManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020102', '资产认领管理', '0201', '/infoAssets/assetClaimManagement/AssetClaimManagement', 'solidIcon iconClaim', '1', '', '10020102', '', '1', '', 3, NULL, NULL, NULL, '1', 'assetClaimManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020103', '资产指纹管理', '0201', '/infoAssets/assetsManage/assetsFingerprint', 'solidIcon iconcooperation', '1', NULL, '10020107', NULL, '0', NULL, 7, NULL, NULL, '', '1', 'assetsFingerprint', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020104', '资产变更管理', '0201', '/infoAssets/assetChangeManagement/AssetChangeManagement', 'solidIcon iconnetworksecurity', '1', '', '10020103', '', '1', '', 4, NULL, NULL, NULL, '1', 'AssetChangeManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020105', '资产名单管理', '0201', '/infoAssets/assetsManage/assetNameListManage', 'solidIcon iconmanufacturerManage', '1', '', '10020104', '', '1', '', 5, NULL, NULL, NULL, '1', 'AssetNameListManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020106', '资产备案管理', '0201', '/infoAssets/assetsManage/assetsFilingManage', 'solidIcon iconarchives', '1', '', '10020105', '', '1', '', 6, NULL, NULL, NULL, '1', 'assetsFilingManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0202', '审核管理', '2', '/infoAssets/examineManage', 'solidIcon iconAudit_management', '1', '', '100202', '', '1', '', 2, NULL, NULL, '/infoAssets/examineManage/assetsExamineManage', '1', 'examineManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020201', '审核模型配置', '0202', '/infoAssets/examineManage/examineModel', 'solidIcon iconcloudDisk', '1', '', '10020201', '', '1', '', 1, NULL, NULL, NULL, '1', 'examineModel', 'RouteView');
INSERT INTO `clover_menu` VALUES ('020202', '资产审核管理', '0202', '/infoAssets/examineManage/assetsExamineManage', 'solidIcon iconprojector', '1', '', '10020202', '', '1', '', 2, NULL, NULL, NULL, '1', 'assetsExamineManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0301', '基准指纹库管理', '3', '/networkMapping/criterionFingerprintDatabase', 'solidIcon iconfingerprint', '1', '', '100301', '', '1', '', 2, NULL, NULL, '/networkMapping/criterionFingerprintDatabase/fingerprintDB', '1', 'criterionFingerprintDatabase', 'RouteView');
INSERT INTO `clover_menu` VALUES ('030101', '指纹库管理', '0301', '/networkMapping/criterionFingerprintDatabase/fingerprintDB', 'solidIcon icondevice', '1', '', '10030101', '', '1', '', 1, NULL, NULL, NULL, '1', 'fingerprintDB', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0302', '资产指纹管理', '3', '/assetFingerManage/FingerCollectManage', 'solidIcon iconuserGroup', '1', '', '100303', '', '1', '', 4, NULL, NULL, '/networkMapping/assetFingerManage/FingerCollectManage', '1', 'assetFingerManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('030201', '指纹采集管理', '0302', '/networkMapping/assetFingerManage/FingerCollectManage', 'solidIcon iconrelease', '1', '', '10030301', '', '1', '', 1, NULL, NULL, NULL, '1', 'FingerCollectManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('030202', '资产指纹全貌', '0302', '/networkMapping/assetFingerManage/FingerprintPanorama', 'solidIcon iconassist', '1', '', '10030302', '', '1', '', 2, NULL, NULL, NULL, '1', 'FingerprintPanorama', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0303', '资产扫描管理', '3', '/networkMapping/Assetscanningmanagement', 'solidIcon iconfingerprint', '1', '', '100304', '', '1', '', 5, NULL, NULL, '/networkMapping/Assetscanningmanagement/ScanResultsManagement', '1', 'Assetscanningmanagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('030301', '扫描模式管理', '0303', '/networkMapping/Assetscanningmanagement/ScanModeManagement', 'solidIcon icontimeLine', '1', '', '10030401', '', '1', '', 1, NULL, NULL, NULL, '1', 'ScanModeManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('030302', '智能发现管理', '0303', '/networkMapping/Assetscanningmanagement/DiscoveryManagement', 'solidIcon iconai', '1', '', '10030402', '', '1', '', 2, NULL, NULL, NULL, '1', 'DiscoveryManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('030305', '扫描结果管理', '0303', '/networkMapping/Assetscanningmanagement/ScanResultsManagement', 'solidIcon icontask', '1', '', '10030404', '', '1', '', 5, NULL, NULL, NULL, '1', 'ScanResultsManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0304', '采集基准管理', '3', '/collectBenchmark/collectMarkManage', 'solidIcon iconcomputer', '1', '', '100302', '', '1', '', 3, NULL, NULL, '/networkMapping/collectBenchmark/collectMarkManage', '1', 'collectMarkManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('030401', '采集类型管理', '0304', '/networkMapping/collectMarkManage/FingerTypeManage', 'solidIcon iconincomplete', '1', '', '10030201', '', '0', '', 1, NULL, NULL, NULL, '1', 'FingerTypeManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0403', '风险可视化', '4', '/riskWarning/riskVisualization', 'solidIcon iconasn', '1', '', '100603', '', '1', '', 3, NULL, NULL, '/riskVisualization/threatSituation', '1', 'riskVisualization', 'RouteView');
INSERT INTO `clover_menu` VALUES ('050102', '威胁情报管理', '5', '/threatIntelligence/intelligenceManage', 'solidIcon iconcycle', '1', '', '100404', '', '1', '', 3, NULL, NULL, '', '1', 'intelligenceManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('050103', '威胁情报中心', '5', '/threatIntelligence/intelligenceCenter', 'solidIcon iconfingerprint', '1', '', '100402', '', '1', '', 2, NULL, NULL, '', '1', 'intelligenceCenter', 'RouteView');
INSERT INTO `clover_menu` VALUES ('050104', '威胁情报可视化', '5', '/threatIntelligence/intelligenceVisualization', 'solidIcon iconBusiness_system', '1', '', '100405', '', '1', '', 1, NULL, NULL, NULL, '1', 'intelligenceVisualization', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0601', '防火墙策略管理', '6', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060101', '防火墙策略采集', '0601', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060102', '防火墙策略备份', '0601', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060103', '防火墙策略可视化', '0601', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('0602', '运维流程管理', '6', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('0603', '运维时间优化', '6', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060301', '策略变更影响分析', '0603', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060302', '策略命中分析', '0603', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060303', '策略运维分析', '0603', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060304', '策略使用情况分析', '0603', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('0604', '风险控制管理', '6', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060401', '策略过期检测', '0604', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060402', '重复配置检测', '0604', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060403', '不合理配置检测', '0604', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('060404', '策略评估检测', '0604', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('0801', '资产变更趋势统计', '1366653951269433346', '/statisticalreport/AssetChangeStatistics/AssetChangeStatistics', 'solidIcon iconassist', '1', '', '100801', '', '1', '', 1, NULL, NULL, NULL, '1', 'AssetChangeStatistics', 'AssetChangeStatistics');
INSERT INTO `clover_menu` VALUES ('0901', '基础信息管理', '9', '/basic/basicManage', 'solidIcon iconconfigure', '1', '', '100901', '', '1', '', 1, NULL, NULL, '/basic/basicManage/manufacturerManagement', '1', 'basicManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('090101', '机房管理', '0901', '/basic/basicManage/computerRoomManagement', '', '1', '', '10090103', '', '1', '', 3, NULL, NULL, NULL, '1', 'computerRoomManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('090102', '资产类型管理', '0901', '/basic/basicManage/assetTypeManagement', '', '1', '', '10090102', '', '1', '', 2, NULL, NULL, NULL, '1', 'assetTypeManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0902', '数据管理', '9', '/basic/dataManagement', 'solidIcon icondata_management', '1', '', '100902', '', '1', '', 3, NULL, NULL, '/basic/dataManagement/datatypemanagement', '1', 'dataManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('090201', '数据类型管理', '0902', '/basic/dataManagement/datatypemanagement', '', '1', '', '10090201', '', '1', '', 1, NULL, NULL, NULL, '1', 'datatypemanagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('090202', '数据字典管理', '0902', '/basic/dataManagement/datadictionarymanagement', '', '1', '', '10090202', '', '1', '', 1, NULL, NULL, NULL, '1', 'datadictionarymanagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('090203', '数据规则管理', '0902', '/basic/dataManagement/validationrules', '', '1', '', '10090203', '', '1', '', 3, NULL, NULL, NULL, '1', 'validationrules', 'RouteView');
INSERT INTO `clover_menu` VALUES ('0903', '属性管理', '9', '/basic/propertyManage', 'solidIcon iconattribute', '1', '', '100903', '', '1', '', 4, NULL, NULL, '/basic/basicManage/propertyClass', '1', 'propertyManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('090301', '属性分类管理', '0903', '/basic/basicManage/propertyClass', '', '1', '', '10090301', '', '1', '', 1, NULL, NULL, NULL, '1', 'propertyClass', 'RouteView');
INSERT INTO `clover_menu` VALUES ('090302', '资产属性模型', '0903', '/basic/propertyManage/assetAttributeModel', '', '1', '', '10090302', '', '1', '', 2, NULL, NULL, NULL, '1', 'assetAttributeModel', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1', '首页', '0', '', 'solidIcon iconhome', '1', '', '1001', '', '1', '', 1, NULL, NULL, '/home', '1', 'home', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000007', '资产信息', '100000006', '/assets/v/assetsManage/assetInfo', '', '1', '', 'index_asste_info', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000008', '探索发现', '100000006', '/assets/v/assetsFingerprint/aiExplore', '', '1', '', 'discover', '', '0', '', 2, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000009', '远程发现', '100000006', '/assets/v/assetsFingerprint/scanPlan', '', '1', '', 'remote_discovery', '', '0', '', 3, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000010', '资产指纹采集', '100000006', '/assets/v/assetsFingerprint/fingerprintCollect', '', '1', '', 'asset_fingerprint_collection', '', '0', '', 4, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000013', '异常资产分析', '100000011', '/assets/v/riskVisualization/riskModel', '', '1', '', 'abnormal_asset_analysis', '', '0', '', 2, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000015', '资产漏洞发现', '100000014', '/assets/v/assetsVulnerability/vulnScanList', '', '1', '', 'asset_vulnerability_discovery', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000016', '资产漏洞分析', '100000014', '/assets/v/assetsVulnerability/vulnAnalysis', '', '1', '', 'asset_vulnerability_analysis', '', '0', '', 2, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000017', '专项漏洞分析', '100000014', '/assets/v/assetsVulnerability/specialVulnAnalysis', '', '1', '', 'special_vulnerability_analysis', '', '0', '', 3, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000018', '弱口令分析', '100000014', '/assets/v/assetsVulnerability/weakPasswordAnalysis', '', '1', '', 'weak_password_analysis', '', '0', '', 4, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000019', '综合视图', '1', '', 'wireframeicon icon-SystemApplication', '1', '', 'comprehensive_view', '', '1', '', 5, NULL, NULL, '/other/comprehensiveView/assetDistribution', '1', 'comprehensiveView', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000022', '资产异常风险视图', '100000019', '/riskWarning/riskVisualization/differentiation', 'icon solidIcon iconModel', '1', '', 'asset_anomaly_risk_view', '', '0', '', 3, NULL, NULL, NULL, '1', 'differentiation_Quick', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000025', '采集策略管理', '0304', '/networkMapping/collectMarkManage/collectBenchmark', 'icon solidIcon iconcollection', '1', '', '10030202', '', '0', '', 3, NULL, NULL, NULL, '1', 'collectBenchmark', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000026', '风险模型计算', '4', '/riskWarning/riskModelCalculation', 'icon solidIcon iconModel', '1', '', '100601', '', '0', '', 1, NULL, NULL, NULL, '1', 'riskModelCalculation', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000028', '安全告警', '4', '/riskWarning/securityAlarm', 'icon solidIcon iconvisualization', '1', '', '100602', '', '1', '', 2, NULL, NULL, '/riskWarning/securityAlarm/SecurityAlarm', '1', 'securityAlarm', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000029', '未知资产管理', '0303', '/networkMapping/Assetscanningmanagement/UnknownAssetManagement', 'solidIcon iconhelp', '1', '', '10030406', '', '0', '', 7, NULL, NULL, NULL, '1', 'UnknownAssetManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000031', '漏洞管理', '100000030', '', 'icon solidIcon icondata_management', '1', '', 'asset_vuln', '', '1', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000032', '漏洞知识库', '100000031', '/assets/v/assetsVulnerability/vulnKnowledgeBase', '', '1', '', 'vuln_knoledge', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000033', '资产分类趋势统计', '1366653951269433346', '/statisticalreport/AssetClassificationStatistics/AssetClassificationStatistics', 'solidIcon iconassist', '1', '', '100802', '', '0', '', 2, NULL, NULL, NULL, '1', 'AssetClassificationStatistics', 'AssetClassificationStatistics');
INSERT INTO `clover_menu` VALUES ('100000034', '安全告警', '100000028', '/riskWarning/securityAlarm/SecurityAlarm', 'solidIcon iconTraffic_monitoring', '1', '', '10060201', '', '0', '', 1, NULL, NULL, NULL, '1', 'securityAlarm', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000035', '资产开放端口统计', '1366653951269433346', '/statisticalreport/AssetOpenportStatistics/AssetOpenportStatistics', 'solidIcon iconassist', '1', '', '100803', '', '0', '', 3, NULL, NULL, NULL, '1', 'AssetOpenportStatistics', 'AssetOpenportStatistics');
INSERT INTO `clover_menu` VALUES ('100000036', '告警策略管理', '100000028', '/riskWarning/securityAlarm/alarmPolicy', 'solidIcon iconAPI', '1', '', '10060202', '', '0', '', 2, NULL, NULL, NULL, '1', 'alarmPolicy', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000037', '漏洞分析管理', '100000031', '/assets/v/assetsVulnerability/vulnScanList', '', '1', '', 'vuln_plan', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000038', '资产指纹信息统计', '1366653951269433346', '/statisticalreport/AssetFingerprintInformationStatistics/AssetFingerprintInformationStatistics', 'solidIcon iconassist', '1', '', '100804', '', '0', '', 4, NULL, NULL, NULL, '1', 'AssetFingerprintInformationStatistics', 'AssetFingerprintInformationStatistics');
INSERT INTO `clover_menu` VALUES ('100000039', '告警白名单', '100000028', '/riskWarning/securityAlarm/AlarmWhiteList', 'solidIcon iconMonitor', '1', '', '10060203', '', '0', '', 3, NULL, NULL, NULL, '1', 'AlarmWhiteList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000040', '资产周期情况统计', '1366653951269433346', '/statisticalreport/AssetCycleStatistics/AssetCycleStatistics', 'solidIcon iconassist', '1', '', '100805', '', '0', '', 5, NULL, NULL, NULL, '1', 'AssetCycleStatistics', 'AssetCycleStatistics');
INSERT INTO `clover_menu` VALUES ('100000041', '漏洞白名单', '100000031', '/assets/v/assetsVulnerability/vulnWhiteList', '', '1', '', 'vuln_white', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000042', '资产漏洞情况统计', '1366653951269433346', '/statisticalreport/AssetVulnerabilitySta/AssetVulnerabilitySta', 'solidIcon iconassist', '0', '', '100806', '', '0', '', 6, NULL, NULL, NULL, '1', 'AssetVulnerabilitySta', 'AssetVulnerabilitySta');
INSERT INTO `clover_menu` VALUES ('100000043', '漏洞分析', '100000030', '', 'icon solidIcon iconfingerprint', '1', '', 'vuln_anly', '', '1', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000044', '资产脆弱性风险预警', '0403', '/riskWarning/riskVisualization/vulnerability', 'solidIcon iconArrow_t', '1', '', '10060301', '', '0', '', 1, NULL, NULL, NULL, '1', 'vulnerability', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000045', '资产漏洞分析', '100000043', '/assets/v/assetsVulnerability/vulnAnalysis', '', '1', '', 'asset_vuln_anly', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000046', '专项漏洞分析', '100000043', '/assets/v/assetsVulnerability/specialVulnAnalysis', '', '1', '', 'vuln_manager_anly', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000047', '资产威胁情况风险预警', '0403', '/riskWarning/riskVisualization/threatSituation', 'solidIcon iconvisualization_1', '1', '', '10060302', '', '0', '', 2, NULL, NULL, NULL, '1', 'threatSituation', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000048', '资产漏洞情况风险预警', '0403', '/riskWarning/riskVisualization/loopholeRisk', 'solidIcon iconReverse_checking', '1', '', '10060303', '', '0', '', 3, NULL, NULL, NULL, '1', 'loopholeRisk', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000049', '弱口令分析', '100000043', '/assets/v/assetsVulnerability/weakPasswordAnalysis', '', '1', '', 'pwd', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000050', '资产差异化风险预警', '0403', '/riskWarning/riskVisualization/differentiation', 'solidIcon iconfirst', '1', '', '10060304', '', '0', '', 4, NULL, NULL, NULL, '1', 'differentiation', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000054', '用户管理', '11', '/other/userManage/userInfo', 'solidIcon iconrelease', '1', '', '10130201', '', '0', '', 1, NULL, NULL, NULL, '1', 'userManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000055', '组织机构管理', '11', '/other/userManage/org', 'solidIcon iconrecord', '1', '', '10130202', '', '0', '', 2, NULL, NULL, NULL, '1', 'orgManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000056', '用户组管理', '11', '/other/auth/userGroup', 'solidIcon iconuserGroup', '1', '', '10130203', '', '0', '', 3, NULL, NULL, NULL, '1', 'userGroupManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000057', '业务系统管理', '11', '/other/orgManage/orgInfo', 'solidIcon iconipad', '1', '', '10130204', '', '0', '', 4, NULL, NULL, NULL, '1', 'orgInfoList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000058', '功能操作管理', '11', '/system/auth/func', 'solidIcon iconidentity', '1', '', '10130205', '', '0', '', 5, NULL, NULL, NULL, '1', 'funcManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000059', '角色管理', '11', '/system/auth/role', 'solidIcon iconai', '1', '', '10130206', '', '0', '', 6, NULL, NULL, NULL, '1', 'roleManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000060', '平台日志', '11', '/system/log', 'solidIcon iconTesting', '1', '', '10130207', '', '0', '', 7, NULL, NULL, NULL, '1', 'logManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000061', '锁定IP列表', '11', '/other/lockIp/lockip', 'solidIcon iconModel', '1', '', '10130208', '', '0', '', 8, NULL, NULL, NULL, '1', 'lockip', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000062', '资产拓扑', '100000011', '/assets/v/assetsManage/assetTopo', 'glyphicon glyphicon-random', '1', '', 'asset_topology', '', '0', '', 1, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000063', '厂商管理', '0901', '/basic/basicManage/manufacturerManagement', '', '1', '', '10090101', '', '0', '', 1, NULL, NULL, NULL, '1', 'manufacturerManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000064', '资产分布视图', '100000019', '/other/comprehensiveView/assetDistribution', 'wireframeicon icon-resource', '1', '', 'asset_view', '', '0', '', 4, NULL, NULL, NULL, '1', 'assetDistribution_Quick', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000066', '常用场景', '12', '/maintain/commonScenes', 'solidIcon iconSecurity_threats', '1', NULL, '100701', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'commonScenes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000067', '作业管理', '12', '/maintain/jobManagement', 'solidIcon iconservice', '1', NULL, '100702', NULL, '0', NULL, 2, NULL, NULL, '', '1', 'jobManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100000068', '作业编排', '12', NULL, 'solidIcon iconTongues', '1', NULL, '100000068', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'folw', 'RouteView');
INSERT INTO `clover_menu` VALUES ('100101', '平台服务监控', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100102', '平台性能监控', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100103', '平台运行监控', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100104', '其他监控（预留）', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100201', '运行负荷监控', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100202', '终端心跳监控', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100203', '识别异常监控', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('100204', '其他监控（预留）', '', '', '', '1', '', '', '', '1', '', 0, NULL, NULL, NULL, '1', NULL, 'RouteView');
INSERT INTO `clover_menu` VALUES ('11', '系统管理', '0', '/system', 'solidIcon iconsystem_configuration', '1', '', '1013', '', '1', '', 30, NULL, NULL, '/other/userManage/userInfo', '1', 'systemManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356162870350249985', '采集管理', '9', NULL, 'solidIcon iconinternet', '1', NULL, 'UNIFIED_COLLECTION_MANAGEMENT', NULL, '1', NULL, 2, NULL, NULL, '/collect/caCollect/scripts', '0', '统一采集管理', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356181773235322881', '脚本管理', '1356162870350249985', '/collect/caCollect/scripts', 'solidIcon iconhost1', '1', NULL, '100305', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'gatherScripts', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356185649820794881', '采集策略类型', '1356162870350249985', '/collect/caCollect/policyType', 'solidIcon iconAudit_management', '1', NULL, '10030502', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'policyType', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356185965735772162', '采集策略管理', '1356162870350249985', '/collect/caCollect/policyManage', 'solidIcon iconbinding', '1', NULL, '10030503', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'policyManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356186299912749057', '自定义函数管理', '1356162870350249985', '/collect/caAnalysis/customFunction', 'solidIcon iconsafe', '1', NULL, '10030504', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'customFunction', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356186717413769218', '运算符别名管理', '1356162870350249985', '/collect/caAnalysis/operatorAilas', 'solidIcon  iconarchives', '1', NULL, '10030505', NULL, '0', NULL, 5, NULL, NULL, '', '1', 'operatorAilas', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356186990043529218', '设备类型映射管理', '1356162870350249985', '/collect/caSystemConfig/deviceTypeMapp', 'solidIcon iconTo_examine', '1', NULL, '10030506', NULL, '0', NULL, 6, NULL, NULL, NULL, '1', 'deviceTypeMapp', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1356187234873442305', '日志管理', '1356162870350249985', '/collect/caSystemConfig/logManage', 'solidIcon iconinformation_management', '1', NULL, '10030507', NULL, '0', NULL, 7, NULL, NULL, NULL, '1', 'clogManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1363889432797409281', '防火墙策略核查', '6', '', '', '1', NULL, 'firewall_check', NULL, '1', NULL, 1, NULL, NULL, '', '1', '防火墙策略核查', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1363891200063205377', '防火墙核查计划', '1363889432797409281', '/pearFront/netProtect/checkPlan', NULL, '1', NULL, 'firewallCheckPlan', NULL, '1', NULL, 1, NULL, NULL, NULL, '1', 'checkPlan', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1363896704416116737', '离线脚本导出', '1363889432797409281', '/pearFront/netProtect/expScript', NULL, '1', NULL, 'firewallScriptsOffline', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'expScript', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1363897874790510593', '核查规则管理', '1363889432797409281', '/pearFront/netProtect/defineRule', NULL, '1', NULL, 'firewallDefineRule', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'defineRule', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1363898270384680962', '定义4A业务范围', '1363889432797409281', '/pearFront/netProtect/define4ARange', NULL, '1', NULL, 'firewallDefine4ARange', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'define4ARange', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364855696978112514', '应急配置', '1364851537004490753', '/oneClick/disposalConfig/assetManage', 'solidIcon iconFragility', '1', NULL, 'disposalConfig', NULL, '1', NULL, 3, NULL, NULL, '', '1', 'disposalConfig', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364855696978112515', '安全处置', '1364851537004490753', '/oneClick/safeDisposal/disposal', 'solidIcon iconAttack_traceability', '1', NULL, 'disposalConfig', NULL, '1', NULL, 2, NULL, NULL, '', '1', 'safeDisposal', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364861894414594050', '应急处置管理', '1364855696978112515', '/oneClick/safeDisposal/disposal', 'solidIcon iconSignin', '1', NULL, 'disposal1', NULL, '0', NULL, 2, NULL, NULL, '', '1', 'disposalManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364868935904423938', '应急事件监控', '1364851537004490753', '/oneClick/safeDisposal/disposalMonitor', 'solidIcon icondifference', '1', NULL, 'disposal2', NULL, '0', NULL, 1, NULL, NULL, '', '1', 'disposalMonitor', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364869174744870913', '快速处置管理', '1364855696978112515', '/oneClick/safeDisposal/disposalFast', 'solidIcon iconascription', '1', NULL, 'disposal3', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'disposalFast', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364869515032948737', '应急处置结果', '1364855696978112515', '/oneClick/safeDisposal/disposalResult', 'solidIcon iconProvinces', '1', NULL, 'disposal4', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'disposalResult', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364870840235880449', '应急作业任务', '1364855696978112514', '/oneClick/fiveMonitorManage/FiveMonitorManage', 'solidIcon iconHardware', '1', NULL, 'disposal6', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'disposalPlan', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1364871147783221249', '处置模型配置', '1364855696978112514', '/oneClick/disposalConfig/disposalModelConfig', 'solidIcon iconManufactor', '1', NULL, 'disposal7', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'disposalModelConfig', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366565940468936706', '漏洞信息管理', '1366559021100462082', NULL, 'solidIcon iconOperation_maintenance', '1', NULL, '60002', NULL, '1', NULL, 2, NULL, NULL, NULL, '1', 'vuln_info', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366566330874753025', '漏洞告警管理', '1366559021100462082', NULL, 'solidIcon iconSelf_monitoring', '1', NULL, '60003', NULL, '1', NULL, 3, NULL, NULL, NULL, '1', 'vuln_warn', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366567128614596609', '漏洞配置管理', '1366559021100462082', NULL, 'solidIcon iconPrivilege_management', '1', NULL, '60004', NULL, '1', NULL, 4, NULL, NULL, NULL, '1', 'vuln_info_config', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366567384043515905', '漏洞统计报表', '8', '/statisticalreport', 'solidIcon icondata_management', '1', NULL, '60005', NULL, '1', NULL, 2, NULL, NULL, '/assetLeak/loophole/LoopholesStatistics', '1', 'vuln_report', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366567940032065537', '漏洞扫描管理', '1366565940468936706', '/leak/taskPlanManage/list', 'solidIcon iconsystem_configuration', '1', NULL, '600001', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'taskPlanList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366569153465184258', '漏洞信息管理', '1366565940468936706', '/leak/vulnInfo/list', 'solidIcon iconasset_management', '1', NULL, '600002', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'vulnInfoList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366569811757002753', '漏洞整改管理', '1366565940468936706', '/leak/vulnCorrect/list', 'solidIcon iconsample', '1', NULL, '600003', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'vulnCorrectList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366570103806390273', '漏洞历史管理', '1366565940468936706', '/leak/vulnHistory/list', 'solidIcon iconassist', '1', NULL, '600005', NULL, '0', NULL, 5, NULL, NULL, NULL, '1', 'vulnHistoryList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366570398233948161', '漏洞告警管理', '1366566330874753025', '/leak/vulnWarning/list', 'solidIcon iconbug', '1', NULL, '600006', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'vulnWarningList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366570772168732674', '漏洞工单管理', '1366566330874753025', '/leak/vulnOrder/list', 'solidIcon iconCheck_mark', '1', NULL, '6000006', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'vulnOrderList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366571151266705409', '扫描器配置', '1366567128614596609', '/leak/scannerManage/list', 'solidIcon icontopology', '1', NULL, '600012', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'scannerList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366571425205088258', '漏洞备案管理', '1366567128614596609', '/leak/vulnSetting/alarmWhiteList', 'solidIcon iconperformance', '1', NULL, '600013', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'LeakWhiteList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366571798791745537', '接口配置', '1366567128614596609', '/leak/interface/list', 'solidIcon iconChanging_tren', '1', NULL, '600014', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'interfaceList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366572508627365890', '漏洞信息统计报表', '1366567384043515905', '/safeLeak/loophole/informationLoopholes', 'solidIcon iconassist', '0', NULL, '600021', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'informationLoopholes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366573193192304641', '部门漏洞统计报表', '1366567384043515905', '/safeLeak/loophole/departmentalLoopholes', 'solidIcon iconassist', '1', NULL, '600022', NULL, '0', NULL, 2, NULL, NULL, '', '1', 'departmentalLoopholes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366573887387365377', '专业漏洞统计报表', '1366567384043515905', '/safeLeak/loophole/professionalLoopholes', 'solidIcon iconassist', '1', NULL, '600025', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'professionalLoopholes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366574697022255105', '资产漏洞统计报表', '1366567384043515905', '/safeLeak/loophole/assetsLoopholes', 'solidIcon iconassist', '1', NULL, '600026', NULL, '0', NULL, 5, NULL, NULL, NULL, '1', 'assetsLoopholes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366575362616356865', '漏洞累计次数统计报表', '1366567384043515905', '/safeLeak/loophole/cumulativetimesLoopholes', 'solidIcon iconassist', '1', NULL, '600027', NULL, '0', NULL, 6, NULL, NULL, NULL, '1', 'cumulativetimesLoopholes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366575750753054722', '资产端口开放统计报表', '1366567384043515905', '/safeLeak/loophole/portopenLoopholes', 'solidIcon iconassist', '1', NULL, '600028', NULL, '0', NULL, 7, NULL, NULL, NULL, '1', 'portopenLoopholes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1366653951269433346', '资产统计报表', '8', '/statisticalreport', 'solidIcon icondevice', '1', NULL, '7000001', NULL, '0', NULL, 1, NULL, NULL, '', '1', 'assets_report', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1381790891337666562', '指纹概况', '3', '/fingerprintSummary', 'wireframeicon  icon-track', '1', NULL, '100306', NULL, '0', NULL, 1, NULL, NULL, '', '1', 'fingerprintSummary', 'FingerprintSummary');
INSERT INTO `clover_menu` VALUES ('1385512296931741697', '站内信', '0', '', 'solidIcon iconmsg', '1', NULL, '1019', NULL, '0', NULL, 10, NULL, NULL, '/mail/msglog/SendRecord', '0', 'assetMail', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1386220133894934529', '站内信配置', '1385512296931741697', '', 'solidIcon iconcode', '1', NULL, '101902', NULL, '1', NULL, 1, NULL, NULL, '/mail/msg/MessageConfiguration', '1', 'MessageConfiguration', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1386221071414153217', '消息配置', '1386220133894934529', '/mail/msg/MessageConfiguration', 'solidIcon iconinformation_management', '1', NULL, '10190201', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'MessageConfiguration', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1387210645795852289', '公告', '1385512296931741697', NULL, 'solidIcon iconarchives', '1', NULL, '101903', NULL, '1', NULL, 1, NULL, NULL, '/mail/notice/NoticeSend', '1', 'NoticeSend', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1387211255207251969', '公告配置', '1387210645795852289', '/mail/notice/NoticeSend', 'solidIcon icontodo', '1', NULL, '10190301', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'NoticeSend', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1387589000651165697', '消息日志', '1385512296931741697', NULL, 'wireframeicon icon-report', '1', NULL, '101904', NULL, '0', NULL, 1, NULL, NULL, '/mail/msglog/SendRecord', '1', 'SendRecord', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1387589520556118017', '消息日志', '1387589000651165697', '/mail/msglog/SendRecord', 'wireframeicon icon-report', '1', NULL, '10190401', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'SendRecord', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1391571658292965378', '推送记录', '1387210645795852289', '/mail/notice/NoticeSendLog', 'solidIcon iconModel', '1', NULL, '10190302', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'NoticeSendLog', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1394586984681099266', '网站基线', '1364855696978112514', '/oneClick/sitebaseline/SiteBaseLine', 'solidIcon iconfirewall', '1', NULL, 'disposal33', NULL, '0', NULL, 6, NULL, NULL, NULL, '1', 'SiteBaseLine', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1401776759951335426', '可视化管理', '9', '/chart', 'solidIcon iconTongues', '1', NULL, '100905', NULL, '1', NULL, 5, NULL, NULL, '/chart/portal', '1', 'chart', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1401777142929039361', '数据源管理', '1401776759951335426', '/chart/portal', 'solidIcon iconTongues', '1', NULL, '10090501', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'Portal', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1404991334985306114', '项目管理', '1401776759951335426', NULL, 'solidIcon iconsample', '0', NULL, '10090502', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'visualization_project', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1407903732973006850', '工单管理', '100000028', '/safeLeak/vulnOrder/list', 'solidIcon iconCheck_mark', '1', NULL, '10060204', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'vulnOrderList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1409402628857491457', '安全事件', '100000028', '/riskWarning/securityEvent', 'solidIcon iconModel', '1', NULL, 'security_event', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'securityEvent', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1415345088314015746', '资产入网核查', '0201', '/infoAssets/assetsManage/assetAccessVerification', 'solidIcon iconasn', '1', NULL, '1000101', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'assetAccessVerification', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1415378360767152130', 'IDS/IPS设备状态监控', '1415377930184097794', '/SafetyEquipmentStatusMonitoring/IdsipsMonitoring', 'icon solidIcon iconModel', '1', NULL, '150002', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'IdsipsMonitoring', 'IdsipsMonitoring');
INSERT INTO `clover_menu` VALUES ('1415378507609735169', 'WAF设备状态监控', '1415377930184097794', '/SafetyEquipmentStatusMonitoring/WafMonitoring', 'solidIcon iconcycle', '1', NULL, '150003', NULL, '0', NULL, 2, NULL, NULL, '', '1', 'WafMonitoring', 'WafMonitoring');
INSERT INTO `clover_menu` VALUES ('1415378676124286978', 'DDOS设备状态监控', '1415377930184097794', '/SafetyEquipmentStatusMonitoring/DdosMonitoring', 'solidIcon iconvisualization_1', '1', NULL, '150004', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'DdosMonitoring', 'DdosMonitoring');
INSERT INTO `clover_menu` VALUES ('1447761225718784001', '探针管理', '0901', '/basic/basicManage/probeManagement', NULL, '1', NULL, '100900102', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'probeManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1450346266172968962', '低效无效资产', '0303', '/riskWarning/riskVisualization/inefficientAssets', '', '1', NULL, 'inefficient assets', NULL, '0', NULL, 8, NULL, NULL, NULL, '1', 'inefficientAssets', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1450384853945929730', '资产拓扑管理', '3', '/topology/AssetTopology/list', 'solidIcon iconKafka', '1', NULL, '100308', NULL, '0', NULL, 7, NULL, NULL, NULL, '1', 'AssetTopologyList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130518', '审批管理', '1451475421732130000', '', NULL, '1', NULL, 'WORKSPACE-MYWORKSPACE', NULL, '1', NULL, 1, NULL, NULL, '/taxus/approver/users', '1', '审批管理', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130528', '审批人管理', '1451475421732130518', '/taxus/approver/users', NULL, '1', NULL, 'APPROVER-USERS', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', '审批人管理', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130618', '流程定义', '1451475421732130000', '', NULL, '1', NULL, 'FLOW-DESIGN', NULL, '1', NULL, 1, NULL, NULL, '/taxus/flow/flowDesign', '1', '流程定义', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130628', '流程定义', '1451475421732130618', '/taxus/flow/flowDesign', NULL, '1', NULL, 'FLOW-DESIGN', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', '流程定义', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130638', '实例管理', '1451475421732130618', '/taxus/flow/flowCase', NULL, '1', NULL, 'FLOW-FLOWCASE', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', '实例管理', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130648', '任务管理', '1451475421732130618', '/taxus/flow/flowTask', NULL, '1', NULL, 'FLOW-FLOWTASK', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', '任务管理', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130658', '流程分类管理', '1451475421732130618', '/taxus/flow/flowTypes', NULL, '1', NULL, 'FLOW-FLOWTYPES', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', '流程分类管理', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1451475421732130668', '流程脚本管理', '1451475421732130618', '/taxus/form/flowScript', NULL, '1', NULL, 'FLOW-FLOWSCRIPT', NULL, '0', NULL, 5, NULL, NULL, NULL, '1', '流程脚本管理', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460441510772027394', '漏洞生命周期管理', '0', '/safeLeak', 'solidIcon iconbingchongqingbao', '1', NULL, 'new_vuln', NULL, '0', NULL, 3, NULL, NULL, '/safeLeak/vulnerabilities/security', '1', 'assetLeak', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460500534947295234', '安全漏洞概况', '1460441510772027394', '/safeLeak/vulnerabilities/security', 'solidIcon iconconfigure', '1', NULL, 'group-security-dashboard', NULL, '0', NULL, 1, NULL, NULL, '', '1', 'riskVisualization', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460500916024979457', '安全配置管理', '1460441510772027394', '', 'solidIcon iconModel', '1', NULL, 'createSecurityConfiguration', NULL, '1', NULL, 6, NULL, NULL, '/assetLeak/SecurityConfigurationManage', '1', 'SecurityConfigurationManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460501532667359234', '系统漏洞风险排查', '1460441510772027394', '', 'solidIcon iconfirst', '1', NULL, 'vulnerability', NULL, '1', NULL, 2, NULL, NULL, '/assetLeak/VulnDetectionManagement/ScanningTaskAssess', '1', 'VulnDetectionManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460501758455132161', '系统漏洞修复', '1460441510772027394', '/assetLeak/VulnInfoManagement/VulnInfoManagement', 'solidIcon iconTongues', '1', NULL, 'vulnerability-management', NULL, '1', NULL, 3, NULL, NULL, '', '1', 'VulnCorrectList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460501975728467969', '漏洞风险管理', '1460441510772027394', '', 'solidIcon iconSwitch', '1', NULL, 'risk-aware', NULL, '1', NULL, 4, NULL, NULL, '/assetLeak/VulnRiskManagement/VulnRiskAssess', '1', 'VulnRiskManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460502373600145409', '扫描性能监控', '1460500916024979457', '/assetLeak/SecurityConfigurationManage/ScannerPerformanceMonitoring', 'solidIcon icontimeLine', '1', NULL, 'monitoring', NULL, '0', NULL, 1, NULL, NULL, '', '1', 'ScannerPerformanceMonitoring', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460502659026726913', '流程节点接口配置', '1460500916024979457', '/assetLeak/SecurityConfigurationManage/ScannerInterfaceConfiguration', 'solidIcon iconSwitch', '1', NULL, 'zbar_image_scanner_destroy', NULL, '0', NULL, 2, NULL, NULL, '', '1', 'ScannerInterfaceConfiguration', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460502817902768130', '扫描节点管理', '1460500916024979457', '/assetLeak/SecurityConfigurationManage/ScannerNodeManage', 'solidIcon iconconfigure', '1', NULL, 'nodeList', NULL, '0', NULL, 4, NULL, NULL, '', '1', 'ScannerNodeManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460502817902768131', 'POC脚本管理', '1460500916024979457', '/assetLeak/SecurityConfigurationManage/POCScriptManagement', 'solidIcon iconsample', '1', NULL, 'pocList', NULL, '0', NULL, 5, NULL, NULL, '', '1', 'POCScriptManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460503024753258497', '扫描流程编排', '1460500916024979457', '/topology/assetFlow/list', 'solidIcon iconFill', '1', NULL, 'process-orchestration-specification', NULL, '0', NULL, 3, NULL, NULL, '', '1', 'AssetFlow', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460503511418351618', '扫描任务评估', '1460501532667359234', '/assetLeak/VulnDetectionManagement/ScanningTaskAssess', 'solidIcon iconProvinces', '1', NULL, 'TaskAssessments', NULL, '0', NULL, 1, NULL, NULL, '', '1', 'ScanningTaskAssess', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460504718245441538', '扫描队列管理', '1460501532667359234', '/assetLeak/VulnDetectionManagement/ScanningQueueMag', 'solidIcon iconFill', '1', NULL, 'dequeued', NULL, '0', NULL, 3, NULL, NULL, '', '1', 'dequeued', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460504859153084417', '扫描结果管理', '1460501532667359234', '/assetLeak/VulnDetectionManagement/ScanningResult', 'solidIcon iconSwitch', '1', NULL, 'wpa_scan_results', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'ScanningResult', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460505037994012673', '扫描场景管理', '1460501532667359234', '/assetLeak/VulnDetectionManagement/ScanningScene', 'solidIcon iconFull_text_search', '1', NULL, 'scenemanager', NULL, '0', NULL, 5, NULL, NULL, NULL, '1', 'ScanningScene', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460505037994012675', '分类定级管理', '11', '/system/auth/rescgroup', 'solidIcon  iconinternet', '1', '', 'rescgroup', '', '0', '', 3, '', '', '', '1', 'rescgroup', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460506666331877378', '漏洞整改评估', '1460501758455132161', '/assetLeak/VulnInfoManagement/VulnCorrectAssess', 'solidIcon iconIncrease_assets', '1', NULL, 'VulnerabilityRectificationAssessment', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'VulnCorrectAssess', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460506977029140481', '系统漏洞档案库', '1460501758455132161', '/assetLeak/VulnInfoManagement/VulnInfoManagement', 'solidIcon iconCheck_mark', '1', NULL, 'VulnerabilityInformationManagement', NULL, '0', NULL, 2, NULL, NULL, '', '1', 'newVulnInfoManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460507224287555586', '漏洞整改管理', '1460501758455132161', '/assetLeak/VulnInfoManagement/VulnCorrectManage', 'solidIcon iconLoophole', '1', NULL, 'VulnerabilityRectificationManagement', NULL, '0', NULL, 3, NULL, NULL, '', '1', 'newVulnCorrectManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460507424129363969', '漏洞备案管理', '1460501758455132161', '/assetLeak/VulnInfoManagement/AlarmWhiteList', 'solidIcon iconSwitch', '0', NULL, 'VulnerabilityRecordManagement', NULL, '0', NULL, 4, NULL, NULL, '', '1', 'newAlarmWhiteList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460507589590462465', '漏洞历史管理', '1460501758455132161', '/assetLeak/VulnInfoManagement/vulnHistoryManage', 'solidIcon iconTongues', '1', NULL, 'VulnerabilityHistoryManagement', NULL, '0', NULL, 5, NULL, NULL, '', '1', 'newVulnHistoryManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460507782775910402', '漏洞风险评估', '1460501975728467969', '/assetLeak/VulnRiskManagement/VulnRiskAssess', 'solidIcon iconSwitch', '1', NULL, 'VulnerabilityRiskAssessment', NULL, '0', NULL, 1, NULL, NULL, '', '1', 'VulnRiskAssess', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460507973344112642', '潜在漏洞识别', '1460501975728467969', '/riskWarning/riskVisualization/vulnerability', 'solidIcon iconTongues', '1', NULL, 'PotentialVulnerabilityIdentification', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'PotentialVulnerabilityIdentification', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460508184309215233', '漏洞影响分析', '1460501975728467969', '/riskWarning/riskVisualization/loopholeRisk', 'solidIcon iconFill', '1', NULL, 'VulnerabilityImpactAnalysis', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'VulnerabilityImpactAnalysis', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460508347366977537', '漏洞告警管理', '1460501975728467969', '/safeLeak/vulnWarning/list', 'solidIcon iconbug', '1', NULL, 'VulnerabilityAlertManagement', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'VulnWarningManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1460508508684103681', '漏洞工单管理', '1460501975728467969', '/safeLeak/vulnOrder/list', 'solidIcon iconCheck_mark', '1', NULL, 'VulnerabilityTicketManagemen', NULL, '0', NULL, 5, NULL, NULL, NULL, '1', 'VulnOrderManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1463769009220300802', '任务工作台', '0', '', 'solidIcon iconzhurengongzuotai-sel', '1', NULL, 'processcenter', NULL, '1', NULL, 2, NULL, NULL, '/safeLeak/ProcessCenter/ProcessCenterManageNew', '1', 'ProcessCenter', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1508980547038916610', '数通策略管理', '0302', '/networkMapping/assetFingerManage/DataStrategyManage', 'solidIcon iconSwitch', '1', NULL, 'data_communication_equipment_manage', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'data_communication_equipment_manage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1539508753722441729', '产品漏洞管理', '1460441510772027394', '/assetLeak/productVuln', 'icon solidIcon iconvisualization', '1', NULL, '200003311', NULL, '1', NULL, 3, NULL, NULL, '/assetLeak/productVuln/productVulnInfo', '1', 'ProductVulnManage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1539859225532628994', '威胁发现管理', '0303', '/networkMapping/assetScan/weiXieFind', 'solidIcon iconziyuan1532', '1', NULL, '200003355', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'WeiXieFind', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1539866407535837186', '基线管理', '0901', '/oneClick/sitebaseline/SiteBaseLine', 'solidIcon iconfirewall', '1', NULL, '20000335566', NULL, '0', NULL, 5, NULL, NULL, NULL, '1', 'SiteBaseLine', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1543797353188360193', '业务系统漏洞统计报表', '1366567384043515905', '/safeLeak/loophole/businessLoopholes', 'solidIcon iconModel', '0', NULL, '600023', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'businessLoopholes', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1574299841947398145', '封堵核查管理', '1364855696978112515', '/oneClick/safeDisposal/pluggingCheck', 'solidIcon iconFull_text_search', '1', NULL, '170204', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'pluggingCheck', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1610155954680832001', '漏洞统计报表', '1366567384043515905', '/assetLeak/loophole/LoopholesStatistics', 'solidIcon iconSwitch', '1', NULL, '202301031405', NULL, '0', NULL, 9, NULL, NULL, NULL, '1', 'LoopholesStatistics', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1610156254263189506', '业务系统统计报表', '1366567384043515905', '/assetLeak/loophole/BusinessStatistics', 'solidIcon iconSwitch', '1', NULL, '202301031408', NULL, '0', NULL, 10, NULL, NULL, NULL, '1', 'BusinessStatistics', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1610156478016724993', '部门统计报表', '1366567384043515905', '/assetLeak/loophole/DepartmentStatistics', 'solidIcon iconSwitch', '1', NULL, '202301031409', NULL, '0', NULL, 11, NULL, NULL, NULL, '1', 'DepartmentStatistics', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1610156769726373890', '资产统计报表', '1366567384043515905', '/assetLeak/loophole/AssetStatistics', 'solidIcon iconSwitch', '1', NULL, '202301031410', NULL, '0', NULL, 12, NULL, NULL, NULL, '1', 'AssetStatistics', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1611194189548822529', '度量评价结果展示', '1460500916024979457', '/assetLeak/SecurityConfigurationManage/MetricEvaluateResult', 'solidIcon iconSwitch', '1', NULL, '2023161052', NULL, '0', NULL, 7, NULL, NULL, NULL, '1', 'MetricEvaluateResult', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1612705428519198722', 'POC引擎管理', '1460500916024979457', '/assetLeak/SecurityConfigurationManage/POCEngineManagement', 'solidIcon iconhezi', '1', NULL, 'POCEngineManagement', NULL, '0', NULL, 6, NULL, NULL, NULL, '1', 'POCEngineManagement', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1620333064963710977', '资产指纹画像', '0302', '/networkMapping/assetFingerManage/FingerprintPortrait', 'solidIcon iconSwitch', '1', NULL, '202301311427', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'FingerprintPortrait', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1642717549839511554', '漏洞名单管理', '1539508753722441729', '/assetLeak/ProductVulnManage/BlackWhiteList', 'solidIcon iconsystem_configuration', '1', NULL, '202304031035', NULL, '0', NULL, 7, NULL, NULL, NULL, '1', 'BlackWhiteList', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1644160862379569154', '漏洞备案管理', '1460501758455132161', '/assetLeak/vulnInfo/vulnBeiAn', 'solidIcon iconSwitch', '1', NULL, 'loudongbeian', NULL, '0', NULL, 6, NULL, NULL, NULL, '1', 'VulnBeiAn', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1648163306512019457', '扫描状态统计报表', '1366567384043515905', '/assetLeak/loophole/ScanStatusStatistics', 'solidIcon iconSwitch', '1', NULL, '20230418', NULL, '0', NULL, 13, NULL, NULL, NULL, '1', 'ScanStatusStatistics', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1650422780413046785', '暴露面任务管理', '1460501532667359234', '/assetLeak/VulnDetectionManagement/IpExposedTask', 'solidIcon iconMonitor', '1', NULL, '20230424', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'IpExposedTask', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1654388289781329922', '资产上报管理', '1654376930846928898', '/assetReport/AssetReport', 'solidIcon iconbanbenguanli', '1', NULL, '2023050501', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'AssetReport', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1654388543712882690', '资产管理', '1654376930846928898', '/assetReport/AssetReportTest', 'solidIcon iconbinding', '1', NULL, '2023050502', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'AssetReportTest', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1663354136302419969', '渗透报告管理', '1460501532667359234', '/assetLeak/VulnDetectionManagement/renGongShenTou', 'solidIcon iconai', '1', NULL, '2023053009', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'RenGongShenTou', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1668189450841784321', '漏洞风险排查', '1539508753722441729', '/assetLeak/ProductVulnManage/FingerprintPortrait', 'solidIcon icon-contrast', '1', NULL, '20230612', NULL, '0', NULL, 5, NULL, NULL, NULL, '1', 'assetLeakFingerprintPortrait', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1671414988406423554', '工单中心', '1463769009220300802', '/assetLeak/ProcessCenter/OrderCenter', 'solidIcon icon80', '1', NULL, '20230621', NULL, '0', NULL, 7, NULL, NULL, NULL, '1', 'OrderCenter', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1671416023610982401', '工单中心待办事项', '1463769009220300802', '/assetLeak/ProcessCenter/OrderCenterSchedule', 'solidIcon iconBusiness_system', '1', NULL, '202306211512', NULL, '0', NULL, 8, NULL, NULL, NULL, '1', 'OrderCenterSchedule', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1681143396422119425', '漏洞报告', '8', '/assetLeak/report', 'solidIcon iconbingchongqingbao', '1', NULL, '1008003', NULL, '1', NULL, 3, NULL, NULL, '/assetLeak/report/vulnScan', '1', 'VulnReport', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1681144379017523202', '漏扫报告', '1681143396422119425', '/assetLeak/report/vulnScan', 'solidIcon iconassist', '1', NULL, '100800301', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'VulnScan', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1681908079877943297', '产品漏洞知识库', '1539508753722441729', '/safeLeak/productVuln/productVulnInfoNew', 'solidIcon iconconfigure', '1', NULL, '2023072014', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'ProductVulnInfo1ManageNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1684370697892917249', '漏洞验证管理', '1539508753722441729', '/safeLeak/VulnDetectionManagement/VulnVerifyMagNew', 'solidIcon iconarchives', '1', NULL, '202307270909', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'VulnVerifyMagNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1685945870383312897', '靶标环境管理', '1539508753722441729', '/safeLeak/range', 'solidIcon iconAttack_traceability', '0', NULL, '2023073117729', NULL, '0', NULL, 11, NULL, NULL, NULL, '1', 'RangeManageNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1686552851162853378', '专项任务管理', '1539508753722441729', '/safeLeak/VulnDetectionManagement/SpecialTaskMagNew', 'solidIcon iconapplicationsecurity', '1', NULL, '2023080209', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'SpecialTaskMagNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1687381763082153985', '运营中心', '1463769009220300802', '/safeLeak/ProcessCenterNew', 'solidIcon iconcooperation', '1', NULL, '20231635', NULL, '1', NULL, 2, NULL, NULL, NULL, '1', 'ProcessCenterNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1691737823200931841', '漏洞运营态势', '1463769009220300802', '/safeLeak/ProcessCenter/ProcessCenterManageNew', 'solidIcon iconsystem_configuration', '1', NULL, '2023081617', NULL, '0', NULL, 1, NULL, NULL, NULL, '1', 'ProcessCenterManageNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1691979602357645313', '安全资源设备', '1460500916024979457', '/safeLeak/SecurityConfigurationManage/SecurityResourceDevice', 'solidIcon iconsafe', '1', NULL, '2023081709', NULL, '0', NULL, 8, NULL, NULL, NULL, '1', 'SecurityResourceDevice', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1697163670900678657', '系统漏洞排查处置工单', '1687381763082153985', '/safeLeak/OperationCenter/SysVulnOrder', 'solidIcon iconnetworksecurity', '1', NULL, '202308211624', NULL, '0', NULL, 2, NULL, NULL, NULL, '1', 'SysVulnOrder', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1697164337493024769', '产品漏洞验证工单', '1687381763082153985', '/safeLeak/OperationCenter/ProVulnVerOrder', 'solidIcon iconbug', '1', NULL, '202308311626', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'ProVulnVerOrder', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1699343732869668865', '扫描任务管理新', '1460501532667359234', '/safeLeak/VulnDetectionManagement/ScanningTaskNew', 'solidIcon iconrisk', '1', NULL, '202309061694', NULL, '0', NULL, 8, NULL, NULL, NULL, '1', 'ScanningTaskNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1699344122528899074', '暴露面任务管理新', '1460501532667359234', '/safeLeak/VulnDetectionManagement/IpExposedTaskNew', 'solidIcon iconModel', '1', NULL, '2023090696', NULL, '0', NULL, 9, NULL, NULL, NULL, '1', 'IpExposedTaskNew', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1703659629725769730', '指标任务管理', '1460501532667359234', '/safeLeak/VulnDetectionManagement/TargetTaskMag', 'solidIcon iconassess', '1', NULL, '202309181436', NULL, '0', NULL, 13, NULL, NULL, NULL, '1', 'TargetTaskMag', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1703974544726450178', '扫描任务整改管理', '1460501758455132161', '/safeLeak/SysVulnRepair/ScanTaskCorrectManage', 'solidIcon iconassist', '1', NULL, '2023091911', NULL, '0', NULL, 6, NULL, NULL, NULL, '1', 'ScanTaskCorrectMag', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1705060863087108098', '产品漏洞预警任务', '1687381763082153985', '/safeLeak/OperationCenter/ProVulnWarnTask', 'solidIcon iconwarning', '1', NULL, '2023092225', NULL, '0', NULL, 3, NULL, NULL, NULL, '1', 'ProVulnWarnTask', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1705061162233257986', '产品漏洞同步任务', '1687381763082153985', '/safeLeak/OperationCenter/ProVulnSyncTask', 'solidIcon iconFill', '1', NULL, '2023092226', NULL, '0', NULL, 4, NULL, NULL, NULL, '1', 'ProVulnSyncTask', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1706555725401710593', '跨级联动任务', '1687381763082153985', '/safeLeak/OperationCenter/CrossLevelTask', 'solidIcon iconoracle', '1', NULL, '2023092614', NULL, '0', NULL, 6, NULL, NULL, NULL, '1', 'CrossLevelTask', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1706598275214893057', '下级文件上传', '1687381763082153985', '/safeLeak/OperationCenter/SubFileUpload', 'solidIcon iconshuchu', '1', NULL, '2023092617', NULL, '0', NULL, 7, NULL, NULL, NULL, '1', 'SubFileUpload', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1713796429907668993', '平台安全设备注册', '1687381763082153985', '/safeLeak/OperationCenter/PlatSecurityDeviceReg', 'solidIcon iconapplicationsecurity', '1', NULL, '2023101613', NULL, '0', NULL, 8, NULL, NULL, NULL, '1', 'PlatSecurityDeviceReg', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1714523188525445122', '上报资产信息', '1460500916024979457', '/safeLeak//SecurityConfigurationManage/ReportAssets', 'solidIcon icontodo', '1', NULL, '2023101814', NULL, '0', NULL, 9, NULL, NULL, NULL, '1', 'ReportAssets', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1715288030853115906', '口令字典同步任务', '1687381763082153985', '/safeLeak/OperationCenter/PasswordDicSyncTask', 'solidIcon iconWeak_password', '1', NULL, '2023102016', NULL, '0', NULL, 8, NULL, NULL, NULL, '1', 'PasswordDicSyncTask', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1716655847615672321', '测试数据交互', '1687381763082153985', '/safeLeak/OperationCenter/TestDataInteraction', 'solidIcon iconnetworksecurity', '1', NULL, '2023102411', NULL, '0', NULL, 9, NULL, NULL, NULL, '1', 'TestDataInteraction', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1716745121165914113', '部侧工具包', '1460500916024979457', '/safeLeak/SecurityConfigurationManage/SideToolPage', 'solidIcon iconBusiness_system', '1', NULL, '2023102417', NULL, '0', NULL, 10, NULL, NULL, NULL, '1', 'SideToolPage', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1717377961826103298', '工单文件下载', '1687381763082153985', '/safeLeak/OperationCenter/OrderFileDownload', 'solidIcon iconassist', '1', NULL, '2023102611', NULL, '0', NULL, 10, NULL, NULL, NULL, '1', 'OrderFileDownload', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1717777455411539970', '策略协商管理', '1687381763082153985', '/safeLeak/OperationCenter/PolicyNegotiatioMag', 'solidIcon iconSwitch', '1', NULL, '20231336', NULL, '0', NULL, 11, NULL, NULL, NULL, '1', 'PolicyNegotiatioMag', 'RouteView');
INSERT INTO `clover_menu` VALUES ('1720006375749890050', '靶标环境管理新', '1539508753722441729', '/safeLeak/TargetEnvMag', 'solidIcon iconbianliangguanlizu', '1', NULL, '202311021713', NULL, '0', NULL, 11, NULL, NULL, NULL, '1', 'TargetEnvMag', 'RouteView');
INSERT INTO `clover_menu` VALUES ('2', '信息化资产管理', '0', '/infoAssets', 'solidIcon iconAssets', '1', '', '1002', '', '1', '', 4, NULL, NULL, '/infoAssets/assetsManage', '1', 'infoAssetsMange', 'RouteView');
INSERT INTO `clover_menu` VALUES ('3', '网络空间测绘', '0', '/networkMapping', 'solidIcon iconinternet', '1', '', '1003', '', '1', '', 5, NULL, NULL, '/fingerprintSummary', '0', 'networkMapping', 'RouteView');
INSERT INTO `clover_menu` VALUES ('8', '统计报表', '0', '/statisticalreport', 'solidIcon icontongji', '1', '', '1008', '', '1', '', 8, NULL, NULL, '/assetLeak/loophole/LoopholesStatistics', '0', 'statisticalReport', 'RouteView');
INSERT INTO `clover_menu` VALUES ('9', '基础信息', '0', '/basic', 'solidIcon iconbasics', '1', '', '1009', '', '1', '', 9, NULL, NULL, '/basic/basicManage', '1', 'basicInfo', 'RouteView');

-- ----------------------------
-- Table structure for clover_menuperm
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_menuperm`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `MENU_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '功能ID',
  `ROLE_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色ID',
  `ITEM_COLLECTION_CODING` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `IS_AUDITOR` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否有权限：0无，1有功能权限无菜单权限，2有功能和菜单权限。当使用树展示表示有此节点权限',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '是否有权限：0无，1有功能权限无菜单权限，2有功能和菜单权限。当使用树展示表示有此节点权限' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_menuperm
-- ----------------------------
INSERT INTO `clover_menuperm` VALUES ('1529761041321992193', '030401', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041330380801', '1460502817902768131', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041338769409', '1460502817902768130', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041342963714', '030301', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041347158017', '1385512296931741697', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041351352322', '1460503024753258497', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041359740930', '1381790891337666562', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041363935234', '0303', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041368129538', '0304', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041376518146', '0202', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041380712450', '1460502659026726913', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041384906754', '0101', '1523588349782855682', 'login', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041389101058', '0200', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041397489666', '100000025', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041401683969', '0201', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041405878274', '1460502373600145409', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041410072578', '1460500534947295234', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041418461185', '1460441510772027394', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041422655490', '1460500916024979457', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041426849794', '1415345088314015746', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041431044097', '1', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041439432706', '1387589520556118017', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041443627009', '2', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041447821314', '3', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041452015617', '1387589000651165697', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041460404225', '020106', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041468792833', '020105', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041472987138', '020104', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1529761041477181441', '020201', '1523588349782855682', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517294608386', '1460501758455132161', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517340745730', '1385512296931741697', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517344940034', '1460508347366977537', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517353328642', '1366572508627365890', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517357522946', '1460507224287555586', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517361717250', '0101', '1523831034514968578', 'login', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517370105858', '0201', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517374300162', '1366567384043515905', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517382688770', '1460501532667359234', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517386883074', '11', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517391077378', '1366575750753054722', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517399465986', '1460500534947295234', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517403660289', '1460501975728467969', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517407854594', '1460441510772027394', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517412048898', '1460504188836196354', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517420437505', '100000054', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517424631809', '1366574697022255105', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517428826114', '1460508508684103681', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517437214721', '1', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517441409025', '100000056', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517445603330', '1387589520556118017', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517449797633', '2', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517458186242', '1460506977029140481', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517462380546', '100000059', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517466574849', '1387589000651165697', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517474963457', '8', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517479157761', '1366575362616356865', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1534455517483352065', '020101', '1523831034514968578', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684295892994', '030302', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684304281601', '030305', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684308475906', '030101', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684312670209', '1385512296931741697', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684316864514', '1460508347366977537', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684321058818', '1381790891337666562', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684325253121', '1460507224287555586', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684333641729', '1366573193192304641', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684337836033', '0200', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684342030338', '1460504859153084417', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684350418945', '0201', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684354613249', '1460507589590462465', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684358807553', '1460501532667359234', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684363001857', '1366567384043515905', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684371390466', '1460501975728467969', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684375584769', '1366573532717019138', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684379779074', '1539509043280412674', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684383973377', '1460508184309215233', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684388167682', '1509000753488506881', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684396556289', '1', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684400750594', '2', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684404944897', '3', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684409139202', '8', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684413333505', '1366573887387365377', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684417527810', '1460503511418351618', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684421722113', '1460501758455132161', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684425916418', '030202', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684434305025', '030201', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684438499329', '1460507782775910402', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684446887938', '1366572508627365890', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684451082241', '1527102860842188801', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684455276545', '0303', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684459470849', '1464058110242795521', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684467859457', '1460506666331877378', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684472053761', '0301', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684480442370', '1463769009220300802', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684484636673', '1460505037994012674', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684488830978', '0302', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684493025282', '0101', '1523588226067664898', 'login', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684501413890', '100000029', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684505608194', '1460504718245441538', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684509802498', '1460500534947295234', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684518191105', '1366575750753054722', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684522385409', '1463769589384818689', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684526579714', '1460441510772027394', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684530774018', '1539508753722441729', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684539162626', '1415345088314015746', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684543356930', '1460505037994012675', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684547551234', '1460507973344112642', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684551745538', '1460504188836196354', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684560134146', '1366574697022255105', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684564328449', '1464057844021932034', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684568522754', '1460508508684103681', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684572717058', '1387589520556118017', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684581105665', '1460506977029140481', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684585299969', '1387589000651165697', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684589494274', '1366575362616356865', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684593688578', '020102', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684597882882', '020101', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1539509684602077185', '1460507424129363969', '1523588226067664898', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840177295361', '1385512296931741697', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840265375745', '1460508347366977537', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840273764354', '0202', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840282152962', '1464058110242795521', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840286347266', '1463769009220300802', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840294735874', '0200', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840303124481', '0101', '1523588193020743681', 'login', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840307318786', '0201', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840311513090', '1460501532667359234', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840315707393', '1460500534947295234', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840319901697', '1463769589384818689', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840324096002', '1460501975728467969', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840328290305', '1460441510772027394', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840332484610', '1539508753722441729', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840336678913', '1460505037994012675', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840340873217', '1460504188836196354', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840349261825', '1509000753488506881', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840353456130', '1', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840357650433', '1464057844021932034', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840361844738', '1460508508684103681', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840366039042', '1387589520556118017', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840370233346', '2', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840378621953', '1387589000651165697', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840382816258', '020202', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840387010562', '020201', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1570709840395399169', '020102', '1523588193020743681', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522616811522', '1460501758455132161', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522621005825', '1385512296931741697', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522629394433', '1460508347366977537', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522633588737', '1366572508627365890', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522637783042', '1460507224287555586', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522646171649', '0101', '1528572107388829697', 'login', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522650365953', '0201', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522654560257', '1460504859153084417', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522662948865', '1460501532667359234', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522667143170', '1366567384043515905', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522671337474', '1460500534947295234', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522780389378', '1366575750753054722', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522788777986', '1460501975728467969', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522792972290', '1460441510772027394', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522801360898', '1460504188836196354', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522805555201', '1366574697022255105', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522809749505', '1460508508684103681', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522818138113', '1', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522822332418', '1387589520556118017', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522826526721', '2', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522834915329', '1460506977029140481', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522839109633', '1387589000651165697', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522843303937', '8', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522847498242', '1366575362616356865', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522855886850', '020101', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1621060522860081153', '1460507424129363969', '1528572107388829697', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151140737025', '1391571658292965378', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151191068674', '1407903732973006850', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151195262978', '030302', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151203651585', '030305', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151207845890', '030301', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151216234498', '1387210645795852289', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151220428802', '0403', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151228817409', '1366573193192304641', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151237206017', '1460504859153084417', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151249788929', '1460507589590462465', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151253983234', '1366653951269433346', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151258177537', '0801', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151262371841', '11', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151270760449', '1348506805768851457', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151274954753', '1401776759951335426', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151279149058', '1460508184309215233', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151283343362', '090203', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151287537665', '090201', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151295926273', '090202', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151300120578', '1509000753488506881', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151304314882', '1', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151308509185', '2', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151312703489', '3', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151316897793', '4', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151321092097', '5', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151329480705', '8', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151333675009', '020202', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151337869314', '9', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151346257922', '020201', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151350452226', '1356186717413769218', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151354646529', '1348507334838358017', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151358840833', '1460501758455132161', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151367229442', '030401', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151371423745', '1386220133894934529', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151375618050', '1460507782775910402', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151379812353', '100000020', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151388200961', '100000021', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151392395266', '0303', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151396589569', '100000022', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151400783874', '0304', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151409172481', '0301', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151413366785', '0302', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151421755393', '100000025', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151430144002', '100000026', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151434338306', '100000028', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151442726913', '100000029', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151446921218', '1460504718245441538', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151455309825', '1356810034164334594', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151463698434', '1460500534947295234', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151467892737', '1366575750753054722', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151472087041', '1463769589384818689', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151476281346', '090101', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151484669953', '1539508753722441729', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151488864258', '1356187234873442305', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151493058562', '090102', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151501447170', '1464057844021932034', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151505641473', '1460508508684103681', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151509835778', '1401777142929039361', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151514030082', '020106', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151522418690', '020105', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151526612994', '020104', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151530807297', '100000019', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151535001602', '020103', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151543390209', '1356185649820794881', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151547584513', '020102', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151551778818', '020101', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151555973122', '1460502817902768131', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151564361730', '1460502817902768130', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151568556034', '030101', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151572750338', '1387211255207251969', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151576944642', '1385512296931741697', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151585333250', '1460508347366977537', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151589527554', '100000040', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151593721858', '1381790891337666562', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151597916162', '100000044', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151602110466', '0202', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151610499074', '1460507224287555586', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151614693378', '0200', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151618887681', '100000047', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151627276289', '0201', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151631470594', '100000048', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151635664898', '1460502373600145409', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151639859202', '1460501532667359234', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151648247809', '1366567384043515905', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151652442113', '050104', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151694385153', '050102', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151702773761', '050103', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151711162369', '1460501975728467969', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151715356674', '1650422780413046785', '1523588009213759489', 'scan_task_qt', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151723745281', '1366573532717019138', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151727939586', '1539509043280412674', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151736328194', '1460500916024979457', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151740522497', '100000033', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151748911105', '100000034', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151753105409', '100000035', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151757299714', '100000036', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151765688321', '1356185965735772162', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151769882625', '100000038', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151774076929', '100000039', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151778271233', '1386221071414153217', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151782465538', '1366573887387365377', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151790854145', '1508980547038916610', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151795048449', '1409402628857491457', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151799242754', '1460503511418351618', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151803437057', '030202', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151807631362', '030201', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151811825665', '100000060', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151820214274', '100000061', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151824408578', '1460503024753258497', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151828602881', '1366572508627365890', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151832797185', '100000063', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151841185794', '100000064', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151845380097', '1464058110242795521', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151849574402', '1460506666331877378', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151857963009', '1460505037994012673', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151862157314', '1460502659026726913', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151866351618', '1463769009220300802', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151870545922', '1460505037994012674', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151874740226', '0101', '1523588009213759489', 'login', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151878934529', '0903', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151887323137', '0901', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151891517442', '0902', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151895711745', '1356181773235322881', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151904100353', '1447761225718784001', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151908294657', '1460441510772027394', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151916683266', '1415345088314015746', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151925071873', '1460505037994012675', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151933460482', '100000050', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151941849089', '090302', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151946043393', '1460507973344112642', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151950237697', '1460504188836196354', '1523588009213759489', 'scan_task_qt,vul_sys_scan_task_lvmeng,scan_task_pwd,scan_task_baseline,vul_sys_scan_task_approva_vault,vul_sys_scan_task_delete,vul_sys_scan_task_add,', '1');
INSERT INTO `clover_menuperm` VALUES ('1682213151958626306', '090301', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151962820609', '1366574697022255105', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151967014913', '100000054', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151975403521', '1356186299912749057', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151979597825', '100000055', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151983792129', '1460506977029140481', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151987986433', '1356162870350249985', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213151996375042', '1387589520556118017', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152000569346', '100000056', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152004763650', '100000057', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152013152258', '100000058', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152017346561', '100000059', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152025735169', '1356186990043529218', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152029929474', '1387589000651165697', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152038318081', '1366575362616356865', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1682213152042512386', '1460507424129363969', '1523588009213759489', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361344548865', '1460503511418351618', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361352937473', '1460501758455132161', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361357131777', '1644160862379569154', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361382297601', '1385512296931741697', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361386491905', '1460508347366977537', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361394880513', '1366572508627365890', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361457795074', '1527102860842188801', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361466183682', '1460506666331877378', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361470377985', '1460507224287555586', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361478766593', '1366573193192304641', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361491349506', '1460505037994012674', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361495543809', '0200', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361545875457', '0101', '1523588288348884994', 'login', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361554264065', '1460504859153084417', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361558458369', '0201', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361562652673', '1460504718245441538', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361571041281', '1366567384043515905', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361575235586', '1460501532667359234', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361579429890', '1610156254263189506', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361583624194', '1460500534947295234', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361587818498', '1460501975728467969', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361596207106', '1543797353188360193', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361604595713', '1460441510772027394', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361608790018', '1539508753722441729', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361612984322', '1415345088314015746', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361621372929', '1460504188836196354', '1523588288348884994', 'vul_sys_scan_task_add,vul_sys_scan_task_delete,', '1');
INSERT INTO `clover_menuperm` VALUES ('1685835361625567234', '1610155954680832001', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361629761538', '1', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361633955842', '1460508508684103681', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361642344450', '2', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361646538753', '1460506977029140481', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361654927362', '1387589520556118017', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361659121666', '1387589000651165697', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361667510273', '8', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361671704577', '020102', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361680093186', '020101', '1523588288348884994', '', '2');
INSERT INTO `clover_menuperm` VALUES ('1685835361684287489', '1460507424129363969', '1523588288348884994', '', '2');

-- ----------------------------
-- Table structure for clover_org
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_org`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '组织机构名称',
  `PARENT_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '上级组织机构ID',
  `DUTY_USER` varchar(1000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `CHILDROOT_EXIST` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '1' COMMENT '是否存在子节点：0无，1有',
  `TREE_PATH` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '路径信息，采用/ID/ID',
  `CREATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  `ORG_SOURCE` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '来源' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_org
-- ----------------------------
INSERT INTO `clover_org` VALUES ('1', '中国移动', '0', 'admin', '1', NULL, 'admin', '2021-03-18 14:11:16', 'admin', '2023-08-03 16:15:13', 30, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for clover_resrc
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_resrc`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源组名',
  `PARENT_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '父资源组ID',
  `REMARK` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述信息',
  `CREATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `TREE_PATH` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '路径信息，采用/ID/ID',
  `UUID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'UUID',
  `CHILDNODE_EXIST` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '是否存在子节点：0无，1有',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `ROOT_GROUP_ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '二级机构组织ID',
  `PARENT_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '父资源组名',
  `TYPE` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源组类型',
  `RESRC_SYSTEM` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源系统(渉敏的属性)',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  `BUSINESS_SYSTEM` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '所属业务系统',
  `RESRC_SOURCE` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '来源',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '来源' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_resrc
-- ----------------------------
INSERT INTO `clover_resrc` VALUES ('1', '中国移动通信集团吉林有限公司', '0', NULL, 'admin', '2023-08-03 15:07:45', 'admin', '2023-08-03 15:08:02', '/0/', NULL, '1', 13, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '4A');

-- ----------------------------
-- Table structure for clover_resrc_group
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_resrc_group`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `GROUP_NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `GROUP_LEVEL` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '等级',
  `RESRC_GROUPS` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源组集合',
  `CREATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `REMARK` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述信息',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`ID`, `GROUP_NAME`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '资源组分类定级' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_resrc_group
-- ----------------------------
INSERT INTO `clover_resrc_group` VALUES ('1578645461847928834', '定级', '1级', '1552197321255170049', 'admin', '2022-10-08 15:16:23', 'admin', '2022-10-10 13:48:13', NULL, 1);

-- ----------------------------
-- Table structure for clover_role
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_role`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色名称',
  `CREATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `REMARK` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '描述信息',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  `ROLE_TYPE` varchar(512) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色类型',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '角色类型' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_role
-- ----------------------------
INSERT INTO `clover_role` VALUES ('1523588009213759489', '超级管理员', 'admin', '2022-05-09 16:57:43', 'admin', '2023-07-21 10:17:24', '系统全部权限', 1, NULL, NULL, NULL);
INSERT INTO `clover_role` VALUES ('1523588193020743681', '审核员', 'admin', '2022-05-09 16:58:27', 'admin', '2022-09-16 17:43:03', '负责系统中所有业务工作流中的授权 审批环节', 1, NULL, NULL, NULL);
INSERT INTO `clover_role` VALUES ('1523588226067664898', '技术员', 'admin', '2022-05-09 16:58:35', 'admin', '2022-06-22 15:24:46', '负责系统中所有业务工作流中的技术 评估环节', 1, NULL, NULL, NULL);
INSERT INTO `clover_role` VALUES ('1523588288348884994', '检查员', 'admin', '2022-05-09 16:58:50', 'admin', '2023-07-31 10:10:46', '负责系统中各复核类业务工作流中的 操作执行环节', 1, NULL, NULL, NULL);
INSERT INTO `clover_role` VALUES ('1523588349782855682', '系统管理员', 'admin', '2022-05-09 16:59:04', 'admin', '2022-05-26 17:47:08', '负责系统中各类常规业务工作流中的 操作执行环节', 1, NULL, NULL, NULL);
INSERT INTO `clover_role` VALUES ('1523831034514968578', '授权用户', 'admin', '2022-05-10 09:03:25', 'admin', '2022-06-08 16:41:19', '负责授权用户基本业务环节', 1, NULL, NULL, NULL);
INSERT INTO `clover_role` VALUES ('1528572107388829697', '三同步授权用户', 'admin', '2022-05-23 11:02:45', 'admin', '2023-02-02 16:18:41', '负责三同步建设厂商付费扫描', 1, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for clover_signin_lockinfo
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_signin_lockinfo`  (
  `TYPE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '锁定类型',
  `VALUE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '锁定值',
  `DATE` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '锁定时间'
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户登录锁定信息表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for clover_signin_lockpolicy
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_signin_lockpolicy`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `IS_ENABLED` decimal(20, 0) NOT NULL COMMENT '是否启用 0禁用 1启用',
  `LOCK_THRESHOLD` decimal(20, 0) NOT NULL COMMENT '锁定阈值',
  `LOCK_MINUTE` decimal(20, 0) NOT NULL COMMENT '锁定时长(单位：分钟)',
  `IS_AUTO_UNLOCK` decimal(20, 0) NULL DEFAULT NULL COMMENT '是否自动解锁 0手动 1自动',
  `IS_LOCK_SOURCE_IP` decimal(20, 0) NULL DEFAULT NULL COMMENT '是否锁定源IP 0不锁定 1锁定',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户登录锁定策略表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for clover_signin_policy
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_signin_policy`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `IS_ENABLED` decimal(20, 0) NOT NULL COMMENT '是否启用 0禁用 1启用',
  `POLICY_TYPE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '策略类型()',
  `POLICY_DIRATION` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '策略方向（白名单:permit，黑名单:deny）',
  `POLICY_VALUE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '策略值',
  `CREATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '用户登录策略表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for clover_sms
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_sms`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模版名称',
  `CODE` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模版编码',
  `TYPE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模版类型',
  `SOURCE` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模块来源',
  `CONTENT` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '模块模版内容',
  `CREATE_USER` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '短信消息模板表' ROW_FORMAT = Compact;

-- ----------------------------
-- Table structure for clover_user
-- ----------------------------

CREATE TABLE IF NOT EXISTS `clover_user`  (
  `ID` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `NAME` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '人员姓名',
  `LOGIN_NAME` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '登录账号',
  `LOGIN_PASSWORD` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '登录密码',
  `ACCOUNT` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '4A主帐号',
  `TYPE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '人员类型',
  `ORG` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '所属组织ID',
  `POSITION` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '职位',
  `TEL` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `MAIL` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `IS_ADMIN` decimal(10, 0) NULL DEFAULT NULL COMMENT '是否管理员 0普通用户 1管理',
  `CREATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `CREATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '创建时间',
  `UPDATE_USER` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '修改人',
  `UPDATE_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '修改时间',
  `DATA_VERSION` decimal(20, 0) NULL DEFAULT NULL COMMENT '乐观锁版本号',
  `LOGIN_FAILURES` decimal(20, 0) NULL DEFAULT NULL COMMENT '登录失败次数',
  `ALLOW_LOGIN_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '允许登录时间',
  `SUPER_AUDIT_FLAG` decimal(20, 0) NULL DEFAULT NULL COMMENT '是否审计管理员 0普通用户 1管理',
  `LOCATION` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '人员所属地市',
  `PROVINCE_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '省份编码',
  `RESOURCE_POOL_CODE` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '资源池编码',
  `CARD_NUMBER` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `LAST_LOGIN_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '上次登录时间',
  `UPDATE_PWD_TIME` timestamp(0) NULL DEFAULT NULL COMMENT '上次修改密码时间',
  `IS_OPEN_SAFE` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '任务扫描是否开启金库(1:是,0:否)',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '任务扫描是否开启金库(1:是,0:否)' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of clover_user
-- ----------------------------
INSERT INTO `clover_user` VALUES ('1000', '管理员', 'admin', 'L2xhamRLSlZyalFZOUViVDc1T1pyZz09', 'admin', '1', '1', NULL, '15701987865', NULL, 1, NULL, '2020-05-06 00:00:00', NULL, '2023-11-08 19:35:45', NULL, NULL, NULL, 1, '66,黑龙江省', NULL, NULL, NULL, '2023-11-08 19:35:45', '2023-08-03 16:25:23', NULL);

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
INSERT INTO `databasechangelog` VALUES ('2020-11-10-clover_client_auth_config', 'botany', 'clover_client_auth_config.groovy', '2020-11-24 10:26:18', 32, 'EXECUTED', '8:ded53dd051679b27602e59a7190ec4df', 'createTable tableName=clover_client_auth_config', '', NULL, '3.8.9', NULL, NULL, '6184700900');
INSERT INTO `databasechangelog` VALUES ('2020-04-08-clover_client_auth_info', 'botany', 'clover_client_auth_info.groovy', '2020-11-24 10:26:18', 33, 'EXECUTED', '8:b8e2ab285605e979133e5924fb2bfc92', 'createTable tableName=clover_client_auth_info', '', NULL, '3.8.9', NULL, NULL, '6184702102');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_dataperm', 'botany', 'clover_dataperm.groovy', '2020-11-24 10:26:19', 34, 'EXECUTED', '8:084ce06bf9eaea6ac78751c967dacf82', 'createTable tableName=CLOVER_DATAPERM', '', NULL, '3.8.9', NULL, NULL, '6184702437');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_dictionary', 'botany', 'clover_dictionary.groovy', '2020-11-24 10:26:19', 35, 'EXECUTED', '8:ef3f2f58a886fdbdea8c461d5f2355e7', 'createTable tableName=CLOVER_DICTIONARY', '', NULL, '3.8.9', NULL, NULL, '6184702739');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_dictionary_type', 'botany', 'clover_dictionary_type.groovy', '2020-11-24 10:26:19', 36, 'EXECUTED', '8:1ca9da143f392992c6c1819624eb75e5', 'createTable tableName=CLOVER_DICTIONARY_TYPE', '', NULL, '3.8.9', NULL, NULL, '6184703051');
INSERT INTO `databasechangelog` VALUES ('2020-05-22-clover_group', 'botany', 'clover_group.groovy', '2020-11-24 10:26:20', 37, 'EXECUTED', '8:8f2c7675f27ac344257fa3d1acf7fe20', 'createTable tableName=CLOVER_GROUP', '', NULL, '3.8.9', NULL, NULL, '6184703304');
INSERT INTO `databasechangelog` VALUES ('2020-05-22-clover_group_rela', 'botany', 'clover_group_rela.groovy', '2020-11-24 10:26:20', 38, 'EXECUTED', '8:0aa4736540f5fa122ba81bdc9d2cc7c4', 'createTable tableName=CLOVER_GROUP_RELA', '', NULL, '3.8.9', NULL, NULL, '6184704011');
INSERT INTO `databasechangelog` VALUES ('2020-05-22-clover_group_role_rela', 'botany', 'clover_group_role_rela.groovy', '2020-11-24 10:26:21', 39, 'EXECUTED', '8:99bf37950c3f7f0ff2e1aeeb867dc5e1', 'createTable tableName=CLOVER_GROUP_ROLE_RELA', '', NULL, '3.8.9', NULL, NULL, '6184704353');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_item', 'botany', 'clover_item.groovy', '2020-11-24 10:26:21', 40, 'EXECUTED', '8:26d5b641873dae93c6153e0fa53eb54f', 'createTable tableName=CLOVER_ITEM', '', NULL, '3.8.9', NULL, NULL, '6184704707');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_log', 'botany', 'clover_log.groovy', '2020-11-24 10:26:21', 41, 'EXECUTED', '8:84cde503df2ace81b78997d120203688', 'createTable tableName=CLOVER_LOG', '', NULL, '3.8.9', NULL, NULL, '6184705014');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_menu', 'botany', 'clover_menu.groovy', '2020-11-24 10:26:22', 42, 'EXECUTED', '8:c0e85e358dd22be663b260867f1592e2', 'createTable tableName=CLOVER_MENU', '', NULL, '3.8.9', NULL, NULL, '6184705356');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_menuperm', 'botany', 'clover_menuperm.groovy', '2020-11-24 10:26:22', 43, 'EXECUTED', '8:0340ba2e41177932d6cc7bb6b520742d', 'createTable tableName=CLOVER_MENUPERM', '', NULL, '3.8.9', NULL, NULL, '6184705747');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_org', 'botany', 'clover_org.groovy', '2020-11-24 10:26:23', 44, 'EXECUTED', '8:248ad07415533978b8520f9f4b5734ce', 'createTable tableName=CLOVER_ORG', '', NULL, '3.8.9', NULL, NULL, '6184706119');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_resrc', 'botany', 'clover_resrc.groovy', '2020-11-24 10:26:23', 45, 'EXECUTED', '8:cf0270fabbe262bf5599bb9c4b0e937d', 'createTable tableName=CLOVER_RESRC', '', NULL, '3.8.9', NULL, NULL, '6184706437');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_role', 'botany', 'clover_role.groovy', '2020-11-24 10:26:23', 46, 'EXECUTED', '8:39007e7a79d6c59c09ef46a83fc1eda4', 'createTable tableName=CLOVER_ROLE', '', NULL, '3.8.9', NULL, NULL, '6184706903');
INSERT INTO `databasechangelog` VALUES ('2020-06-05-clover_signin_lockinfo', 'botany', 'clover_signin_lockinfo.groovy', '2020-11-24 10:26:24', 47, 'EXECUTED', '8:0d42e882515ce4ff9b9590985e154440', 'createTable tableName=CLOVER_SIGNIN_LOCKINFO', '', NULL, '3.8.9', NULL, NULL, '6184707187');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_signin_lockpolicy', 'botany', 'clover_signin_lockpolicy.groovy', '2020-11-24 10:26:24', 48, 'EXECUTED', '8:566e0e3b3684bd7e2d255986f838aba0', 'createTable tableName=CLOVER_SIGNIN_LOCKPOLICY', '', NULL, '3.8.9', NULL, NULL, '6184707506');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_sms', 'botany', 'clover_sms.groovy', '2020-11-24 10:26:24', 49, 'EXECUTED', '8:90c090e35acbbd0f1c4293e73c56522d', 'createTable tableName=CLOVER_SMS', '', NULL, '3.8.9', NULL, NULL, '6184707866');
INSERT INTO `databasechangelog` VALUES ('2020-05-20-clover_user', 'botany', 'clover_user.groovy', '2020-11-24 10:26:25', 50, 'EXECUTED', '8:bde13b0d1ccb8929ab5b272846cb7865', 'createTable tableName=CLOVER_USER', '', NULL, '3.8.9', NULL, NULL, '6184708234');
INSERT INTO `databasechangelog` VALUES ('2021-03-18-clover_menuperm', 'botany', 'clover_menuperm.groovy', '2021-03-25 09:26:33', 51, 'EXECUTED', '8:b62e999f07b3507df1e01c69dac69797', 'addColumn tableName=CLOVER_MENUPERM', '', NULL, '3.8.9', NULL, NULL, '6664393487');
INSERT INTO `databasechangelog` VALUES ('2021-04-07-clover_menuperm', 'botany', 'clover_menuperm.groovy', '2021-05-06 08:17:30', 52, 'EXECUTED', '8:af8c4ae3cf4d028fe3a47b39c8c565ad', 'sql', '', NULL, '3.8.9', NULL, NULL, '0289012964');
INSERT INTO `databasechangelog` VALUES ('2021-04-30-clover_role', 'botany', 'clover_role.groovy', '2021-05-06 08:17:31', 53, 'EXECUTED', '8:8910090a4d6913d651ba4325bc038957', 'addColumn tableName=CLOVER_ROLE', '', NULL, '3.8.9', NULL, NULL, '0289014055');
INSERT INTO `databasechangelog` VALUES ('2022-03-29-clover_resrc', 'botany', 'clover_resrc.groovy', '2022-05-12 06:34:47', 54, 'EXECUTED', NULL, 'addColumn tableName=CLOVER_RESRC', '', NULL, '3.8.9', NULL, NULL, '2337303064');
INSERT INTO `databasechangelog` VALUES ('2021-11-30-clover_signin_policy', 'botany', 'clover_signin_policy.groovy', '2022-05-12 06:34:49', 55, 'EXECUTED', '8:a72409485545234117513fad92521734', 'createTable tableName=CLOVER_SIGNIN_POLICY', '', NULL, '3.8.9', NULL, NULL, '2337305686');
INSERT INTO `databasechangelog` VALUES ('2021-11-11-clover_user', 'botany', 'clover_user.groovy', '2022-05-12 06:34:50', 56, 'EXECUTED', '8:caf53fa4557196ebe2447aca17b1c8f1', 'addColumn tableName=CLOVER_USER', '', NULL, '3.8.9', NULL, NULL, '2337306861');
INSERT INTO `databasechangelog` VALUES ('2021-12-30-clover_user', 'botany', 'clover_user.groovy', '2022-05-12 06:34:51', 57, 'EXECUTED', NULL, 'addColumn tableName=CLOVER_USER', '', NULL, '3.8.9', NULL, NULL, '2337306861');
INSERT INTO `databasechangelog` VALUES ('2022-7-8-clover_log', 'botany', 'clover_log.groovy', '2022-08-11 09:38:56', 58, 'EXECUTED', NULL, 'renameColumn newColumnName=OBJ_ID, oldColumnName=OBJ_ID, tableName=CLOVER_LOG', '', NULL, '3.8.9', NULL, NULL, '0210731567');
INSERT INTO `databasechangelog` VALUES ('2022-6-13-clover_user', 'botany', 'clover_user.groovy', '2022-08-11 09:38:58', 59, 'EXECUTED', NULL, 'renameColumn newColumnName=TEL, oldColumnName=TEL, tableName=CLOVER_USER; renameColumn newColumnName=CARD_NUMBER, oldColumnName=CARD_NUMBER, tableName=CLOVER_USER', '', NULL, '3.8.9', NULL, NULL, '0210738554');
INSERT INTO `databasechangelog` VALUES ('2022-9-15-clover_org', 'botany', 'clover_org.groovy', '2022-09-19 07:38:09', 60, 'EXECUTED', NULL, 'modifyDataType columnName=DUTY_USER, tableName=CLOVER_ORG', '', NULL, '3.8.9', NULL, NULL, '3573088755');
INSERT INTO `databasechangelog` VALUES ('2022-09-16-clover_resrc_group', 'botany', 'clover_resrc_group.groovy', '2022-09-19 07:38:09', 61, 'EXECUTED', NULL, 'createTable tableName=CLOVER_RESRC_GROUP', '', NULL, '3.8.9', NULL, NULL, '3573089479');
INSERT INTO `databasechangelog` VALUES ('2022-10-09-clover_user', 'botany', 'clover_user.groovy', '2022-10-09 01:46:26', 62, 'EXECUTED', NULL, 'addColumn tableName=CLOVER_USER', '', NULL, '3.8.9', NULL, NULL, '5279986152');
INSERT INTO `databasechangelog` VALUES ('2022-10-21-clover_dictionary', 'botany', 'clover_dictionary.groovy', '2023-04-11 08:31:31', 63, 'EXECUTED', NULL, 'addColumn tableName=CLOVER_DICTIONARY', '', NULL, '3.8.9', NULL, NULL, '1201889427');
INSERT INTO `databasechangelog` VALUES ('2022-10-21-clover_org', 'botany', 'clover_org.groovy', '2023-04-11 08:31:38', 64, 'EXECUTED', NULL, 'addColumn tableName=CLOVER_ORG', '', NULL, '3.8.9', NULL, NULL, '1201892391');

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
-- Records of databasechangeloglock
-- ----------------------------
INSERT INTO `databasechangeloglock` VALUES (1, b'0', NULL, NULL);

SET FOREIGN_KEY_CHECKS = 1;
