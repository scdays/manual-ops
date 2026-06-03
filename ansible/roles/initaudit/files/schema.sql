--删除现有数据
DELETE 
FROM
	"public"."artemis_schema" 
WHERE
	"id" IN ( 1, 2, 3, 4, 5 );
DELETE 
FROM
	"public"."artemis_schema_field" 
WHERE
	"schema_id" IN ( 1, 2, 3, 4, 5 );
INSERT INTO "public"."artemis_schema" (
	"id",
	"name",
	"description",
	"namespace",
	"type",
	"sync_type",
	"init_data",
	"status",
	"create_user",
	"create_time",
	"update_user",
	"update_time",
	"province_code",
	"resource_pool_code" 
)
VALUES
	(
		'1',
		'平台日志元数据',
		'初始化元数据,请勿修改与删除',
		'com.botany.smcp',
		'record',
		'avro',
		'1',
		'1',
		NULL,
		NULL,
		'admin',
		'2021-11-04 09:31:15',
		'',
		'' 
	);
INSERT INTO "public"."artemis_schema" (
	"id",
	"name",
	"description",
	"namespace",
	"type",
	"sync_type",
	"init_data",
	"status",
	"create_user",
	"create_time",
	"update_user",
	"update_time",
	"province_code",
	"resource_pool_code" 
)
VALUES
	(
		'2',
		'登录日志元数据',
		'初始化元数据,请勿修改与删除',
		'com.botany.smcp',
		'record',
		'avro',
		'1',
		'1',
		NULL,
		NULL,
		NULL,
		NULL,
		NULL,
	NULL 
	);
INSERT INTO "public"."artemis_schema" (
	"id",
	"name",
	"description",
	"namespace",
	"type",
	"sync_type",
	"init_data",
	"status",
	"create_user",
	"create_time",
	"update_user",
	"update_time",
	"province_code",
	"resource_pool_code" 
)
VALUES
	(
		'3',
		'金库日志元数据',
		'初始化元数据,请勿修改与删除',
		'com.botany.smcp',
		'record',
		'avro',
		'1',
		'1',
		NULL,
		NULL,
		NULL,
		NULL,
		NULL,
	NULL 
	);
INSERT INTO "public"."artemis_schema" (
	"id",
	"name",
	"description",
	"namespace",
	"type",
	"sync_type",
	"init_data",
	"status",
	"create_user",
	"create_time",
	"update_user",
	"update_time",
	"province_code",
	"resource_pool_code" 
)
VALUES
	(
		'4',
		'网络会话日志元数据',
		'初始化元数据,请勿修改与删除',
		'com.botany.smcp',
		'record',
		'avro',
		'1',
		'1',
		NULL,
		NULL,
		'admin',
		'2021-08-16 10:49:13',
		'',
		'' 
	);
INSERT INTO "public"."artemis_schema" (
	"id",
	"name",
	"description",
	"namespace",
	"type",
	"sync_type",
	"init_data",
	"status",
	"create_user",
	"create_time",
	"update_user",
	"update_time",
	"province_code",
	"resource_pool_code" 
)
VALUES
	(
		'5',
		'操作日志元数据',
		'初始化元数据,请勿修改与删除',
		'com.botany.smcp',
		'record',
		'avro',
		'1',
		'1',
		NULL,
		NULL,
		'admin',
		'2021-08-11 13:51:39',
		'',
		'' 
	);
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601001', '1', 'id', 'ID', 'string', NULL, '1' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601002', '1', 'sessionID', 'session', 'string', NULL, '2' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601003', '1', 'sourceIp', '登录IP', 'string', NULL, '3' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601004', '1', 'sourceIpNum', '登录IP数字格式', 'string', NULL, '4' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601005', '1', 'logType', '日志类型', 'string', NULL, '5' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601006', '1', 'operateTime', '操作时间', 'string', NULL, '6' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601007', '1', 'operate_Date', '操作日期', 'string', NULL, '7' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601008', '1', 'operate_Time', '操作时分秒', 'string', NULL, '8' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601009', '1', 'operate_Week', '操作星期', 'string', NULL, '9' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601010', '1', 'gatherTime', '采集时间', 'string', NULL, '10' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601011', '1', 'firstTypeID', '一级菜单ID', 'string', NULL, '11' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601012', '1', 'firstTypeName', '一级菜单', 'string', NULL, '12' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601013', '1', 'secondTypeID', '二级菜单ID', 'string', NULL, '13' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601014', '1', 'secondTypeName', '二级菜单', 'string', NULL, '14' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601015', '1', 'thirdTypeID', '三级菜单ID', 'string', NULL, '15' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601016', '1', 'thirdTypeName', '三级菜单', 'string', NULL, '16' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601017', '1', 'operateCode', '操作编码', 'string', NULL, '17' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601018', '1', 'operateName', '操作名称', 'string', NULL, '18' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601019', '1', 'operateResult', '操作结果', 'string', NULL, '19' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601020', '1', 'operateObjId', '操作对象ID', 'string', NULL, '20' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601021', '1', 'operateObjName', '操作对象', 'string', NULL, '21' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601022', '1', 'operateContent', '操作描述', 'string', NULL, '22' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601023', '1', 'workOrderNumber', '工单号', 'string', NULL, '23' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601024', '1', 'holiday', '节假日', 'string', NULL, '24' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601025', '1', 'workingTime', '工作时间', 'string', NULL, '25' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601026', '1', 'eventLevel', '事件级别', 'string', NULL, '26' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601027', '1', 'coffersSession', '金库会话ID', 'string', NULL, '27' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601028', '1', 'rawLog', '原始日志', 'string', NULL, '28' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601029', '1', 'logSourceType', '日志来源', 'string', NULL, '29' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601030', '1', 'loginName', '主帐号', 'string', NULL, '30' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601031', '1', 'name', '用户姓名', 'string', NULL, '31' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601032', '1', 'type', '主帐号类型ID', 'string', NULL, '32' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601033', '1', 'externalUserType', '主帐号类型', 'string', NULL, '33' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601034', '1', 'userLocation', '主帐号地域编码', 'string', NULL, '34' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601035', '1', 'userLocationName', '主帐号地域', 'string', NULL, '35' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601036', '1', 'status', '主帐号状态', 'string', NULL, '36' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601037', '1', 'tel', '用户手机号', 'string', NULL, '37' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601038', '1', 'org', '组织结构ID', 'string', NULL, '38' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601039', '1', 'orgName', '组织机构', 'string', NULL, '39' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601040', '1', 'organizationType', '归属组织机构编码', 'string', NULL, '40' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601041', '1', 'companyName', '用户厂商', 'string', NULL, '41' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601042', '1', 'userRiskLevel', '用户级别', 'string', NULL, '42' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601043', '1', 'orgPathName', '组织机构全路径', 'string', NULL, '43' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601044', '1', 'userSensitive', '主帐号是否涉敏', 'string', NULL, '44' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601045', '1', 'modifyAttribute', '修改属性', 'string', NULL, '45' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601046', '1', 'opObjInfo', '操作对象信息', 'string', NULL, '46' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601047', '1', 'provinceCode', '省份编码', 'string', NULL, '47' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601048', '1', 'resourcePoolCode', '资源池编码', 'string', NULL, '48' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601049', '1', 'match_all', '日志全文', 'string', NULL, '49' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601050', '1', 'assetTypeName', '资源类型', 'string', NULL, '50' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601051', '1', 'assetIp', '资源IP', 'string', NULL, '51' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601052', '1', 'assetGroupName', '资源组名称', 'string', NULL, '52' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601053', '1', 'opOrgName', '操作对象组织机构', 'string', NULL, '53' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601054', '1', 'extendField1', '扩展字段1', 'string', NULL, '54' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601055', '1', 'extendField2', '扩展字段2', 'string', NULL, '55' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601056', '1', 'extendField3', '扩展字段3', 'string', NULL, '56' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601057', '1', 'extendField4', '扩展字段4', 'string', NULL, '57' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601058', '1', 'extendField5', '扩展字段5', 'string', NULL, '58' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601059', '1', 'extendField6', '扩展字段6', 'string', NULL, '59' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601060', '1', 'extendField7', '扩展字段7', 'string', NULL, '60' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601061', '1', 'extendField8', '扩展字段8', 'string', NULL, '61' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601062', '1', 'extendField9', '扩展字段9', 'string', NULL, '62' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008601063', '1', 'extendField10', '扩展字段10', 'string', NULL, '63' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602058', '2', 'tel', '用户手机号', 'string', NULL, '58' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602063', '2', 'userRiskLevel', '用户级别', 'string', NULL, '63' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602001', '2', 'id', 'ID', 'string', NULL, '1' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602002', '2', 'sessionID', 'session', 'string', NULL, '2' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602003', '2', 'sourceIp', '登录IP', 'string', NULL, '3' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602004', '2', 'sourceIpNum', '登录IP数字格式', 'string', NULL, '4' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602005', '2', 'logType', '日志类型', 'string', NULL, '5' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602006', '2', 'operateTime', '操作时间', 'string', NULL, '6' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602007', '2', 'operate_Date', '操作日期', 'string', NULL, '7' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602008', '2', 'operate_Time', '操作时分秒', 'string', NULL, '8' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602009', '2', 'operate_Week', '操作星期', 'string', NULL, '9' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602010', '2', 'gatherTime', '采集时间', 'string', NULL, '10' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602011', '2', 'firstTypeID', '一级菜单ID', 'string', NULL, '11' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602012', '2', 'firstTypeName', '一级菜单', 'string', NULL, '12' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602013', '2', 'secondTypeID', '二级菜单ID', 'string', NULL, '13' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602014', '2', 'secondTypeName', '二级菜单', 'string', NULL, '14' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602015', '2', 'thirdTypeID', '三级菜单ID', 'string', NULL, '15' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602016', '2', 'thirdTypeName', '三级菜单', 'string', NULL, '16' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602017', '2', 'operateCode', '操作编码', 'string', NULL, '17' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602018', '2', 'operateName', '操作名称', 'string', NULL, '18' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602019', '2', 'operateResult', '操作结果', 'string', NULL, '19' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602020', '2', 'operateObjId', '操作对象ID', 'string', NULL, '20' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602021', '2', 'operateObjName', '操作对象名称', 'string', NULL, '21' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602022', '2', 'operateContent', '操作描述', 'string', NULL, '22' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602023', '2', 'logSourceType', '日志来源', 'string', NULL, '23' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602024', '2', 'workOrderNumber', '工单号', 'string', NULL, '24' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602025', '2', 'holiday', '节假日', 'string', NULL, '25' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602026', '2', 'workingTime', '工作时间', 'string', NULL, '26' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602027', '2', 'eventLevel', '事件级别', 'string', NULL, '27' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602028', '2', 'rawLog', '原始日志', 'string', NULL, '28' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602029', '2', 'assetType', '资源大类', 'string', NULL, '29' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602030', '2', 'assetTypeMark', '资源小类ID', 'string', NULL, '30' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602031', '2', 'assetTypeMarkName', '资源小类', 'string', NULL, '31' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602032', '2', 'assetId', '资源ID', 'string', NULL, '32' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602033', '2', 'assetName', '资源名称', 'string', NULL, '33' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602034', '2', 'assetIp', '资源IP', 'string', NULL, '34' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602035', '2', 'appUrl', '资产域名', 'string', NULL, '35' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602036', '2', 'assetArea', '资源地域编码', 'string', NULL, '36' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602037', '2', 'assetAreaName', '资源地域', 'string', NULL, '37' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602038', '2', 'belongSystem', '所属IT系统ID', 'string', NULL, '38' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602039', '2', 'belongSystemName', '所属IT系统', 'string', NULL, '39' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602040', '2', 'assetGroup', '资源组ID', 'string', NULL, '40' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602041', '2', 'assetGroupName', '资源组', 'string', NULL, '41' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602042', '2', 'assetPort', '资源端口', 'string', NULL, '42' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602043', '2', 'assetMac', '资源物理地址', 'string', NULL, '43' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602044', '2', 'accountId', '从帐号ID', 'string', NULL, '44' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602045', '2', 'account', '从帐号', 'string', NULL, '45' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602046', '2', 'accountType', '从帐号类型ID', 'string', NULL, '46' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602047', '2', 'accountTypeName', '从帐号类型', 'string', NULL, '47' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602048', '2', 'accountStatus', '从帐号状态', 'string', NULL, '48' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602049', '2', 'accountOrgName', '从帐号组织机构', 'string', NULL, '49' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602050', '2', 'accountSensitive', '从帐号是否涉敏', 'string', NULL, '50' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602051', '2', 'loginName', '主帐号', 'string', NULL, '51' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602052', '2', 'name', '用户姓名', 'string', NULL, '52' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602053', '2', 'type', '主帐号类型ID', 'string', NULL, '53' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602054', '2', 'externalUserType', '主帐号类型', 'string', NULL, '54' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602055', '2', 'userLocation', '主帐号地域编码', 'string', NULL, '55' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602056', '2', 'userLocationName', '主帐号地域', 'string', NULL, '56' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602057', '2', 'status', '主帐号状态', 'string', NULL, '57' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602059', '2', 'org', '组织结构ID', 'string', NULL, '59' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602060', '2', 'orgName', '组织机构', 'string', NULL, '60' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602061', '2', 'organizationType', '归属组织机构编码', 'string', NULL, '61' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602062', '2', 'companyName', '用户厂商', 'string', NULL, '62' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602064', '2', 'userSensitive', '主帐号是否涉敏', 'string', NULL, '64' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602065', '2', 'coffersSession', '金库会话ID', 'string', NULL, '65' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602066', '2', 'sceneId', '金库场景ID', 'string', NULL, '66' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602067', '2', 'sceneName', '金库场景名称', 'string', NULL, '67' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602068', '2', 'coffersApprovalSid', '金库审批流水', 'string', NULL, '68' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602069', '2', 'sceneType', '金库场景类别', 'string', NULL, '69' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602070', '2', 'coffersStatus', '金库状态', 'string', NULL, '70' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602071', '2', 'approveSource', '金库审批来源', 'string', NULL, '71' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602072', '2', 'coffersApplyId', '金库申请ID', 'string', NULL, '72' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602073', '2', 'customerIp', '客户端IP', 'string', NULL, '73' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602074', '2', 'customerAddress', '客户端地址', 'string', NULL, '74' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602075', '2', 'customerName', '客户端名称', 'string', NULL, '75' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602076', '2', 'customerPort', '客户端端口', 'string', NULL, '76' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602077', '2', 'customerMac', '客户端MAC地址', 'string', NULL, '77' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602078', '2', 'customerCpuSerial', '客户端CPU序列号', 'string', NULL, '78' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602079', '2', 'sso', '是否4A登录', 'string', NULL, '79' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602080', '2', 'toProvinceCode', '本地查询的外省份ID', 'string', NULL, '80' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602081', '2', 'toProvinceName', '本地查询的外省份名称', 'string', NULL, '81' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602082', '2', 'fromProvinceCode', '本地被查询的外省份ID', 'string', NULL, '82' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602083', '2', 'fromProvinceName', '本地被查询的外省份名称', 'string', NULL, '83' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602084', '2', 'engineIp', '引擎ip', 'string', NULL, '84' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602085', '2', 'engineType', '引擎类型', 'string', NULL, '85' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602086', '2', 'assetVisitSession', '资源访问会话', 'string', NULL, '86' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602087', '2', 'protocol', '协议', 'string', NULL, '87' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602088', '2', 'token', '代填票据', 'string', NULL, '88' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602089', '2', 'provinceCode', '省份编码', 'string', NULL, '89' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602090', '2', 'resourcePoolCode', '资源池编码', 'string', NULL, '90' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008602091', '2', 'match_all', '日志全文', 'string', NULL, '91' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603029', '3', 'appAuthType', '认证类型', 'string', NULL, '29' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603030', '3', 'sso', '是否通过4A登录', 'string', NULL, '30' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603031', '3', 'assetType', '资源大类', 'string', NULL, '31' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603032', '3', 'assetTypeMark', '资源小类ID', 'string', NULL, '32' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603033', '3', 'assetTypeMarkName', '资源小类', 'string', NULL, '33' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603034', '3', 'assetId', '资源ID', 'string', NULL, '34' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603035', '3', 'assetName', '资源名称', 'string', NULL, '35' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603036', '3', 'assetIp', '资源IP', 'string', NULL, '36' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603037', '3', 'appUrl', '资产域名', 'string', NULL, '37' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603038', '3', 'assetArea', '资源地域编码', 'string', NULL, '38' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603001', '3', 'id', 'ID', 'string', NULL, '1' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603002', '3', 'order', '执行顺序', 'string', NULL, '2' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603003', '3', 'sessionID', 'session', 'string', NULL, '3' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603004', '3', 'sourceIp', '登录IP', 'string', NULL, '4' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603005', '3', 'sourceIpNum', '登录IP数字格式', 'string', NULL, '5' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603006', '3', 'logType', '日志类型', 'string', NULL, '6' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603007', '3', 'operateTime', '操作时间', 'string', NULL, '7' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603008', '3', 'operate_Date', '操作日期', 'string', NULL, '8' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603009', '3', 'operate_Time', '操作时分秒', 'string', NULL, '9' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603010', '3', 'operate_Week', '操作星期', 'string', NULL, '10' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603011', '3', 'gatherTime', '采集时间', 'string', NULL, '11' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603012', '3', 'firstTypeID', '一级菜单ID', 'string', NULL, '12' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603013', '3', 'firstTypeName', '一级菜单', 'string', NULL, '13' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603014', '3', 'secondTypeID', '二级菜单ID', 'string', NULL, '14' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603015', '3', 'secondTypeName', '二级菜单', 'string', NULL, '15' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603016', '3', 'thirdTypeID', '三级菜单ID', 'string', NULL, '16' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603017', '3', 'thirdTypeName', '三级菜单', 'string', NULL, '17' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603018', '3', 'operateCode', '操作编码', 'string', NULL, '18' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603019', '3', 'operateName', '操作名称', 'string', NULL, '19' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603020', '3', 'operateResult', '操作结果', 'string', NULL, '20' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603021', '3', 'operateObjId', '操作对象ID', 'string', NULL, '21' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603022', '3', 'operateObjName', '操作对象', 'string', NULL, '22' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603023', '3', 'workOrderNumber', '工单号', 'string', NULL, '23' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603024', '3', 'holiday', '节假日', 'string', NULL, '24' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603025', '3', 'workingTime', '工作时间', 'string', NULL, '25' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603026', '3', 'eventLevel', '事件级别', 'string', NULL, '26' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603027', '3', 'rawLog', '原始日志', 'string', NULL, '27' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603028', '3', 'logSourceType', '日志来源', 'string', NULL, '28' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603039', '3', 'assetAreaName', '资源地域', 'string', NULL, '39' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603040', '3', 'belongSystem', '所属IT系统ID', 'string', NULL, '40' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603041', '3', 'belongSystemName', '所属IT系统', 'string', NULL, '41' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603042', '3', 'assetGroup', '资源组ID', 'string', NULL, '42' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603043', '3', 'assetGroupName', '资源组', 'string', NULL, '43' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603044', '3', 'accountId', '从帐号ID', 'string', NULL, '44' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603045', '3', 'account', '从帐号', 'string', NULL, '45' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603046', '3', 'accountType', '从帐号类型ID', 'string', NULL, '46' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603047', '3', 'accountTypeName', '从帐号类型', 'string', NULL, '47' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603048', '3', 'accountStatus', '从帐号状态', 'string', NULL, '48' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603049', '3', 'accountOrgName', '从帐号组织机构', 'string', NULL, '49' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603050', '3', 'accountSensitive', '从帐号是否涉敏', 'string', NULL, '50' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603051', '3', 'loginName', '主帐号', 'string', NULL, '51' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603052', '3', 'name', '用户姓名', 'string', NULL, '52' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603053', '3', 'type', '主帐号类型ID', 'string', NULL, '53' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603054', '3', 'externalUserType', '主帐号类型', 'string', NULL, '54' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603055', '3', 'userLocation', '主帐号地域编码', 'string', NULL, '55' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603056', '3', 'userLocationName', '主帐号地域', 'string', NULL, '56' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603057', '3', 'status', '主帐号状态', 'string', NULL, '57' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603058', '3', 'tel', '用户手机号', 'string', NULL, '58' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603059', '3', 'org', '组织结构ID', 'string', NULL, '59' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603060', '3', 'orgName', '组织机构', 'string', NULL, '60' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603061', '3', 'organizationType', '归属组织机构编码', 'string', NULL, '61' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603062', '3', 'companyName', '用户厂商', 'string', NULL, '62' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603063', '3', 'userRiskLevel', '用户级别', 'string', NULL, '63' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603064', '3', 'userSensitive', '主帐号是否涉敏', 'string', NULL, '64' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603065', '3', 'sceneId', '金库场景ID', 'string', NULL, '65' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603066', '3', 'sceneName', '金库场景名称', 'string', NULL, '66' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603067', '3', 'sceneType', '金库场景类型', 'string', NULL, '67' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603068', '3', 'authMode', '金库场景授权方式', 'string', NULL, '68' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603069', '3', 'visitMode', '金库访问方式', 'string', NULL, '69' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603070', '3', 'authCondition', '金库授权条件', 'string', NULL, '70' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603071', '3', 'applyStartTime', '金库开始时间', 'string', NULL, '71' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603072', '3', 'applyEndTime', '金库结束时间', 'string', NULL, '72' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603073', '3', 'applyTimeScope', '金库申请使用时间段', 'string', NULL, '73' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603074', '3', 'pantheonStatus', '金库状态', 'string', NULL, '74' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603075', '3', 'applyResult', '金库授权结果', 'string', NULL, '75' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603076', '3', 'smsContent', '金库短信内容', 'string', NULL, '76' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603077', '3', 'approveSource', '金库审批来源', 'string', NULL, '77' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603078', '3', 'isPantheon', '是否金库', 'string', NULL, '78' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603079', '3', 'triggerMode', '金库触发方式', 'string', NULL, '79' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603080', '3', 'applyReason', '金库原因', 'string', NULL, '80' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603081', '3', 'approveUser', '协同操作人主帐号', 'string', NULL, '81' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603082', '3', 'approveUserName', '协同操作人姓名', 'string', NULL, '82' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603083', '3', 'approveOrg', '协同操作人组织机构ID', 'string', NULL, '83' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603084', '3', 'approveOrgName', '协同操作人组织机构', 'string', NULL, '84' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603085', '3', 'approveUserTel', '协同操作人手机号', 'string', NULL, '85' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603086', '3', 'approveRegionCode', '协同操作人地域编码', 'string', NULL, '86' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603087', '3', 'approveRegionName', '协同操作人地域名称', 'string', NULL, '87' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603088', '3', 'pantheonApplyId', '金库申请ID', 'string', NULL, '88' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603089', '3', 'coffersApprovalSid', '金库审批流水', 'string', NULL, '89' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603090', '3', 'coffersSession', '金库会话ID', 'string', NULL, '90' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603091', '3', 'workOrderType', '工单类型', 'string', NULL, '91' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603092', '3', 'businessType', '所属系统类型', 'string', NULL, '92' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603093', '3', 'businessName', '系统名称', 'string', NULL, '93' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603094', '3', 'customerIp', '客户端IP', 'string', NULL, '94' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603095', '3', 'customerAddress', '客户端地址', 'string', NULL, '95' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603096', '3', 'customerName', '客户端名称', 'string', NULL, '96' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603097', '3', 'customerPort', '客户端端口', 'string', NULL, '97' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603098', '3', 'customerMac', '客户端MAC地址', 'string', NULL, '98' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603099', '3', 'customerCpuSerial', '客户端CPU序列号', 'string', NULL, '99' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603100', '3', 'fortIp', '堡垒机IP', 'string', NULL, '100' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603101', '3', 'operateCommand', '操作命令', 'string', NULL, '101' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603102', '3', 'operateCommandPath', '操作路径', 'string', NULL, '102' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603103', '3', 'sessionType', '会话类型', 'string', NULL, '103' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603104', '3', 'provinceCode', '省份编码', 'string', NULL, '104' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603105', '3', 'resourcePoolCode', '资源池编码', 'string', NULL, '105' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008603106', '3', 'match_all', '日志全文', 'string', NULL, '106' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604001', '4', 'customerIp', '客户端ip', 'string', NULL, '0' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604002', '4', 'assetIp', '目的ip', 'string', NULL, '1' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604003', '4', 'assetPort', '目的端口', 'string', NULL, '2' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604004', '4', 'duration', '持续时长', 'string', NULL, '3' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604005', '4', 'startTime', '开始时间', 'string', NULL, '4' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604006', '4', 'endTime', '结束时间', 'string', NULL, '5' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604007', '4', 'videoSize', '录像文件大小', 'string', NULL, '6' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604008', '4', 'playPath', '播放路径', 'string', NULL, '7' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604009', '4', 'videoPath', '录像文件路径', 'string', NULL, '8' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604010', '4', 'videoName', '录像名称', 'string', NULL, '9' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604011', '4', 'engineIp', '引擎ip', 'string', NULL, '10' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604012', '4', 'engineType', '引擎类型', 'string', NULL, '11' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604013', '4', 'flowNum', '流量', 'string', NULL, '12' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604014', '4', 'operateTime', '操作时间', 'string', NULL, '13' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604015', '4', 'logType', '日志类型', 'string', NULL, '14' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604016', '4', 'gatherTime', '采集时间', 'string', NULL, '15' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604017', '4', 'protocol', '协议', 'string', NULL, '16' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604018', '4', 'operatingNum', '操作记录数', 'string', NULL, '17' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604019', '4', 'order', '执行顺序', 'string', NULL, '18' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604020', '4', 'assetVisitSession', '资源访问会话', 'string', NULL, '19' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604021', '4', 'id', 'ID', 'string', NULL, '20' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604022', '4', 'customerPort', '源端口', 'string', NULL, '21' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604023', '4', 'status', '状态', 'string', NULL, '22' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604024', '4', 'sessionID', 'session', 'string', NULL, '23' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604025', '4', 'coffersSession', '金库会话ID', 'string', NULL, '24' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604026', '4', 'assetType', '资源大类', 'string', NULL, '25' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604027', '4', 'assetTypeMark', '资源小类ID', 'string', NULL, '26' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604028', '4', 'assetTypeMarkName', '资源小类', 'string', NULL, '27' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604029', '4', 'assetId', '资源ID', 'string', NULL, '28' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604030', '4', 'assetName', '资源名称', 'string', NULL, '29' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604031', '4', 'assetArea', '资源地域编码', 'string', NULL, '30' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604032', '4', 'assetAreaName', '资源地域', 'string', NULL, '31' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604033', '4', 'assetGroup', '资源组ID', 'string', NULL, '32' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604034', '4', 'assetGroupName', '资源组', 'string', NULL, '33' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604035', '4', 'accountId', '从帐号ID', 'string', NULL, '34' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604036', '4', 'account', '从帐号', 'string', NULL, '35' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604037', '4', 'loginName', '主帐号', 'string', NULL, '36' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604038', '4', 'name', '用户姓名', 'string', NULL, '37' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604046', '4', 'org', '组织机构ID', 'string', NULL, '38' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604039', '4', 'provinceCode', '省份编码', 'string', NULL, '39' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604040', '4', 'resourcePoolCode', '资源池编码', 'string', NULL, '40' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604041', '4', 'operateName', '操作', 'string', NULL, '41' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604042', '4', 'operateContent', '操作描述', 'string', NULL, '42' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604043', '4', 'operateResult', '操作结果', 'string', NULL, '43' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604044', '4', 'guac_timestamp', '录像时间戳', 'string', NULL, '44' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604045', '4', 'match_all', '日志全文', 'string', NULL, '45' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604047', '4', 'moduleCode', '模块编号', 'string', '', '46' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008604048', '4', 'moduleName', '模块名称', 'string', '', '47' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605001', '5', 'id', 'ID', 'string', NULL, '1' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605002', '5', 'order', '执行顺序', 'string', NULL, '2' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605003', '5', 'sessionID', 'session', 'string', NULL, '3' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605004', '5', 'sourceIp', '登录IP', 'string', NULL, '4' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605005', '5', 'sourceIpNum', '登录IP数字格式', 'string', NULL, '5' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605006', '5', 'logType', '日志类型', 'string', NULL, '6' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605007', '5', 'operateTime', '操作时间', 'string', NULL, '7' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605008', '5', 'operate_Date', '操作日期', 'string', NULL, '8' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605009', '5', 'operate_Time', '操作时分秒', 'string', NULL, '9' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605010', '5', 'operate_Week', '操作星期', 'string', NULL, '10' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605011', '5', 'gatherTime', '采集时间', 'string', NULL, '11' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605012', '5', 'firstTypeID', '一级菜单ID', 'string', NULL, '12' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605013', '5', 'firstTypeName', '一级菜单', 'string', NULL, '13' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605014', '5', 'secondTypeID', '二级菜单ID', 'string', NULL, '14' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605015', '5', 'secondTypeName', '二级菜单', 'string', NULL, '15' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605016', '5', 'thirdTypeID', '三级菜单ID', 'string', NULL, '16' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605017', '5', 'thirdTypeName', '三级菜单', 'string', NULL, '17' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605018', '5', 'operateCode', '操作编码', 'string', NULL, '18' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605019', '5', 'operateName', '操作名称', 'string', NULL, '19' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605020', '5', 'operateResult', '操作结果', 'string', NULL, '20' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605021', '5', 'operateObjId', '操作对象ID', 'string', NULL, '21' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605022', '5', 'operateObjName', '操作对象', 'string', NULL, '22' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605023', '5', 'startTime', '开始时间', 'string', NULL, '23' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605024', '5', 'endTime', '结束时间', 'string', NULL, '24' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605025', '5', 'operateContent', '操作描述', 'string', NULL, '25' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605026', '5', 'workOrderNumber', '工单号', 'string', NULL, '26' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605027', '5', 'holiday', '节假日', 'string', NULL, '27' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605028', '5', 'workingTime', '工作时间', 'string', NULL, '28' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605029', '5', 'eventLevel', '事件级别', 'string', NULL, '29' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605030', '5', 'coffersApprovalSid', '金库审批流水', 'string', NULL, '30' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605031', '5', 'coffersSession', '金库会话ID', 'string', NULL, '31' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605032', '5', 'rawLog', '原始日志', 'string', NULL, '32' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605033', '5', 'logSourceType', '日志来源', 'string', NULL, '33' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605034', '5', 'appAuthType', '认证类型', 'string', NULL, '34' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605035', '5', 'sso', '是否通过4A登录', 'string', NULL, '35' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605036', '5', 'assetType', '资源大类', 'string', NULL, '36' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605037', '5', 'assetTypeMark', '资源小类ID', 'string', NULL, '37' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605038', '5', 'assetTypeMarkName', '资源小类', 'string', NULL, '38' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605039', '5', 'assetId', '资源ID', 'string', NULL, '39' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605040', '5', 'assetName', '资源名称', 'string', NULL, '40' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605041', '5', 'assetIp', '资源IP', 'string', NULL, '41' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605042', '5', 'appUrl', '资产域名', 'string', NULL, '42' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605043', '5', 'assetArea', '资源地域编码', 'string', NULL, '43' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605044', '5', 'assetAreaName', '资源地域', 'string', NULL, '44' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605045', '5', 'belongSystem', '所属IT系统ID', 'string', NULL, '45' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605046', '5', 'belongSystemName', '所属IT系统', 'string', NULL, '46' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605047', '5', 'assetGroup', '资源组ID', 'string', NULL, '47' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605048', '5', 'assetGroupName', '资源组', 'string', NULL, '48' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605049', '5', 'assetPort', '资源端口', 'string', NULL, '49' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605050', '5', 'assetMac', '资源物理地址', 'string', NULL, '50' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605051', '5', 'accountId', '从帐号ID', 'string', NULL, '51' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605052', '5', 'account', '从帐号', 'string', NULL, '52' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605053', '5', 'accountType', '从帐号类型ID', 'string', NULL, '53' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605054', '5', 'accountTypeName', '从帐号类型', 'string', NULL, '54' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605055', '5', 'accountStatus', '从帐号状态', 'string', NULL, '55' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605056', '5', 'accountOrgName', '从帐号组织机构', 'string', NULL, '56' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605057', '5', 'accountSensitive', '从帐号是否涉敏', 'string', NULL, '57' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605058', '5', 'loginName', '主帐号', 'string', NULL, '58' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605059', '5', 'name', '用户姓名', 'string', NULL, '59' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605060', '5', 'type', '主帐号类型ID', 'string', NULL, '60' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605061', '5', 'externalUserType', '主帐号类型', 'string', NULL, '61' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605062', '5', 'userLocation', '主帐号地域编码', 'string', NULL, '62' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605063', '5', 'userLocationName', '主帐号地域', 'string', NULL, '63' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605064', '5', 'status', '主帐号状态', 'string', NULL, '64' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605065', '5', 'tel', '用户手机号', 'string', NULL, '65' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605066', '5', 'org', '组织结构ID', 'string', NULL, '66' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605067', '5', 'orgName', '组织机构', 'string', NULL, '67' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605068', '5', 'organizationType', '归属组织机构编码', 'string', NULL, '68' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605069', '5', 'companyName', '用户厂商', 'string', NULL, '69' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605070', '5', 'userRiskLevel', '用户级别', 'string', NULL, '70' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605071', '5', 'userSensitive', '主帐号是否涉敏', 'string', NULL, '71' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605072', '5', 'isBatchOp', '是否批量操作', 'string', NULL, '72' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605073', '5', 'sensPolicyId', '涉敏策略ID', 'string', NULL, '73' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605074', '5', 'sensDataCode', '涉敏数据编码', 'string', NULL, '74' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605075', '5', 'sensAccessType', '访问方式', 'string', NULL, '75' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605076', '5', 'sensOpObj', '涉敏操作对象', 'string', NULL, '76' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605077', '5', 'sensRuleInfo', '涉敏内容规则', 'string', NULL, '77' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605078', '5', 'sensSystemId', '系统编号', 'string', NULL, '78' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605079', '5', 'sensOpType', '操作类型编号', 'string', NULL, '79' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605080', '5', 'sensLevel', '敏感级别', 'string', NULL, '80' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605081', '5', 'sensPolicyDesc', '策略描述', 'string', NULL, '81' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605082', '5', 'sensDataName', '数据名称', 'string', NULL, '82' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605083', '5', 'sensDataRange', '数据范围', 'string', NULL, '83' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605084', '5', 'sensCert', '凭证', 'string', NULL, '84' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605085', '5', 'sensCertType', '凭证类型', 'string', NULL, '85' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605086', '5', 'isFuzz', '是否模糊化', 'string', NULL, '86' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605087', '5', 'opContentIsSens', '操作内容是否涉敏', 'string', NULL, '87' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605088', '5', 'businessTypeCode', '业务类型编号', 'string', NULL, '88' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605089', '5', 'businessSystemName', '业务系统名称', 'string', NULL, '89' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605090', '5', 'workOrderType', '工单类型', 'string', NULL, '90' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605091', '5', 'businessType', '所属系统类型', 'string', NULL, '91' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605092', '5', 'businessName', '系统名称', 'string', NULL, '92' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605093', '5', 'systemId', '系统ID', 'string', NULL, '93' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605094', '5', 'protocol', '协议', 'string', NULL, '94' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605095', '5', 'proxyType', '代理类型', 'string', NULL, '95' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605096', '5', 'processName', '进程名称', 'string', NULL, '96' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605097', '5', 'flowNum', '流量', 'string', NULL, '97' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605098', '5', 'duration', '持续时间', 'string', NULL, '98' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605099', '5', 'operatingNum', '操作记录数', 'string', NULL, '99' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605100', '5', 'devLevel', '运维操作风险级别', 'string', NULL, '100' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605101', '5', 'streamFlag', '上下行标识', 'string', NULL, '101' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605102', '5', 'returnFlag', '操作返回值', 'string', NULL, '102' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605103', '5', 'blockType', '阻断类型', 'string', NULL, '103' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605104', '5', 'blockResult', '阻断结果', 'string', NULL, '104' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605105', '5', 'proxyPort', '代理端口', 'string', NULL, '105' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605106', '5', 'videoSize', '录像大小', 'string', NULL, '106' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605107', '5', 'playPath', '播放路径', 'string', NULL, '107' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605108', '5', 'videoPath', '录像路径', 'string', NULL, '108' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605109', '5', 'videoName', '录像名称', 'string', NULL, '109' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605110', '5', 'videoStartTime', '录像开始时间', 'string', NULL, '110' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605111', '5', 'videoEndTime', '录像结束时间', 'string', NULL, '111' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605112', '5', 'rdpContent', 'rdp操作', 'string', NULL, '112' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605113', '5', 'videoDuration', '录像时长', 'string', NULL, '113' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605114', '5', 'sqlResult', 'sql操作结果文件', 'string', NULL, '114' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605115', '5', 'connectResult', '连接结果', 'string', NULL, '115' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605116', '5', 'customerIp', '客户端IP', 'string', NULL, '116' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605117', '5', 'customerAddress', '客户端地址', 'string', NULL, '117' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605118', '5', 'customerName', '客户端名称', 'string', NULL, '118' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605119', '5', 'customerPort', '客户端端口', 'string', NULL, '119' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605120', '5', 'customerMac', '客户端MAC地址', 'string', NULL, '120' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605121', '5', 'customerCpuSerial', '客户端CPU序列号', 'string', NULL, '121' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605122', '5', 'engineIp', '引擎ip', 'string', NULL, '122' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605125', '5', 'operateCommandPath', '操作路径', 'string', NULL, '125' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605126', '5', 'sessionType', '会话类型', 'string', NULL, '126' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605127', '5', 'sqlExecute', 'SQL是否执行', 'string', NULL, '127' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605128', '5', 'token', '代填票据', 'string', NULL, '128' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605129', '5', 'sqlIsBiz', '是否业务SQL', 'string', NULL, '129' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605130', '5', 'operateTable', '操作表名', 'string', NULL, '130' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605131', '5', 'assetVisitSession', '资源访问会话', 'string', NULL, '131' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605132', '5', 'provinceCode', '省份编码', 'string', NULL, '132' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605133', '5', 'resourcePoolCode', '资源池编码', 'string', NULL, '133' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605134', '5', 'sceneId', '金库场景ID', 'string', NULL, '134' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605135', '5', 'guac_timestamp', '录像时间戳', 'string', NULL, '135' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605136', '5', 'match_all', '日志全文', 'string', NULL, '136' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605123', '5', 'engineType', '引擎类型', 'string', NULL, '123' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605124', '5', 'operateCommand', '操作命令', 'string', NULL, '124' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605137', '5', 'accountName', '从账号名称', 'string', NULL, '137' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605138', '5', 'sceneName', '金库场景名称', 'string', NULL, '138' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605139', '5', 'pantheonStatus', '金库状态', 'string', NULL, '139' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605140', '5', 'appLogType', '应用日志类型', 'string', NULL, '140' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605141', '5', 'reservedA', '预留字段A', 'string', NULL, '141' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605142', '5', 'reservedB', '预留字段B', 'string', NULL, '142' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605143', '5', 'reservedC', '预留字段C', 'string', NULL, '143' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605144', '5', 'reservedD', '预留字段D', 'string', NULL, '144' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605145', '5', 'reservedE', '预留字段E', 'string', NULL, '145' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605146', '5', 'reservedF', '预留字段F', 'string', NULL, '146' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605147', '5', 'reservedG', '预留字段G', 'string', NULL, '147' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605148', '5', 'reservedH', '预留字段H', 'string', NULL, '148' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605149', '5', 'reservedI', '预留字段I', 'string', NULL, '149' );
INSERT INTO "public"."artemis_schema_field" ( "id", "schema_id", "field", "field_name", "field_type", "field_alias", "field_order" )
VALUES
	( '1008605150', '5', 'reservedJ', '预留字段J', 'string', NULL, '150' );