#!/bin/bash
#
# tools-agent 一键安装（入口脚本）
#
# 用法:
#   cd /opt/install-v1.5.5/manual/backend
#   bash ./tools-agent-install.sh
#   bash ./tools-agent-install.sh --force
#   bash ./tools-agent-install.sh --debug
#

set -e

SCRIPT_AB_PATH=$(readlink -f "$0" 2>/dev/null || readlink "$0" 2>/dev/null || echo "$0")
BIN=${SCRIPT_AB_PATH%/*}
BOOT="${BIN}/legacy/tools-agent-bootstrap.sh"

if [ ! -f "${BOOT}" ]; then
  echo "[tools-agent-install] 错误: 找不到 ${BOOT}" >&2
  exit 1
fi

echo "[tools-agent-install] 入口: ${SCRIPT_AB_PATH}"
echo "[tools-agent-install] 调用: ${BOOT} $*"

if [ "${1:-}" = "--debug" ]; then
  shift
  exec bash -x "${BOOT}" "$@"
fi

exec bash "${BOOT}" "$@"
