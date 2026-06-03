#!/bin/bash
#
# 等待 MySQL 可连接（给 nacos.service ExecStartPre 使用）
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

# shellcheck disable=SC1091
. "${BIN}/../lib/lite.sh"
lite_load_conf "${BIN}" public component mysql

MAX_TRY=${MAX_TRY:-60}
SLEEP_SEC=${SLEEP_SEC:-2}

lite_wait_mysql "${MAX_TRY}" "${SLEEP_SEC}"
