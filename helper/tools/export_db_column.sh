#!/bin/bash

# 数据库连接信息
DB_HOST="172.16.4.195"      # 数据库主机地址
DB_USER="secure"            # 数据库用户名
DB_PASS="8STRYXLCtn8"       # 数据库密码
DB_NAME="clover"            # 默认数据库名称
# 输出文件路径
OUTPUT_FILE="table_columns_info.csv"
OUTPUT_DIR=/tmp/csvs/columns
mkdir -p $OUTPUT_DIR  # 创建输出目录

# 如果传入参数，则使用参数作为数据库名，并生成对应的输出文件名
if [ -n "$1" ]; then
  DB_NAME=$1
  OUTPUT_FILE="$OUTPUT_DIR/$DB_NAME.csv"
fi

# 创建临时文件用于存储未排序的数据
TEMP_FILE=$(mktemp)

# 写入表头到最终输出文件
echo "表英文名,字段英文名,字段中文名,字段类型,字段描述" > $OUTPUT_FILE

# 获取所有表名
TABLES=$(mysql -h$DB_HOST -u$DB_USER -p$DB_PASS -D$DB_NAME -e "SHOW TABLES;" | awk 'NR>1')

# 遍历每个表
for TABLE in $TABLES; do
{
    # 过滤掉表名中包含 "copy"、"_bak" 或数字的表，以及指定的表
    if [[ "$TABLE" == *"copy"* || "$TABLE" == *"_bak"* || "$TABLE" =~ [0-9] || \
          "$TABLE" == "databasechangelog" || "$TABLE" == "databasechangeloglock" ]]; then
        echo "跳过表: $TABLE"
        continue
    fi

    echo "正在处理表: $TABLE"
    
    # 查询表字段信息    
    mysql -h$DB_HOST -u$DB_USER -p$DB_PASS -D$DB_NAME -e "
        SELECT 
            IF(COALESCE(TABLE_NAME, '') = '', '空', TABLE_NAME) AS TABLE_NAME,
            IF(COALESCE(COLUMN_NAME, '') = '', '空', COLUMN_NAME) AS COLUMN_NAME,
            IF(COALESCE(COLUMN_COMMENT, '') = '', '空', COLUMN_COMMENT) AS COLUMN_COMMENT,
            IF(COALESCE(COLUMN_TYPE, '') = '', '空', COLUMN_TYPE) AS COLUMN_TYPE,
            IF(COALESCE(EXTRA, '') = '', '空', EXTRA) AS EXTRA
        FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = '$DB_NAME' AND TABLE_NAME = '$TABLE';
    " | awk 'NR>1' | while IFS=$'\t' read -r TABLE_NAME COLUMN_NAME COLUMN_COMMENT COLUMN_TYPE EXTRA; do
        # 对字段值进行转义处理
        TABLE_NAME=$(echo "${TABLE_NAME:-}" | sed 's/"/""/g')
        COLUMN_NAME=$(echo "${COLUMN_NAME:-}" | sed 's/"/""/g')
        COLUMN_COMMENT=$(echo "${COLUMN_COMMENT:-}" | sed 's/"/""/g')
        COLUMN_TYPE=$(echo "${COLUMN_TYPE:-}" | sed 's/"/""/g')
        EXTRA=$(echo "${EXTRA:-}" | sed 's/"/""/g')

        # 将字段值用双引号包裹并追加到临时文件
        echo "\"$TABLE_NAME\",\"$COLUMN_NAME\",\"$COLUMN_COMMENT\",\"$COLUMN_TYPE\",\"$EXTRA\"" >> $TEMP_FILE
    done
} &
done 

# 等待所有子进程执行完毕
wait

# 对临时文件中的数据进行排序（按表英文名和字段英文名），并将结果追加到最终输出文件
sort -t',' -k1,1 -k2,2 $TEMP_FILE >> $OUTPUT_FILE

# 删除临时文件
rm -f $TEMP_FILE

echo "数据已成功导出到文件: $OUTPUT_FILE"