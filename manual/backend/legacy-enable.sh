#!/bin/bash
#
# 为遗留后端目录安装 startup.sh 包装器，并可选生成 systemd unit
# 用法:
#   ./legacy-enable.sh tools-agent
#   ./legacy-enable.sh --all
#   ./legacy-enable.sh tools-agent --unit   # 同时 regen + enable unit
#

SCRIPT_AB_PATH=$(readlink -f "$0" 2>/dev/null || readlink "$0" 2>/dev/null || echo "$0")
BIN=${SCRIPT_AB_PATH%/*}
MANUAL_BIN=$(cd "${BIN}/.." && pwd)

# shellcheck disable=SC1091
. "${MANUAL_BIN}/lib/lite.sh"
lite_load_conf_install "${BIN}" || exit 1
CONTROL_MANUAL_DIR="${MANUAL_BIN}"
export CONTROL_MANUAL_DIR
. "${BIN}/legacy-java-app.sh"
. "${BIN}/java-app-unit.sh"

DO_UNIT=0
TARGET=""

while [ $# -gt 0 ]; do
  case "$1" in
  --all)
    TARGET="__all__"
    ;;
  --unit)
    DO_UNIT=1
    ;;
  -h|--help)
    echo "用法: $0 [--all|<服务ID>] [--unit]"
    echo "示例: $0 tools-agent --unit"
    exit 0
    ;;
  *)
    TARGET="$1"
    ;;
  esac
  shift
done

enable_one() {
  local id="$1"
  local unit
  legacy_java_app_install_wrapper "${id}" || return 1
  if [ "${DO_UNIT}" -eq 1 ]; then
    install_java_apps_slice
    unit="/usr/lib/systemd/system/java_app-${id}.service"
    if write_java_app_legacy_unit_file "${id}" "${unit}"; then
      systemctl daemon-reload
      systemctl enable "java_app-${id}.service" && print_green "已 enable: java_app-${id}.service"
    fi
  fi
  return 0
}

if [ "${TARGET}" = "__all__" ]; then
  legacy_java_app_load_list
  for id in "${LEGACY_JAVA_APP_LIST[@]}"; do
    enable_one "${id}" || true
  done
  exit 0
fi

if [ -z "${TARGET}" ]; then
  print_red "请指定服务 ID（如 tools-agent）或 --all"
  exit 2
fi

enable_one "${TARGET}"
