#!/bin/bash
#
# 仅打包部署前置 TUI（preflight.sh + preflight/* + lite.sh）
# 产物：preflight-manual-update.tgz（内含 apply-update.sh，与全量增量包用法相同）
#
# 构建机：
#   cd auto-forge/manual/incremental
#   ./build-preflight-bundle.sh
#
# 目标机：
#   tar -xzf preflight-manual-update.tgz -C /tmp/pf-up
#   PUB_CONF=/opt/install/manual/variables/public.conf /tmp/pf-up/apply-update.sh
#   ln -sf /opt/install/manual/preflight.sh /usr/local/bin/preflight.sh
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

export LIST_FILE="${BIN}/preflight.files.list"
export OUT_NAME="${OUT_NAME:-preflight-manual-update.tgz}"

exec "${BIN}/build-bundle.sh"
