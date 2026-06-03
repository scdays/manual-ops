/*
 Navicat Premium Data Transfer

 Source Server         : 172.16.4.108
 Source Server Type    : MySQL
 Source Server Version : 80018
 Source Host           : 172.16.4.108:3306
 Source Schema         : asset_brain

 Target Server Type    : MySQL
 Target Server Version : 80018
 File Encoding         : 65001

 Date: 21/06/2022 10:13:36
*/
CREATE DATABASE IF NOT EXISTS `asset_brain`			 default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE asset_brain;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for brain_item
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_item`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级ID',
  `item_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `item_code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `system_sn` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `remarks` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `item_index` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型索引',
  `data_format` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型 LIST: 列表、FORM: 表单',
  `item_status` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `metadata` tinyint(4) NULL DEFAULT NULL COMMENT '元数据',
  `icon` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标地址',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `sequence` int(11) NULL DEFAULT NULL COMMENT '排序序列',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10062 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '排序序列' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of brain_item
-- ----------------------------
INSERT INTO `brain_item` VALUES (1, 0, '系统信息', 'system_info', 'brain', NULL, NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:52', 'admin', '2021-03-28 01:59:52', '-1', NULL);
INSERT INTO `brain_item` VALUES (2, 0, '应用信息', 'app_info', 'brain', NULL, NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:52', 'admin', '2021-04-08 15:35:50', '-1', NULL);
INSERT INTO `brain_item` VALUES (3, 0, '网络信息', 'network_info', 'brain', NULL, NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2021-03-28 01:59:53', '-1', NULL);
INSERT INTO `brain_item` VALUES (4, 0, '用户信息', 'user_info', 'brain', NULL, NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-08 15:36:03', 'admin', '2021-04-08 15:36:03', '-1', NULL);
INSERT INTO `brain_item` VALUES (5, 0, '数通策略信息', 'data_communication_equipment', 'brain', NULL, NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2022-02-24 09:51:01', 'admin', '2022-02-24 09:51:25', '-1', NULL);
INSERT INTO `brain_item` VALUES (101, 1, '主板序列号', 'mainboard', 'brain', '主板序列号', 'storage_brain_mainboard', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2022-03-11 17:56:10', '-1', NULL);
INSERT INTO `brain_item` VALUES (102, 1, '操作系统版本', 'operating_system_version', 'brain', '操作系统版本', 'storage_brain_operating_system_version', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2021-03-28 01:59:53', '-1', NULL);
INSERT INTO `brain_item` VALUES (103, 1, '操作系统名称', 'operating_system_name', 'brain', '操作系统名称', 'storage_brain_operating_system_name', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2022-03-11 17:58:15', '-1', NULL);
INSERT INTO `brain_item` VALUES (104, 1, '内核版本', 'core_version', 'brain', '内核版本', 'storage_brain_core_version', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2021-03-28 01:59:53', '-1', NULL);
INSERT INTO `brain_item` VALUES (105, 1, '主机名称', 'hostname', 'brain', '主机名称', 'storage_brain_hostname', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2021-03-28 01:59:53', '-1', NULL);
INSERT INTO `brain_item` VALUES (107, 1, '启动项信息', 'start_item', 'brain', '启动项信息', 'storage_brain_start_item', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:54', 'admin', '2021-03-28 01:59:54', '-1', NULL);
INSERT INTO `brain_item` VALUES (201, 2, '开放端口', 'port', 'brain', '开放端口', 'storage_brain_port', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:54', 'admin', '2021-03-28 01:59:54', '-1', NULL);
INSERT INTO `brain_item` VALUES (203, 2, '进程信息', 'process', 'brain', '进程信息', 'storage_brain_process', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:54', 'admin', '2021-03-28 01:59:54', '-1', NULL);
INSERT INTO `brain_item` VALUES (302, 3, '路由表', 'routing_table', 'brain', '路由表信息', 'storage_brain_routing_table', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-08 14:35:16', 'admin', '2021-04-08 06:35:36', '-1', NULL);
INSERT INTO `brain_item` VALUES (401, 4, '账号信息', 'account', 'brain', '账号信息', 'storage_brain_account', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2021-03-28 01:59:53', '-1', NULL);
INSERT INTO `brain_item` VALUES (402, 4, '用户组', 'user_group', 'brain', '用户组', 'storage_brain_user_group', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-08 14:32:40', 'admin', '2021-04-08 06:33:01', '-1', NULL);
INSERT INTO `brain_item` VALUES (10001, 3, 'ARP', 'explore', 'detection', 'ARP', 'storage_brain_explore', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-03-28 01:59:53', 'admin', '2021-03-28 01:59:53', '-1', NULL);
INSERT INTO `brain_item` VALUES (10007, 1, '登录日志', 'last_log', 'brain', '登录日志', 'storage_brain_last_log', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-08 15:44:25', 'admin', '2021-04-08 07:44:45', '-1', NULL);
INSERT INTO `brain_item` VALUES (10008, 1, '操作历史', 'history', 'brain', '操作历史', 'storage_brain_history', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-09 10:53:30', 'admin', '2021-04-09 02:53:51', '-1', NULL);
INSERT INTO `brain_item` VALUES (10009, 2, 'UNIX域套接字', 'uds', 'brain', 'UNIX域socket实现本地进程间通信', 'storage_brain_uds', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-09 11:02:41', 'admin', '2021-04-09 03:03:01', '-1', NULL);
INSERT INTO `brain_item` VALUES (10010, 0, '网络链路', 'net_link_info', 'brain', '网络层、链路层协议相关', NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-16 10:59:34', 'admin', '2021-04-16 11:09:02', '-1', NULL);
INSERT INTO `brain_item` VALUES (10011, 10010, '网卡信息', 'link', 'brain', '网卡物理地址', 'storage_brain_link', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-16 11:01:47', 'admin', '2021-04-16 03:02:12', '-1', NULL);
INSERT INTO `brain_item` VALUES (10012, 3, 'IPv4地址', 'inet_address_iv', 'brain', '网卡配置的IPv4地址', 'storage_brain_inet_address_iv', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-16 11:10:56', 'admin', '2021-04-16 03:11:21', '-1', NULL);
INSERT INTO `brain_item` VALUES (10013, 3, 'IPv6地址', 'inet_address_vi', 'brain', '网卡配置的IPv6地址', 'storage_brain_inet_address_vi', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-16 11:11:13', 'admin', '2021-04-16 03:11:38', '-1', NULL);
INSERT INTO `brain_item` VALUES (10014, 2, '系统服务', 'system_service', 'brain', '系统服务信息', 'storage_brain_system_service', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-16 15:58:34', 'admin', '2021-04-16 07:58:59', '-1', NULL);
INSERT INTO `brain_item` VALUES (10015, 2, '应用服务', 'app_service', 'brain', '应用服务信息', 'storage_brain_app_service', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-04-16 15:58:51', 'admin', '2021-04-16 07:59:16', '-1', NULL);
INSERT INTO `brain_item` VALUES (10017, 4, '账号安全检测', 'account_security_detection', 'brain', '账号安全检测', 'storage_brain_account_security_detection', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-18 16:49:58', 'admin', '2021-05-18 08:50:41', '-1', NULL);
INSERT INTO `brain_item` VALUES (10018, 0, '文件信息', 'file_info', 'brain', '文件信息', NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-19 14:15:40', 'admin', '2021-05-26 14:26:28', '-1', NULL);
INSERT INTO `brain_item` VALUES (10019, 10018, '文件列表', 'file_list', 'brain', '文件列表', 'storage_brain_file_list', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-19 14:15:54', 'admin', '2021-05-19 06:16:37', '-1', NULL);
INSERT INTO `brain_item` VALUES (10020, 10018, '别名信息', 'alias', 'brain', '别名信息', 'storage_brain_alias', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10021, 0, '性能监控', 'performance', 'brain', '性能监控', NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10022, 10021, 'CPU信息', 'cpu_monitoring', 'brain', 'CPU信息', 'storage_brain_cpu_monitoring', NULL, '1', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10023, 10021, '内存信息', 'memory_monitoring', 'brain', '内存信息', 'storage_brain_memory_monitoring', NULL, '1', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10024, 10021, '硬盘信息', 'hard_disk_monitoring', 'brain', '硬盘信息', 'storage_brain_hard_disk_monitoring', NULL, '1', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10025, 3, '网卡流量', 'net_traffic_monitoring', 'brain', '网卡流量', 'storage_brain_net_traffic_monitoring', NULL, '1', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10026, 0, '配置安全', 'configure_security', 'brain', '配置安全', NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10027, 10026, 'DNS配置', 'dns_configure', 'brain', 'DNS配置', 'storage_brain_dns_configure', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10028, 10026, 'HOSTS配置', 'hosts_configure', 'brain', 'HOSTS配置', 'storage_brain_hosts_configure', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10029, 10026, '防火墙配置', 'firewall_configure', 'brain', '防火墙配置', 'storage_brain_firewall_configure', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-05-26 14:36:43', 'admin', '2021-05-26 06:37:30', '-1', NULL);
INSERT INTO `brain_item` VALUES (10030, 0, '资产信息', 'asset_info', 'brain', '资产信息专用(不支持采集)', NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-07-27 10:34:56', 'admin', '2021-07-27 10:36:15', '-1', NULL);
INSERT INTO `brain_item` VALUES (10031, 10030, '安全策略管理', 'security_policy', 'brain', '安全策略管理', 'storage_brain_security_policy', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-07-27 10:36:24', 'admin', '2021-07-27 02:36:21', '-1', NULL);
INSERT INTO `brain_item` VALUES (10041, 10018, '大文件列表', 'bigfile_list', 'brain', '大文件列表', 'storage_brain_bigfile_list', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-09-15 13:56:54', 'admin', '2021-09-15 05:57:14', '-1', NULL);
INSERT INTO `brain_item` VALUES (10044, 0, '系统状态监控', 'system_status_monitor', 'brain', '系统状态监控', NULL, NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-11-05 15:28:31', 'admin', '2021-11-05 15:28:31', '-1', NULL);
INSERT INTO `brain_item` VALUES (10045, 10044, '系统正常运行时间', 'system_uptime', 'brain', '系统正常运行时间', 'storage_brain_system_uptime', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-11-05 15:28:49', 'admin', '2021-11-05 07:29:37', '-1', NULL);
INSERT INTO `brain_item` VALUES (10046, 10044, '进程运行情况', 'progress_aspect', 'brain', '进程运行情况', 'storage_brain_progress_aspect', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-11-05 15:29:20', 'admin', '2021-11-05 07:30:08', '-1', NULL);
INSERT INTO `brain_item` VALUES (10047, 10044, 'CPU使用率', 'cup_usage', 'brain', 'CPU使用率', 'storage_brain_cup_usage', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-11-05 15:29:47', 'admin', '2021-11-05 07:30:36', '-1', NULL);
INSERT INTO `brain_item` VALUES (10048, 10044, '内存使用率', 'memory_usage', 'brain', '内存使用率', 'storage_brain_memory_usage', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-11-05 15:30:12', 'admin', '2021-11-05 07:31:00', '-1', NULL);
INSERT INTO `brain_item` VALUES (10049, 10044, '交换区使用率', 'swap_usage', 'brain', '交换区使用率', 'storage_brain_swap_usage', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2021-11-05 15:30:36', 'admin', '2021-11-05 07:31:24', '-1', NULL);
INSERT INTO `brain_item` VALUES (10058, 5, '数通设备ACL策略信息', 'dce_security_acl', 'brain', 'ACL（Access Control List）是一个常用的用于流量匹配的工具，它可以从 MAC 地址、\nIP 地址、协议、时间段等多个维度来对流量进行定义', 'storage_brain_dce_security_acl', NULL, '0', 1, 'icon iconfont iconapp', 'admin', '2022-02-24 10:01:44', 'admin', '2022-02-24 10:06:31', '-1', NULL);
INSERT INTO `brain_item` VALUES (10059, 5, '数通设备域间策略信息', 'dce_security_ipf', 'brain', '只有当不同安全区域之间发生数据流动时，才会触发安全检查。所以如果想对跨安全区\n域的流量进行控制，需要进入安全域间并应用各种安全策略', 'storage_brain_dce_security_ipf', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2022-02-24 10:02:50', 'admin', '2022-03-11 15:00:37', '-1', NULL);
INSERT INTO `brain_item` VALUES (10060, 5, '数通设备最新配置信息', 'dce_latest_configuration', 'brain', '获取数通设备中所有配置信息的汇总', 'storage_brain_dce_latest_configuration', NULL, '0', 1, 'icon iconfont iconhost', 'admin', '2022-02-24 10:04:00', 'admin', '2022-02-24 10:09:37', '-1', NULL);
INSERT INTO `brain_item` VALUES (10061, 5, '数通设备安全区域', 'dce_security_zone', 'brain', '在防火墙中引入“安全区域”的概念是为了对流量来源进行安全等级的划分，以判断何\n时对流量进行检测。通常情况下，相同安全区域中的流量流动是不需要检测的，而跨安\n全区域的流量由于存在安全风险，是需要受到防火墙控制的。', 'storage_brain_dce_security_zone', NULL, '1', 1, 'icon iconfont iconhost', 'admin', '2022-02-24 10:04:59', 'admin', '2022-02-24 10:10:36', '-1', NULL);

-- ----------------------------
-- Table structure for brain_labor_piece
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_labor_piece`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `labor_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行实例ID',
  `asset_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备ID',
  `asset_ip` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备IP',
  `status` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行状态(原子)',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '操作人' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for brain_rela_item_asset_type
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_rela_item_asset_type`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '指纹类型id',
  `item_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指纹类型编码',
  `asset_type_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备类型标识: id/code',
  `create_user` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 282 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of brain_rela_item_asset_type
-- ----------------------------
INSERT INTO `brain_rela_item_asset_type` VALUES (165, 101, 'mainboard', 'asset_linux', 'admin', '2022-03-18 13:54:10');
INSERT INTO `brain_rela_item_asset_type` VALUES (166, 101, 'mainboard', 'asset_windows', 'admin', '2022-03-18 13:54:10');
INSERT INTO `brain_rela_item_asset_type` VALUES (167, 101, 'mainboard', 'asset_interchanger', 'admin', '2022-03-18 13:54:10');
INSERT INTO `brain_rela_item_asset_type` VALUES (168, 101, 'mainboard', 'asset_router', 'admin', '2022-03-18 13:54:10');
INSERT INTO `brain_rela_item_asset_type` VALUES (169, 101, 'mainboard', 'asset_firewall', 'admin', '2022-03-18 13:54:10');
INSERT INTO `brain_rela_item_asset_type` VALUES (171, 102, 'operating_system_version', 'asset_linux', 'admin', '2022-03-18 13:54:27');
INSERT INTO `brain_rela_item_asset_type` VALUES (172, 102, 'operating_system_version', 'asset_windows', 'admin', '2022-03-18 13:54:27');
INSERT INTO `brain_rela_item_asset_type` VALUES (173, 102, 'operating_system_version', 'asset_interchanger', 'admin', '2022-03-18 13:54:27');
INSERT INTO `brain_rela_item_asset_type` VALUES (174, 102, 'operating_system_version', 'asset_router', 'admin', '2022-03-18 13:54:27');
INSERT INTO `brain_rela_item_asset_type` VALUES (175, 102, 'operating_system_version', 'asset_firewall', 'admin', '2022-03-18 13:54:27');
INSERT INTO `brain_rela_item_asset_type` VALUES (176, 103, 'operating_system_name', 'asset_linux', 'admin', '2022-03-18 13:54:37');
INSERT INTO `brain_rela_item_asset_type` VALUES (177, 103, 'operating_system_name', 'asset_windows', 'admin', '2022-03-18 13:54:37');
INSERT INTO `brain_rela_item_asset_type` VALUES (178, 103, 'operating_system_name', 'asset_interchanger', 'admin', '2022-03-18 13:54:37');
INSERT INTO `brain_rela_item_asset_type` VALUES (181, 103, 'operating_system_name', 'asset_firewall', 'admin', '2022-03-18 13:54:37');
INSERT INTO `brain_rela_item_asset_type` VALUES (182, 104, 'core_version', 'asset_linux', 'admin', '2022-03-18 13:54:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (183, 104, 'core_version', 'asset_windows', 'admin', '2022-03-18 13:54:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (184, 104, 'core_version', 'asset_interchanger', 'admin', '2022-03-18 13:54:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (185, 104, 'core_version', 'asset_router', 'admin', '2022-03-18 13:54:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (186, 104, 'core_version', 'asset_firewall', 'admin', '2022-03-18 13:54:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (189, 105, 'hostname', 'asset_interchanger', 'admin', '2022-03-18 13:55:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (190, 105, 'hostname', 'asset_router', 'admin', '2022-03-18 13:55:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (191, 105, 'hostname', 'asset_linux', 'admin', '2022-03-18 13:55:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (192, 105, 'hostname', 'asset_windows', 'admin', '2022-03-18 13:55:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (194, 105, 'hostname', 'asset_firewall', 'admin', '2022-03-18 13:55:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (195, 107, 'start_item', 'asset_linux', 'admin', '2022-03-18 13:55:12');
INSERT INTO `brain_rela_item_asset_type` VALUES (196, 107, 'start_item', 'asset_windows', 'admin', '2022-03-18 13:55:12');
INSERT INTO `brain_rela_item_asset_type` VALUES (198, 10007, 'last_log', 'asset_linux', 'admin', '2022-03-18 13:55:19');
INSERT INTO `brain_rela_item_asset_type` VALUES (199, 10008, 'history', 'asset_linux', 'admin', '2022-03-18 13:55:24');
INSERT INTO `brain_rela_item_asset_type` VALUES (201, 10001, 'explore', 'asset_linux', 'admin', '2022-03-18 13:55:42');
INSERT INTO `brain_rela_item_asset_type` VALUES (202, 10001, 'explore', 'asset_windows', 'admin', '2022-03-18 13:55:42');
INSERT INTO `brain_rela_item_asset_type` VALUES (203, 10001, 'explore', 'asset_interchanger', 'admin', '2022-03-18 13:55:42');
INSERT INTO `brain_rela_item_asset_type` VALUES (204, 10001, 'explore', 'asset_router', 'admin', '2022-03-18 13:55:42');
INSERT INTO `brain_rela_item_asset_type` VALUES (205, 10001, 'explore', 'asset_firewall', 'admin', '2022-03-18 13:55:42');
INSERT INTO `brain_rela_item_asset_type` VALUES (206, 10012, 'inet_address_iv', 'asset_linux', 'admin', '2022-03-18 13:55:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (207, 10012, 'inet_address_iv', 'asset_windows', 'admin', '2022-03-18 13:55:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (208, 10012, 'inet_address_iv', 'asset_interchanger', 'admin', '2022-03-18 13:55:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (209, 10012, 'inet_address_iv', 'asset_router', 'admin', '2022-03-18 13:55:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (210, 10012, 'inet_address_iv', 'asset_firewall', 'admin', '2022-03-18 13:55:52');
INSERT INTO `brain_rela_item_asset_type` VALUES (212, 10058, 'dce_security_acl', 'asset_interchanger', 'admin', '2022-03-18 13:56:05');
INSERT INTO `brain_rela_item_asset_type` VALUES (213, 10058, 'dce_security_acl', 'asset_router', 'admin', '2022-03-18 13:56:05');
INSERT INTO `brain_rela_item_asset_type` VALUES (214, 10058, 'dce_security_acl', 'asset_firewall', 'admin', '2022-03-18 13:56:05');
INSERT INTO `brain_rela_item_asset_type` VALUES (215, 10059, 'dce_security_ipf', 'asset_interchanger', 'admin', '2022-03-18 13:56:20');
INSERT INTO `brain_rela_item_asset_type` VALUES (216, 10059, 'dce_security_ipf', 'asset_router', 'admin', '2022-03-18 13:56:20');
INSERT INTO `brain_rela_item_asset_type` VALUES (217, 10059, 'dce_security_ipf', 'asset_firewall', 'admin', '2022-03-18 13:56:20');
INSERT INTO `brain_rela_item_asset_type` VALUES (218, 10060, 'dce_latest_configuration', 'asset_interchanger', 'admin', '2022-03-18 13:56:28');
INSERT INTO `brain_rela_item_asset_type` VALUES (219, 10060, 'dce_latest_configuration', 'asset_router', 'admin', '2022-03-18 13:56:28');
INSERT INTO `brain_rela_item_asset_type` VALUES (220, 10060, 'dce_latest_configuration', 'asset_firewall', 'admin', '2022-03-18 13:56:28');
INSERT INTO `brain_rela_item_asset_type` VALUES (221, 10061, 'dce_security_zone', 'asset_interchanger', 'admin', '2022-03-18 13:56:37');
INSERT INTO `brain_rela_item_asset_type` VALUES (222, 10061, 'dce_security_zone', 'asset_router', 'admin', '2022-03-18 13:56:37');
INSERT INTO `brain_rela_item_asset_type` VALUES (223, 10061, 'dce_security_zone', 'asset_firewall', 'admin', '2022-03-18 13:56:37');
INSERT INTO `brain_rela_item_asset_type` VALUES (224, 10062, 'dce_security_policy_group', 'asset_interchanger', 'admin', '2022-03-18 13:56:45');
INSERT INTO `brain_rela_item_asset_type` VALUES (225, 10062, 'dce_security_policy_group', 'asset_router', 'admin', '2022-03-18 13:56:45');
INSERT INTO `brain_rela_item_asset_type` VALUES (226, 10062, 'dce_security_policy_group', 'asset_firewall', 'admin', '2022-03-18 13:56:45');
INSERT INTO `brain_rela_item_asset_type` VALUES (227, 203, 'process', 'asset_linux', 'admin', '2022-03-18 13:57:03');
INSERT INTO `brain_rela_item_asset_type` VALUES (228, 203, 'process', 'asset_windows', 'admin', '2022-03-18 13:57:03');
INSERT INTO `brain_rela_item_asset_type` VALUES (229, 201, 'port', 'asset_linux', 'admin', '2022-03-18 13:57:08');
INSERT INTO `brain_rela_item_asset_type` VALUES (230, 201, 'port', 'asset_windows', 'admin', '2022-03-18 13:57:08');
INSERT INTO `brain_rela_item_asset_type` VALUES (232, 10009, 'uds', 'asset_linux', 'admin', '2022-03-18 13:57:15');
INSERT INTO `brain_rela_item_asset_type` VALUES (233, 10009, 'uds', 'asset_windows', 'admin', '2022-03-18 13:57:15');
INSERT INTO `brain_rela_item_asset_type` VALUES (234, 10014, 'system_service', 'asset_linux', 'admin', '2022-03-18 13:57:21');
INSERT INTO `brain_rela_item_asset_type` VALUES (235, 10014, 'system_service', 'asset_windows', 'admin', '2022-03-18 13:57:21');
INSERT INTO `brain_rela_item_asset_type` VALUES (236, 10015, 'app_service', 'asset_linux', 'admin', '2022-03-18 13:57:26');
INSERT INTO `brain_rela_item_asset_type` VALUES (237, 10015, 'app_service', 'asset_windows', 'admin', '2022-03-18 13:57:26');
INSERT INTO `brain_rela_item_asset_type` VALUES (238, 302, 'routing_table', 'asset_interchanger', 'admin', '2022-03-18 13:57:38');
INSERT INTO `brain_rela_item_asset_type` VALUES (239, 302, 'routing_table', 'asset_router', 'admin', '2022-03-18 13:57:38');
INSERT INTO `brain_rela_item_asset_type` VALUES (240, 302, 'routing_table', 'asset_firewall', 'admin', '2022-03-18 13:57:38');
INSERT INTO `brain_rela_item_asset_type` VALUES (241, 302, 'routing_table', 'asset_linux', 'admin', '2022-03-18 13:57:38');
INSERT INTO `brain_rela_item_asset_type` VALUES (242, 302, 'routing_table', 'asset_windows', 'admin', '2022-03-18 13:57:38');
INSERT INTO `brain_rela_item_asset_type` VALUES (243, 401, 'account', 'asset_linux', 'admin', '2022-03-18 13:57:57');
INSERT INTO `brain_rela_item_asset_type` VALUES (244, 401, 'account', 'asset_windows', 'admin', '2022-03-18 13:57:57');
INSERT INTO `brain_rela_item_asset_type` VALUES (245, 401, 'account', 'asset_interchanger', 'admin', '2022-03-18 13:57:57');
INSERT INTO `brain_rela_item_asset_type` VALUES (246, 401, 'account', 'asset_router', 'admin', '2022-03-18 13:57:57');
INSERT INTO `brain_rela_item_asset_type` VALUES (247, 401, 'account', 'asset_firewall', 'admin', '2022-03-18 13:57:57');
INSERT INTO `brain_rela_item_asset_type` VALUES (248, 402, 'user_group', 'asset_linux', 'admin', '2022-03-18 13:58:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (249, 402, 'user_group', 'asset_windows', 'admin', '2022-03-18 13:58:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (250, 402, 'user_group', 'asset_interchanger', 'admin', '2022-03-18 13:58:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (251, 402, 'user_group', 'asset_router', 'admin', '2022-03-18 13:58:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (252, 402, 'user_group', 'asset_firewall', 'admin', '2022-03-18 13:58:04');
INSERT INTO `brain_rela_item_asset_type` VALUES (253, 10017, 'account_security_detection', 'asset_linux', 'admin', '2022-03-18 13:58:11');
INSERT INTO `brain_rela_item_asset_type` VALUES (254, 10017, 'account_security_detection', 'asset_windows', 'admin', '2022-03-18 13:58:11');
INSERT INTO `brain_rela_item_asset_type` VALUES (255, 10017, 'account_security_detection', 'asset_interchanger', 'admin', '2022-03-18 13:58:11');
INSERT INTO `brain_rela_item_asset_type` VALUES (256, 10017, 'account_security_detection', 'asset_router', 'admin', '2022-03-18 13:58:11');
INSERT INTO `brain_rela_item_asset_type` VALUES (257, 10017, 'account_security_detection', 'asset_firewall', 'admin', '2022-03-18 13:58:11');
INSERT INTO `brain_rela_item_asset_type` VALUES (259, 10011, 'link', 'asset_linux', 'admin', '2022-03-18 13:58:36');
INSERT INTO `brain_rela_item_asset_type` VALUES (260, 10011, 'link', 'asset_windows', 'admin', '2022-03-18 13:58:36');
INSERT INTO `brain_rela_item_asset_type` VALUES (261, 10019, 'file_list', 'asset_linux', 'admin', '2022-03-18 13:59:05');
INSERT INTO `brain_rela_item_asset_type` VALUES (262, 10020, 'alias', 'asset_linux', 'admin', '2022-03-25 16:00:24');
INSERT INTO `brain_rela_item_asset_type` VALUES (263, 10027, 'dns_configure', 'asset_linux', 'admin', '2022-03-25 16:00:45');
INSERT INTO `brain_rela_item_asset_type` VALUES (264, 10028, 'hosts_configure', 'asset_linux', 'admin', '2022-03-25 16:00:55');
INSERT INTO `brain_rela_item_asset_type` VALUES (265, 10028, 'hosts_configure', 'asset_windows', 'admin', '2022-03-25 16:00:55');
INSERT INTO `brain_rela_item_asset_type` VALUES (266, 10041, 'bigfile_list', 'asset_linux', 'admin', '2022-03-25 16:01:06');
INSERT INTO `brain_rela_item_asset_type` VALUES (267, 10029, 'firewall_configure', 'asset_linux', 'admin', '2022-03-25 16:01:14');
INSERT INTO `brain_rela_item_asset_type` VALUES (268, 10031, 'security_policy', 'asset_windows', 'admin', '2022-03-25 16:01:25');
INSERT INTO `brain_rela_item_asset_type` VALUES (269, 10031, 'security_policy', 'asset_linux', 'admin', '2022-03-25 16:01:25');
INSERT INTO `brain_rela_item_asset_type` VALUES (270, 10045, 'system_uptime', 'asset_linux', 'admin', '2022-03-25 16:01:33');
INSERT INTO `brain_rela_item_asset_type` VALUES (271, 10046, 'progress_aspect', 'asset_linux', 'admin', '2022-03-25 16:01:40');
INSERT INTO `brain_rela_item_asset_type` VALUES (272, 10046, 'progress_aspect', 'asset_windows', 'admin', '2022-03-25 16:01:40');
INSERT INTO `brain_rela_item_asset_type` VALUES (273, 10047, 'cup_usage', 'asset_linux', 'admin', '2022-03-25 16:01:47');
INSERT INTO `brain_rela_item_asset_type` VALUES (274, 10047, 'cup_usage', 'asset_windows', 'admin', '2022-03-25 16:01:47');
INSERT INTO `brain_rela_item_asset_type` VALUES (275, 10048, 'memory_usage', 'asset_linux', 'admin', '2022-03-25 16:01:54');
INSERT INTO `brain_rela_item_asset_type` VALUES (277, 10048, 'memory_usage', 'asset_windows', 'admin', '2022-03-25 16:01:54');
INSERT INTO `brain_rela_item_asset_type` VALUES (278, 10049, 'swap_usage', 'asset_linux', 'admin', '2022-03-25 16:01:59');
INSERT INTO `brain_rela_item_asset_type` VALUES (279, 10049, 'swap_usage', 'asset_windows', 'admin', '2022-03-25 16:01:59');
INSERT INTO `brain_rela_item_asset_type` VALUES (280, 10013, 'inet_address_vi', 'asset_linux', 'admin', '2022-03-25 16:02:12');
INSERT INTO `brain_rela_item_asset_type` VALUES (281, 10013, 'inet_address_vi', 'asset_windows', 'admin', '2022-03-25 16:02:12');

-- ----------------------------
-- Table structure for brain_rela_term_ext
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_rela_term_ext`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) NULL DEFAULT NULL COMMENT '策略ID',
  `strategy_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '统一采集服务策略ID',
  `strategy_type_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '统一采集服务策略code',
  `asset_type_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备类型code',
  `asset_type_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备类型名称',
  `script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `create_user` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of brain_rela_term_ext
-- ----------------------------
INSERT INTO `brain_rela_term_ext` VALUES (5, 17, '11', 'explore', '3_2_2', 'Linux(OpenStack&V21.x)', 'arp -a', NULL, '2021-04-09 09:35:23');
INSERT INTO `brain_rela_term_ext` VALUES (13, 25, '1384019697099022337', 'link_network_card', '3_2_2', 'Linux(OpenStack&V21.x)', 'ip -o link show | cut -d \' \' -f 2,5,11,20,21,23', NULL, '2021-04-19 13:58:18');
INSERT INTO `brain_rela_term_ext` VALUES (17, 1, '7', 'mainboard', '3_2_2', '通用服务器_Linux_CentOS', 'dmidecode -t 2 | grep Serial', NULL, '2021-04-20 12:41:49');
INSERT INTO `brain_rela_term_ext` VALUES (18, 2, '12', 'operating_system_version', '3_2_2', '通用服务器_Linux_CentOS', 'hostnamectl', NULL, '2021-04-20 12:41:54');
INSERT INTO `brain_rela_term_ext` VALUES (19, 3, '9', 'operating_system_name', '3_2_2', '通用服务器_Linux_CentOS', 'hostnamectl', NULL, '2021-04-20 12:41:59');
INSERT INTO `brain_rela_term_ext` VALUES (22, 5, '14', 'hostname', '3_2_2', '通用服务器_Linux_CentOS', 'hostnamectl', NULL, '2021-04-20 12:42:18');
INSERT INTO `brain_rela_term_ext` VALUES (23, 10, '8', 'start_item_system', '3_2_2', '通用服务器_Linux_CentOS', 'systemctl list-unit-files --type=service|cat', NULL, '2021-04-20 12:42:23');
INSERT INTO `brain_rela_term_ext` VALUES (24, 12, '10', 'start_item_level', '3_2_2', '通用服务器_Linux_CentOS', 'chkconfig --list', NULL, '2021-04-20 12:42:31');
INSERT INTO `brain_rela_term_ext` VALUES (25, 18, '1380400954611539970', 'last_log', '3_2_2', '通用服务器_Linux_CentOS', 'last -F | cat', NULL, '2021-04-20 12:42:40');
INSERT INTO `brain_rela_term_ext` VALUES (26, 19, '1380407477492457473', 'history_commond', '3_2_2', '通用服务器_Linux_CentOS', 'history', NULL, '2021-04-20 12:42:47');
INSERT INTO `brain_rela_term_ext` VALUES (27, 4, '13', 'core_version', '3_2_2', '通用服务器_Linux_CentOS', 'hostnamectl', NULL, '2021-04-20 12:42:54');
INSERT INTO `brain_rela_term_ext` VALUES (31, 20, '1380411124817272834', 'unix_domain_sockets', '3_2_2', '通用服务器_Linux_CentOS', 'netstat -lp | cat', NULL, '2021-04-20 12:43:15');
INSERT INTO `brain_rela_term_ext` VALUES (33, 24, '1382969266293907458', 'app_service', '3_2_2', '通用服务器_Linux_CentOS', 'ps -A -o pid,stat,comm,comm,args |sort -k5,5', NULL, '2021-04-20 12:43:25');
INSERT INTO `brain_rela_term_ext` VALUES (39, 28, '1384028296697290753', 'link_network_card_default', '3_2_2', '通用服务器_Linux_CentOS', 'ip -o link show | cut -d \' \' -f 2,5,11,20,21,23', NULL, '2021-04-20 12:44:08');
INSERT INTO `brain_rela_term_ext` VALUES (40, 29, '1384028411705106433', 'link_network_card_down', '3_2_2', '通用服务器_Linux_CentOS', 'ip -o link show | cut -d \' \' -f 2,5,11,20,21,23', NULL, '2021-04-20 12:44:14');
INSERT INTO `brain_rela_term_ext` VALUES (41, 30, '1384028537014132738', 'link_network_card_up', '3_2_2', '通用服务器_Linux_CentOS', 'ip -o link show | cut -d \' \' -f 2,5,11,20,21,23', NULL, '2021-04-20 12:44:19');
INSERT INTO `brain_rela_term_ext` VALUES (43, 32, '1394587535723368449', 'user_root_permission', '3_2_2', 'Linux(OpenStack&V21.x)', 'cat /etc/passwd | grep -v \'root\' | awk -F: \'$3==0 {print $1}\' 2>/dev/null', NULL, '2021-05-18 17:37:01');
INSERT INTO `brain_rela_term_ext` VALUES (44, 33, '1394587633123495938', 'user_privilege_group', '3_2_2', 'Linux(OpenStack&V21.x)', 'cat /etc/passwd | grep \'/bin/bash\' | grep -v \'root\' | awk -F: \'$4==0 {print $1}\' 2>/dev/null', NULL, '2021-05-18 17:37:05');
INSERT INTO `brain_rela_term_ext` VALUES (45, 34, '1394587695618625537', 'user_empty_password', '3_2_2', 'Linux(OpenStack&V21.x)', 'cat /etc/shadow | awk -F: \'length($2) <3 {print $2}\'', NULL, '2021-05-18 17:37:09');
INSERT INTO `brain_rela_term_ext` VALUES (46, 35, '1394587740376043521', 'user_sudo_abnormal', '3_2_2', 'Linux(OpenStack&V21.x)', 'cat /etc/sudoers 2>/dev/null |grep -v \'#\' | grep -v \'^%wheel\' | grep -v \'^root\' | grep \'ALL=(ALL)\'|awk \'{print $1}\'', NULL, '2021-05-18 17:37:12');
INSERT INTO `brain_rela_term_ext` VALUES (47, 36, '1394835606000537602', 'user_ssh', '3_2_2', 'Linux(OpenStack&V21.x)', '#!/bin/bash\nfunction read(){\n    for file in `ls $1`\n    do\n        if [ -d $1\"/\"$file ]\n        then\n            cat $1\"/\"${file}/.ssh/authorized_keys 2>/dev/null\n        fi\n    done\n    cat /root/.ssh/authorized_keys 2>/dev/null\n}\nread /home', NULL, '2021-05-19 10:15:23');
INSERT INTO `brain_rela_term_ext` VALUES (48, 37, '1394903799276670977', 'file_password_permission', '3_2_2', 'Linux(OpenStack&V21.x)', 'ls -l /etc/passwd && ls -l /etc/shadow', NULL, '2021-05-19 14:34:50');
INSERT INTO `brain_rela_term_ext` VALUES (49, 38, '1397490998471987202', 'alias_command', '3_2_2', 'Linux(OpenStack&V21.x)', '#!/bin/bash\n\n# 检测/home用户目录下的bash_profile和bashrc是否配置了别名\ntouch alias.target;\nchmod 0700 alias.target;\nfunction start() {\n  #/root/\n  if [ $1 == /root ]\n  then\n  	out $1\"/.bashrc\"\n  	out $1\"/.bash_profile\"\n  else\n    for file in `ls $1`\n    do\n      if [ -d $1\"/\"$file ]\n      then\n        #echo ~/.bashrc\n        out $1\"/\"${file}\"/.bashrc\"\n        #echo ~/.bash_profile\n        out $1\"/\"${file}\"/.bash_profile\"\n      fi\n    done\n  fi\n}\n\nfunction out() {\n    cat $1 2>/opt/null | grep -v \"^#\" | grep alias > alias.target;\n    sed -i \"s@\\($\\)@ $1@1\" alias.target;\n    cat alias.target\n}\n\nstart /root\nstart /home\n\nrm -rf ./alias.target', NULL, '2021-05-27 09:56:46');
INSERT INTO `brain_rela_term_ext` VALUES (50, 44, '1437708787220353025', 'process_windows', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'tasklist', NULL, '2021-09-14 17:24:29');
INSERT INTO `brain_rela_term_ext` VALUES (52, 46, '1437665176600580098', 'account_windows', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'wmic  useraccount  get  name,sid', NULL, '2021-09-14 17:46:44');
INSERT INTO `brain_rela_term_ext` VALUES (53, 47, '1437674977694978049', 'system_service_windows', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'net start', NULL, '2021-09-14 17:52:08');
INSERT INTO `brain_rela_term_ext` VALUES (54, 31, '1394498781851586562', 'account_passwd', '3_2_2', 'Linux(OpenStack&V21.x)', 'cat /etc/passwd', NULL, '2021-09-14 18:00:42');
INSERT INTO `brain_rela_term_ext` VALUES (56, 48, '1437984106401632257', 'inet_iv_address_windows', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'ipconfig /all', NULL, '2021-09-15 11:46:59');
INSERT INTO `brain_rela_term_ext` VALUES (57, 49, '1437986107629899778', 'inet_vi_address_windows', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'ipconfig /all', NULL, '2021-09-15 11:47:03');
INSERT INTO `brain_rela_term_ext` VALUES (58, 50, '1437667213883084802', 'user_group_windows', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'net localgroup', NULL, '2021-09-15 12:29:34');
INSERT INTO `brain_rela_term_ext` VALUES (59, 51, '1438022326178942977', 'bigfile_list', '3_2_2', '通用服务器_Linux_CentOS', 'find / -size +1000M', NULL, '2021-09-15 14:10:20');
INSERT INTO `brain_rela_term_ext` VALUES (64, 45, '1437671645836349441', 'openport_windows', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'netstat -an |findstr LISTENING', NULL, '2021-09-15 15:32:27');
INSERT INTO `brain_rela_term_ext` VALUES (66, 21, '1380413937832108033', 'routing_table', '3_2_2', '通用服务器_Linux_CentOS', 'netstat -enr', NULL, '2021-09-15 15:47:56');
INSERT INTO `brain_rela_term_ext` VALUES (67, 21, '1384368884902727682', 'routing_table', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'netstat -enr', NULL, '2021-09-15 15:47:56');
INSERT INTO `brain_rela_term_ext` VALUES (71, 26, '1384021495033569281', 'inet_iv_address', '3_2_2', '通用服务器_Linux_CentOS', 'ip -4  -o address | cut -d \' \' -f 2,6,7,9', NULL, '2021-09-16 17:29:50');
INSERT INTO `brain_rela_term_ext` VALUES (72, 26, '1437984106401632257', 'inet_iv_address', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'ipconfig /all', NULL, '2021-09-16 17:29:50');
INSERT INTO `brain_rela_term_ext` VALUES (73, 27, '1384022249265897473', 'inet_vi_address', '3_2_2', '通用服务器_Linux_CentOS', 'ip -6  -o address | cut -d \' \' -f 2,6,7', NULL, '2021-09-16 17:37:07');
INSERT INTO `brain_rela_term_ext` VALUES (74, 27, '1437986107629899778', 'inet_vi_address', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'ipconfig /all', NULL, '2021-09-16 17:37:07');
INSERT INTO `brain_rela_term_ext` VALUES (75, 54, '1438439574915911681', 'net_config', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'net config', NULL, '2021-09-16 17:52:11');
INSERT INTO `brain_rela_term_ext` VALUES (76, 7, '1437671645836349441', 'port', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'netstat -an', NULL, '2021-09-16 17:58:34');
INSERT INTO `brain_rela_term_ext` VALUES (77, 7, '5', 'port', '3_2_2', '通用服务器_Linux_CentOS', 'netstat -naltp | grep LISTEN', NULL, '2021-09-16 17:58:34');
INSERT INTO `brain_rela_term_ext` VALUES (78, 55, '1438501484445175809', 'crontab', '3_2_2', '通用服务器_Linux_CentOS', 'crontab -l', NULL, '2021-09-16 21:54:23');
INSERT INTO `brain_rela_term_ext` VALUES (80, 23, '1382970626032738306', 'system_service', '3_2_2', '通用服务器_Linux_CentOS', 'systemctl list-units --type=service|cat', NULL, '2021-09-17 10:00:48');
INSERT INTO `brain_rela_term_ext` VALUES (81, 23, '1437674977694978049', 'system_service', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'net start', NULL, '2021-09-17 10:00:48');
INSERT INTO `brain_rela_term_ext` VALUES (82, 16, '1437708787220353025', 'process', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'tasklist', NULL, '2021-09-17 13:50:01');
INSERT INTO `brain_rela_term_ext` VALUES (83, 16, '15', 'process', '3_2_2', '通用服务器_Linux_CentOS', 'ps -A -o pid,ppid,uname,comm,lstart,etime,args |sort -k5,5', NULL, '2021-09-17 13:50:01');
INSERT INTO `brain_rela_term_ext` VALUES (84, 56, '1438749726676226049', 'lastb', '3_2_2', '通用服务器_Linux_CentOS', 'lastb', NULL, '2021-09-17 14:20:45');
INSERT INTO `brain_rela_term_ext` VALUES (87, 6, '1437665176600580098', 'account_user', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'wmic  useraccount  get  name,sid', NULL, '2021-09-17 15:29:28');
INSERT INTO `brain_rela_term_ext` VALUES (88, 6, '16', 'account_user', '3_2_2', '通用服务器_Linux_CentOS', 'cat /etc/passwd', NULL, '2021-09-17 15:29:28');
INSERT INTO `brain_rela_term_ext` VALUES (89, 57, '1438774598076862466', 'routing_table_vliu', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'netstat -enr', NULL, '2021-09-17 15:59:35');
INSERT INTO `brain_rela_term_ext` VALUES (91, 58, '1438797134844006402', 'link_network_card_vi', '3_2_2', '通用服务器_Linux_CentOS', 'ifconfig', NULL, '2021-09-17 17:38:08');
INSERT INTO `brain_rela_term_ext` VALUES (94, 59, '1439038871340453889', 'no_owner_user_file', '3_2_2', '通用服务器_Linux_CentOS', 'find ./ -nouser', NULL, '2021-09-18 09:59:31');
INSERT INTO `brain_rela_term_ext` VALUES (95, 60, '1439038927934197761', 'no_owner_group_file', '3_2_2', '通用服务器_Linux_CentOS', 'find ./ -nogroup', NULL, '2021-09-18 09:59:34');
INSERT INTO `brain_rela_term_ext` VALUES (96, 52, '1438384701788786690', 'account_sudo', '3_2_2', '通用服务器_Linux_CentOS', 'more /etc/sudoers | grep -v \"^#\\|^$\" | grep \"ALL=(ALL)\"', NULL, '2021-09-18 10:55:58');
INSERT INTO `brain_rela_term_ext` VALUES (97, 22, '1380409313452564482', 'user_group', '3_2_2', '通用服务器_Linux_CentOS', 'cat /etc/group', NULL, '2021-09-23 15:52:49');
INSERT INTO `brain_rela_term_ext` VALUES (98, 22, '1437667213883084802', 'user_group', '3_6_1384366203355357185', '通用服务器_Microsoft_Windows10', 'net localgroup', NULL, '2021-09-23 15:52:49');

-- ----------------------------
-- Table structure for brain_rela_term_field
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_rela_term_field`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) NULL DEFAULT NULL COMMENT '策略ID',
  `field_id` bigint(20) NULL DEFAULT NULL COMMENT '属性字段ID',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `field` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '属性字段',
  `field_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '属性显示名字',
  `data_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'TEXT' COMMENT '属性字段类型',
  `orig_field` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原始属性[采集原始结果]',
  `create_user` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1066 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of brain_rela_term_field
-- ----------------------------
INSERT INTO `brain_rela_term_field` VALUES (124, 25, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (125, 25, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (126, 25, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (127, 25, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (128, 25, 457, NULL, 'netCardStatus', '网卡状态', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (129, 25, 455, NULL, 'netCardName', '网卡名称', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (130, 25, 458, NULL, 'netCardType', '网卡类型', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (131, 25, 351, NULL, 'mask', '掩码', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (132, 25, 456, NULL, 'mtu', '最大传输单元', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (133, 25, 291, NULL, 'macAddress', '物理地址', 'TEXT', NULL, NULL, '2021-04-19 14:10:14');
INSERT INTO `brain_rela_term_field` VALUES (276, 2, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:16:26');
INSERT INTO `brain_rela_term_field` VALUES (277, 2, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:16:26');
INSERT INTO `brain_rela_term_field` VALUES (278, 2, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:16:26');
INSERT INTO `brain_rela_term_field` VALUES (279, 2, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:16:26');
INSERT INTO `brain_rela_term_field` VALUES (280, 2, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:16:26');
INSERT INTO `brain_rela_term_field` VALUES (281, 2, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:16:26');
INSERT INTO `brain_rela_term_field` VALUES (282, 2, 201, NULL, 'osVersion', '操作系统版本', 'TEXT', NULL, NULL, '2021-07-28 10:16:26');
INSERT INTO `brain_rela_term_field` VALUES (283, 3, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:16:34');
INSERT INTO `brain_rela_term_field` VALUES (284, 3, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:16:34');
INSERT INTO `brain_rela_term_field` VALUES (285, 3, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:16:34');
INSERT INTO `brain_rela_term_field` VALUES (286, 3, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:16:34');
INSERT INTO `brain_rela_term_field` VALUES (287, 3, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:16:34');
INSERT INTO `brain_rela_term_field` VALUES (288, 3, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:16:34');
INSERT INTO `brain_rela_term_field` VALUES (289, 3, 202, NULL, 'osName', '操作系统名称', 'TEXT', NULL, NULL, '2021-07-28 10:16:34');
INSERT INTO `brain_rela_term_field` VALUES (290, 4, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:16:51');
INSERT INTO `brain_rela_term_field` VALUES (291, 4, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:16:51');
INSERT INTO `brain_rela_term_field` VALUES (292, 4, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:16:51');
INSERT INTO `brain_rela_term_field` VALUES (293, 4, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:16:51');
INSERT INTO `brain_rela_term_field` VALUES (294, 4, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:16:51');
INSERT INTO `brain_rela_term_field` VALUES (295, 4, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:16:51');
INSERT INTO `brain_rela_term_field` VALUES (296, 4, 286, NULL, 'kernelversion', '内核版本', 'TEXT', NULL, NULL, '2021-07-28 10:16:51');
INSERT INTO `brain_rela_term_field` VALUES (297, 5, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:16:58');
INSERT INTO `brain_rela_term_field` VALUES (298, 5, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:16:58');
INSERT INTO `brain_rela_term_field` VALUES (299, 5, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:16:58');
INSERT INTO `brain_rela_term_field` VALUES (300, 5, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:16:58');
INSERT INTO `brain_rela_term_field` VALUES (301, 5, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:16:58');
INSERT INTO `brain_rela_term_field` VALUES (302, 5, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:16:58');
INSERT INTO `brain_rela_term_field` VALUES (303, 5, 251, NULL, 'hostname', '主机名称', 'TEXT', NULL, NULL, '2021-07-28 10:16:58');
INSERT INTO `brain_rela_term_field` VALUES (324, 10, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (325, 10, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (326, 10, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (327, 10, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (328, 10, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (329, 10, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (330, 10, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (331, 10, 305, NULL, 'status', '状态', 'TEXT', NULL, NULL, '2021-07-28 10:17:31');
INSERT INTO `brain_rela_term_field` VALUES (332, 11, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (333, 11, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (334, 11, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (335, 11, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (336, 11, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (337, 11, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (338, 11, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (339, 11, 305, NULL, 'status', '状态', 'TEXT', NULL, NULL, '2021-07-28 10:17:46');
INSERT INTO `brain_rela_term_field` VALUES (340, 12, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (341, 12, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (342, 12, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (343, 12, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (344, 12, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (345, 12, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (346, 12, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (347, 12, 305, NULL, 'status', '状态', 'TEXT', NULL, NULL, '2021-07-28 10:17:55');
INSERT INTO `brain_rela_term_field` VALUES (348, 13, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (349, 13, 305, NULL, 'status', '状态', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (350, 13, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (351, 13, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (352, 13, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (353, 13, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (354, 13, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (355, 13, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:18:04');
INSERT INTO `brain_rela_term_field` VALUES (356, 17, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (357, 17, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (358, 17, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (359, 17, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (360, 17, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (361, 17, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (362, 17, 291, NULL, 'macAddress', '物理地址', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (363, 17, 292, NULL, 'inetAddress', '网络地址', 'TEXT', NULL, NULL, '2021-07-28 10:18:35');
INSERT INTO `brain_rela_term_field` VALUES (364, 18, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (365, 18, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (366, 18, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (367, 18, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (368, 18, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (369, 18, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (370, 18, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (371, 18, 453, NULL, 'duration', '持续时间', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (372, 18, 447, NULL, 'termpos', '终端位置', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (373, 18, 448, NULL, 'loginTime', '登录时间', 'TEXT', NULL, NULL, '2021-07-28 10:18:43');
INSERT INTO `brain_rela_term_field` VALUES (374, 19, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:18:53');
INSERT INTO `brain_rela_term_field` VALUES (375, 19, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:18:53');
INSERT INTO `brain_rela_term_field` VALUES (376, 19, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:18:53');
INSERT INTO `brain_rela_term_field` VALUES (377, 19, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:18:53');
INSERT INTO `brain_rela_term_field` VALUES (378, 19, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:18:53');
INSERT INTO `brain_rela_term_field` VALUES (379, 19, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:18:53');
INSERT INTO `brain_rela_term_field` VALUES (380, 19, 451, NULL, 'command', '指令', 'TEXT', NULL, NULL, '2021-07-28 10:18:53');
INSERT INTO `brain_rela_term_field` VALUES (381, 20, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (382, 20, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (383, 20, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (384, 20, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (385, 20, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (386, 20, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (387, 20, 307, NULL, 'path', '启动路径', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (388, 20, 296, NULL, 'pid', 'PID', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (389, 20, 193, NULL, 'protocol', '协议类型', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (390, 20, 446, NULL, 'programName', '应用程序名称', 'TEXT', NULL, NULL, '2021-07-28 10:19:02');
INSERT INTO `brain_rela_term_field` VALUES (401, 22, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:19:23');
INSERT INTO `brain_rela_term_field` VALUES (402, 22, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:19:23');
INSERT INTO `brain_rela_term_field` VALUES (403, 22, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:19:23');
INSERT INTO `brain_rela_term_field` VALUES (404, 22, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:19:23');
INSERT INTO `brain_rela_term_field` VALUES (405, 22, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:19:23');
INSERT INTO `brain_rela_term_field` VALUES (406, 22, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:19:23');
INSERT INTO `brain_rela_term_field` VALUES (407, 22, 295, NULL, 'group', '组织', 'TEXT', NULL, NULL, '2021-07-28 10:19:23');
INSERT INTO `brain_rela_term_field` VALUES (425, 26, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (426, 26, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (427, 26, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (428, 26, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (429, 26, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (430, 26, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (431, 26, 292, NULL, 'inetAddress', '网络地址', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (432, 26, 455, NULL, 'netCardName', '网卡名称', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (433, 26, 351, NULL, 'mask', '掩码', 'TEXT', NULL, NULL, '2021-07-28 10:19:46');
INSERT INTO `brain_rela_term_field` VALUES (434, 27, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (435, 27, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (436, 27, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (437, 27, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (438, 27, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (439, 27, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (440, 27, 292, NULL, 'inetAddress', '网络地址', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (441, 27, 455, NULL, 'netCardName', '网卡名称', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (442, 27, 302, NULL, 'prefixlen', 'Ipv6掩码', 'TEXT', NULL, NULL, '2021-07-28 10:19:52');
INSERT INTO `brain_rela_term_field` VALUES (453, 29, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (454, 29, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (455, 29, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (456, 29, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (457, 29, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (458, 29, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (459, 29, 457, NULL, 'netCardStatus', '网卡状态', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (460, 29, 455, NULL, 'netCardName', '网卡名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (461, 29, 458, NULL, 'netCardType', '网卡类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (462, 29, 351, NULL, 'mask', '掩码', 'TEXT', NULL, NULL, '2021-07-28 10:20:04');
INSERT INTO `brain_rela_term_field` VALUES (463, 30, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (464, 30, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (465, 30, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (466, 30, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (467, 30, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (468, 30, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (469, 30, 457, NULL, 'netCardStatus', '网卡状态', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (470, 30, 455, NULL, 'netCardName', '网卡名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (471, 30, 458, NULL, 'netCardType', '网卡类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (472, 30, 351, NULL, 'mask', '掩码', 'TEXT', NULL, NULL, '2021-07-28 10:20:09');
INSERT INTO `brain_rela_term_field` VALUES (483, 32, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (484, 32, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (485, 32, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (486, 32, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (487, 32, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (488, 32, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (489, 32, 480, NULL, 'remoteUser', '远端用户', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (490, 32, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (491, 32, 473, NULL, 'encryptType', '加密方式', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (492, 32, 471, NULL, 'limitType', '策略类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:25');
INSERT INTO `brain_rela_term_field` VALUES (493, 33, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (494, 33, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (495, 33, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (496, 33, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (497, 33, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (498, 33, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (499, 33, 480, NULL, 'remoteUser', '远端用户', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (500, 33, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (501, 33, 473, NULL, 'encryptType', '加密方式', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (502, 33, 471, NULL, 'limitType', '策略类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:31');
INSERT INTO `brain_rela_term_field` VALUES (503, 34, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (504, 34, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (505, 34, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (506, 34, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (507, 34, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (508, 34, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (509, 34, 480, NULL, 'remoteUser', '远端用户', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (510, 34, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (511, 34, 473, NULL, 'encryptType', '加密方式', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (512, 34, 471, NULL, 'limitType', '策略类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:38');
INSERT INTO `brain_rela_term_field` VALUES (513, 35, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (514, 35, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (515, 35, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (516, 35, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (517, 35, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (518, 35, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (519, 35, 480, NULL, 'remoteUser', '远端用户', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (520, 35, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (521, 35, 473, NULL, 'encryptType', '加密方式', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (522, 35, 471, NULL, 'limitType', '策略类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:48');
INSERT INTO `brain_rela_term_field` VALUES (523, 36, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (524, 36, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (525, 36, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (526, 36, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (527, 36, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (528, 36, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (529, 36, 480, NULL, 'remoteUser', '远端用户', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (530, 36, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (531, 36, 473, NULL, 'encryptType', '加密方式', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (532, 36, 471, NULL, 'limitType', '策略类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:54');
INSERT INTO `brain_rela_term_field` VALUES (533, 37, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (534, 37, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (535, 37, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (536, 37, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (537, 37, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (538, 37, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (539, 37, 477, NULL, 'fileSize', '文件大小', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (540, 37, 215, NULL, 'user', '用户', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (541, 37, 392, NULL, 'fileName', '文件名称', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (542, 37, 231, NULL, 'lastUpdTime', '最后更新时间', 'TEXT', NULL, NULL, '2021-07-28 10:20:59');
INSERT INTO `brain_rela_term_field` VALUES (553, 38, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (554, 38, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (555, 38, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (556, 38, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (557, 38, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (558, 38, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (559, 38, 482, NULL, 'absolutePath', '绝对路径', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (560, 38, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (561, 38, 481, NULL, 'value', '值', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (562, 38, 474, NULL, 'limitTypeName', '策略名称', 'TEXT', NULL, NULL, '2021-07-28 10:21:16');
INSERT INTO `brain_rela_term_field` VALUES (563, 39, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (564, 39, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (565, 39, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (566, 39, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (567, 39, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (568, 39, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (569, 39, 231, NULL, 'lastUpdTime', '最后更新时间', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (570, 39, 340, NULL, 'domainServer', '域名服务器', 'TEXT', NULL, NULL, '2021-07-28 10:21:29');
INSERT INTO `brain_rela_term_field` VALUES (571, 40, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (572, 40, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (573, 40, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (574, 40, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (575, 40, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (576, 40, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (577, 40, 329, NULL, 'ipAddress', 'ip地址', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (578, 40, 251, NULL, 'hostname', '主机名称', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (579, 40, 231, NULL, 'lastUpdTime', '最后更新时间', 'TEXT', NULL, NULL, '2021-07-28 10:21:35');
INSERT INTO `brain_rela_term_field` VALUES (580, 41, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (581, 41, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (582, 41, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (583, 41, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (584, 41, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (585, 41, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (586, 41, 489, NULL, 'name_windows', '进程名称', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (587, 41, 490, NULL, 'PID_windows', 'PID号', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (588, 41, 491, NULL, 'sessionname', '会话名称', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (589, 41, 492, NULL, 'sessionId', '会话ID', 'TEXT', NULL, NULL, '2021-09-14 16:25:48');
INSERT INTO `brain_rela_term_field` VALUES (590, 42, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (591, 42, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (592, 42, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (593, 42, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (594, 42, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (595, 42, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (596, 42, 288, NULL, 'port', '端口', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (597, 42, 193, NULL, 'protocol', '协议类型', 'TEXT', NULL, NULL, '2021-09-14 17:07:18');
INSERT INTO `brain_rela_term_field` VALUES (598, 43, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (599, 43, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (600, 43, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (601, 43, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (602, 43, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (603, 43, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (604, 43, 288, NULL, 'port', '端口', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (605, 43, 193, NULL, 'protocol', '协议类型', 'TEXT', NULL, NULL, '2021-09-14 17:07:56');
INSERT INTO `brain_rela_term_field` VALUES (614, 44, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (615, 44, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (616, 44, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (617, 44, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (618, 44, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (619, 44, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (620, 44, 495, NULL, 'namewindows', '进程名称windows', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (621, 44, 496, NULL, 'PIDwindows', 'PIDwindows', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (622, 44, 491, NULL, 'sessionname', '会话名称', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (623, 44, 492, NULL, 'sessionId', '会话ID', 'TEXT', NULL, NULL, '2021-09-14 17:23:06');
INSERT INTO `brain_rela_term_field` VALUES (624, 45, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (625, 45, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (626, 45, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (627, 45, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (628, 45, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (629, 45, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (630, 45, 497, NULL, 'processProtocol', '开放端口协议', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (631, 45, 498, NULL, 'portwindows', '开放端口windows', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (632, 45, 499, NULL, 'PID1', 'PID1', 'TEXT', NULL, NULL, '2021-09-14 17:36:26');
INSERT INTO `brain_rela_term_field` VALUES (642, 46, 500, NULL, 'accountname', '账号windows', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (643, 46, 501, NULL, 'userId1', '账号IDwindows', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (644, 46, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (645, 46, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (646, 46, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (647, 46, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (648, 46, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (649, 46, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-14 17:45:59');
INSERT INTO `brain_rela_term_field` VALUES (650, 47, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-14 17:51:36');
INSERT INTO `brain_rela_term_field` VALUES (651, 47, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-14 17:51:36');
INSERT INTO `brain_rela_term_field` VALUES (652, 47, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-14 17:51:36');
INSERT INTO `brain_rela_term_field` VALUES (653, 47, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-14 17:51:36');
INSERT INTO `brain_rela_term_field` VALUES (654, 47, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-14 17:51:36');
INSERT INTO `brain_rela_term_field` VALUES (655, 47, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-14 17:51:36');
INSERT INTO `brain_rela_term_field` VALUES (656, 47, 502, NULL, 'systemservicename', '系统服务名称1', 'TEXT', NULL, NULL, '2021-09-14 17:51:36');
INSERT INTO `brain_rela_term_field` VALUES (657, 48, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (658, 48, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (659, 48, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (660, 48, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (661, 48, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (662, 48, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (663, 48, 503, NULL, 'inetAddressV4', '网络地址windows', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (664, 48, 504, NULL, 'netCardNameV4', '网卡名称windows', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (665, 48, 505, NULL, 'maskV4', '掩码windows', 'TEXT', NULL, NULL, '2021-09-15 09:58:32');
INSERT INTO `brain_rela_term_field` VALUES (666, 49, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (667, 49, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (668, 49, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (669, 49, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (670, 49, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (671, 49, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (672, 49, 506, NULL, 'inetAddressV6', '网络地址windowsv6', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (673, 49, 507, NULL, 'netCardNameV6', '网卡名称windowsV6', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (674, 49, 508, NULL, 'maskV6', '掩码windowsV6', 'TEXT', NULL, NULL, '2021-09-15 09:58:57');
INSERT INTO `brain_rela_term_field` VALUES (675, 50, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-15 11:52:14');
INSERT INTO `brain_rela_term_field` VALUES (676, 50, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-15 11:52:14');
INSERT INTO `brain_rela_term_field` VALUES (677, 50, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-15 11:52:14');
INSERT INTO `brain_rela_term_field` VALUES (678, 50, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-15 11:52:14');
INSERT INTO `brain_rela_term_field` VALUES (679, 50, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-15 11:52:14');
INSERT INTO `brain_rela_term_field` VALUES (680, 50, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-15 11:52:14');
INSERT INTO `brain_rela_term_field` VALUES (681, 50, 509, NULL, 'groupwindows', '用户组windows', 'TEXT', NULL, NULL, '2021-09-15 11:52:14');
INSERT INTO `brain_rela_term_field` VALUES (682, 51, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-15 14:07:38');
INSERT INTO `brain_rela_term_field` VALUES (683, 51, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-15 14:07:38');
INSERT INTO `brain_rela_term_field` VALUES (684, 51, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-15 14:07:38');
INSERT INTO `brain_rela_term_field` VALUES (685, 51, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-15 14:07:38');
INSERT INTO `brain_rela_term_field` VALUES (686, 51, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-15 14:07:38');
INSERT INTO `brain_rela_term_field` VALUES (687, 51, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-15 14:07:38');
INSERT INTO `brain_rela_term_field` VALUES (688, 51, 510, NULL, 'bigfile', '大文件名', 'TEXT', NULL, NULL, '2021-09-15 14:07:38');
INSERT INTO `brain_rela_term_field` VALUES (698, 53, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-16 17:42:39');
INSERT INTO `brain_rela_term_field` VALUES (699, 53, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-16 17:42:39');
INSERT INTO `brain_rela_term_field` VALUES (700, 53, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-16 17:42:39');
INSERT INTO `brain_rela_term_field` VALUES (701, 53, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-16 17:42:39');
INSERT INTO `brain_rela_term_field` VALUES (702, 53, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-16 17:42:39');
INSERT INTO `brain_rela_term_field` VALUES (703, 53, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-16 17:42:39');
INSERT INTO `brain_rela_term_field` VALUES (704, 53, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-09-16 17:42:39');
INSERT INTO `brain_rela_term_field` VALUES (712, 54, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-16 17:52:30');
INSERT INTO `brain_rela_term_field` VALUES (713, 54, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-16 17:52:30');
INSERT INTO `brain_rela_term_field` VALUES (714, 54, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-16 17:52:30');
INSERT INTO `brain_rela_term_field` VALUES (715, 54, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-16 17:52:30');
INSERT INTO `brain_rela_term_field` VALUES (716, 54, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-16 17:52:30');
INSERT INTO `brain_rela_term_field` VALUES (717, 54, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-16 17:52:30');
INSERT INTO `brain_rela_term_field` VALUES (718, 54, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-09-16 17:52:30');
INSERT INTO `brain_rela_term_field` VALUES (719, 55, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-16 21:52:06');
INSERT INTO `brain_rela_term_field` VALUES (720, 55, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-16 21:52:06');
INSERT INTO `brain_rela_term_field` VALUES (721, 55, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-16 21:52:06');
INSERT INTO `brain_rela_term_field` VALUES (722, 55, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-16 21:52:06');
INSERT INTO `brain_rela_term_field` VALUES (723, 55, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-16 21:52:06');
INSERT INTO `brain_rela_term_field` VALUES (724, 55, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-16 21:52:06');
INSERT INTO `brain_rela_term_field` VALUES (725, 55, 516, NULL, 'task', '任务计划', 'TEXT', NULL, NULL, '2021-09-16 21:52:06');
INSERT INTO `brain_rela_term_field` VALUES (726, 56, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (727, 56, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (728, 56, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (729, 56, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (730, 56, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (731, 56, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (732, 56, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (733, 56, 448, NULL, 'loginTime', '登录时间', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (734, 56, 450, NULL, 'loginAddress', '登录IP地址', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (735, 56, 523, NULL, 'loginResult', '登录结果', 'TEXT', NULL, NULL, '2021-09-17 14:16:21');
INSERT INTO `brain_rela_term_field` VALUES (736, 57, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (737, 57, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (738, 57, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (739, 57, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (740, 57, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (741, 57, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (742, 57, 443, NULL, 'destination', '目标地址', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (743, 57, 303, NULL, 'netmask', '子网掩码', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (744, 57, 304, NULL, 'gateway', '网关', 'TEXT', NULL, NULL, '2021-09-17 15:58:42');
INSERT INTO `brain_rela_term_field` VALUES (755, 21, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (756, 21, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (757, 21, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (758, 21, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (759, 21, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (760, 21, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (761, 21, 445, NULL, 'iface', '输出接口', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (762, 21, 444, NULL, 'flags', '路由标识', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (763, 21, 443, NULL, 'destination', '目标地址', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (764, 21, 303, NULL, 'netmask', '子网掩码', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (765, 21, 304, NULL, 'gateway', '网关', 'TEXT', NULL, NULL, '2021-09-17 16:02:38');
INSERT INTO `brain_rela_term_field` VALUES (788, 28, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (789, 28, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (790, 28, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (791, 28, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (792, 28, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (793, 28, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (794, 28, 457, NULL, 'netCardStatus', '网卡状态', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (795, 28, 455, NULL, 'netCardName', '网卡名称', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (796, 28, 458, NULL, 'netCardType', '网卡类型', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (797, 28, 351, NULL, 'mask', '掩码', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (798, 28, 291, NULL, 'macAddress', '物理地址', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (799, 28, 524, NULL, 'ipv4address', 'IPv4网卡地址', 'TEXT', NULL, NULL, '2021-09-17 17:06:10');
INSERT INTO `brain_rela_term_field` VALUES (814, 7, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (815, 7, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (816, 7, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (817, 7, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (818, 7, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (819, 7, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (820, 7, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (821, 7, 288, NULL, 'port', '端口', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (822, 7, 296, NULL, 'pid', 'PID', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (823, 7, 193, NULL, 'protocol', '协议类型', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (824, 7, 488, NULL, 'softwareVersion', '软件版本', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (825, 7, 289, NULL, 'product', '组件', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (826, 7, 515, NULL, 'portStatus', '端口状态', 'TEXT', NULL, NULL, '2021-09-18 16:18:31');
INSERT INTO `brain_rela_term_field` VALUES (827, 16, 296, NULL, 'pid', 'PID', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (828, 16, 301, NULL, 'startCmd', '启动命令', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (829, 16, 299, NULL, 'runTime', '运行时间', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (830, 16, 297, NULL, 'ppid', 'PPID', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (831, 16, 300, NULL, 'startFile', '启动文件', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (832, 16, 298, NULL, 'startTime', '启动时间', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (833, 16, 521, NULL, 'startFieldName', '会话名', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (834, 16, 522, NULL, 'sessions', '会话数', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (835, 16, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (836, 16, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (837, 16, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (838, 16, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (839, 16, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (840, 16, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:21:47');
INSERT INTO `brain_rela_term_field` VALUES (841, 6, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (842, 6, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (843, 6, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (844, 6, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (845, 6, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (846, 6, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (847, 6, 466, NULL, 'userId', '用户标识', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (848, 6, 464, NULL, 'ciphertext', '加密密码', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (849, 6, 469, NULL, 'shell', 'shell', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (850, 6, 467, NULL, 'userGroupId', '用户组标识', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (851, 6, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (852, 6, 470, NULL, 'alarmNumber', '密码变更前告警天数', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (853, 6, 468, NULL, 'homeFolder', '主目录', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (854, 6, 465, NULL, 'validity', '密码有效期', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (855, 6, 511, NULL, 'commandPermission', '指令权限', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (856, 6, 512, NULL, 'userPermission', '用户权限', 'TEXT', NULL, NULL, '2021-09-18 16:22:12');
INSERT INTO `brain_rela_term_field` VALUES (857, 31, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (858, 31, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (859, 31, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (860, 31, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (861, 31, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (862, 31, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (863, 31, 466, NULL, 'userId', '用户标识', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (864, 31, 464, NULL, 'ciphertext', '加密密码', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (865, 31, 469, NULL, 'shell', 'shell', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (866, 31, 467, NULL, 'userGroupId', '用户组标识', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (867, 31, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (868, 31, 470, NULL, 'alarmNumber', '密码变更前告警天数', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (869, 31, 468, NULL, 'homeFolder', '主目录', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (870, 31, 465, NULL, 'validity', '密码有效期', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (871, 31, 511, NULL, 'commandPermission', '指令权限', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (872, 31, 512, NULL, 'userPermission', '用户权限', 'TEXT', NULL, NULL, '2021-09-18 16:22:33');
INSERT INTO `brain_rela_term_field` VALUES (873, 52, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (874, 52, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (875, 52, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (876, 52, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (877, 52, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (878, 52, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (879, 52, 466, NULL, 'userId', '用户标识', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (880, 52, 464, NULL, 'ciphertext', '加密密码', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (881, 52, 469, NULL, 'shell', 'shell', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (882, 52, 467, NULL, 'userGroupId', '用户组标识', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (883, 52, 191, NULL, 'username', '账号', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (884, 52, 470, NULL, 'alarmNumber', '密码变更前告警天数', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (885, 52, 468, NULL, 'homeFolder', '主目录', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (886, 52, 465, NULL, 'validity', '密码有效期', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (887, 52, 511, NULL, 'commandPermission', '指令权限', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (888, 52, 512, NULL, 'userPermission', '用户权限', 'TEXT', NULL, NULL, '2021-09-18 16:22:43');
INSERT INTO `brain_rela_term_field` VALUES (889, 58, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (890, 58, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (891, 58, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (892, 58, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (893, 58, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (894, 58, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (895, 58, 457, NULL, 'netCardStatus', '网卡状态', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (896, 58, 455, NULL, 'netCardName', '网卡名称', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (897, 58, 458, NULL, 'netCardType', '网卡类型', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (898, 58, 351, NULL, 'mask', '掩码', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (899, 58, 291, NULL, 'macAddress', '物理地址', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (900, 58, 525, NULL, 'ipv6address', 'IPv6网卡地址', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (904, 58, 526, NULL, 'prefixlenth', 'IPv6前置长度', 'TEXT', NULL, NULL, '2021-09-18 16:23:22');
INSERT INTO `brain_rela_term_field` VALUES (905, 23, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (906, 23, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (907, 23, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (908, 23, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (909, 23, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (910, 23, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (911, 23, 305, NULL, 'status', '状态', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (912, 23, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (913, 23, 517, NULL, 'load', '加载状态', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (914, 23, 518, NULL, 'active', '启动状态', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (915, 23, 519, NULL, 'sub', '服务运行状态', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (916, 23, 520, NULL, 'description', '服务描述', 'TEXT', NULL, NULL, '2021-09-18 16:24:35');
INSERT INTO `brain_rela_term_field` VALUES (917, 24, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (918, 24, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (919, 24, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (920, 24, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (921, 24, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (922, 24, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (923, 24, 459, NULL, 'arguments', '参数', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (924, 24, 287, NULL, 'name', '名称', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (925, 24, 296, NULL, 'pid', 'PID', 'TEXT', NULL, NULL, '2021-09-18 16:24:42');
INSERT INTO `brain_rela_term_field` VALUES (926, 60, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (927, 60, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (928, 60, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (929, 60, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (930, 60, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (931, 60, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (932, 60, 215, NULL, 'user', '用户', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (933, 60, 392, NULL, 'fileName', '文件名称', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (934, 60, 231, NULL, 'lastUpdTime', '最后更新时间', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (935, 60, 476, NULL, 'userGroup', '用户组', 'TEXT', NULL, NULL, '2021-09-18 16:25:39');
INSERT INTO `brain_rela_term_field` VALUES (936, 59, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (937, 59, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (938, 59, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (939, 59, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (940, 59, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (941, 59, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (942, 59, 215, NULL, 'user', '用户', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (943, 59, 392, NULL, 'fileName', '文件名称', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (944, 59, 231, NULL, 'lastUpdTime', '最后更新时间', 'TEXT', NULL, NULL, '2021-09-18 16:25:57');
INSERT INTO `brain_rela_term_field` VALUES (945, 61, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (946, 61, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (947, 61, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (948, 61, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (949, 61, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (950, 61, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (951, 61, 535, NULL, 'systemTime', '当前时间', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (952, 61, 536, NULL, 'runningTime', '已运行的时间', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (953, 61, 537, NULL, 'onlineUserNumber', '在线用户数量', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (954, 61, 538, NULL, 'loadAverage', '平均负载', 'TEXT', NULL, NULL, '2021-11-05 15:33:19');
INSERT INTO `brain_rela_term_field` VALUES (955, 62, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (956, 62, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (957, 62, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (958, 62, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (959, 62, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (960, 62, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (961, 62, 539, NULL, 'totalProgress', '总进程数量', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (962, 62, 540, NULL, 'runningProgress', '运行的进程数量', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (963, 62, 541, NULL, 'sleepingProgress', '休眠的进程数量', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (964, 62, 542, NULL, 'stoppedProgress', '停止的进程数量', 'TEXT', NULL, NULL, '2021-11-05 15:33:51');
INSERT INTO `brain_rela_term_field` VALUES (1023, 63, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1024, 63, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1025, 63, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1026, 63, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1027, 63, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1028, 63, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1029, 63, 544, NULL, 'userSpacePercent', '用户空间占比', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1030, 63, 545, NULL, 'kernelSpacePercent', '内核空间占比', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1031, 63, 546, NULL, 'renicePercent', '调整优先级进程占比', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1032, 63, 547, NULL, 'idlePercent', '空闲CPU占比', 'TEXT', NULL, NULL, '2021-11-05 15:57:55');
INSERT INTO `brain_rela_term_field` VALUES (1033, 64, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1034, 64, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1035, 64, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1036, 64, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1037, 64, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1038, 64, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1039, 64, 551, NULL, 'totalMemory', '总内存数量', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1040, 64, 552, NULL, 'usedMemory', '已使用内存数量', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1041, 64, 553, NULL, 'freeMemory', '空闲内存数量', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1042, 64, 554, NULL, 'buffersMemory', '缓冲区内存数量', 'TEXT', NULL, NULL, '2021-11-05 15:57:59');
INSERT INTO `brain_rela_term_field` VALUES (1043, 65, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1044, 65, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1045, 65, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1046, 65, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1047, 65, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1048, 65, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1049, 65, 555, NULL, 'totalSwap', '交换区总量', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1050, 65, 556, NULL, 'freeSwap', '空闲交换区数量', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1051, 65, 558, NULL, 'availableSwap', '缓冲的交换区数量', 'TEXT', NULL, NULL, '2021-11-05 15:58:03');
INSERT INTO `brain_rela_term_field` VALUES (1059, 1, 283, NULL, 'itemCode', '类型编码', 'TEXT', NULL, NULL, '2022-03-09 09:41:02');
INSERT INTO `brain_rela_term_field` VALUES (1060, 1, 282, NULL, 'itemName', '类型名称', 'TEXT', NULL, NULL, '2022-03-09 09:41:02');
INSERT INTO `brain_rela_term_field` VALUES (1061, 1, 478, NULL, 'updateTime', '修改时间', 'TEXT', NULL, NULL, '2022-03-09 09:41:02');
INSERT INTO `brain_rela_term_field` VALUES (1062, 1, 452, NULL, 'assetType', '设备类型', 'TEXT', NULL, NULL, '2022-03-09 09:41:02');
INSERT INTO `brain_rela_term_field` VALUES (1063, 1, 162, NULL, 'assetIp', '资产IP', 'TEXT', NULL, NULL, '2022-03-09 09:41:02');
INSERT INTO `brain_rela_term_field` VALUES (1064, 1, 281, NULL, 'assetId', '资产ID', 'TEXT', NULL, NULL, '2022-03-09 09:41:02');
INSERT INTO `brain_rela_term_field` VALUES (1065, 1, 284, NULL, 'mainBoardSn', '主板序列号', 'TEXT', NULL, NULL, '2022-03-09 09:41:02');

-- ----------------------------
-- Table structure for brain_rela_term_rule
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_rela_term_rule`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) NULL DEFAULT NULL COMMENT '策略ID',
  `rule_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则ID',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则名称',
  `content` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则内容',
  `create_user` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for brain_task_piece
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_task_piece`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `system_sn` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `task_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `asset_scope` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资产范围:全局(GLOAB)、部分(PART)',
  `asset_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '资产ID集合',
  `term_scope` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '策略范围:(GLOAB)、部分(PART)',
  `term_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '策略内容',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '操作人' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for brain_term
-- ----------------------------
CREATE TABLE IF NOT EXISTS `brain_term`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `term_name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `term_code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `term_status` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `lose_time` datetime(0) NULL DEFAULT NULL,
  `item_code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `system_sn` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `remarks` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `metadata` tinyint(4) NULL DEFAULT NULL COMMENT '元数据',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `data_version` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 70 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of brain_term
-- ----------------------------
INSERT INTO `brain_term` VALUES (1, '主板序列号', 'mainboard', '0', NULL, 'mainboard', 'brain', '主板序列号', 1, 'admin', '2021-03-28 01:59:54', 'admin', '2022-03-09 09:41:02', '-1');
INSERT INTO `brain_term` VALUES (2, '操作系统版本', 'operating_system_version', '0', NULL, 'operating_system_version', 'brain', '操作系统版本', 1, 'admin', '2021-03-28 01:59:54', 'admin', '2021-07-28 10:16:26', '-1');
INSERT INTO `brain_term` VALUES (3, '操作系统名称', 'operating_system_name', '0', NULL, 'operating_system_name', 'brain', '操作系统名称', 1, 'admin', '2021-03-28 01:59:55', 'admin', '2021-07-28 10:16:33', '-1');
INSERT INTO `brain_term` VALUES (4, '内核版本', 'core_version', '0', NULL, 'core_version', 'brain', '内核版本', 1, 'admin', '2021-03-28 01:59:55', 'admin', '2021-07-28 10:16:51', '-1');
INSERT INTO `brain_term` VALUES (5, '主机名称', 'hostname', '0', NULL, 'hostname', 'brain', '主机名称', 1, 'admin', '2021-03-28 01:59:55', 'admin', '2021-07-28 10:16:58', '-1');
INSERT INTO `brain_term` VALUES (6, '账号列表', 'account_user', '0', NULL, 'account', 'brain', '用户账号', 1, 'admin', '2021-03-28 01:59:55', 'admin', '2021-09-18 16:22:12', '-1');
INSERT INTO `brain_term` VALUES (7, '开放端口', 'port', '0', NULL, 'port', 'brain', '开放端口', 1, 'admin', '2021-03-28 01:59:55', 'admin', '2021-09-18 16:18:31', '-1');
INSERT INTO `brain_term` VALUES (10, '系统服务启动项', 'start_item_system', '0', NULL, 'start_item', 'brain', '查看系统启动项', 1, 'admin', '2021-03-28 01:59:55', 'admin', '2021-07-28 10:17:31', '-1');
INSERT INTO `brain_term` VALUES (11, '用户自定义启动项', 'start_item_custom', '0', NULL, 'start_item', 'brain', '查看应用启动项配置', 1, 'admin', '2021-03-28 01:59:55', 'admin', '2021-07-28 10:17:46', '-1');
INSERT INTO `brain_term` VALUES (12, '启动项级别', 'start_item_level', '0', NULL, 'start_item', 'brain', '查看启动项', 1, 'admin', '2021-03-28 01:59:56', 'admin', '2021-07-28 10:17:55', '-1');
INSERT INTO `brain_term` VALUES (13, '软件信息', 'software', '0', NULL, 'software', 'brain', '查看已安装软件的详细信息', 1, 'admin', '2021-03-28 01:59:56', 'admin', '2021-07-28 10:18:04', '-1');
INSERT INTO `brain_term` VALUES (16, '进程信息', 'process', '0', NULL, 'process', 'brain', '查看运行的进程', 1, 'admin', '2021-03-28 01:59:56', 'admin', '2021-09-18 16:21:47', '-1');
INSERT INTO `brain_term` VALUES (17, '资产探索', 'explore', '0', NULL, 'explore', 'detection', '资产探索', 1, 'admin', '2021-03-28 01:59:56', 'admin', '2021-07-28 10:18:35', '-1');
INSERT INTO `brain_term` VALUES (18, 'last日志采集', 'last_log', '0', NULL, 'last_log', 'brain', '[root@secobj1 ~]# last -F | cat\nroot     pts/4        172.16.2.39      Thu Apr  8 16:01:10 2021   still logged in\nroot     pts/2        172.16.2.1       Thu Apr  8 12:07:20 2021   still logged in', 0, 'admin', '2021-04-09 13:44:04', 'admin', '2021-07-28 10:18:43', '1');
INSERT INTO `brain_term` VALUES (19, '命令行操作历史', 'history_commond', '0', NULL, 'history', 'brain', 'history | cat\n    4  history\n    5  echo history', 0, 'admin', '2021-04-09 13:51:21', 'admin', '2021-07-28 10:18:53', '1');
INSERT INTO `brain_term` VALUES (20, 'Unix Domain Sockets', 'unix_domain_sockets', '0', NULL, 'uds', 'brain', 'Active UNIX domain sockets', 0, 'admin', '2021-04-09 13:52:49', 'admin', '2021-07-28 10:19:02', '1');
INSERT INTO `brain_term` VALUES (21, '路由表信息v4', 'routing_table', '0', NULL, 'routing_table', 'brain', 'netstat -enr\nKernel IP routing table\nDestination     Gateway         Genmask         Flags Metric Ref    Use Iface\n0.0.0.0         172.16.3.254    0.0.0.0         UG    100    0        0 ens192', 0, 'admin', '2021-04-09 13:54:34', 'admin', '2021-09-17 16:02:38', '1');
INSERT INTO `brain_term` VALUES (22, '用户组', 'user_group', '0', NULL, 'user_group', 'brain', 'cat /etc/group\nroot:x:0:root\nbin:x:1:root,bin,daemon', 0, 'admin', '2021-04-09 13:55:31', 'admin', '2021-07-28 10:19:23', '1');
INSERT INTO `brain_term` VALUES (23, '系统服务', 'system_service', '0', NULL, 'system_service', 'brain', '系统服务', 0, 'admin', '2021-04-16 16:04:58', 'admin', '2021-09-18 16:24:35', '1');
INSERT INTO `brain_term` VALUES (24, '应用服务', 'app_service', '0', NULL, 'app_service', 'brain', '应用服务', 0, 'admin', '2021-04-16 16:05:21', 'admin', '2021-09-18 16:24:42', '1');
INSERT INTO `brain_term` VALUES (25, '网卡信息(UP)', 'link_network_card', '1', NULL, 'link', 'brain', 'ip -o link show | cut -d \' \' -f 2,5,11,20,21,23', 0, 'admin', '2021-04-19 13:10:23', 'admin', '2021-04-19 14:10:14', '1');
INSERT INTO `brain_term` VALUES (26, 'IPv4地址', 'inet_iv_address', '0', NULL, 'inet_address_iv', 'brain', 'ip -4  -o address | cut -d \' \' -f 2,6,7,9', 0, 'admin', '2021-04-19 13:11:50', 'admin', '2021-07-28 10:19:46', '1');
INSERT INTO `brain_term` VALUES (27, 'IPv6地址', 'inet_vi_address', '0', NULL, 'inet_address_vi', 'brain', 'ip -6  -o address | cut -d \' \' -f 2,6,7,9', 0, 'admin', '2021-04-19 13:12:30', 'admin', '2021-07-28 10:19:52', '1');
INSERT INTO `brain_term` VALUES (28, '网卡信息(IPv4)', 'link_network_card_default', '0', NULL, 'link', 'brain', 'lo: 65536 DEFAULT 00:00:00:00:00:00 brd\nens32: 1500 DEFAULT 00:50:56:ab:d7:53 brd\nvirbr0: 1500 DEFAULT 52:54:00:c7:06:ff brd', 0, 'admin', '2021-04-19 14:10:54', 'admin', '2021-09-17 17:06:10', '1');
INSERT INTO `brain_term` VALUES (29, '离线网卡信息(DOWN)', 'link_network_card_down', '0', NULL, 'link', 'brain', 'virbr0-nic: 1500 DOWN  link/ether brd', 0, 'admin', '2021-04-19 14:11:29', 'admin', '2021-07-28 10:20:04', '1');
INSERT INTO `brain_term` VALUES (30, '在线网卡信息(UP)', 'link_network_card_up', '0', NULL, 'link', 'brain', 'link_network_card_up', 0, 'admin', '2021-04-19 14:15:24', 'admin', '2021-07-28 10:20:09', '1');
INSERT INTO `brain_term` VALUES (31, '账号密码', 'account_passwd', '0', NULL, 'account', 'brain', '用户名: 加密密码: 最后一次修改时间:  最小修改时间间隔: 密码有效期:  密码需要变更前的警告天数: 密码过期后的宽限时间:  账号失效时间: 预留', 0, 'admin', '2021-05-18 11:36:19', 'admin', '2021-09-18 16:22:33', '1');
INSERT INTO `brain_term` VALUES (32, '检测root权限用户', 'user_root_permission', '0', NULL, 'account_security_detection', 'brain', 'cat /etc/passwd | grep -v \'root\' | awk -F: \'$3==0 {print $1}\' 2>/dev/null', 0, 'admin', '2021-05-18 17:27:28', 'admin', '2021-07-28 10:20:25', '1');
INSERT INTO `brain_term` VALUES (33, '检测特权组用户', 'user_privilege_group', '0', NULL, 'account_security_detection', 'brain', 'cat /etc/passwd | grep \'/bin/bash\' | grep -v \'root\' | awk -F: \'$4==0 {print $1}\' 2>/dev/null', 0, 'admin', '2021-05-18 17:28:27', 'admin', '2021-07-28 10:20:31', '1');
INSERT INTO `brain_term` VALUES (34, '检测空口令账户', 'user_empty_password', '0', NULL, 'account_security_detection', 'brain', 'cat /etc/shadow | awk -F: \'length($2) <3 {print $2}\'', 0, 'admin', '2021-05-18 17:29:05', 'admin', '2021-07-28 10:20:38', '1');
INSERT INTO `brain_term` VALUES (35, '检测sudo权限异常账户', 'user_sudo_abnormal', '0', NULL, 'account_security_detection', 'brain', 'cat /etc/sudoers 2>/dev/null |grep -v \'#\' | grep -v \'^%wheel\' | grep -v \'^root\' | grep \'ALL=(ALL)\'|awk \'{print $1}\'', 0, 'admin', '2021-05-18 17:30:26', 'admin', '2021-07-28 10:20:48', '1');
INSERT INTO `brain_term` VALUES (36, '获取用户免密登录的公钥', 'user_ssh', '0', NULL, 'account_security_detection', 'brain', '获取公钥信息', 0, 'admin', '2021-05-19 09:58:16', 'admin', '2021-07-28 10:20:54', NULL);
INSERT INTO `brain_term` VALUES (37, '密码文件检测', 'file_password_permission', '0', NULL, 'file_list', 'brain', '密码文件权限检查', 0, 'admin', '2021-05-19 14:18:16', 'admin', '2021-07-28 10:20:59', '1');
INSERT INTO `brain_term` VALUES (38, '指令别名', 'alias_command', '0', NULL, 'alias', 'brain', '# 检测/home用户目录下的bash_profile和bashrc是否配置了别名\n# 检测/etc和/root下的bash_profile和bashrc是否配置了别名', 0, 'admin', '2021-05-26 14:39:42', 'admin', '2021-07-28 10:21:16', '1');
INSERT INTO `brain_term` VALUES (39, '域名配置', 'dns_configure', '0', NULL, 'dns_configure', 'brain', 'cat /etc/resolv.conf 2>/dev/null| grep -E -o \"([0-9]{1,3}[\\.]){3}[0-9]{1,3}\"', 0, 'admin', '2021-06-28 10:48:49', 'admin', '2021-07-28 10:21:29', '1');
INSERT INTO `brain_term` VALUES (40, 'HOSTS配置', 'hosts_configure', '0', NULL, 'hosts_configure', 'brain', 'cat /etc/hosts 2>/dev/null', 0, 'admin', '2021-06-28 11:07:32', 'admin', '2021-07-28 10:21:35', '1');
INSERT INTO `brain_term` VALUES (51, '大文件列表', 'bigfile_list', '0', NULL, 'bigfile_list', 'brain', '1', 0, 'admin', '2021-09-15 14:07:38', 'admin', '2021-09-15 06:07:57', '1');
INSERT INTO `brain_term` VALUES (52, 'sudo权限用户', 'account_sudo', '0', NULL, 'account', 'brain', '1', 0, 'admin', '2021-09-16 14:09:26', 'admin', '2021-09-18 16:22:43', '1');
INSERT INTO `brain_term` VALUES (54, '网络设置', 'net_config', '0', NULL, 'port', 'brain', '1', 0, 'admin', '2021-09-16 17:49:41', 'admin', '2021-09-16 17:52:30', '1');
INSERT INTO `brain_term` VALUES (55, '定时任务', 'crontab', '0', NULL, 'start_item', 'brain', '1', 0, 'admin', '2021-09-16 21:52:06', 'admin', '2021-09-16 13:52:26', '1');
INSERT INTO `brain_term` VALUES (56, 'last异常日志采集', 'lastb', '0', NULL, 'last_log', 'brain', '1', 0, 'admin', '2021-09-17 14:16:21', 'admin', '2021-09-17 06:16:42', '1');
INSERT INTO `brain_term` VALUES (57, '路由表信息v6windows', 'routing_table_vliu', '0', NULL, 'routing_table', 'brain', '1', 0, 'admin', '2021-09-17 15:58:42', 'admin', '2021-09-17 07:59:02', '1');
INSERT INTO `brain_term` VALUES (58, '网卡信息(IPv6)', 'link_network_card_vi', '0', NULL, 'link', 'brain', 'vi', 0, 'admin', '2021-09-17 17:05:51', 'admin', '2021-09-18 16:23:22', '1');
INSERT INTO `brain_term` VALUES (59, '无属主文件', 'no_owner_user_file', '0', NULL, 'file_list', 'brain', '1', 0, 'admin', '2021-09-18 09:26:20', 'admin', '2021-09-18 16:25:57', '1');
INSERT INTO `brain_term` VALUES (60, '无属组文件', 'no_owner_group_file', '0', NULL, 'file_list', 'brain', '1', 0, 'admin', '2021-09-18 09:27:08', 'admin', '2021-09-18 16:25:39', '1');
INSERT INTO `brain_term` VALUES (61, '系统正常运行时间', 'system_uptime', '0', NULL, 'system_uptime', 'brain', 'uptime 或者 top -in 1 | grep \'top -\'', 0, 'admin', '2021-11-05 15:33:19', 'admin', '2021-11-05 07:34:07', '1');
INSERT INTO `brain_term` VALUES (62, '进程运行情况', 'progress_aspect', '0', NULL, 'progress_aspect', 'brain', 'top -in 1 | grep \'Tasks\'', 0, 'admin', '2021-11-05 15:33:51', 'admin', '2021-11-05 07:34:40', '1');
INSERT INTO `brain_term` VALUES (63, 'CPU使用率', 'cup_usage', '0', NULL, 'cup_usage', 'brain', 'top -in 1 | grep \'Cpu\'', 0, 'admin', '2021-11-05 15:34:13', 'admin', '2021-11-05 15:57:55', '1');
INSERT INTO `brain_term` VALUES (64, '内存使用率', 'memory_usage', '0', NULL, 'memory_usage', 'brain', 'top -in 1 | grep \'Mem\'', 0, 'admin', '2021-11-05 15:34:38', 'admin', '2021-11-05 15:57:59', '1');
INSERT INTO `brain_term` VALUES (65, '交换区使用率', 'swap_usage', '0', NULL, 'swap_usage', 'brain', 'top -in 1 | grep \'swap\'', 0, 'admin', '2021-11-05 15:35:02', 'admin', '2021-11-05 15:58:03', '1');
INSERT INTO `brain_term` VALUES (66, '访问控制列表', 'access_control_list', '0', NULL, 'dce_security_acl', 'brain', 'Access Control List', 0, 'admin', '2022-02-25 13:52:53', 'admin', '2022-02-25 13:58:31', '1');
INSERT INTO `brain_term` VALUES (67, '域间包过滤策略', 'interzone_packet_filter', '0', NULL, 'dce_security_policy', 'brain', '域间配置的缺省包过滤规则', 0, 'admin', '2022-02-25 13:56:23', 'admin', '2022-02-25 14:02:00', '1');
INSERT INTO `brain_term` VALUES (68, '设备最新配置', 'latest_configuration', '0', NULL, 'dce_latest_configuration', 'brain', '数通设备的全部配置信息', 0, 'admin', '2022-02-25 13:57:05', 'admin', '2022-02-25 14:02:43', '1');
INSERT INTO `brain_term` VALUES (69, '安全区域', 'interzone', '0', NULL, 'dce_security_zone', 'brain', '安全区域', 0, 'admin', '2022-02-25 13:57:38', 'admin', '2022-02-25 14:03:16', '1');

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
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of databasechangelog
-- ----------------------------
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-brain_item', 'yc', 'brain_item.groovy', '2022-06-21 09:19:18', 1, 'EXECUTED', '8:e7b180ccae69bec6ef4a7a1f5fc769d1', 'createTable tableName=brain_item', '', NULL, '3.8.9', NULL, NULL, '5774356919');
INSERT INTO `databasechangelog` VALUES ('2022-02-07-brain-item-rename-column', 'yec', 'brain_item.groovy', '2022-06-21 09:19:18', 2, 'EXECUTED', '8:05047b08027ab98259342e538bcbef0f', 'renameColumn newColumnName=system_sn, oldColumnName=system, tableName=brain_item', '', NULL, '3.8.9', NULL, NULL, '5774356919');
INSERT INTO `databasechangelog` VALUES ('2022-04-12-brain-item-add-column', 'yec', 'brain_item.groovy', '2022-06-21 09:19:18', 3, 'EXECUTED', '8:3c0ab3b06e1d42b69faaa48ca1503ee6', 'addColumn tableName=brain_item', '', NULL, '3.8.9', NULL, NULL, '5774356919');
INSERT INTO `databasechangelog` VALUES ('2022-06-08-brain-item-rename-column', 'yec', 'brain_item.groovy', '2022-06-21 09:19:18', 4, 'EXECUTED', '8:f3bec1292afcf4821c71f1194a6a7a7a', 'renameColumn newColumnName=item_name, oldColumnName=name, tableName=brain_item; renameColumn newColumnName=item_code, oldColumnName=code, tableName=brain_item; renameColumn newColumnName=item_status, oldColumnName=status, tableName=brain_item', '', NULL, '3.8.9', NULL, NULL, '5774356919');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-brain_labor_piece', 'yc', 'brain_labor_piece.groovy', '2022-06-21 09:19:18', 5, 'EXECUTED', '8:6d43dd2ac066b622ff94a423e249541a', 'createTable tableName=brain_labor_piece', '', NULL, '3.8.9', NULL, NULL, '5774358760');
INSERT INTO `databasechangelog` VALUES ('brain_labor_piece:modify-column:2021-07-19', 'yec', 'brain_labor_piece.groovy', '2022-06-21 09:19:19', 6, 'EXECUTED', '8:cb8eadb2147d91c991a5f0ceffd51bbc', 'addColumn tableName=brain_labor_piece', '', NULL, '3.8.9', NULL, NULL, '5774358760');
INSERT INTO `databasechangelog` VALUES ('2022-03-11-create-table-brain_rela_item_asset_type', 'yc', 'brain_rela_item_asset_type.groovy', '2022-06-21 09:19:19', 7, 'EXECUTED', '8:5c3283fdc828b6cbab275e78e98b6f7f', 'createTable tableName=brain_rela_item_asset_type', '', NULL, '3.8.9', NULL, NULL, '5774359014');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-brain_rela_term_ext', 'yc', 'brain_rela_term_ext.groovy', '2022-06-21 09:19:19', 8, 'EXECUTED', '8:9e1b9e0324f358d35af29c043ea95cb3', 'createTable tableName=brain_rela_term_ext', '', NULL, '3.8.9', NULL, NULL, '5774359190');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-brain_rela_term_field', 'yc', 'brain_rela_term_field.groovy', '2022-06-21 09:19:19', 9, 'EXECUTED', '8:83c19e33a0a669b8cdbd28c674fdd5dc', 'createTable tableName=brain_rela_term_field', '', NULL, '3.8.9', NULL, NULL, '5774359361');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-brain_rela_term_rule', 'yc', 'brain_rela_term_rule.groovy', '2022-06-21 09:19:19', 10, 'EXECUTED', '8:a5bd19e727ebe23e57e424fee89735dc', 'createTable tableName=brain_rela_term_rule', '', NULL, '3.8.9', NULL, NULL, '5774359546');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-brain_task_piece', 'yc', 'brain_task_piece.groovy', '2022-06-21 09:19:19', 11, 'EXECUTED', '8:fc155da6eb8ceeedefc5c3c26e96777c', 'createTable tableName=brain_task_piece', '', NULL, '3.8.9', NULL, NULL, '5774359757');
INSERT INTO `databasechangelog` VALUES ('brain_task_piece:modify-column:2021-07-19', 'yec', 'brain_task_piece.groovy', '2022-06-21 09:19:19', 12, 'EXECUTED', '8:cdee0226025ad88df0f05e8a96c6d1e7', 'addColumn tableName=brain_task_piece', '', NULL, '3.8.9', NULL, NULL, '5774359757');
INSERT INTO `databasechangelog` VALUES ('2022-03-11-brain_task_piece-rename-column', 'yec', 'brain_task_piece.groovy', '2022-06-21 09:19:20', 13, 'EXECUTED', '8:e68cc7557acea50fe0860860839488fc', 'renameColumn newColumnName=system_sn, oldColumnName=system, tableName=brain_task_piece', '', NULL, '3.8.9', NULL, NULL, '5774359757');
INSERT INTO `databasechangelog` VALUES ('2022-06-08-brain_task_piece-rename-column', 'yec', 'brain_task_piece.groovy', '2022-06-21 09:19:20', 14, 'EXECUTED', '8:13152144e6d8935c15eacdfc4e17b082', 'renameColumn newColumnName=task_type, oldColumnName=type, tableName=brain_task_piece', '', NULL, '3.8.9', NULL, NULL, '5774359757');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-brain_term', 'yc', 'brain_term.groovy', '2022-06-21 09:19:20', 15, 'EXECUTED', '8:4866438a457f31fa59b6499a002f3507', 'createTable tableName=brain_term', '', NULL, '3.8.9', NULL, NULL, '5774360149');
INSERT INTO `databasechangelog` VALUES ('2022-03-11-brain-term-rename-column', 'yec', 'brain_term.groovy', '2022-06-21 09:19:20', 16, 'EXECUTED', '8:2fff6558cef4825073e1981932ac9648', 'renameColumn newColumnName=system_sn, oldColumnName=system, tableName=brain_term', '', NULL, '3.8.9', NULL, NULL, '5774360149');
INSERT INTO `databasechangelog` VALUES ('2022-06-08-brain-term-rename-column', 'yec', 'brain_term.groovy', '2022-06-21 09:19:20', 17, 'EXECUTED', '8:e0de6786ceb9dc73d65da0bdbfdc438e', 'renameColumn newColumnName=term_name, oldColumnName=name, tableName=brain_term; renameColumn newColumnName=term_code, oldColumnName=code, tableName=brain_term; renameColumn newColumnName=term_status, oldColumnName=status, tableName=brain_term; ren...', '', NULL, '3.8.9', NULL, NULL, '5774360149');
INSERT INTO `databasechangelog` VALUES ('2022-03-28-create-table-dce_group_acl', 'yc', 'dce_group_acl.groovy', '2022-06-21 09:19:20', 18, 'EXECUTED', '8:dceb382990e79fbe9e3ef5e0b3f31369', 'createTable tableName=dce_group_acl', '', NULL, '3.8.9', NULL, NULL, '5774360543');
INSERT INTO `databasechangelog` VALUES ('2022-03-28-create-table-dce_group_ipf', 'yc', 'dce_group_ipf.groovy', '2022-06-21 09:19:20', 19, 'EXECUTED', '8:4700e020c574021042b6ac19cc153377', 'createTable tableName=dce_group_ipf', '', NULL, '3.8.9', NULL, NULL, '5774360721');
INSERT INTO `databasechangelog` VALUES ('2022-03-28-create-table-dce_policy_version', 'yc', 'dce_policy_version.groovy', '2022-06-21 09:19:21', 20, 'EXECUTED', '8:af68b4c26ef140f7fc05a96d03c91ab9', 'createTable tableName=dce_policy_version', '', NULL, '3.8.9', NULL, NULL, '5774360912');
INSERT INTO `databasechangelog` VALUES ('2022-03-28-create-table-dce_rule_acl', 'yc', 'dce_rule_acl.groovy', '2022-06-21 09:19:21', 21, 'EXECUTED', '8:32dc27b717328d04e95e3d79570a62bb', 'createTable tableName=dce_rule_acl', '', NULL, '3.8.9', NULL, NULL, '5774361089');
INSERT INTO `databasechangelog` VALUES ('2022-03-28-create-table-dce_rule_ipf', 'yc', 'dce_rule_ipf.groovy', '2022-06-21 09:19:21', 22, 'EXECUTED', '8:7e03de9b99eb42e05b84577c984e48eb', 'createTable tableName=dce_rule_ipf', '', NULL, '3.8.9', NULL, NULL, '5774361308');
INSERT INTO `databasechangelog` VALUES ('2021-07-27-create-table-security_rule', 'yc', 'security_rule.groovy', '2022-06-21 09:19:21', 23, 'EXECUTED', '8:b20a12245847dd5427826795ce11ec8c', 'createTable tableName=security_rule', '', NULL, '3.8.9', NULL, NULL, '5774361530');
INSERT INTO `databasechangelog` VALUES ('2021-07-27-create-table-security_rule_group', 'yc', 'security_rule_group.groovy', '2022-06-21 09:19:21', 24, 'EXECUTED', '8:367e1564acdb1b8dffe8af0c753c1dda', 'createTable tableName=security_rule_group', '', NULL, '3.8.9', NULL, NULL, '5774361735');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-esmp_task', 'yc', 'esmp_task.groovy', '2022-06-21 09:19:22', 25, 'EXECUTED', '8:008f86448c63ad9cd6e97a5529a19273', 'createTable tableName=esmp_task', '', NULL, '3.8.9', NULL, NULL, '5774361954');
INSERT INTO `databasechangelog` VALUES ('2020-01-08-create-table-esmp_task_instance', 'yc', 'esmp_task_instance.groovy', '2022-06-21 09:19:22', 26, 'EXECUTED', '8:5855b8883a76578a845e121c7412e651', 'createTable tableName=esmp_task_instance', '', NULL, '3.8.9', NULL, NULL, '5774362198');
INSERT INTO `databasechangelog` VALUES ('2022-06-21-brain_term_ext-modify-column', 'yec', 'brain_rela_term_ext.groovy', '2022-06-21 10:02:19', 27, 'EXECUTED', '8:4acd6cc3697c54a51a328bc151d0a407', 'renameColumn newColumnName=script, oldColumnName=script, tableName=brain_rela_term_ext', '', NULL, '3.8.9', NULL, NULL, '5776939386');

-- ----------------------------
-- Table structure for databasechangeloglock
-- ----------------------------
CREATE TABLE IF NOT EXISTS `databasechangeloglock`  (
  `ID` int(11) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of databasechangeloglock
-- ----------------------------
INSERT INTO `databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for dce_group_acl
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dce_group_acl`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `policy_version_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略版本编号',
  `change_status` int(11) NULL DEFAULT NULL COMMENT '变更状态: 0-不变, 1-增加, 2- 修改, 3-删除',
  `inet_protocol_version` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '协议版本: 4-IPv4, 6-IPv6',
  `policy_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '策略编号',
  `policy_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略名称',
  `policy_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '策略类型',
  `policy_description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略描述',
  `rule_time_range` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间',
  `original` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原文',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for dce_group_ipf
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dce_group_ipf`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `policy_version_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略版本编号',
  `change_status` int(11) NULL DEFAULT NULL COMMENT '变更状态: 0-不变, 1-增加, 2- 修改, 3-删除',
  `inet_protocol_version` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '协议版本',
  `policy_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略编号',
  `policy_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略名称',
  `policy_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '策略类型',
  `policy_description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略描述',
  `rule_time_range` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间',
  `direction` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '流量方向',
  `zone_source` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '源域',
  `zone_destination` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '目的域',
  `original` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原文',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for dce_policy_version
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dce_policy_version`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_instance_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务实例ID',
  `asset_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备ID',
  `asset_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备IP',
  `asset_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备ID',
  `asset_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备名称',
  `policy_version_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则版本编号',
  `policy_version_type` varchar(126) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则版本类型: acl, ipf, acl_group, ipf_group, address_set, service_set, security_zone, latest_config',
  `inet_protocol_version` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '协议版本: 4-IPv4, 6-IPv6',
  `change_rate` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改率',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for dce_rule_acl
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dce_rule_acl`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `policy_version_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略版本编号',
  `change_status` int(11) NULL DEFAULT NULL COMMENT '变更状态: 0-不变, 1-增加, 2- 修改, 3-删除',
  `rule_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则ID',
  `address_source` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '源IP地址',
  `address_destination` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '目的IP地址',
  `address_type_source` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '源IP地址类型',
  `address_type_destination` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '目的IP地址类型',
  `port_source` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '源端口',
  `port_destination` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '目的端口',
  `port_type_source` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '源端口类型',
  `port_type_destination` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '目的端口类型',
  `transport_protocol` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '协议',
  `service` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '服务',
  `service_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务类型',
  `rule_action` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则动作',
  `rule_status` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则状态',
  `hit_count` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则序列命中数',
  `rule_sequence` int(11) NULL DEFAULT NULL COMMENT '规则序列',
  `rule_description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则描述',
  `original` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原文',
  `inet_protocol_version` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '协议版本',
  `policy_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '策略编号',
  `policy_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略名称',
  `policy_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '策略类型',
  `policy_description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略描述',
  `rule_time_range` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for dce_rule_ipf
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dce_rule_ipf`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `policy_version_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略版本编号',
  `change_status` int(11) NULL DEFAULT NULL COMMENT '变更状态: 0-不变, 1-增加, 2- 修改, 3-删除',
  `rule_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则ID',
  `address_source` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '源IP地址',
  `address_destination` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '目的IP地址',
  `address_type_source` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '源IP地址类型',
  `address_type_destination` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '目的IP地址类型',
  `port_source` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '源端口',
  `port_destination` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '目的端口',
  `port_type_source` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '源端口类型',
  `port_type_destination` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '目的端口类型',
  `transport_protocol` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '协议',
  `service` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '服务',
  `service_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务类型',
  `rule_action` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则动作',
  `rule_status` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则状态',
  `hit_count` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则序列命中数',
  `rule_sequence` int(11) NULL DEFAULT NULL COMMENT '规则序列',
  `rule_description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则描述',
  `original` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原文',
  `inet_protocol_version` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '协议版本',
  `policy_number` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略编号',
  `policy_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略名称',
  `policy_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '策略类型',
  `policy_description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '策略描述',
  `rule_time_range` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间',
  `direction` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '流量方向',
  `zone_source` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '源域',
  `zone_destination` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '目的域',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for esmp_task
-- ----------------------------
CREATE TABLE IF NOT EXISTS `esmp_task`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `parent_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '主任务ID',
  `async` tinyint(4) NULL DEFAULT NULL COMMENT '是否异步',
  `pending_register` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子任务注册器',
  `task_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '所属任务组',
  `task_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '所属任务类型',
  `task_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `task_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务编号',
  `task_status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行状态',
  `task_data` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '参数传递',
  `data_status` int(11) NOT NULL COMMENT '数据状态',
  `percent` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行进度百分比',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `cron` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务Cron表达式',
  `cron_expression_summary` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务Cron表达式 详情',
  `start_time` datetime(0) NULL DEFAULT NULL COMMENT '任务开始时间',
  `end_time` datetime(0) NULL DEFAULT NULL COMMENT '任务结束时间',
  `fire_time` datetime(0) NULL DEFAULT NULL COMMENT '当前执行时间',
  `previous_fire_time` datetime(0) NULL DEFAULT NULL COMMENT '上一次执行时间',
  `next_fire_time` datetime(0) NULL DEFAULT NULL COMMENT '下一次次执行时间',
  `application_host` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行主机',
  `request_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务执行Path',
  `data_format` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '参数格式',
  `runing_mode` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '执行方式',
  `runing_time` int(11) NULL DEFAULT NULL COMMENT '运行次数',
  `total` int(11) NULL DEFAULT NULL COMMENT '任务长度',
  `finish` int(11) NULL DEFAULT NULL COMMENT '已完成数量',
  `pause` int(11) NULL DEFAULT NULL COMMENT '已暂停数量',
  `runing` int(11) NULL DEFAULT NULL COMMENT '运行的数量',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for esmp_task_instance
-- ----------------------------
CREATE TABLE IF NOT EXISTS `esmp_task_instance`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `success` int(11) NULL DEFAULT NULL COMMENT '成功的数量/offset',
  `failure` int(11) NULL DEFAULT NULL COMMENT '失败的数量',
  `total` int(11) NULL DEFAULT NULL COMMENT '任务长度',
  `task_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '所属任务组',
  `task_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '所属任务类型',
  `task_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务ID',
  `task_parent_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '主任务ID',
  `task_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务编号',
  `task_status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行状态',
  `percent` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行进度百分比',
  `duration` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '耗时',
  `fire_time` datetime(0) NULL DEFAULT NULL COMMENT '当前执行时间',
  `previous_fire_time` datetime(0) NULL DEFAULT NULL COMMENT '上一次执行时间',
  `next_fire_time` datetime(0) NULL DEFAULT NULL COMMENT '下一次次执行时间',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '-1',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for security_rule
-- ----------------------------
CREATE TABLE IF NOT EXISTS `security_rule`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `rule_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则ID',
  `asset_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '资产ID',
  `ntp` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '网络传输协议',
  `source_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '源IP地址',
  `source_port` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '源端口',
  `distination_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '目的IP地址',
  `distination_port` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '目的端口',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for security_rule_group
-- ----------------------------
CREATE TABLE IF NOT EXISTS `security_rule_group`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `asset_ip` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '归属资产IP',
  `asset_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '归属资产ID',
  `server_port` int(11) NOT NULL COMMENT '可访问端口',
  `create_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_user` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
