#!/bin/bash
TIME=$(date "+%Y%m%d%H%M%S")
# 服务端使用md5sum工具
find $path -type f -print0 | xargs -0 md5sum > md5-${TIME}.txt
