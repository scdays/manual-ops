drop table if exists `auditdb`.`iam_qz_fortnode`;
create table `auditdb`.`iam_qz_fortnode`
(
  `node_id`         varchar(36)  not null     comment '节点编号',
  `node_name`       varchar(100) default null comment '节点名称',
  `node_ip`         varchar(100) default null comment '节点ip',
  `node_port`       int          default null comment '节点端口',
  `node_type_id`    int          default null comment '节点类型id 0-CSF 1-ATG 2-CSG 3-DFG 4-SSG 5-LLG 6-DBG 7-ZTG',
  `node_type_name`  varchar(100) default null comment '节点类型名称-ATG、CSG',
  `node_linker_num` int          default null comment '节点链接数-当前用户数',
  `active_time`     datetime     default null comment '采集时间 心跳时间',
  `node_available`  int          default 1    comment '节点是否可用 1-在线状态 0-离线状态 2-测试状态',
  `node_if_pro`     int          default null comment '报留字段',
  `main_cpu`        float        default null comment '主机cpu占用率 单位: %',
  `main_mem`        float        default null comment '主机内存占用率 单位: %',
  `main_free_disk`  int          default null comment '主机剩余硬盘空间',
  `main_total_disk` int          default null comment '主机总硬盘空间 单位：兆',
  `pro_mem`         int          default null comment '程序占用内存 单位：兆',
  `pro_cpu`         int          default null comment '程序占用cpu',
  `pro_handle`      int          default null comment '程序句柄数',
  `createtime`      datetime     default null comment '创建时间-第一插入时间',
  `updatetime`      datetime     default null comment '修改时间-心跳时间',
  `createuser`      varchar(50)  default null comment '创建人-第一次插入人',
  `updateuser`      varchar(50)  default null comment '修改人-修改人',
  primary key (`node_id`)
)engine=MyISAM default charset=utf8 comment='前置堡垒节点管理表';

drop table if exists `auditdb`.`iam_qz_webh5_session_info`;
create table `auditdb`.`iam_qz_webh5_session_info`
(
  insert_time                timestamp    not null default current_timestamp on update current_timestamp,
  gid	                     varchar(36)  not null comment 'guacamole与网元之间的会话id',
  userName	                 varchar(64)  comment '从账号',
  password	                 varchar(20)  comment '密码',
  ip	                     varchar(46)  comment '登录目标网元IP地址',
  port	                     int          comment '登录目标网元端口',
  driverType	             varchar(60)  comment '驱动类型',
  showIp	                 varchar(46)  comment '显示IP CRT使用',
  useTags	                 varchar(1)   comment '是否在同一客户端内采用多个标签页显示(CRT使用 1：表示采用，其他：表示不采用)',
  ora_sid	                 varchar(64)  comment 'Oracle数据库的SID',
  bscMsg	                 varchar(50)  comment 'BSC的IP和BSC名',
  unitType	                 varchar(30)  comment '网元类型',
  direction	                 varchar(20)  comment '局向',
  connectType	             varchar(40)  comment '连接类型',
  protocolType	             varchar(20)  comment '协议类型',
  prot	                     varchar(40)  comment '访问设备连接协议类型(CRT使用)',
  connectAs	                 varchar(255) comment 'PLSQL的Connect as',
  puttyConType	             varchar(40)  comment 'PUTTY的Connection type',
  tagSign	                 varchar(125) comment '标签标记',
  connectUsing	             varchar(125) comment 'TOAD的Connect Using',
  identitySign	             varchar(125) comment '身份标记(SQLServer2000)',
  identityCheck	             varchar(125) comment '身份验证(SQLServer2005)',
  serverName	             varchar(40)  comment '服务器名称(SQLServer2005)',
  serverDateType             varchar(40)  comment '服务器数据类型(SQLServer2005)',
  suName	                 varchar(40)  comment '特权用户名',
  suPassword	             varchar(20)  comment '特权密码',
  directName	             varchar(40)  comment 'TOAD中Direct选项卡中Service Name或者SID的具体名字',
  directRadio	             varchar(1)   comment 'TOAD中Direct选项卡中单选按钮(1：Service Name 2：SID)',
  userId	                 varchar(60)  comment '用户主帐号，用于金库',
  clientIp	                 varchar(46)  comment '用户客户端IP，用于金库',
  resKey	                 varchar(36)  comment '资源key，用于金库',
  sidGolden	                 varchar(36)  comment 'SID(GOLDEN)',
  displayName	             varchar(60)  comment '资源名称(PLSQL显示)',
  isSensitive	             varchar(1)   comment '敏感数据(FTP使用)',
  domainName	             varchar(80)  comment 'Win主机（AD）域名',
  isDomain	                 varchar(1)   comment '是否为域控主机eg : 0为非域控   1为域控',
  sessionId	                 varchar(36)  comment 'portal sessionId   4A的单点登录id',
  fillprocessid	             varchar(12)  comment '代填自身进程号',
  filledprocessid            varchar(12)  comment '客户端进程号',
  filedprocessname           varchar(125) comment '客户端进程名称',
  hid	                     varchar(36)  comment 'windows hosts的sessionid',
  apptoolsgateip             varchar(46)  comment '云堡垒-应用工具类网关ip地址(cps)',
  loginName                  varchar(60)  comment '主帐号名称-文斌新增',
  name                       varchar(80)  comment '主帐号中文名-文斌新增',
  customerIp	             varchar(46)  comment '客户端IP地址-文斌新增',
  engineIp	                 varchar(46)  comment '堡垒机IP-文斌新增',
  assetId	                 varchar(36)  comment '服务端(资源)ID-文斌新增',
  assetIp	                 varchar(46)  comment '服务端(资源)IP-文斌新增',
  account	                 varchar(30)  comment '从帐号名称-文斌新增',
  operateCode	             varchar(36)  comment '操作编码-文斌新增',
  assetType                  varchar(36)  comment '资源类型-文斌新增',
  provinceCode	             varchar(36)  comment '省份编码-文斌新增',
  resourcePoolCode	         varchar(36)  comment '资源池编码-文斌新增',
  assetVisitSession	         varchar(36)  comment '资源访问会话id-文斌新增',
  operateTime	             varchar(36)  comment '操作时间-文斌新增', 
  operateResult              varchar(1)   comment '代填结果-文斌新增',
  operateContent	         varchar(255) comment '详细信息-文斌新增', 
  vcr_file_name	             varchar(80)  comment '录像文件-至少体现时间戳 vcr_gid_时间戳.guac',
  vcr_file_dir	             varchar(255) comment '录像文件目录',
  guca_ip	                 varchar(46)  comment 'guca-服务器地址',
  vcr_file_size	             bigint(20)   comment '录像文件尺寸:单位：字节',
  vcr_file_datetime	         datetime     comment '录像文件时间 YYYY-MM-DD HH:MI:SS',
  vcr_file_timestamp         bigint(20)   comment '1970-01-01T00:00:00到现在的时间戳单位秒',
  vcr_file_extinfo	         varchar(80)  comment '键盘鼠标拷贝动作附属信息数据文件ext',
  playPath                   varchar(255) comment '录像文件播放地址', 
  rdp_dvf_playPath           varchar(255) comment 'rdp客户端取证文件地址',
  ztg_sid	                 varchar(36)  comment 'ztg会话号（uuid）-与主机、数据库等建立连接',
  ztg_datetime	             datetime     comment 'ztg会话号建立时间',
  ztg_sport	                 int          comment 'ztg会话源端口',
  zte_sip	                 varchar(46)  comment 'ztg会话源IP地址',
  ztg_dport	                 int          comment 'ztg会话目的端口',
  zte_dip	                 varchar(46)  comment 'ztg会话目的IP地址',
  end_time                   datetime     comment 'ztg会话结束时间',
  zte_traffic                bigint       comment 'ztg会话流量 单位：字节',
  zte_duration               bigint       comment 'ztg会话时间 单位：秒',
  ssohref                    varchar(512) comment 'URL登录票据',
  guac_timestamp             bigint       comment 'guac时间戳',
  primary key (`gid`)
)engine=MyISAM default charset=utf8 comment='云堡类HTML5门通道记录表';

CREATE TABLE `auditdb`.`iam_sms_send`  (
  `deliver` varchar(21) NOT NULL COMMENT '4a号码',
  `sys_id` varchar(128) NULL COMMENT '认证码',
  `receiver` varchar(20) NULL COMMENT '手机号码',
  `replyurl` varchar(128) NULL COMMENT '短信回复地址',
  `sendtime` timestamp NOT NULL default CURRENT_TIMESTAMP COMMENT '发送时间',
  `sendtotal` int(0) NULL COMMENT '发送短信次数',
  `inner_order` int(0) NULL COMMENT '在本条消息中的序号',
  `sequence_id` varchar(20) NULL COMMENT '发送序号',
  `sms_result` char(1) NULL COMMENT '成功1，失败0, 2-已回复',
  `isSaveLog` varchar(10) NULL  COMMENT '是否记录审计日志 no-不记录 yes-记录',
  `partmsg` varchar(255) NULL COMMENT '本次发送消息',
  PRIMARY KEY (`deliver`,`inner_order`,`sendtime`)
)engine=MyISAM default charset=utf8 comment='短信发送信息表';
ALTER TABLE `auditdb`.`iam_sms_send` ADD INDEX `time`(`sendtime`);
ALTER TABLE `auditdb`.`iam_sms_send` ADD INDEX `sequence`(`sequence_id`,`deliver`);

drop table if exists `auditdb`.`gather_task_middledata`;
create table `auditdb`.`gather_task_middledata`
(
   insert_time         timestamp not null default current_timestamp on update current_timestamp,
   task_id             char(36),
   task_step_id        int,
   data_order_id       int,
   json                mediumBlob,
   primary key(task_id,task_step_id,data_order_id)
)ENGINE=MyISAM DEFAULT CHARSET=utf8;

drop table if exists `auditdb`.`cloudFileBankSvr_alloc_policy`;
create table `auditdb`.`cloudFileBankSvr_alloc_policy`
(
  insert_time      timestamp not null default current_timestamp on update current_timestamp,
  userName	       varchar(64)  comment '用户名',
  alloc_space      int          comment '分配磁盘空间 单位M',
  used_space       int          comment '使用磁盘空间 单位M',
  max_up_file_size int          comment '最大文件尺寸 单位字节',
  primary key(userName)
)ENGINE=MyISAM DEFAULT CHARSET=utf8;