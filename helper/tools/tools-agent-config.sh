#!/bin/bash
#
# 提取 tools-agent 本地配置（转发到 manual 脚本）
# 默认: /opt/backend/tools-agent/config/application.yml
#

AGENT_DIR="${1:-/opt/backend/tools-agent}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
EXTRACT="${SCRIPT_DIR}/../../manual/backend/legacy/tools-agent-extract-config.sh"

if [ ! -x "${EXTRACT}" ]; then
  chmod +x "${EXTRACT}" 2>/dev/null || true
fi
exec bash "${EXTRACT}" "${AGENT_DIR}"
