#!/bin/bash
# 遗留 start.sh → 兼容 daemon-startup / java_app unit 的 startup.sh 包装器
# 安装：backend/legacy-enable.sh <服务ID>

DIR="$(readlink -f "$(dirname "$0")")"
cd "${DIR}" || exit 1

if [ ! -f "${DIR}/start.sh" ]; then
  echo "缺少 ${DIR}/start.sh" >&2
  exit 1
fi

# shellcheck disable=SC1091
. "${DIR}/start.sh"

case "${1:-start}" in
start)
  shift
  while [ $# -gt 0 ]; do
    case "$1" in
    -q) export LEGACY_START_QUIET=1 ;;
    esac
    shift
  done
  export LEGACY_START_QUIET="${LEGACY_START_QUIET:-0}"
  start "$@"
  ;;
stop)
  stop
  ;;
restart)
  shift
  while [ $# -gt 0 ]; do
    case "$1" in
    -q) export LEGACY_START_QUIET=1 ;;
    esac
    shift
  done
  export LEGACY_START_QUIET="${LEGACY_START_QUIET:-0}"
  restart "$@"
  ;;
status)
  status
  ;;
*)
  echo "Usage: $0 {start|stop|restart|status}" >&2
  exit 1
  ;;
esac
