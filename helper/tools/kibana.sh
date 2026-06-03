#!/bin/bash
ps_pid() {
	pid=`ps -ef | grep -v grep | grep -w $1 | awk '{print $2}'`
	echo $pid
}
pid=`ps_pid kibana`
if [ -n "${pid}" ]; then
    ps -A -o pid,uname,args | grep -v grep | grep -w kibana
    printf "\033[32m%s\033[\0m\n" "kibana服务已经启动"
    exit 0
fi
nohup /opt/component/kibana/bin/kibana -l /opt/component/kibana/kibana.log >/dev/null 2>&1 &