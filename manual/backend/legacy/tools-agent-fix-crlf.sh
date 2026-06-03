#!/bin/bash
#
# 修复 tools-agent 现场文件：CRLF 换行 + application.yml 中 SNAPSHOT 命名
# 用法: ./tools-agent-fix-crlf.sh [/opt/backend/tools-agent]
#

set -euo pipefail

AGENT_DIR="${1:-/opt/backend/tools-agent}"
SCRIPT_AB_PATH=$(readlink -f "$0" 2>/dev/null || readlink "$0" 2>/dev/null || echo "$0")
BIN=${SCRIPT_AB_PATH%/*}
# shellcheck disable=SC1091
. "${BIN}/tools-agent-lib.sh"

if [ ! -d "${AGENT_DIR}" ]; then
  echo "目录不存在: ${AGENT_DIR}" >&2
  exit 1
fi

fix_crlf_one() {
  local f="$1"
  [ -f "${f}" ] || return 0
  if grep -q $'\r' "${f}" 2>/dev/null; then
    tools_agent_strip_crlf "${f}"
    echo "已去除 CRLF: ${f}"
  else
    echo "换行 OK: ${f}"
  fi
}

fix_crlf_one "${AGENT_DIR}/start.sh"
fix_crlf_one "${AGENT_DIR}/startup.sh"

YML="${AGENT_DIR}/config/application.yml"
if [ -f "${YML}" ]; then
  tools_agent_strip_crlf "${YML}"
  if grep -qF "${TOOLS_AGENT_NAME_SNAPSHOT}" "${YML}" 2>/dev/null; then
    cp -a "${YML}" "${YML}.bak.$(date +%Y%m%d%H%M%S)"
    tools_agent_normalize_yml "${YML}" >/dev/null
    echo "已替换 yml: ${TOOLS_AGENT_NAME_SNAPSHOT} → ${TOOLS_AGENT_NAME_RELEASE}"
    grep -nF "${TOOLS_AGENT_NAME_RELEASE}" "${YML}" 2>/dev/null | head -5 | sed 's/^/    /' || true
  else
    echo "yml 无需替换 SNAPSHOT 标识"
  fi
else
  echo "跳过: 无 ${YML}"
fi

echo ""
echo "完成。请执行: cd ${AGENT_DIR} && ./start.sh status"
