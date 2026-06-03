/*
Navicat MySQL Data Transfer
Source Server : 127.0.0.1
Source Server Version : 50720
Source Host : 127.0.0.1:3306
Source Database : leakdb
Target Server Type : MYSQL
Target Server Version : 50720
File Encoding : 65001
Date: 2022-09-09 09:32:14
*/
CREATE DATABASE IF NOT EXISTS `leakdb`  default charset utf8mb4 COLLATE utf8mb4_general_ci;
USE leakdb;
SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for t_loginfo
-- ----------------------------
CREATE TABLE IF NOT EXISTS `t_loginfo` (
`id` int(11) NOT NULL AUTO_INCREMENT,
`inter_code` int(11) DEFAULT NULL COMMENT '接口指令值',
`inter_name` varchar(128) DEFAULT NULL COMMENT '接口指令名称',
`call_time` varchar(128) DEFAULT NULL COMMENT '接口调用时间',
`result` int(11) DEFAULT NULL COMMENT '0-成功；1-失败',
`msg_type` varchar(128) DEFAULT NULL COMMENT '消息类型：kafka、rest',
`msg_in_content` text COMMENT '收到的消息体内容',
`msg_out_content` text COMMENT '返回的消息内容',
PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
-- ----------------------------
-- Table structure for t_loginfo_receive
-- ----------------------------
CREATE TABLE IF NOT EXISTS `t_loginfo_receive` (
`id` int(11) NOT NULL AUTO_INCREMENT,
`order_id` varchar(256) DEFAULT NULL,
`isp_code` varchar(256) DEFAULT NULL,
`org_code` varchar(256) DEFAULT NULL,
`order_type` varchar(256) DEFAULT NULL,
`order_sub_type` varchar(256) DEFAULT NULL,
`time_stamp` varchar(256) DEFAULT NULL,
`sign` varchar(256) DEFAULT NULL,
`proc_time` varchar(256) DEFAULT NULL,
`vul_info_range` text,
`pw_dict_range` varchar(256) DEFAULT NULL,
`file_data` varchar(256) DEFAULT NULL,
`vul_info_tkt_req_params` varchar(256) DEFAULT NULL,
`vul_range` text,
`vul_tkt_req_params` varchar(256) DEFAULT NULL,
`poly_req_params` varchar(256) DEFAULT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8;
-- ----------------------------
-- Table structure for t_loginfo_send
-- ----------------------------
CREATE TABLE IF NOT EXISTS `t_loginfo_send` (
`id` int(11) NOT NULL AUTO_INCREMENT,
`order_id` varchar(256) DEFAULT NULL,
`status_code` varchar(256) DEFAULT NULL,
`status_text` varchar(256) DEFAULT NULL,
`order_type` varchar(256) DEFAULT NULL,
`order_sub_type` varchar(256) DEFAULT NULL,
`time_stamp` varchar(256) DEFAULT NULL,
`sign` varchar(256) DEFAULT NULL,
`vul_info_lst` varchar(256) DEFAULT NULL,
`vul_info_tkt_rsp_params` varchar(256) DEFAULT NULL,
`vul_id_lst` varchar(256) DEFAULT NULL,
`file_data` varchar(256) DEFAULT NULL,
`vul_tkt_rsp_params` varchar(256) DEFAULT NULL,
`vul_range` varchar(256) DEFAULT NULL,
`tsk_req_params` varchar(256) DEFAULT NULL,
`vul_lst` varchar(256) DEFAULT NULL,
`pwd_dict_lst` varchar(256) DEFAULT NULL,
`sta_req_params` varchar(256) DEFAULT NULL,
`register_req_params` varchar(256) DEFAULT NULL,
`poly_req_params` varchar(256) DEFAULT NULL,
`event_info_req_params` varchar(256) DEFAULT NULL,
`dev_info_req_params` varchar(256) DEFAULT NULL,
`log_info_req_params` varchar(256) DEFAULT NULL,
`basic_rsp_params` varchar(256) DEFAULT NULL,
`tsk_rsp_params` varchar(256) DEFAULT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8;