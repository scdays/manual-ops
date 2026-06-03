#!/bin/bash
# ./repair-spec.sh /opt/resources/java-jars alarm-model 3.0

# 全局配置（修改为实际路径）
VULN_LICENSE_FILE="/opt/vuln_license.txt"  # 许可证非空组件列表路径
VULN_COMPONENTS_FILE="/opt/vuln_components.txt"  # 漏洞组件列表路径
RENAME_PREFIX="vtc-"  # 统一添加的前缀（可自定义）

# 全局日志函数（避免直接输出覆盖文件）
log_info() {
    echo -e "【INFO】$1"
}

log_warn() {
    echo -e "【WARNING】$1"
}

log_error() {
    echo -e "【ERROR】$1" >&2
}

# 兼容不同系统的jar包合法性校验
is_valid_jar() {
    local jar_path=$1
    if [ ! -f "$jar_path" ]; then
        return 1
    fi
    local magic=$(head -c 4 "$jar_path" 2>/dev/null)
    if [ "$magic" = "$(printf 'PK\x03\x04')" ]; then
        return 0
    else
        return 1
    fi
}

# 增强函数：删除pom注释 + 替换license关键字 + 删除licenses节点 + 修改artifactId前缀
remove_licenses_from_pom() {
    local pom_file=$1
    local add_prefix=$2  # 新增：是否添加vtc前缀（可选参数）
    if [ ! -f "$pom_file" ]; then
        return 1
    fi

    # 删除XML注释（单行/多行）
    sed -i.bak ':a;N;$!ba;s/<!--[^>]*-->//g' "$pom_file"
    # 替换所有license相关关键字（不区分大小写）
    sed -i.bak 's/[Ll][Ii][Cc][Ee][Nn][Ss][Ee]/REMOVED_LICENSE/g' "$pom_file"
    # 删除<licenses>整个节点
    sed -i.bak '/<licenses>/,/<\/licenses>/d' "$pom_file"

    # ========== 新增：修改pom.xml中的artifactId，添加vtc前缀 ==========
    if [ "$add_prefix" = "true" ]; then
        # 匹配<artifactId>xxx</artifactId>，给xxx添加前缀（避免重复添加）
        sed -i.bak "s|<artifactId>\([^<]*\)</artifactId>|<artifactId>${RENAME_PREFIX}\1</artifactId>|g" "$pom_file"
        # 去重：如果artifactId已包含前缀，删除重复的（比如vtc-vtc-xxx → vtc-xxx）
        sed -i.bak "s|<artifactId>${RENAME_PREFIX}${RENAME_PREFIX}|<artifactId>${RENAME_PREFIX}|g" "$pom_file"
        log_info "已给 ${pom_file} 中的artifactId添加${RENAME_PREFIX}前缀"
    fi

    rm -f "${pom_file}.bak"
    log_info "已处理 ${pom_file}（删除注释+关键字替换+licenses节点）"
}

# ========== 优化函数：给vuln_license.txt中的组件添加vtc前缀（含pom的artifactId修改） ==========
rename_licensed_components() {
    local src_dir=$1
    local lib_dir="${src_dir}/BOOT-INF/lib"
    local classpath_file="${src_dir}/BOOT-INF/classpath.idx"

    # 校验文件和目录
    if [ ! -f "$VULN_LICENSE_FILE" ]; then
        log_warn "vuln_license.txt不存在，跳过许可证组件重命名：$VULN_LICENSE_FILE"
        return 1
    fi
    if [ ! -d "$lib_dir" ]; then
        log_error "BOOT-INF/lib目录不存在：$lib_dir"
        return 1
    fi

    log_info "开始给vuln_license.txt中的组件添加${RENAME_PREFIX}前缀"
    # 逐行读取需要重命名的组件
    while IFS= read -r licensed_jar || [ -n "$licensed_jar" ]; do
        # 跳过空行和注释行
        if [[ -z "$licensed_jar" || "$licensed_jar" =~ ^# ]]; then
            continue
        fi

        local jar_path="${lib_dir}/${licensed_jar}"
        # 仅处理存在的jar包
        if [ -f "$jar_path" ]; then
            # 生成新名称（添加前缀）
            local new_jar_name="${RENAME_PREFIX}${licensed_jar}"
            local new_jar_path="${lib_dir}/${new_jar_name}"
            
            # 避免重复添加前缀（如果已添加则跳过）
            if [[ "$licensed_jar" == "${RENAME_PREFIX}"* ]]; then
                log_warn "组件已添加前缀，跳过：$licensed_jar"
                continue
            fi

            # ========== 新增：修改jar包内pom.xml的artifactId ==========
            # 创建临时目录解压jar包
            local temp_dir=$(mktemp -d -t jar-rename-XXXXXX)
            unzip -qn "$jar_path" -d "$temp_dir" >/dev/null 2>&1
            # 递归查找所有pom.xml并修改artifactId
            find "$temp_dir" -name "pom.xml" 2>/dev/null | while read pom_file; do
                if [ -f "$pom_file" ]; then
                    remove_licenses_from_pom "$pom_file" "true"  # 传true表示添加前缀
                fi
            done
            # 重新打包jar包
            cd "$temp_dir" || {
                log_error "进入临时目录失败 $temp_dir"
                rm -rf "$temp_dir"
                continue
            }
            zip -qry0 "../$(basename "$jar_path")" ./* >/dev/null 2>&1
            cd - >/dev/null 2>&1
            # 替换原jar包
            mv -f "$temp_dir/../$(basename "$jar_path")" "$jar_path"
            rm -rf "$temp_dir"
            log_info "已修改 ${licensed_jar} 内所有pom.xml的artifactId"

            # 重命名jar包文件
            mv -f "$jar_path" "$new_jar_path"
            if [ $? -eq 0 ]; then
                log_info "已重命名许可证组件：$licensed_jar -> $new_jar_name"
                
                # 同步更新classpath.idx中的引用
                if [ -f "$classpath_file" ]; then
                    sed -i.bak "s|${licensed_jar}|${new_jar_name}|g" "$classpath_file"
                    rm -f "${classpath_file}.bak"
                    log_info "已从classpath.idx更新：$licensed_jar -> $new_jar_name"
                fi
            else
                log_error "重命名组件失败：$licensed_jar -> $new_jar_name"
            fi
        else
            log_warn "许可证组件不存在，跳过：$licensed_jar"
        fi
    done < "$VULN_LICENSE_FILE"
}

# 修改jar包内的POM文件版本（含清理逻辑）
function update_jar_pom() {
    jar_path=$1
    new_version=$2
    
    if ! is_valid_jar "$jar_path"; then
        log_error "update_jar_pom: jar文件无效或不存在 - $jar_path"
        return 1
    fi
    if [ -z "$new_version" ]; then
        log_error "update_jar_pom: 新版本号为空"
        return 1
    fi

    temp_dir=$(mktemp -d -t jarfix-XXXXXX)
    if [ $? -ne 0 ]; then
        log_error "update_jar_pom: 创建临时目录失败"
        return 1
    fi

    unzip -qn "$jar_path" -d "$temp_dir" >/dev/null 2>&1
    if [ $? -ne 0 ]; then
        log_error "update_jar_pom: 解压$jar_path失败"
        rm -rf "$temp_dir"
        return 1
    fi

    maven_dir=$temp_dir/META-INF/maven
    if [ -d "$maven_dir" ]; then
        group_dir=$(ls -d "$maven_dir"/*/ 2>/dev/null | head -n1)
        if [ -n "$group_dir" ]; then
            artifact_dir=$(ls -d "$group_dir"/*/ 2>/dev/null | head -n1)
            if [ -n "$artifact_dir" ]; then
                pom_file=$artifact_dir/pom.xml
                if [ -f "$pom_file" ]; then
                    sed -i.bak "s|<version>.*</version>|<version>$new_version</version>|g" "$pom_file"
                    sed -i.bak "s|<parent>.*<version>.*</version>.*</parent>|<parent>.*<version>$new_version</version>.*</parent>|g" "$pom_file"
                    rm -f "$pom_file.bak"
                    remove_licenses_from_pom "$pom_file" "false"  # 传false不重复添加前缀
                    log_info "更新了 $(basename $jar_path) 内的POM版本为 $new_version"
                fi
            fi
        fi
    fi

    cd "$temp_dir" || {
        log_error "update_jar_pom: 进入临时目录失败 $temp_dir"
        rm -rf "$temp_dir"
        return 1
    }
    zip -qry0 "../$(basename "$jar_path")" ./* >/dev/null 2>&1
    if [ $? -ne 0 ]; then
        log_error "update_jar_pom: 重新打包$jar_path失败"
        cd - >/dev/null 2>&1
        rm -rf "$temp_dir"
        return 1
    fi
    cd - >/dev/null 2>&1

    mv -f "$jar_path" "$jar_path.bak" && mv -f "$temp_dir/../$(basename "$jar_path")" "$jar_path"
    if [ $? -ne 0 ]; then
        log_error "update_jar_pom: 替换原jar包失败，恢复备份"
        mv -f "$jar_path.bak" "$jar_path"
        rm -rf "$temp_dir"
        return 1
    fi
    rm -f "$jar_path.bak"
    rm -rf "$temp_dir"
    return 0
}

# 批量处理解压目录下所有pom.xml
batch_remove_licenses_in_poms() {
    local src_dir=$1
    local add_prefix=$2  # 新增：是否添加前缀（默认false）
    if [ -z "$add_prefix" ]; then
        add_prefix="false"
    fi
    if [ ! -d "$src_dir" ]; then
        log_error "batch_remove_licenses_in_poms: 目录不存在 - $src_dir"
        return 1
    fi
    find "$src_dir" -name "pom.xml" 2>/dev/null | while read pom_file; do
        if [ -f "$pom_file" ]; then
            remove_licenses_from_pom "$pom_file" "$add_prefix"
        fi
    done
}

# 修改所有POM文件里的依赖版本
function update_all_pom_deps() {
    src_dir=$1
    artifact_id=$2
    old_version=$3
    new_version=$4
    group_id=$5

    if [ -z "$src_dir" ] || [ -z "$artifact_id" ] || [ -z "$old_version" ] || [ -z "$new_version" ] || [ -z "$group_id" ]; then
        log_error "update_all_pom_deps: 参数不完整"
        return 1
    fi

    find "$src_dir" -name "pom.xml" 2>/dev/null | while read pom_file; do
        if [ -f "$pom_file" ]; then
            sed -i.bak "s|<groupId>$group_id</groupId>.*<artifactId>$artifact_id</artifactId>.*<version>$old_version</version>|<groupId>$group_id</groupId>.*<artifactId>${RENAME_PREFIX}${artifact_id}</artifactId>.*<version>$new_version</version>|g" "$pom_file"
            # 去重：避免artifactId重复前缀
            sed -i.bak "s|<artifactId>${RENAME_PREFIX}${RENAME_PREFIX}|<artifactId>${RENAME_PREFIX}|g" "$pom_file"
            rm -f "$pom_file.bak"
            remove_licenses_from_pom "$pom_file" "false"  # 传false不重复添加前缀
            log_info "更新了 $pom_file 内的 $group_id:$artifact_id 依赖版本为 $new_version（artifactId已加前缀）"
        fi
    done
}

function single_upd() {
    SRC_DIR=$1
    src_filename=$2
    new_filename=$3
    LIB_DIR=${SRC_DIR}/BOOT-INF/lib
    src_path=${LIB_DIR}/${src_filename}
    new_path=${LIB_DIR}/${new_filename}

    if [ ! -f "${src_path}" ]; then
        log_error "single_upd: 源文件不存在 - $src_path"
        return 1
    fi
    if ! is_valid_jar "${src_path}"; then
        log_error "single_upd: 源文件不是合法jar包 - $src_path"
        return 1
    fi

    old_version=$(echo "$src_filename" | grep -oP "\d+\.\d+(\.\d+)*(-[a-zA-Z0-9]+)*" | head -n1)
    new_version=$(echo "$new_filename" | grep -oP "\d+\.\d+(\.\d+)*(-[a-zA-Z0-9]+)*" | head -n1)
    if [ -z "$old_version" ] || [ -z "$new_version" ]; then
        log_error "single_upd: 版本号提取失败 - 旧版本:$old_version 新版本:$new_version"
        return 1
    fi

    artifact_id=$(echo "$src_filename" | grep -oP "^[a-zA-Z0-9-]+(?=-\d+\.)" | head -n1)
    if [ -z "$artifact_id" ]; then
        artifact_id=$(basename "$src_filename" .jar | sed "s/-$old_version$//")
    fi
    if [ -z "$artifact_id" ]; then
        log_error "single_upd: artifactId提取失败 - $src_filename"
        return 1
    fi

    group_id=""
    temp_old=$(mktemp -d -t jarfix-old-XXXXXX)
    unzip -qn "$src_path" -d "$temp_old" >/dev/null 2>&1
    maven_dir=$temp_old/META-INF/maven
    if [ -d "$maven_dir" ]; then
        group_dir=$(ls -d "$maven_dir"/*/ 2>/dev/null | head -n1)
        if [ -n "$group_dir" ]; then
            group_id=$(basename "$group_dir")
            artifact_dir=$(ls -d "$group_dir"/*/ 2>/dev/null | head -n1)
            if [ -n "$artifact_dir" ]; then
                artifact_id=$(basename "$artifact_dir")
            fi
        fi
    fi
    rm -rf "$temp_old"

    if [ -f "$new_path" ]; then
        log_warn "single_upd: 目标文件已存在，先删除 - $new_path"
        rm -f "$new_path"
    fi
    mv "$src_path" "$new_path"
    if [ $? -ne 0 ]; then
        log_error "single_upd: 重命名jar包失败 - $src_path -> $new_path"
        return 1
    fi

    classpath_file="${SRC_DIR}/BOOT-INF/classpath.idx"
    if [ -f "$classpath_file" ]; then
        sed -i.bak "s|${src_filename}|${new_filename}|g" "$classpath_file"
        rm -f "${classpath_file}.bak"
    else
        log_warn "single_upd: classpath.idx不存在 - $classpath_file"
    fi

    update_jar_pom "$new_path" "$new_version"
    if [ -n "$group_id" ] && [ -n "$artifact_id" ]; then
        update_all_pom_deps "$SRC_DIR" "$artifact_id" "$old_version" "$new_version" "$group_id"
    fi

    log_info "single_upd: 升级成功 - $src_filename -> $new_filename"
    return 0
}

function spring_boot_upd() {
    SRC_DIR=$1
    TARGET_VERSION=2.7.20
    LIB_DIR=${SRC_DIR}/BOOT-INF/lib

    if [ ! -d "$LIB_DIR" ]; then
        log_error "spring_boot_upd: LIB_DIR不存在 - $LIB_DIR"
        return 1
    fi

    target_suffix="2.7.20.RELEASE.jar"
    find "$LIB_DIR" -name "*2.2.10.RELEASE.jar" | while read jar; do
        if [ ! -f "$jar" ]; then
            continue
        fi
        filename=$(basename "$jar")
        suffix="2.2.10.RELEASE.jar"
        prefix=${filename%${suffix}*}
        lib_name="${prefix}${target_suffix}"
        new_jar="${LIB_DIR}/${lib_name}"

        mv "$jar" "$new_jar"
        if [ $? -eq 0 ]; then
            classpath_file="${SRC_DIR}/BOOT-INF/classpath.idx"
            if [ -f "$classpath_file" ]; then
                sed -i.bak "s|${filename}|${lib_name}|g" "$classpath_file"
                rm -f "${classpath_file.bak}"
            fi
            update_jar_pom "$new_jar" "$TARGET_VERSION"
            artifact_id=$(echo "$prefix" | sed "s/-$//")
            if [ -n "$artifact_id" ]; then
                update_all_pom_deps "$SRC_DIR" "$artifact_id" "2.2.10.RELEASE" "$TARGET_VERSION" "org.springframework.boot"
            fi
            log_info "spring_boot_upd: 升级成功 - $filename -> $lib_name"
        else
            log_error "spring_boot_upd: 重命名失败 - $jar -> $new_jar"
        fi
    done
}

# 修复manifest使用
function manifest() {
  SRC_DIR=$1
  LIB_DIR=${SRC_DIR}/BOOT-INF/lib
  if [ ! -d "$LIB_DIR" ]; then
      log_error "manifest: LIB_DIR不存在 - $LIB_DIR"
      return 1
  fi

  for jar in $(find "$LIB_DIR" -name "*.jar"); do
    if [ ! -f "$jar" ]; then
        continue
    fi
    suffix=".jar"
    filename=$(basename "$jar")
    abs_temp_lib_dir=$(mktemp -d -t jarfix-manifest-XXXXXX)
    if [ $? -ne 0 ]; then
        log_error "manifest: 创建临时目录失败"
        continue
    fi

    if [[ ${filename} == spring-core-* ]]; then
        unzip -qn "$jar" -d "$abs_temp_lib_dir" >/dev/null 2>&1
        if [ -f "/tmp/MANIFEST.MF" ]; then
            cp -f "/tmp/MANIFEST.MF" "${abs_temp_lib_dir}/META-INF/"
        else
            log_error "manifest: /tmp/MANIFEST.MF不存在"
            rm -rf "$abs_temp_lib_dir"
            continue
        fi
        cd "$abs_temp_lib_dir" || {
            log_error "manifest: 进入临时目录失败 $abs_temp_lib_dir"
            rm -rf "$abs_temp_lib_dir"
            continue
        }
        zip -qry0 "../new.jar" ./* >/dev/null 2>&1
        cd - >/dev/null 2>&1
        mv -f "$abs_temp_lib_dir/../new.jar" "$jar"
        rm -rf "$abs_temp_lib_dir"
        continue
    fi

    unzip -qn "$jar" -d "$abs_temp_lib_dir" >/dev/null 2>&1
    confirm=0
    if [ -e "${abs_temp_lib_dir}/META-INF/MANIFEST.MF" ]; then
        log_info "manifest: 删除MANIFEST.MF - ${abs_temp_lib_dir}/META-INF/MANIFEST.MF"
        rm -rf "${abs_temp_lib_dir}/META-INF/MANIFEST.MF"
        confirm=$((confirm + 1))
    fi
    if [ -e "${abs_temp_lib_dir}/META-INF/licenses" ]; then
        log_info "manifest: 删除licenses目录 - ${abs_temp_lib_dir}/META-INF/licenses"
        rm -rf "${abs_temp_lib_dir}/META-INF/licenses"
        confirm=$((confirm + 1))
    fi
    if [ -e "${abs_temp_lib_dir}/META-INF/LICENSE" ]; then
        log_info "manifest: 删除LICENSE文件 - ${abs_temp_lib_dir}/META-INF/LICENSE"
        rm -rf "${abs_temp_lib_dir}/META-INF/LICENSE"
        confirm=$((confirm + 1))
    fi
    if [ -e "${abs_temp_lib_dir}/META-INF/LICENSE.txt" ]; then
        log_info "repair_version: 删除LICENSE文件 - ${abs_temp_lib_dir}/META-INF/LICENSE.txt"
        rm -rf "${abs_temp_lib_dir}/META-INF/LICENSE.txt"
        confirm=$((confirm + 1))
    fi

    batch_remove_licenses_in_poms "$abs_temp_lib_dir" "false"  # 传false不重复添加前缀
    if [ $? -eq 0 ]; then
        confirm=$((confirm + 1))
    fi

    if [ $confirm -eq 0 ]; then
        rm -rf "$abs_temp_lib_dir"
        continue
    fi  

    cd "$abs_temp_lib_dir" || {
        log_error "manifest: 进入临时目录失败 $abs_temp_lib_dir"
        rm -rf "$abs_temp_lib_dir"
        continue
    }
    zip -qry0 "../new.jar" ./* >/dev/null 2>&1
    cd - >/dev/null 2>&1
    mv -f "$abs_temp_lib_dir/../new.jar" "$jar"
    rm -rf "$abs_temp_lib_dir"
  done
}

function repair_version() {
  SRC_DIR=$1
  LIB_DIR=${SRC_DIR}/BOOT-INF/lib
  if [ ! -d "$LIB_DIR" ]; then
      log_error "repair_version: LIB_DIR不存在 - $LIB_DIR"
      return 1
  fi

  for jar in $(find "$LIB_DIR" -name "*.jar"); do
    if [ ! -f "$jar" ]; then
        continue
    fi
    suffix=".jar"
    filename=$(basename "$jar")
    if [[ ${filename} == spring-core-* ]]; then
        continue
    fi

    abs_temp_lib_dir=$(mktemp -d -t jarfix-repair-XXXXXX)
    if [ $? -ne 0 ]; then
        log_error "repair_version: 创建临时目录失败"
        continue
    fi

    unzip -qn "$jar" -d "$abs_temp_lib_dir" >/dev/null 2>&1
    confirm=0
    if [ -e "${abs_temp_lib_dir}/META-INF/MANIFEST.MF" ]; then
        log_info "repair_version: 删除MANIFEST.MF - ${abs_temp_lib_dir}/META-INF/MANIFEST.MF"
        rm -rf "${abs_temp_lib_dir}/META-INF/MANIFEST.MF"
        confirm=$((confirm + 1))
    fi
    if [ -e "${abs_temp_lib_dir}/META-INF/licenses" ]; then
        log_info "repair_version: 删除licenses目录 - ${abs_temp_lib_dir}/META-INF/licenses"
        rm -rf "${abs_temp_lib_dir}/META-INF/licenses"
        confirm=$((confirm + 1))
    fi
    if [ -e "${abs_temp_lib_dir}/META-INF/LICENSE" ]; then
        log_info "repair_version: 删除LICENSE文件 - ${abs_temp_lib_dir}/META-INF/LICENSE"
        rm -rf "${abs_temp_lib_dir}/META-INF/LICENSE"
        confirm=$((confirm + 1))
    fi
    if [ -e "${abs_temp_lib_dir}/META-INF/LICENSE.txt" ]; then
        log_info "repair_version: 删除LICENSE文件 - ${abs_temp_lib_dir}/META-INF/LICENSE.txt"
        rm -rf "${abs_temp_lib_dir}/META-INF/LICENSE.txt"
        confirm=$((confirm + 1))
    fi

    batch_remove_licenses_in_poms "$abs_temp_lib_dir" "false"  # 传false不重复添加前缀
    if [ $? -eq 0 ]; then
        confirm=$((confirm + 1))
    fi

    if [ $confirm -eq 0 ]; then
        rm -rf "$abs_temp_lib_dir"
        continue
    fi  

    cd "$abs_temp_lib_dir" || {
        log_error "repair_version: 进入临时目录失败 $abs_temp_lib_dir"
        rm -rf "$abs_temp_lib_dir"
        continue
    }
    zip -qry0 "../new.jar" ./* >/dev/null 2>&1
    cd - >/dev/null 2>&1
    mv -f "$abs_temp_lib_dir/../new.jar" "$jar"
    rm -rf "$abs_temp_lib_dir"
  done
}

# 从xlsx漏洞列表升级组件
function vuln_upd() {
    sub_path_name=$1
    if [ ! -f "$VULN_COMPONENTS_FILE" ]; then
        log_warn "漏洞组件文件 $VULN_COMPONENTS_FILE 不存在，跳过漏洞组件升级"
        return 1
    fi
    log_info "开始修复漏洞组件，读取文件 $VULN_COMPONENTS_FILE"

    while IFS=' ' read -r current_jar fix_jar || [ -n "$current_jar" ]; do
        if [[ -z "$current_jar" || "$current_jar" =~ ^# ]]; then
            continue
        fi
        if [ -z "$fix_jar" ]; then
            log_error "vuln_upd: 修复jar包名为空 - 源jar:$current_jar"
            continue
        fi
        log_info "升级组件: $current_jar -> $fix_jar"
        single_upd "$sub_path_name" "$current_jar" "$fix_jar"
        if [ $? -eq 0 ]; then
            log_info "升级组件 $current_jar 成功"
        else
            log_error "升级组件 $current_jar 失败"
        fi
    done < "$VULN_COMPONENTS_FILE"
}

# 升级依赖版本号（旧的手动配置方式，保留备用）
function ver_upd() {
    if [ $# -eq 0 ]; then
        return 0
    fi
    sub_path_name=$1
    single_upd "${sub_path_name}" snakeyaml-1.25.jar snakeyaml-2.2.jar 
    single_upd "${sub_path_name}" commons-collections-3.2.1.jar commons-collections-3.2.2.jar
    single_upd "${sub_path_name}" mybatis-3.5.3.jar mybatis-3.5.6.jar
    single_upd "${sub_path_name}" velocity-engine-core-2.2.jar velocity-engine-core-2.3.jar
    single_upd "${sub_path_name}" velocity-engine-core-2.2.jar velocity-engine-core-2.3.jar
    single_upd "${sub_path_name}" logback-classic-1.2.3.jar logback-classic-1.2.9.jar
    single_upd "${sub_path_name}" postgresql-42.2.16.jar postgresql-42.2.27.jar
    single_upd "${sub_path_name}" spring-cloud-function-context-3.0.6.RELEASE.jar spring-cloud-function-context-3.2.3.RELEASE.jar
    single_upd "${sub_path_name}" spring-data-mongodb-2.2.10.RELEASE.jar spring-data-mongodb-3.3.5.RELEASE.jar
    single_upd "${sub_path_name}" spring-cloud-function-context-3.0.6.RELEASE.jar spring-cloud-function-context-3.2.6.RELEASE.jar
    single_upd "${sub_path_name}" commons-text-1.9.jar commons-text-1.10.0.jar
    single_upd "${sub_path_name}" commons-fileupload-1.4.jar commons-fileupload-1.5.jar 
}

function run() {
    ROOT_DIR=$1
    if [ -n "$3" ]; then
        SERVICE_NAME=$2
        VER=$3
        JAR_NAME=${SERVICE_NAME}-$VER.jar
    else
        filename=$2
        SERVICE_NAME=${filename%.jar}
        JAR_NAME=${filename}
    fi

    jar_full_path=$(realpath -m "${ROOT_DIR}/${JAR_NAME}")
    if [ ! -f "$jar_full_path" ]; then
        log_error "找不到文件或目录: $jar_full_path"
        return 1
    fi
    if ! is_valid_jar "$jar_full_path"; then
        log_error "不是合法的jar包: $jar_full_path"
        log_warn "提示：该文件可能已被之前的错误操作损坏，建议替换原始jar包后重试"
        return 1
    fi

    cd "$ROOT_DIR" || {
        log_error "无法进入目录: $ROOT_DIR"
        return 1
    }
    mkdir -p "${SERVICE_NAME}"
    mv "$jar_full_path" "${SERVICE_NAME}/"
    cd "$SERVICE_NAME" || {
        log_error "无法进入目录: ${ROOT_DIR}/${SERVICE_NAME}"
        return 1
    }
    jar -xf "$JAR_NAME" >/dev/null 2>&1
    if [ $? -ne 0 ]; then
        log_error "解压jar包失败: $JAR_NAME"
        cd "$ROOT_DIR" || exit 1
        rm -rf "${SERVICE_NAME}"
        return 1
    fi
    sub_path_name="${ROOT_DIR}/${SERVICE_NAME}"

    # 核心流程：先重命名许可证组件（含pom的artifactId修改），再执行其他修复
    rename_licensed_components "$sub_path_name"
    batch_remove_licenses_in_poms "$sub_path_name" "true"  # 全局pom清理不重复加前缀
    vuln_upd "$sub_path_name"
    repair_version "${sub_path_name}"
    spring_boot_upd "${sub_path_name}"
    # manifest ${sub_path_name} # 如需启用请取消注释

    jar -cfm0 "${JAR_NAME}" META-INF/MANIFEST.MF . >/dev/null 2>&1
    if [ $? -eq 0 ]; then
        mv "$JAR_NAME" ..
        cd "$ROOT_DIR" || exit 1
        rm -rf "$SERVICE_NAME"
        log_info "修复完成: ${ROOT_DIR}/${JAR_NAME}"
    else
        log_error "重新打包jar包失败"
        cd "$ROOT_DIR" || exit 1
        rm -rf "$SERVICE_NAME"
        return 1
    fi
}

# Usage
fun_print_usage() {
printf "\033[33mUSAGE OPTION: $0 [-a service-dir] or [service-dir jar-name] or [service-dir service-name version]\033[0m\n"
}
if [ $# = 0 ]; then
    fun_print_usage
    exit 1
fi

#0-执行指定目录下所有服务、指定的服务和版本, 1-执行指定目录下所有服务
RUN_MODE=0
# 截取参数
fun_shift() {
  while getopts ":a:" opt; do 
    case $opt in
    a)
        RUN_MODE=1
        ;;
    ?)
        ;;
    esac
  done
}

CUT=$(tput cols 2>/dev/null)
if [ -z "$CUT" ]; then
    CUT=130
fi
function print_default_minus() {
    if [ $# -eq 0 ]; then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length); do
        printf "\033[33m-\033[0m"
    done
    echo
}

fun_shift "$@"
if [ "$RUN_MODE" -eq 1 ]; then
    shift $((OPTIND - 1))
fi

if [ ! -d "$1" ]; then
    log_error "找不到目录: $1"
    exit 1
fi
ROOT_DIR=$1
shift 

if [ "$RUN_MODE" -eq 0 ]; then
    filename=$1
    if [ $# -eq 1 ]; then
        run "$ROOT_DIR" "$filename"
    elif [ $# -ge 2 ]; then
        run "$ROOT_DIR" "$filename" "$2"
    else
        log_error "mode 1 run error"
        exit 1
    fi
    exit 0
fi

# 批量处理目录下所有jar包
find "$ROOT_DIR" -maxdepth 1 -name "*.jar" -type f 2>/dev/null | while read file; do
    filename=$(basename "$file")
    print_default_minus
    printf "\033[33mVERIFY START: $ROOT_DIR $filename\033[0m\n"
    print_default_minus
    run "$ROOT_DIR" "$filename"
done
