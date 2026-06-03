#!/bin/bash
# 00 00 * * * /bin/bash /opt/drop_caches.sh
echo "start clean cache: drop from /proc/sys/vm/drop_caches"
mem_size=`free | grep Mem | awk '{print $4}'`
if [ $mem_size -lt 3145728 ];then
        sync;sync;sync
        #sleep 10
        echo 1 > /proc/sys/vm/drop_caches
        echo 2 > /proc/sys/vm/drop_caches
        echo 3 > /proc/sys/vm/drop_caches
        echo "finish clean cache"
fi
