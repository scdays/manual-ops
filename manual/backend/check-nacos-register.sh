#!/bin/bash
#
# 非交互校验：指定服务是否已在 Nacos 注册
# 用法：check-nacos-register.sh <serviceName>
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../lib/lite.sh"
lite_load_conf "${BIN}" nacos component

SERVICE_NAME="${1:-}"
if [ -z "${SERVICE_NAME}" ]; then
  print_red "USAGE: $0 <serviceName>"
  exit 2
fi

if lite_nacos_service_healthy "${SERVICE_NAME}"; then
  print_green "[check-nacos] 服务已注册且健康: ${SERVICE_NAME}"
  exit 0
fi

print_red "[check-nacos] 服务未注册或不健康: ${SERVICE_NAME}"
exit 1
