#!/bin/bash
#
# 从 tools-agent JAR 提取 application.yml → <部署目录>/config/application.yml
# 用法: tools-agent-extract-config.sh [/opt/backend/tools-agent]
#

set -euo pipefail

AGENT_DIR="${1:-/opt/backend/tools-agent}"
ENTRY="BOOT-INF/classes/application.yml"
CFG_DIR="${AGENT_DIR}/config"
OUT_FILE="${CFG_DIR}/application.yml"

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}
# shellcheck disable=SC1091
. "${BIN}/../../lib/lite.sh"
# shellcheck disable=SC1091
. "${BIN}/tools-agent-lib.sh"

if ! tools_agent_normalize_jar "${AGENT_DIR}"; then
  print_red "JAR 不存在: $(tools_agent_jar_path "${AGENT_DIR}")（或 lib/${TOOLS_AGENT_JAR_SNAPSHOT}）"
  exit 1
fi
JAR_PATH="$(tools_agent_jar_path "${AGENT_DIR}")"

mkdir -p "${CFG_DIR}"

if command -v unzip >/dev/null 2>&1; then
  unzip -p "${JAR_PATH}" "${ENTRY}" > "${OUT_FILE}.tmp"
else
  work="$(mktemp -d)"
  trap 'rm -rf "${work}"' EXIT
  ( cd "${work}" && jar xf "${JAR_PATH}" "${ENTRY}" )
  cp "${work}/${ENTRY}" "${OUT_FILE}.tmp"
fi

if [ ! -s "${OUT_FILE}.tmp" ]; then
  print_red "提取失败或为空: ${ENTRY}"
  rm -f "${OUT_FILE}.tmp"
  exit 1
fi

if [ -f "${OUT_FILE}" ]; then
  cp -a "${OUT_FILE}" "${OUT_FILE}.bak.$(date +%Y%m%d%H%M%S)"
fi
mv -f "${OUT_FILE}.tmp" "${OUT_FILE}"
chmod 644 "${OUT_FILE}"
tools_agent_strip_crlf "${OUT_FILE}"

printf "  \033[33m›\033[0m 来源 JAR: %s\n" "${JAR_PATH}"
printf "  \033[33m›\033[0m 包内路径: %s\n" "${ENTRY}"
if grep -qF "${TOOLS_AGENT_NAME_SNAPSHOT}" "${OUT_FILE}" 2>/dev/null; then
  tools_agent_normalize_yml "${OUT_FILE}" >/dev/null
  print_yellow "  › 已替换配置中的 ${TOOLS_AGENT_NAME_SNAPSHOT} → ${TOOLS_AGENT_NAME_RELEASE}"
fi
print_green "  ✓ 已写入: ${OUT_FILE}"
