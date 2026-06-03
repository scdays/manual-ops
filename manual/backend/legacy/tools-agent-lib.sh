#!/bin/bash
#
# tools-agent JAR 命名约定（供 bootstrap / extract-config / start.sh 共用）
#

TOOLS_AGENT_JAR_RELEASE="tools-agent-1.0.jar"
TOOLS_AGENT_JAR_SNAPSHOT="tools-agent-1.0-SNAPSHOT.jar"
# application.yml 等服务名：tools-agent-1.0-SNAPSHOT → tools-agent（JAR 仍为 tools-agent-1.0.jar）
TOOLS_AGENT_NAME_RELEASE="tools-agent"
TOOLS_AGENT_NAME_SNAPSHOT="tools-agent-1.0-SNAPSHOT"

# 将 lib/tools-agent-1.0-SNAPSHOT.jar 重命名为 lib/tools-agent-1.0.jar
tools_agent_normalize_jar() {
  local dir="$1"
  local snap="${dir}/lib/${TOOLS_AGENT_JAR_SNAPSHOT}"
  local rel="${dir}/lib/${TOOLS_AGENT_JAR_RELEASE}"

  if [ -f "${snap}" ]; then
    if [ -f "${rel}" ] && ! [ "${snap}" -ef "${rel}" ]; then
      rm -f "${snap}"
    else
      mv -f "${snap}" "${rel}"
    fi
    return 0
  fi
  [ -f "${rel}" ]
}

tools_agent_jar_path() {
  echo "${1}/lib/${TOOLS_AGENT_JAR_RELEASE}"
}

# 去掉 Windows CRLF，避免 Linux 上 bash^M / $'\r': command not found
tools_agent_strip_crlf() {
  local f
  for f in "$@"; do
    [ -f "${f}" ] || continue
    if sed -i 's/\r$//' "${f}" 2>/dev/null; then
      :
    else
      sed -i '' 's/\r$//' "${f}" 2>/dev/null || true
    fi
  done
}

# application.yml 内 SNAPSHOT 标识改为服务名 tools-agent
tools_agent_normalize_yml() {
  local f="$1" n=0
  [ -f "${f}" ] || return 1
  if ! grep -qF "${TOOLS_AGENT_NAME_SNAPSHOT}" "${f}" 2>/dev/null; then
    return 0
  fi
  if sed -i "s/${TOOLS_AGENT_NAME_SNAPSHOT}/${TOOLS_AGENT_NAME_RELEASE}/g" "${f}" 2>/dev/null; then
    :
  else
    sed -i '' "s/${TOOLS_AGENT_NAME_SNAPSHOT}/${TOOLS_AGENT_NAME_RELEASE}/g" "${f}" 2>/dev/null || return 1
  fi
  n=$(grep -cF "${TOOLS_AGENT_NAME_RELEASE}" "${f}" 2>/dev/null || echo 0)
  echo "${n}"
}
