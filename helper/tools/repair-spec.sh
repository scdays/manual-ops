#!/bin/bash
# ./repair-spec.sh /opt/resources/java-jars alarm-model 3.0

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

# 修复：兼容不同系统的jar包合法性校验
is_valid_jar() {
    local jar_path=$1
    # 1. 先校验文件存在且是普通文件
    if [ ! -f "$jar_path" ]; then
        return 1
    fi
    # 2. 校验文件魔数（jar包开头是 PK\x03\x04），兼容所有系统
    local magic=$(head -c 4 "$jar_path" 2>/dev/null)
    if [ "$magic" = "$(printf 'PK\x03\x04')" ]; then
        return 0
    else
        return 1
    fi
}

# ========== 增强函数：删除pom注释 + 替换license关键字 + 删除licenses节点 ==========
remove_licenses_from_pom() {
    local pom_file=$1
    # 校验pom文件存在
    if [ ! -f "$pom_file" ]; then
        return 1
    fi

    # 步骤1：删除XML注释（兼容单行/多行注释）
    # 核心逻辑：匹配<!-- 开头，到 --> 结尾，中间任意字符（包括换行）
    sed -i.bak ':a;N;$!ba;s/<!--[^>]*-->//g' "$pom_file"
    log_info "已删除 ${pom_file} 中的所有XML注释"

    # 步骤2：替换所有license相关关键字（不区分大小写）
    # 匹配 license/LICENSE/Licence/LICENCE 等所有变体，替换为 REMOVED_LICENSE
    sed -i.bak 's/[Ll][Ii][Cc][Ee][Nn][Ss][Ee]/REMOVED_LICENSE/g' "$pom_file"
    log_info "已替换 ${pom_file} 中所有license相关关键字（不区分大小写）"

    # 步骤3：删除<licenses>整个节点（兼容换行/缩进）
    sed -i.bak '/<licenses>/,/<\/licenses>/d' "$pom_file"
    log_info "已删除 ${pom_file} 中的<licenses>节点"

    # 删除sed备份文件
    rm -f "${pom_file}.bak"
}

# 修改jar包内的POM文件版本（增强：注释删除+license关键字替换）
function update_jar_pom() {
    jar_path=$1
    new_version=$2
    
    # 校验参数和文件存在性
    if ! is_valid_jar "$jar_path"; then
        log_error "update_jar_pom: jar文件无效或不存在 - $jar_path"
        return 1
    fi
    if [ -z "$new_version" ]; then
        log_error "update_jar_pom: 新版本号为空"
        return 1
    fi

    # 解压jar包到临时目录（使用mktemp确保唯一性）
    temp_dir=$(mktemp -d -t jarfix-XXXXXX)
    if [ $? -ne 0 ]; then
        log_error "update_jar_pom: 创建临时目录失败"
        return 1
    fi

    # 解压（静默模式，重定向所有输出到null）
    unzip -qn "$jar_path" -d "$temp_dir" >/dev/null 2>&1
    if [ $? -ne 0 ]; then
        log_error "update_jar_pom: 解压$jar_path失败"
        rm -rf "$temp_dir"
        return 1
    fi

    # 找到POM文件的路径
    maven_dir=$temp_dir/META-INF/maven
    if [ -d "$maven_dir" ]; then
        # 找到group目录（避免ls输出覆盖）
        group_dir=$(ls -d "$maven_dir"/*/ 2>/dev/null | head -n1)
        if [ -n "$group_dir" ]; then
            # 找到artifact目录
            artifact_dir=$(ls -d "$group_dir"/*/ 2>/dev/null | head -n1)
            if [ -n "$artifact_dir" ]; then
                pom_file=$artifact_dir/pom.xml
                if [ -f "$pom_file" ]; then
                    # 修改pom.xml里的version标签（使用临时文件避免sed直接修改出错）
                    sed -i.bak "s|<version>.*</version>|<version>$new_version</version>|g" "$pom_file"
                    sed -i.bak "s|<parent>.*<version>.*</version>.*</parent>|<parent>.*<version>$new_version</version>.*</parent>|g" "$pom_file"
                    # 删除sed备份文件
                    rm -f "$pom_file.bak"
                    
                    # ========== 调用增强版函数：注释删除+关键字替换+删除licenses节点 ==========
                    remove_licenses_from_pom "$pom_file"
                    
                    log_info "更新了 $(basename $jar_path) 内的POM版本为 $new_version"
                fi
            fi
        fi
    fi

    # 重新打包jar包（强制覆盖，静默模式）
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

    # 替换原jar包（先备份，避免覆盖失败）
    mv -f "$jar_path" "$jar_path.bak" && mv -f "$temp_dir/../$(basename "$jar_path")" "$jar_path"
    if [ $? -ne 0 ]; then
        log_error "update_jar_pom: 替换原jar包失败，恢复备份"
        mv -f "$jar_path.bak" "$jar_path"
        rm -rf "$temp_dir"
        return 1
    fi
    # 删除备份和临时目录
    rm -f "$jar_path.bak"
    rm -rf "$temp_dir"
    return 0
}

# ========== 新增函数：批量处理解压目录下所有pom.xml ==========
batch_remove_licenses_in_poms() {
    local src_dir=$1
    # 校验目录存在
    if [ ! -d "$src_dir" ]; then
        log_error "batch_remove_licenses_in_poms: 目录不存在 - $src_dir"
        return 1
    fi
    # 递归查找所有pom.xml并执行增强版清理
    find "$src_dir" -name "pom.xml" 2>/dev/null | while read pom_file; do
        if [ -f "$pom_file" ]; then
            remove_licenses_from_pom "$pom_file"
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

    # 参数校验
    if [ -z "$src_dir" ] || [ -z "$artifact_id" ] || [ -z "$old_version" ] || [ -z "$new_version" ] || [ -z "$group_id" ]; then
        log_error "update_all_pom_deps: 参数不完整"
        return 1
    fi

    # 找到所有POM文件（避免find输出覆盖）
    find "$src_dir" -name "pom.xml" 2>/dev/null | while read pom_file; do
        if [ -f "$pom_file" ]; then
            # 修改依赖版本（使用临时文件）
            sed -i.bak "s|<groupId>$group_id</groupId>.*<artifactId>$artifact_id</artifactId>.*<version>$old_version</version>|<groupId>$group_id</groupId>.*<artifactId>$artifact_id</artifactId>.*<version>$new_version</version>|g" "$pom_file"
            rm -f "$pom_file.bak"
            
            # ========== 调用增强版函数：注释删除+关键字替换+删除licenses节点 ==========
            remove_licenses_from_pom "$pom_file"
            
            log_info "更新了 $pom_file 内的 $group_id:$artifact_id 依赖版本为 $new_version"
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

    # 核心校验：源文件必须存在且是jar包
    if [ ! -f "${src_path}" ]; then
        log_error "single_upd: 源文件不存在 - $src_path"
        return 1
    fi
    if ! is_valid_jar "${src_path}"; then
        log_error "single_upd: 源文件不是合法jar包 - $src_path"
        return 1
    fi

    # 提取旧版本和新版本（增强正则，避免空值）
    old_version=$(echo "$src_filename" | grep -oP "\d+\.\d+(\.\d+)*(-[a-zA-Z0-9]+)*" | head -n1)
    new_version=$(echo "$new_filename" | grep -oP "\d+\.\d+(\.\d+)*(-[a-zA-Z0-9]+)*" | head -n1)
    if [ -z "$old_version" ] || [ -z "$new_version" ]; then
        log_error "single_upd: 版本号提取失败 - 旧版本:$old_version 新版本:$new_version"
        return 1
    fi

    # 提取artifactId
    artifact_id=$(echo "$src_filename" | grep -oP "^[a-zA-Z0-9-]+(?=-\d+\.)" | head -n1)
    if [ -z "$artifact_id" ]; then
        artifact_id=$(basename "$src_filename" .jar | sed "s/-$old_version$//")
    fi
    if [ -z "$artifact_id" ]; then
        log_error "single_upd: artifactId提取失败 - $src_filename"
        return 1
    fi

    # 提取groupId，从原jar包的POM文件里
    group_id=""
    temp_old=$(mktemp -d -t jarfix-old-XXXXXX)
    unzip -qn "$src_path" -d "$temp_old" >/dev/null 2>&1
    maven_dir=$temp_old/META-INF/maven
    if [ -d "$maven_dir" ]; then
        group_dir=$(ls -d "$maven_dir"/*/ 2>/dev/null | head -n1)
        if [ -n "$group_dir" ]; then
            group_id=$(basename "$group_dir")
            # 确认artifactId
            artifact_dir=$(ls -d "$group_dir"/*/ 2>/dev/null | head -n1)
            if [ -n "$artifact_dir" ]; then
                artifact_id=$(basename "$artifact_dir")
            fi
        fi
    fi
    rm -rf "$temp_old"

    # 重命名jar包（先校验目标路径是否已存在）
    if [ -f "$new_path" ]; then
        log_warn "single_upd: 目标文件已存在，先删除 - $new_path"
        rm -f "$new_path"
    fi
    mv "$src_path" "$new_path"
    if [ $? -ne 0 ]; then
        log_error "single_upd: 重命名jar包失败 - $src_path -> $new_path"
        return 1
    fi

    # 修改classpath.idx（校验文件存在）
    classpath_file="${SRC_DIR}/BOOT-INF/classpath.idx"
    if [ -f "$classpath_file" ]; then
        sed -i.bak "s|${src_filename}|${new_filename}|g" "$classpath_file"
        rm -f "$classpath_file.bak"
    else
        log_warn "single_upd: classpath.idx不存在 - $classpath_file"
    fi

    # 修改新jar包的POM文件（已包含增强版清理逻辑）
    update_jar_pom "$new_path" "$new_version"
    # 修改所有POM文件里的依赖版本（已包含增强版清理逻辑）
    if [ -n "$group_id" ] && [ -n "$artifact_id" ]; then
        update_all_pom_deps "$SRC_DIR" "$artifact_id" "$old_version" "$new_version" "$group_id"
    fi

    log_info "single_upd: 升级成功 - $src_filename -> $new_filename"
    return 0
}

function spring_boot_upd() {
    # 定义源文件目录和目标版本号 
    SRC_DIR=$1
    TARGET_VERSION=2.7.20
    LIB_DIR=${SRC_DIR}/BOOT-INF/lib

    if [ ! -d "$LIB_DIR" ]; then
        log_error "spring_boot_upd: LIB_DIR不存在 - $LIB_DIR"
        return 1
    fi

    # 修复版本号拼写错误：2.17.20 -> 2.7.20（原脚本笔误）
    target_suffix="2.7.20.RELEASE.jar"

    # 在源目录下查找匹配的文件（使用while循环避免文件名含空格问题）
    find "$LIB_DIR" -name "*2.2.10.RELEASE.jar" | while read jar; do
        if [ ! -f "$jar" ]; then
            continue
        fi
        # 提取文件名(不包含路径)
        filename=$(basename "$jar")
        # 版本号后缀
        suffix="2.2.10.RELEASE.jar"
        prefix=${filename%${suffix}*}
        # 生成新文件名
        lib_name="${prefix}${target_suffix}"
        new_jar="${LIB_DIR}/${lib_name}"

        # 重命名文件
        mv "$jar" "$new_jar"
        if [ $? -eq 0 ]; then
            # 修改classpath.idx
            classpath_file="${SRC_DIR}/BOOT-INF/classpath.idx"
            if [ -f "$classpath_file" ]; then
                sed -i.bak "s|${filename}|${lib_name}|g" "$classpath_file"
                rm -f "$classpath_file.bak"
            fi
            # 修改这个jar包的POM文件（已包含增强版清理逻辑）
            update_jar_pom "$new_jar" "$TARGET_VERSION"
            # 修改所有POM文件里的依赖版本（已包含增强版清理逻辑）
            artifact_id=$(echo "$prefix" | sed "s/-$//") # 去掉最后的-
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

    # 先处理spring-core的jar包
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

    # 处理其他jar包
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

    # ========== 调用批量处理函数：注释删除+关键字替换+删除licenses节点 ==========
    batch_remove_licenses_in_poms "$abs_temp_lib_dir"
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
    # 跳过spring-core的jar包，不处理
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

    # ========== 调用批量处理函数：注释删除+关键字替换+删除licenses节点 ==========
    batch_remove_licenses_in_poms "$abs_temp_lib_dir"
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
    # 漏洞组件文件的绝对路径
    vuln_file="/opt/vuln_components.txt"
    if [ ! -f "$vuln_file" ]; then
        log_warn "漏洞组件文件 $vuln_file 不存在，跳过漏洞组件升级"
        return 1
    fi
    log_info "开始修复漏洞组件，读取文件 $vuln_file"

    # 逐行读取（避免空行/注释行）
    while IFS=' ' read -r current_jar fix_jar || [ -n "$current_jar" ]; do
        # 跳过空行和注释行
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
    done < "$vuln_file"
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

    # 修复：清理路径中的重复分隔符（比如//）
    jar_full_path=$(realpath -m "${ROOT_DIR}/${JAR_NAME}")
    
    # 核心校验
    if [ ! -f "$jar_full_path" ]; then
        log_error "找不到文件或目录: $jar_full_path"
        return 1
    fi
    if ! is_valid_jar "$jar_full_path"; then
        log_error "不是合法的jar包: $jar_full_path"
        # 额外提示：检查jar包是否被损坏
        log_warn "提示：该文件可能已被之前的错误操作损坏，建议替换原始jar包后重试"
        return 1
    fi

    # 创建临时目录处理jar包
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
    # 解压jar包（静默模式）
    jar -xf "$JAR_NAME" >/dev/null 2>&1
    if [ $? -ne 0 ]; then
        log_error "解压jar包失败: $JAR_NAME"
        cd "$ROOT_DIR" || exit 1
        rm -rf "${SERVICE_NAME}"
        return 1
    fi
    sub_path_name="${ROOT_DIR}/${SERVICE_NAME}"

    # ========== 调用批量处理函数：注释删除+关键字替换+删除licenses节点 ==========
    batch_remove_licenses_in_poms "$sub_path_name"

    # 执行升级/修复流程
    vuln_upd "$sub_path_name"
    repair_version "${sub_path_name}"
    spring_boot_upd "${sub_path_name}"
    # manifest ${sub_path_name} # 如需启用请取消注释

    # 重新打包jar包（保留MANIFEST.MF，0表示不压缩）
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
# 分割线长度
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
    shift $((OPTIND - 1)) # 修复：正确偏移参数，避免遗漏
fi

# 校验根目录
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