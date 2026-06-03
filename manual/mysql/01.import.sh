#!/bin/bash
# 当前脚本绝对目录
SCRIPT_AB_PATH=$(readlink -f $0)
# 当前脚本路径
BIN=${SCRIPT_AB_PATH%/*}
OPT=10
print_usage() {
  printf "\033[33mUSAGE OPTION: ${SCRIPT_AB_PATH} [-h mysql host] [-i import directory] [-p mysql password] [-t mysql port] [-u mysql username] \033[0m\n"
}
# print_usage
source ${BIN}/dump.sh $*
