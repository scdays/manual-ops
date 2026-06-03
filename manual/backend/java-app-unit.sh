#!/bin/bash
# 生成 java_app-*.service unit 与 java-apps.slice（供 setup.sh / enable.sh 引用）

java_app_randomized_delay_sec() {
  echo "${JAVA_APP_RANDOMIZED_DELAY_SEC:-120}"
}

java_app_slice_name() {
  echo "${JAVA_APP_SLICE:-java-apps.slice}"
}

# 安装/更新 java-apps.slice（CPU 合计配额）
install_java_apps_slice() {
  local slice_name src dst
  slice_name="$(java_app_slice_name)"
  src="${CONTROL_MANUAL_DIR}/backend/service/java-apps.slice"
  dst="/usr/lib/systemd/system/${slice_name}"
  if [ ! -f "${src}" ]; then
    print_yellow "未找到 slice 模板: ${src}，跳过 CPU 配额"
    return 0
  fi
  cp -pf "${src}" "${dst}"
  chmod 644 "${dst}"
  systemctl daemon-reload >/dev/null 2>&1 || true
  print_green "已安装资源限制 slice: ${slice_name}"
}

# 写入单个 java_app-<svc>.service
write_java_app_unit_file() {
  local svc="$1"
  local svc_dir="${BACKEND_DIR}/${svc}"
  local unit_file="$2"
  local delay slice

  delay="$(java_app_randomized_delay_sec)"
  slice="$(java_app_slice_name)"

  if [ ! -d "${svc_dir}" ] || [ ! -x "${svc_dir}/startup.sh" ]; then
    return 1
  fi

  cat > "${unit_file}" <<-EOF
[Unit]
Description=Java backend service (${svc})
Wants=network-online.target nacos.service mysql.service redis.service
After=network-online.target nacos.service mysql.service redis.service
# 仅开机随机启动时错峰（手动 systemctl start 不生效）
RandomizedDelaySec=${delay}

[Service]
Type=oneshot
RemainAfterExit=yes
Slice=${slice}
# 开机/手动启动前等待中间件（daemon-startup 也会先跑一遍，重复执行无害）
ExecStartPre=/bin/bash ${CONTROL_MANUAL_DIR}/backend/wait-middleware.sh
# 只负责拉起 JVM；不在此做 Nacos 校验（启动耗时 1~数分钟，校验由 daemon-startup 异步等待）
ExecStart=/bin/bash -lc 'nice -n 10 ${svc_dir}/startup.sh start -q'
ExecStop=/bin/bash -lc '${svc_dir}/startup.sh stop -s 9'
# 仅覆盖 wait-middleware + startup.sh 前台返回，不包含 JVM 完全就绪时间
TimeoutStartSec=180
TimeoutStopSec=180

[Install]
WantedBy=multi-user.target
EOF
  chmod 644 "${unit_file}"
  return 0
}
