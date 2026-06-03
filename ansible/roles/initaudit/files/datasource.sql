INSERT INTO "public"."artemis_datasource_kafka" ( "id", "datasource_name", "datasource_description", "zookeeper", "brokers", "kafka_version", "status", "create_user", "create_time", "update_user", "update_time", "province_code", "resource_pool_code" )
VALUES
	( '1380150256527712258', 'kafka数据源', NULL, '10.215.127.67:2181', '10.215.127.67:9092', NULL, '1', 'admin', '2021-04-08 21:27:17', NULL, NULL, '', '' );
INSERT INTO "public"."artemis_datasource_redis" ( "id", "datasource_name", "datasource_description", "url", "password", "status", "create_user", "create_time", "update_user", "update_time", "province_code", "resource_pool_code" )
VALUES
	( '1380150429580500993', 'redis数据源', NULL, '10.215.127.67:6379', NULL, '1', 'admin', '2021-04-08 21:27:59', NULL, NULL, '', '' );
INSERT INTO "public"."artemis_datasource_es" (
	"id",
	"datasource_name",
	"datasource_description",
	"cluster_name",
	"cluster_address",
	"es_version",
	"status",
	"create_user",
	"create_time",
	"update_user",
	"update_time",
	"province_code",
	"resource_pool_code",
	"username",
	"password" 
)
VALUES
	(
		'1380150111274770434',
		'es数据源',
		NULL,
		'elasticsearch',
		'10.215.127.68:9200',
		'6.7.2',
		'1',
		'admin',
		'2021-04-08 21:26:43',
		'admin',
		'2021-07-27 17:02:44',
		'',
		'',
		NULL,
	'' 
	);