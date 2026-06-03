#!/bin/bash
PID=`ps -ef | grep mainIcmp.py | grep -v grep | awk '{print $2}'`
if [ -n "${PID}" ];then
  kill -9 $PID
fi
PID=`ps -ef | grep mainScan.py | grep -v grep | awk '{print $2}'`
if [ -n "${PID}" ];then
  kill -9 $PID
fi
PID=`ps -ef | grep mainSurvival.py | grep -v grep | awk '{print $2}'`
if [ -n "${PID}" ];then
  kill -9 $PID
fi