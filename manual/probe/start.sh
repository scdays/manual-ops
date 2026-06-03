#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
PROBE_DIR=${BIN}/assetPolicy
$BIN/stop.sh
cd $PROBE_DIR
nohup python mainIcmp.py > ${BIN}/main_icpm_log.log 2>&1 &
nohup python mainScan.py > ${BIN}/main_scan_log.log 2>&1 &
nohup python mainSurvival.py > ${BIN}/main_survival_log.log 2>&1 &
$BIN/status.sh
