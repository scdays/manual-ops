#!/bin/bash
ps -ef | grep mainIcmp.py | grep -v grep
ps -ef | grep mainScan.py | grep -v grep
ps -ef | grep mainSurvival.py | grep -v grep