#!/bin/bash
# 部署前环境检测

MANUAL_DIR="${1:-/opt/install/manual}"
PF_ROOT=$(readlink -f "${MANUAL_DIR}")
# shellcheck disable=SC1091
. "${PF_ROOT}/preflight/ui.sh"
pf_load_conf "${PF_ROOT}" public 2>/dev/null || true

pf_title "环境检测"
pf_ok "本机: ${LOCAL_SERVER_ADDRESS:-未知}  MANUAL: ${CONTROL_MANUAL_DIR:-${MANUAL_DIR}}"

# ── 操作系统 ──
pf_warn "[操作系统]"
_os_name=""
_os_version=""
if [ -f /etc/os-release ]; then
  _os_name=$(. /etc/os-release && echo "${PRETTY_NAME:-${NAME:-未知}}")
elif [ -f /etc/redhat-release ]; then
  _os_name=$(cat /etc/redhat-release)
elif [ -f /etc/centos-release ]; then
  _os_name=$(cat /etc/centos-release)
fi
_kernel=$(uname -r 2>/dev/null || echo "未知")
if [ -n "${_os_name}" ]; then
  pf_ok "  系统: ${_os_name}"
else
  pf_warn "  系统: 未能识别（无 /etc/os-release）"
fi
pf_ok "  内核: ${_kernel}"

# ── CPU 架构 ──
pf_warn "[CPU 架构]"
_arch=$(uname -m 2>/dev/null || echo "未知")
_cpu_model=$(grep -m1 '^model name' /proc/cpuinfo 2>/dev/null | sed 's/^model name\s*:\s*//' || echo "")
_cpu_cores=$(grep -c '^processor' /proc/cpuinfo 2>/dev/null || echo "?")
case "${_arch}" in
  x86_64)   _arch_label="x86_64（AMD/Intel 64位）" ;;
  aarch64)  _arch_label="aarch64（ARM 64位）" ;;
  arm*)     _arch_label="ARM（32位）" ;;
  loongarch64) _arch_label="LoongArch 64位" ;;
  mips*)    _arch_label="MIPS" ;;
  *)        _arch_label="${_arch}" ;;
esac
pf_ok "  架构: ${_arch_label}"
[ -n "${_cpu_model}" ] && pf_ok "  型号: ${_cpu_model}"
pf_ok "  逻辑核数: ${_cpu_cores}"

# ── 磁盘 / 内存 ──
pf_warn "[磁盘]"
df -h /opt / 2>/dev/null | tail -n +2 | awk '{print "  "$6": 总 "$2" 已用 "$3" 可用 "$4" 使用率 "$5}' || pf_warn "  无法读取磁盘信息"

pf_warn "[内存]"
free -h 2>/dev/null | awk '/Mem:/{print "  总计: "$2"  可用: "$7}' || true

# ── 安装包目录 ──
pf_warn "[安装包]"
if [ -d "${CONTROL_PACKAGE_DIR:-/opt/resources/binary}" ]; then
  pf_ok "  安装包目录: ${CONTROL_PACKAGE_DIR:-/opt/resources/binary}"
else
  pf_warn "  未找到安装包目录，组件安装可能失败"
fi

if [ -d "${TEMPLATE_JAR_FILES_DIR:-/opt/resources/java-jars}" ]; then
  local_jars=$(ls "${TEMPLATE_JAR_FILES_DIR:-/opt/resources/java-jars}"/*.jar 2>/dev/null | wc -l)
  pf_ok "  后端 JAR 目录: ${TEMPLATE_JAR_FILES_DIR:-/opt/resources/java-jars} (${local_jars} 个 jar)"
else
  pf_warn "  未找到后端 JAR 目录"
fi

# ── 端口冲突 ──
pf_warn "[端口预检（已占用则提示）]"
_port_ok=1
for p in 3306 6379 8848 2181 9092 9200 9000; do
  if (echo >"/dev/tcp/127.0.0.1/${p}") >/dev/null 2>&1; then
    pf_warn "  端口 ${p} 已被占用（重装前请先停止对应服务）"
    _port_ok=0
  fi
done 2>/dev/null || true
[ "${_port_ok}" -eq 1 ] && pf_ok "  常用端口均未占用"

exit 0
