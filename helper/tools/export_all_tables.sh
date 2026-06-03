#!/bin/bash

# 数据库连接信息
DB_HOST="172.16.4.195"      # 数据库主机地址
DB_USER="secure"            # 数据库用户名
DB_PASS="8STRYXLCtn8"       # 数据库密码

# 输出目录和文件路径
OUTPUT_DIR="/tmp/csvs/tables"  # 输出目录
mkdir -p "$OUTPUT_DIR"      # 创建输出目录（如果不存在）
OUTPUT_FILE="$OUTPUT_DIR/all_tables.csv"

# 排除的数据库列表（逗号分隔）
# EXCLUDE_DBS="information_schema,mysql,performance_schema,sys"
EXCLUDE_DBS="information_schema,mysql,performance_schema,sys,vuln_prioritization_tech,asset_fingerprint_database,clover_guangdong,clover_hebei,clover_vul,_testemer_model,interface_model,luckyframe,plug_in_service,safety,tscheduler,vul_pass,vuln_service,webscanner"

# 创建临时CSV文件用于存储未排序的数据
TEMP_OUTPUT_FILE="$OUTPUT_DIR/all_tables_temp.csv"
echo "数据库类型,数据库名,表英文名,表中文名,模型描述,存储大小" > "$TEMP_OUTPUT_FILE"

# 获取所有数据库名
DATABASES=$(mysql -h"$DB_HOST" -u"$DB_USER" -p"$DB_PASS" -e "SHOW DATABASES;" | awk 'NR>1')

# 遍历每个数据库
for DB_NAME in $DATABASES; do
{
    # 检查是否需要排除当前数据库
    if [[ ",$EXCLUDE_DBS," == *",$DB_NAME,"* ]]; then
        echo "跳过数据库: $DB_NAME"
        continue
    fi

    echo "正在处理数据库: $DB_NAME"

    # 获取当前数据库的所有表名及基本信息
    mysql -h"$DB_HOST" -u"$DB_USER" -p"$DB_PASS" -D"$DB_NAME" --skip-column-names -e "
    SELECT 
        IF(COALESCE('MySQL', '') = '', '空', 'MySQL') AS db_type,
        IF(COALESCE('$DB_NAME', '') = '', '空', '$DB_NAME') AS db_name,
        IF(COALESCE(TABLE_NAME, '') = '', '空', TABLE_NAME) AS table_english_name,
        IF(COALESCE(TABLE_COMMENT, '') = '', '空', TABLE_COMMENT) AS table_chinese_name,
        IF(COALESCE('', '') = '', '空', '') AS model_description, -- 假设模型描述需要用户自行填写或从其他来源获取
        IF(COALESCE((DATA_LENGTH + INDEX_LENGTH) / 1024, '') = '', '空', (DATA_LENGTH + INDEX_LENGTH) / 1024) AS storage_size_kb -- 存储大小以KB为单位
    FROM INFORMATION_SCHEMA.TABLES
    WHERE TABLE_SCHEMA = '$DB_NAME';
    " | while IFS=$'\t' read -r DB_TYPE DB_NAME TABLE_ENGLISH_NAME TABLE_CHINESE_NAME MODEL_DESCRIPTION STORAGE_SIZE_KB; do
        # 过滤掉表名中包含 "copy"、"_bak" 或数字的表，以及指定的表
        if [[ "$TABLE" == *"-"* || "$TABLE_ENGLISH_NAME" == *"copy"* || "$TABLE_ENGLISH_NAME" == *"_bak"* || "$TABLE_ENGLISH_NAME" =~ [0-9] || \
              "$TABLE_ENGLISH_NAME" == "databasechangelog" || "$TABLE_ENGLISH_NAME" == "databasechangeloglock" ]]; then
            echo "跳过表: $TABLE_ENGLISH_NAME (数据库: $DB_NAME)"
            continue
        fi

        echo "正在处理表: $TABLE_ENGLISH_NAME (数据库: $DB_NAME)"

        # 对字段值进行转义处理，并替换空值为“空”
        DB_TYPE=$(echo "${DB_TYPE:-}" | sed 's/"/""/g')
        DB_NAME=$(echo "${DB_NAME:-}" | sed 's/"/""/g')
        TABLE_ENGLISH_NAME=$(echo "${TABLE_ENGLISH_NAME:-}" | sed 's/"/""/g')
        TABLE_CHINESE_NAME=$(echo "${TABLE_CHINESE_NAME:-}" | sed 's/"/""/g')
        MODEL_DESCRIPTION=$(echo "${MODEL_DESCRIPTION:-}" | sed 's/"/""/g')
        STORAGE_SIZE_KB=$(echo "${STORAGE_SIZE_KB:-}" | sed 's/"/""/g')

        # 如果字段为空或 NULL，则使用“空”占位
        [ -z "$DB_TYPE" ] && DB_TYPE="空"
        [ -z "$DB_NAME" ] && DB_NAME="空"
        [ -z "$TABLE_ENGLISH_NAME" ] && TABLE_ENGLISH_NAME="空"
        [ -z "$TABLE_CHINESE_NAME" ] && TABLE_CHINESE_NAME="空"
        [ -z "$MODEL_DESCRIPTION" ] && MODEL_DESCRIPTION="空"
        [ -z "$STORAGE_SIZE_KB" ] && STORAGE_SIZE_KB="空"

        # 将字段值用双引号包裹，并输出到临时CSV文件
        echo "\"${DB_TYPE}\",\"${DB_NAME}\",\"${TABLE_ENGLISH_NAME}\",\"${TABLE_CHINESE_NAME}\",\"${MODEL_DESCRIPTION}\",\"${STORAGE_SIZE_KB}\"" >> "$TEMP_OUTPUT_FILE"
    done
} &
done 

# 等待所有子进程执行完毕
wait

# 根据数据库名和表名对数据进行排序，并写入最终的输出文件
echo "数据库类型,数据库名,表英文名,表中文名,模型描述,存储大小" > "$OUTPUT_FILE"
cat "$TEMP_OUTPUT_FILE" | tail -n +2 | sort -t',' -k2,2 -k3,3 >> "$OUTPUT_FILE"

# 删除临时文件
rm "$TEMP_OUTPUT_FILE"

echo "数据已成功导出并排序到文件: $OUTPUT_FILE"