
#!/bin/bash

# 使用npm安装elasticdump
npm install elasticdump -g

# 检测安装是否成功: 
elasticdump --version

# 导出到本地磁盘
# elasticdump --input=http://172.16.3.29:9200/vuln_knowledge --output=D:\var\vuln_knowledge.json --type=data


# 将ES中的数据导入到另一个ES中
# elasticdump --input=http://172.16.3.29:9200/vuln_knowledge --output=http://172.16.4.163:9200/vuln_knowledge  --type=data


# nessus 插件组
vuln_plugin_group
# nessus 插件
vuln_plugin
# 漏洞补丁
vuln_patch
# 漏洞知识库

vuln_knowledge
Mon, 15 Aug 2022 04:33:21 GMT | got 0 objects from source elasticsearch (offset: 170971)
elasticdump --input=http://172.16.3.29:9200/vuln_knowledge --output=D:\var\vuln_knowledge.json --type=data
Mon, 15 Aug 2022 04:07:31 GMT | Total Writes: 170971
Mon, 15 Aug 2022 04:07:31 GMT | dump complete

elasticdump --input=http://172.16.3.29:9200/vuln_plugin --output=D:\var\vuln_plugin.json --type=data
Mon, 15 Aug 2022 04:33:21 GMT | got 0 objects from source elasticsearch (offset: 139858)
Mon, 15 Aug 2022 04:33:21 GMT | Total Writes: 139858
Mon, 15 Aug 2022 04:33:21 GMT | dump complete

elasticdump --input=http://172.16.3.29:9200/vuln_plugin_group --output=D:\var\vuln_plugin_group.json --type=data
Mon, 15 Aug 2022 04:33:21 GMT | got 0 objects from source elasticsearch (offset: 57)
Mon, 15 Aug 2022 04:33:21 GMT | Total Writes: 57
Mon, 15 Aug 2022 04:33:21 GMT | dump complete


elasticdump --input=http://172.16.3.29:9200/vuln_patch --output=D:\var\vuln_patch.json --type=data
Mon, 15 Aug 2022 04:57:13 GMT | got 0 objects from source elasticsearch (offset: 102818)
Mon, 15 Aug 2022 04:57:13 GMT | Total Writes: 102818
Mon, 15 Aug 2022 04:57:13 GMT | dump complete


# 从本地磁盘导入到elasticsearch
elasticdump --input=D:\var\vuln_knowledge.json --output=http://172.16.4.163:9200/vuln_knowledge --type=data


curl -XPUT -H "Content-Type: application/json" http://localhost:9200/_all/_settings -d '{"index.blocks.read_only_allow_delete": null}'

curl -X PUT "http://172.16.4.195:9200/_all/_settings" -H 'Content-Type: application/json' -d '
{
  "index.max_result_window": 147483647
}'