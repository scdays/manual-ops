#!/bin/bash

# 数据库连接信息
DB_HOST="172.16.4.195"      # 数据库主机地址
DB_USER="secure"            # 数据库用户名
DB_PASS="8STRYXLCtn8"       # 数据库密码

# 输出目录和文件路径
OUTPUT_DIR="/tmp/csvs/columns"  # 输出目录
mkdir -p "$OUTPUT_DIR"      # 创建输出目录（如果不存在）
OUTPUT_FILE="$OUTPUT_DIR/all_columns.csv"
TEMP_OUTPUT_FILE="$OUTPUT_DIR/all_columns_temp.csv"

# 排除的数据库列表（逗号分隔）
EXCLUDE_DBS="information_schema,mysql,performance_schema,sys,vuln_prioritization_tech,asset_fingerprint_database,clover_guangdong,clover_hebei,clover_vul,_testemer_model,interface_model,luckyframe,plug_in_service,safety,tscheduler,vul_pass,vuln_service,webscanner"

# 创建临时 CSV 文件并写入表头
echo "数据库名,表英文名,字段英文名,字段中文名,字段类型,字段描述" > "$TEMP_OUTPUT_FILE"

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

    # 获取当前数据库的所有表名
    TABLES=$(mysql -h"$DB_HOST" -u"$DB_USER" -p"$DB_PASS" -D"$DB_NAME" -e "SHOW TABLES;" | awk 'NR>1')

    # 遍历每个表
    for TABLE in $TABLES; do
    {
        # 过滤掉表名中包含 "copy"、"_bak" 或数字的表，以及指定的表
        if [[ "$TABLE" == *"-"* || "$TABLE" == *"copy"* || "$TABLE" == *"_bak"* || "$TABLE" =~ [0-9] || \
              "$TABLE" == "databasechangelog" || "$TABLE" == "databasechangeloglock" ]]; then
            echo "跳过表: $TABLE (数据库: $DB_NAME)"
            continue
        fi

        echo "正在处理表: $TABLE (数据库: $DB_NAME)"

        # 查询表字段信息    
        mysql -h"$DB_HOST" -u"$DB_USER" -p"$DB_PASS" -D"$DB_NAME" -e "
            SELECT 
                IF(COALESCE('$DB_NAME', '') = '', '空', '$DB_NAME') AS DB_NAME,
                IF(COALESCE('$TABLE', '') = '', '空', '$TABLE') AS TABLE_NAME,
                IF(COALESCE(COLUMN_NAME, '') = '', '空', COLUMN_NAME) AS COLUMN_NAME,
                IF(COALESCE(COLUMN_COMMENT, '') = '', '空', COLUMN_COMMENT) AS COLUMN_COMMENT,
                IF(COALESCE(COLUMN_TYPE, '') = '', '空', COLUMN_TYPE) AS COLUMN_TYPE,
                IF(COALESCE(EXTRA, '') = '', '空', EXTRA) AS EXTRA
            FROM INFORMATION_SCHEMA.COLUMNS
            WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE';
        " | awk 'NR>1' | while IFS=$'\t' read -r DB_NAME TABLE_NAME COLUMN_NAME COLUMN_COMMENT COLUMN_TYPE EXTRA; do
            # 对字段值进行转义处理
            DB_NAME=$(echo "${DB_NAME:-}" | sed 's/"/""/g')
            TABLE_NAME=$(echo "${TABLE_NAME:-}" | sed 's/"/""/g')
            COLUMN_NAME=$(echo "${COLUMN_NAME:-}" | sed 's/"/""/g')
            COLUMN_COMMENT=$(echo "${COLUMN_COMMENT:-}" | sed 's/"/""/g')
            COLUMN_TYPE=$(echo "${COLUMN_TYPE:-}" | sed 's/"/""/g')
            EXTRA=$(echo "${EXTRA:-}" | sed 's/"/""/g')

            # 将字段值用双引号包裹，并追加到临时文件
            echo "\"$DB_NAME\",\"$TABLE_NAME\",\"$COLUMN_NAME\",\"$COLUMN_COMMENT\",\"$COLUMN_TYPE\",\"$EXTRA\"" >> "$TEMP_OUTPUT_FILE"
        done
    } &
    done 

    # 等待当前数据库的所有子进程执行完毕
    wait

} &
done 

# 等待所有子进程执行完毕
wait

# 根据数据库名和表名对数据进行排序，并写入最终的输出文件
echo "数据库名,表英文名,字段英文名,字段中文名,字段类型,字段描述" > "$OUTPUT_FILE"
cat "$TEMP_OUTPUT_FILE" | tail -n +2 | sort -t',' -k1,1 -k2,2 >> "$OUTPUT_FILE"

# 删除临时文件
rm "$TEMP_OUTPUT_FILE"

echo "数据已成功导出并排序到文件: $OUTPUT_FILE"