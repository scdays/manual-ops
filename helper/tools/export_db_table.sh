#!/bin/bash

# 数据库连接信息
DB_HOST="172.16.4.195"      # 数据库主机地址
DB_USER="secure"  # 数据库用户名
DB_PASS="8STRYXLCtn8"  # 数据库密码
DB_NAME="clover"  # 数据库名称
OUTPUT_DIR=/tmp/csvs/tables
mkdir -p $OUTPUT_DIR
# 输出文件路径
OUTPUT_FILE="$OUTPUT_DIR/csvs/tables/table_info.csv"
if [ -n "$1" ]
then
  DB_NAME=$1
  OUTPUT_FILE="$OUTPUT_DIR/$DB_NAME.csv"
fi
# 创建 CSV 文件并写入表头
echo "数据库名,表英文名,表中文名,模型描述,存储大小" > $OUTPUT_FILE

# 获取所有表名及基本信息
mysql -h$DB_HOST -u$DB_USER -p$DB_PASS -D$DB_NAME --skip-column-names -e "
SELECT 
  IF(COALESCE('$DB_NAME', '') = '', '空', '$DB_NAME') AS db_name,
  IF(COALESCE(TABLE_NAME, '') = '', '空', TABLE_NAME) AS table_english_name,
  IF(COALESCE(TABLE_COMMENT, '') = '', '空', TABLE_COMMENT) AS table_chinese_name,
  IF(COALESCE('', '') = '', '空', '') AS model_description, -- 假设模型描述需要用户自行填写或从其他来源获取
  IF(COALESCE((DATA_LENGTH + INDEX_LENGTH) / 1024, '') = '', '空', (DATA_LENGTH + INDEX_LENGTH) / 1024) AS storage_size_kb -- 存储大小以KB为单位
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = '$DB_NAME';
" | while IFS=$'\t' read -r DB_NAME TABLE_ENGLISH_NAME TABLE_CHINESE_NAME MODEL_DESCRIPTION STORAGE_SIZE_KB; do
    # 过滤掉表名中包含 "copy"、"_bak" 或数字的表，以及指定的表
    if [[ "$TABLE_ENGLISH_NAME" == *"copy"* || "$TABLE_ENGLISH_NAME" == *"_bak"* || "$TABLE_ENGLISH_NAME" =~ [0-9] || \
          "$TABLE_ENGLISH_NAME" == "databasechangelog" || "$TABLE_ENGLISH_NAME" == "databasechangeloglock" ]]; then
        echo "跳过表: $TABLE_ENGLISH_NAME"
        continue
    fi

    echo "正在处理表: $TABLE_ENGLISH_NAME"
    
    # 对字段值进行转义处理，并替换空值为“空”
    DB_NAME=$(echo "${DB_NAME:-}" | sed 's/"/""/g')
    TABLE_ENGLISH_NAME=$(echo "${TABLE_ENGLISH_NAME:-}" | sed 's/"/""/g')
    TABLE_CHINESE_NAME=$(echo "${TABLE_CHINESE_NAME:-}" | sed 's/"/""/g')
    MODEL_DESCRIPTION=$(echo "${MODEL_DESCRIPTION:-}" | sed 's/"/""/g')
    STORAGE_SIZE_KB=$(echo "${STORAGE_SIZE_KB:-}" | sed 's/"/""/g')

    # 如果字段为空或 NULL，则使用“空”占位
    [ -z "$DB_NAME" ] && DB_NAME="空"
    [ -z "$TABLE_ENGLISH_NAME" ] && TABLE_ENGLISH_NAME="空"
    [ -z "$TABLE_CHINESE_NAME" ] && TABLE_CHINESE_NAME="空"
    [ -z "$MODEL_DESCRIPTION" ] && MODEL_DESCRIPTION="空"
    [ -z "$STORAGE_SIZE_KB" ] && STORAGE_SIZE_KB="空"

    # 将字段值用双引号包裹，并输出到CSV文件
    echo "\"${DB_NAME}\",\"${TABLE_ENGLISH_NAME}\",\"${TABLE_CHINESE_NAME}\",\"${MODEL_DESCRIPTION}\",\"${STORAGE_SIZE_KB}\"" >> $OUTPUT_FILE
done

echo "数据已成功导出到文件: $OUTPUT_FILE"