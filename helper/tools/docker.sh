#!/bin/bash

# 创建一个空的tar文件
tar -cvf asset_images.tar

# 定义镜像数组
IMAGES=$(docker images | awk '{print $1":"$2}')

# 循环导出每个镜像并追加到tar文件中
for IMAGE in "${IMAGES[@]}"; do
  echo "Appending $IMAGE to the archive..."
  docker save "$IMAGE" | tar -rvf all_images.tar
done

# 完成追加后，压缩tar文件为tar.gz
#gzip all_images.tar

# 清理原始tar文件
#rm all_images.tar

# 检查生成的tar.gz文件
echo "Images have been packaged into all_images.tar.gz"
ls -lh all_images.tar.gz