#!/bin/bash
#
# 服务器上一键增量更新：
# 1) 自动识别目标安装目录（默认 /opt/install/manual）
# 2) 备份即将被覆盖的文件到 /opt/backend_backend/daemon-service/manual-incremental-backup/<ts>/
# 3) 覆盖更新文件并修正可执行权限
# 4) systemctl daemon-reload
#
# payload 内路径为 manual/...（兼容旧包 auto-forge/manual/...）
#
# 临时放开：仅 variables/backend.conf 可随增量包覆盖（见 files.list）
#   APPLY_INCLUDE_BACKEND_CONF=0 可恢复为跳过全部 variables/*
#

set -euo pipefail

# 1=允许覆盖 variables/backend.conf（默认开启；设为 0 则与其它 variables 一样跳过）
APPLY_INCLUDE_BACKEND_CONF="${APPLY_INCLUDE_BACKEND_CONF:-1}"

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}
PAYLOAD_DIR="${BIN}/payload"

# 若未解压 payload，则自动解压增量包
if [ ! -d "${PAYLOAD_DIR}" ]; then
  TGZ="${BIN}/incremental-manual-update.tgz"
  if [ -f "${TGZ}" ]; then
    echo "[apply] payload not found, extracting: ${TGZ}"
    tar -xzf "${TGZ}" -C "${BIN}"
  fi
fi

if [ ! -d "${PAYLOAD_DIR}" ]; then
  echo "[apply] payload directory not found: ${PAYLOAD_DIR}" >&2
  echo "[apply] please extract incremental-manual-update.tgz first (or place it beside apply-update.sh)" >&2
  exit 1
fi

TS=$(date "+%Y%m%d%H%M%S")
BACKUP_ROOT="/opt/backend_backend/daemon-service/manual-incremental-backup/${TS}"
mkdir -p "${BACKUP_ROOT}"

# 优先从 public.conf 读取 CONTROL_MANUAL_DIR（支持 /opt/install、/opt/install-v1.5.5 等）
# 可覆盖：TARGET_MANUAL_DIR=... 或 PUB_CONF=.../variables/public.conf ./apply-update.sh
TARGET_MANUAL_DIR="${TARGET_MANUAL_DIR:-/opt/install/manual}"
PUB_CONF="${PUB_CONF:-${TARGET_MANUAL_DIR}/variables/public.conf}"
if [ -f "${PUB_CONF}" ]; then
  # shellcheck disable=SC1091
  . "${PUB_CONF}"
  TARGET_MANUAL_DIR="${CONTROL_MANUAL_DIR:-${TARGET_MANUAL_DIR}}"
fi

if [[ "${TARGET_MANUAL_DIR}" != /opt/install* ]]; then
  echo "[apply] illegal CONTROL_MANUAL_DIR (must start with /opt/install): ${TARGET_MANUAL_DIR}" >&2
  exit 1
fi

if [ ! -d "${TARGET_MANUAL_DIR}" ]; then
  echo "[apply] target manual dir not found: ${TARGET_MANUAL_DIR}" >&2
  exit 1
fi

echo "[apply] target: ${TARGET_MANUAL_DIR}"
echo "[apply] backup: ${BACKUP_ROOT}"

# payload 相对路径 -> TARGET_MANUAL_DIR 下的相对路径（去掉 manual/ 前缀）
payload_rel_to_manual_subpath() {
  local rel="$1"
  if [[ "${rel}" == manual/* ]]; then
    echo "${rel#manual/}"
    return 0
  fi
  if [[ "${rel}" == auto-forge/manual/* ]]; then
    echo "${rel#auto-forge/manual/}"
    return 0
  fi
  return 1
}

copy_one() {
  local rel="$1"
  local src="${PAYLOAD_DIR}/${rel}"
  local subpath dst

  subpath="$(payload_rel_to_manual_subpath "${rel}")" || {
    echo "[apply] illegal rel path (expect manual/... or auto-forge/manual/...): ${rel}" >&2
    exit 1
  }

  # 生产环境 variables/ 默认禁止覆盖；临时仅放开 backend.conf
  if [[ "${subpath}" == variables/* ]]; then
    if [[ "${subpath}" == variables/backend.conf ]] && [[ "${APPLY_INCLUDE_BACKEND_CONF}" == "1" ]]; then
      echo "[apply] variables (temp allow): ${subpath}"
    else
      echo "[apply] skip (protected): ${subpath}"
      return 0
    fi
  fi

  dst="${TARGET_MANUAL_DIR}/${subpath}"

  if [ ! -f "${src}" ]; then
    echo "[apply] missing payload file: ${src}" >&2
    exit 1
  fi

  mkdir -p "$(dirname "${dst}")"

  if [ -f "${dst}" ]; then
    mkdir -p "${BACKUP_ROOT}/$(dirname "${rel}")"
    cp -pf "${dst}" "${BACKUP_ROOT}/${rel}"
  fi

  cp -pf "${src}" "${dst}"

  if [[ "${dst}" == *.sh ]]; then
    chmod 755 "${dst}" || true
  fi
}

cd "${PAYLOAD_DIR}"

while IFS= read -r f; do
  [ -z "${f}" ] && continue
  copy_one "${f}"
done < <(find . -type f | sed 's#^\./##')

systemctl daemon-reload >/dev/null 2>&1 || true

echo "[apply] done. daemon-reload ok."
