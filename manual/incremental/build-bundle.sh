#!/bin/bash
#
# 在构建机/打包机上执行：生成增量更新包 incremental-manual-update.tgz
# 产物包含：
# - apply-update.sh（服务器上一键应用）
# - payload/（按 files.list + preflight.files.list 合并去重）
#
# 环境变量：
#   LIST_FILE=...           主清单（默认 files.list）
#   MERGE_PREFLIGHT=0       不合并 preflight.files.list（仅当主清单已含全部 preflight 时）
#   OUT_NAME=...            输出包名
#
# 说明：files.list 可含 manual/variables/backend.conf（临时放开）；其它 variables/* 勿加入清单
#

set -euo pipefail

SCRIPT_AB_PATH=$(readlink -f "$0")
BIN=${SCRIPT_AB_PATH%/*}

LIST_FILE="${LIST_FILE:-${BIN}/files.list}"
PREFLIGHT_LIST="${PREFLIGHT_LIST:-${BIN}/preflight.files.list}"
MERGE_PREFLIGHT="${MERGE_PREFLIGHT:-1}"

OUT_NAME=${OUT_NAME:-incremental-manual-update.tgz}
WORK_DIR=$(mktemp -d)

cleanup() {
  rm -rf "${WORK_DIR}"
}
trap cleanup EXIT

mkdir -p "${WORK_DIR}/payload"
cp -pf "${BIN}/apply-update.sh" "${WORK_DIR}/apply-update.sh"
chmod 755 "${WORK_DIR}/apply-update.sh"

detect_project_root() {
  local d
  d="$(cd "${BIN}" && pwd)"
  # 从 incremental 向上找工程根（同时存在 manual/ 与 templates/，与顶级目录名无关）
  for _ in 1 2 3 4 5 6; do
    if [ -d "${d}/manual" ] && [ -d "${d}/templates" ]; then
      echo "${d}"
      return 0
    fi
    d="$(cd "${d}/.." && pwd)"
  done
  return 1
}

PROJECT_ROOT="$(detect_project_root || true)"
if [ -z "${PROJECT_ROOT}" ]; then
  echo "[build] failed to detect project root from: ${BIN}" >&2
  echo "[build] expected a directory containing: manual/ and templates/" >&2
  exit 1
fi

# 将 files.list 中的相对路径规范为 manual/...（兼容旧版 auto-forge/manual/... 写法）
normalize_list_rel() {
  local rel="$1"
  rel="${rel#"${rel%%[![:space:]]*}"}"
  rel="${rel%"${rel##*[![:space:]]}"}"
  [[ "${rel}" == \#* ]] && return 1
  [ -z "${rel}" ] && return 1
  if [[ "${rel}" == auto-forge/manual/* ]]; then
    echo "${rel#auto-forge/}"
    return 0
  fi
  if [[ "${rel}" == manual/* ]]; then
    echo "${rel}"
    return 0
  fi
  echo "[build] illegal path in files.list (must start with manual/): ${rel}" >&2
  return 1
}

resolve_src() {
  local rel="$1"
  local c1 c2

  if [[ "${rel}" != manual/* ]]; then
    echo "[build] internal error: expected manual/* rel, got: ${rel}" >&2
    return 1
  fi

  c1="${PROJECT_ROOT}/${rel}"
  # 兼容极少数双层目录：.../auto-forge/manual/...
  c2="${PROJECT_ROOT}/auto-forge/${rel}"

  if [ -f "${c1}" ]; then
    echo "${c1}"
    return 0
  fi
  if [ -f "${c2}" ]; then
    echo "${c2}"
    return 0
  fi
  echo "${c1}"
}

# 合并主清单与 preflight 清单（去重），输出规范化的 manual/... 路径
build_iter_list_paths() {
  local list_path line rel
  for list_path in "$@"; do
    [ -f "${list_path}" ] || continue
    while IFS= read -r line || [ -n "${line}" ]; do
      line="${line%$'\r'}"
      rel="$(normalize_list_rel "${line}")" || continue
      echo "${rel}"
    done < "${list_path}"
  done | sort -u
}

should_merge_preflight_list() {
  [ "${MERGE_PREFLIGHT}" = "1" ] || return 1
  [ -f "${PREFLIGHT_LIST}" ] || return 1
  # 仅全量包默认合并；独立 preflight 包由 build-preflight-bundle 指定 LIST_FILE
  case "${LIST_FILE}" in
  "${BIN}/files.list"|files.list) return 0 ;;
  esac
  return 1
}

while IFS= read -r rel; do
  src="$(resolve_src "${rel}")"
  if [ ! -f "${src}" ]; then
    echo "[build] missing file: ${src}" >&2
    exit 1
  fi
  dst="${WORK_DIR}/payload/${rel}"
  mkdir -p "$(dirname "${dst}")"
  cp -pf "${src}" "${dst}"
done < <(
  if should_merge_preflight_list; then
    echo "[build] merge preflight list: ${PREFLIGHT_LIST}" >&2
    build_iter_list_paths "${LIST_FILE}" "${PREFLIGHT_LIST}"
  else
    build_iter_list_paths "${LIST_FILE}"
  fi
)

tar -czf "${OUT_NAME}" -C "${WORK_DIR}" apply-update.sh payload
echo "[build] generated: ${OUT_NAME} (project root: ${PROJECT_ROOT})"
