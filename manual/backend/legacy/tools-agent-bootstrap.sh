#!/bin/bash
#
# tools-agent 一键落地（运维傻瓜式，逐步回显）
#

# 注意：勿在加载 variables 之前 set -u，否则 BACKEND_DIR / JAVA_OPT 等会静默退出

SCRIPT_AB_PATH=$(readlink -f "$0" 2>/dev/null || readlink "$0" 2>/dev/null || echo "$0")
LEGACY_BIN=${SCRIPT_AB_PATH%/*}
BACKEND_BIN=$(cd "${LEGACY_BIN}/.." && pwd)
MANUAL_BIN=$(cd "${BACKEND_BIN}/.." && pwd)

_ta_msg() {
  printf '[tools-agent-install] %s\n' "$*"
}

_ta_die() {
  printf '[tools-agent-install] 错误: %s\n' "$*" >&2
  exit 1
}

_ta_msg "启动（legacy 脚本: ${SCRIPT_AB_PATH}）"
_ta_msg "manual 根目录: ${MANUAL_BIN}"
_ta_msg "backend 目录: ${BACKEND_BIN}"

if [ ! -f "${MANUAL_BIN}/lib/lite.sh" ]; then
  _ta_die "缺少 ${MANUAL_BIN}/lib/lite.sh，请确认 manual 目录完整"
fi

# shellcheck disable=SC1091
. "${MANUAL_BIN}/lib/lite.sh"

_ta_msg "加载 variables（public.conf + 读取 BACKEND_DIR，不执行 backend JVM 拼装）..."
if ! lite_load_conf_install "${BACKEND_BIN}"; then
  _ta_die "配置加载失败。请检查: ${MANUAL_BIN}/variables/public.conf 与 backend.conf 中 BACKEND_DIR="
fi
_ta_msg "BACKEND_DIR=${BACKEND_DIR}"

# 以脚本所在 manual 为准（避免 public.conf 写死 /opt/install/manual）
CONTROL_MANUAL_DIR="${MANUAL_BIN}"
export CONTROL_MANUAL_DIR

if [ -z "${BACKEND_DIR:-}" ]; then
  _ta_die "backend.conf 未定义 BACKEND_DIR"
fi

# shellcheck disable=SC1091
. "${LEGACY_BIN}/tools-agent-lib.sh"
# shellcheck disable=SC1091
. "${BACKEND_BIN}/legacy-java-app.sh"

set -euo pipefail

SOURCE_DIR="${TOOLS_AGENT_SOURCE:-${BACKEND_DIR}/tools-agent-1.0-SNAPSHOT}"
TARGET_DIR="${TOOLS_AGENT_TARGET:-${BACKEND_DIR}/tools-agent}"
DO_UNIT=1
FORCE=0
DEBUG=0

STEP_NO=0
STEP_TOTAL=9

while [ $# -gt 0 ]; do
  case "$1" in
  --unit) DO_UNIT=1 ;;
  --no-unit) DO_UNIT=0 ;;
  --force) FORCE=1 ;;
  --debug) DEBUG=1 ;;
  -h|--help)
    cat <<EOF
用法: $0 [选项]

一键部署 tools-agent
  源: ${SOURCE_DIR}
  目标: ${TARGET_DIR}

选项:
  --force     目标已存在时备份后重新拷贝
  --no-unit   不 enable systemd 随机启动
  --debug     打印 bash -x 调试
  -h, --help  帮助
EOF
    exit 0
    ;;
  *)
    _ta_die "未知参数: $1（使用 -h 查看帮助）"
    ;;
  esac
  shift
done

if [ "${DEBUG}" -eq 1 ]; then
  set -x
fi

_on_err() {
  local rc=$?
  print_red "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  print_red "安装中断（退出码 ${rc}）【步骤 ${STEP_NO}/${STEP_TOTAL}】"
  print_red "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  exit "${rc}"
}
trap _on_err ERR

step_begin() {
  STEP_NO=$((STEP_NO + 1))
  print_default_minus
  printf "\033[1;36m【步骤 %s/%s】%s\033[0m\n" "${STEP_NO}" "${STEP_TOTAL}" "$1"
}

step_echo() {
  printf "  \033[33m›\033[0m %s\n" "$*"
}

step_cmd() {
  step_echo "执行: $*"
}

step_ok() {
  print_green "  ✓ $1"
}

step_fail() {
  print_red "  ✗ $1"
  exit 1
}

# ── 开始 ──
print_default_minus
printf "\033[1;32m%s\033[0m\n" "tools-agent 一键安装"
step_echo "BACKEND_DIR=${BACKEND_DIR}"
step_echo "源目录: ${SOURCE_DIR}"
step_echo "目标目录: ${TARGET_DIR}"
step_echo "CONTROL_MANUAL_DIR=${CONTROL_MANUAL_DIR}"
step_echo "随机启动: $([ "${DO_UNIT}" -eq 1 ] && echo '是' || echo '否（--no-unit）')"

# ── 1 检查源 ──
step_begin "检查源目录与 JAR"
if [ ! -d "${SOURCE_DIR}" ]; then
  step_fail "源目录不存在: ${SOURCE_DIR}"
fi
step_ok "源目录存在"

if [ ! -f "${SOURCE_DIR}/lib/${TOOLS_AGENT_JAR_SNAPSHOT}" ]; then
  step_fail "源 JAR 不存在: ${SOURCE_DIR}/lib/${TOOLS_AGENT_JAR_SNAPSHOT}"
fi
step_ok "源 JAR: lib/${TOOLS_AGENT_JAR_SNAPSHOT}"

# ── 2 检查 tools-admin ──
step_begin "检查依赖 tools-admin"
ADMIN_DIR="${BACKEND_DIR}/tools-admin"
if [ ! -d "${ADMIN_DIR}" ]; then
  print_yellow "  ! 未找到 ${ADMIN_DIR}"
else
  step_ok "tools-admin 目录存在"
fi
if legacy_java_app_parse tools-agent 2>/dev/null; then
  step_ok "legacy-services.ini: 依赖 ${legacy_dep:-无}"
else
  print_yellow "  ! 未找到 legacy-services.ini 中 tools-agent 配置"
fi

# ── 3 拷贝 ──
step_begin "拷贝目录到 tools-agent"
if [ -d "${TARGET_DIR}" ]; then
  if [ "${FORCE}" -eq 1 ]; then
    bak="${TARGET_DIR}.bak.$(date +%Y%m%d%H%M%S)"
    step_cmd "mv ${TARGET_DIR} ${bak}"
    mv "${TARGET_DIR}" "${bak}"
    step_ok "已备份 → ${bak}"
  else
    step_echo "目标已存在，跳过拷贝（覆盖请加 --force）"
  fi
fi

if [ ! -d "${TARGET_DIR}" ]; then
  step_cmd "cp -a ${SOURCE_DIR} ${TARGET_DIR}"
  if ! cp -a "${SOURCE_DIR}" "${TARGET_DIR}"; then
    step_fail "拷贝失败（检查磁盘权限与源目录）"
  fi
  step_ok "拷贝完成"
else
  step_ok "使用目录 ${TARGET_DIR}"
fi

if [ -d "${TARGET_DIR}" ]; then
  step_echo "目录预览:"
  ls -la "${TARGET_DIR}" 2>/dev/null | head -8 | sed 's/^/    /' || true
else
  step_fail "目标目录仍未生成: ${TARGET_DIR}"
fi

# ── 4 JAR 重命名 ──
step_begin "JAR 重命名"
step_cmd "lib/${TOOLS_AGENT_JAR_SNAPSHOT} → lib/${TOOLS_AGENT_JAR_RELEASE}"
if ! tools_agent_normalize_jar "${TARGET_DIR}"; then
  step_fail "JAR 规范化失败: ${TARGET_DIR}/lib/"
fi
step_ok "$(tools_agent_jar_path "${TARGET_DIR}")"
ls -l "$(tools_agent_jar_path "${TARGET_DIR}")" 2>/dev/null | sed 's/^/    /' || true

# ── 5 提取配置 ──
step_begin "提取 config/application.yml"
step_cmd "tools-agent-extract-config.sh"
if ! bash "${LEGACY_BIN}/tools-agent-extract-config.sh" "${TARGET_DIR}"; then
  step_fail "配置提取失败"
fi
if [ ! -f "${TARGET_DIR}/config/application.yml" ]; then
  step_fail "缺少 ${TARGET_DIR}/config/application.yml"
fi
step_ok "config/application.yml ($(wc -c < "${TARGET_DIR}/config/application.yml") 字节，已替换 SNAPSHOT 命名为 ${TOOLS_AGENT_NAME_RELEASE})"

# ── 6 start.sh ──
step_begin "安装 start.sh"
tpl="${LEGACY_BIN}/tools-agent-start.sh.template"
[ -f "${tpl}" ] || step_fail "缺少模板 ${tpl}"
step_cmd "cp 模板 → ${TARGET_DIR}/start.sh"
cp -pf "${tpl}" "${TARGET_DIR}/start.sh"
chmod 755 "${TARGET_DIR}/start.sh"
tools_agent_strip_crlf "${TARGET_DIR}/start.sh"
step_ok "start.sh 已安装（已去除 Windows 换行符）"

# ── 7 startup 包装器 ──
step_begin "安装 startup.sh + systemd"
if [ "${DO_UNIT}" -eq 1 ]; then
  step_cmd "legacy-enable.sh tools-agent --unit"
  if ! bash "${BACKEND_BIN}/legacy-enable.sh" tools-agent --unit; then
    step_fail "legacy-enable.sh 失败"
  fi
else
  step_cmd "legacy-enable.sh tools-agent"
  if ! bash "${BACKEND_BIN}/legacy-enable.sh" tools-agent; then
    step_fail "legacy-enable.sh 失败"
  fi
fi
[ -x "${TARGET_DIR}/startup.sh" ] || step_fail "startup.sh 未生成"
step_ok "startup.sh 已就绪"

# ── 8 systemd ──
step_begin "检查随机启动"
UNIT_NAME="java_app-tools-agent.service"
UNIT_FILE="/usr/lib/systemd/system/${UNIT_NAME}"
if [ "${DO_UNIT}" -eq 1 ]; then
  [ -f "${UNIT_FILE}" ] || step_fail "unit 未生成: ${UNIT_FILE}"
  step_ok "unit: ${UNIT_FILE}"
  if systemctl is-enabled --quiet "${UNIT_NAME}" 2>/dev/null; then
    step_ok "已 enable ${UNIT_NAME}"
  else
    print_yellow "  ! 请执行: systemctl enable ${UNIT_NAME}"
  fi
  systemctl daemon-reload 2>/dev/null && step_ok "daemon-reload"
else
  step_echo "已跳过 enable（--no-unit）"
fi

# ── 9 汇总 ──
step_begin "完成"
step_ok "目录 ${TARGET_DIR}"
step_ok "JAR  ${TARGET_DIR}/lib/${TOOLS_AGENT_JAR_RELEASE}"
step_ok "配置 ${TARGET_DIR}/config/application.yml"

print_default_minus
print_green "全部步骤完成"
echo ""
print_yellow "下一步:"
echo "  1. vi ${TARGET_DIR}/config/application.yml"
echo "  2. 启动 tools-admin"
echo "  3. cd ${TARGET_DIR} && ./start.sh start -q"
echo "  4. 或 ${CONTROL_MANUAL_DIR}/backend/daemon-startup.sh"
print_default_minus
