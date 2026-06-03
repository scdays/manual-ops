#!/bin/bash
# ./repair.sh /opt/resources/java-jars alarm-model 3.0
function single_upd() {
    SRC_DIR=$1
    src_filename=$2
    new_filename=$3
    LIB_DIR=${SRC_DIR}/BOOT-INF/lib
    src_path=${LIB_DIR}/${src_filename}
    new_path=${LIB_DIR}/${new_filename}
    if [ -f "${src_path}" ]
    then
        mv "$src_path" "$new_path"
        if [ $? -eq 0 ]
        then
            sed -i "s|${src_filename}|${new_filename}|g" "${SRC_DIR}/BOOT-INF/classpath.idx"
            return 0
        fi
        return 1
    fi
    
}

function spring_boot_upd() {
    # 定义源文件目录和目标版本号 
    SRC_DIR=$1
    TARGET_VERSION=2.7.20
    LIB_DIR=${SRC_DIR}/BOOT-INF/lib
    # 在源目录下查找匹配的文件
    for jar in $(find $LIB_DIR -name "*2.2.10.RELEASE.jar"); do
        # 提取文件名(不包含路径)
        filename=$(basename "$jar")
        # 版本号后缀
        suffix='2.2.10.RELEASE.jar'
        prefix=${filename%${suffix}*}
        new_suffix='2.17.20.RELEASE.jar'
        # 生成新文件名的完整路径 
        lib_name="${prefix}${new_suffix}"
        new_jar=$LIB_DIR/${lib_name}
        # 重命名文件
        mv "$jar" "$new_jar"
        if [ $? -eq 0 ]
        then
            sed -i "s|${filename}|${lib_name}|g" "${SRC_DIR}/BOOT-INF/classpath.idx"
        fi
    done
}
# 修复manifest使用
function manifest() {
  SRC_DIR=$1
  LIB_DIR=${SRC_DIR}/BOOT-INF/lib
  for jar in $(find $LIB_DIR -name "*.jar"); do
    suffix='.jar';
    filename=$(basename "$jar")
    unzip_temp_lib_dir=temp_${filename%${suffix}*}
    abs_temp_lib_dir=${SRC_DIR}/${unzip_temp_lib_dir}
    unzip -qn $jar -d ${abs_temp_lib_dir}
    confirm=0
    if [[ ${filename} == spring-core-* ]]
    then
        cp -v /tmp/MANIFEST.MF ${abs_temp_lib_dir}/META-INF
        confirm=1
    else
        if [ -d ${abs_temp_lib_dir}/META-INF/maven ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/maven
        fi
        if [ -e ${abs_temp_lib_dir}/META-INF/MANIFEST.MF ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/MANIFEST.MF
            confirm=`expr ${confirm} + 1`
        fi
        if [ -e ${abs_temp_lib_dir}/META-INF/licenses ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/licenses
            confirm=`expr ${confirm} + 1`
        fi
        if [ -e ${abs_temp_lib_dir}/META-INF/LICENSE ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/LICENSE
            confirm=`expr ${confirm} + 1`
        fi
    fi
    if [ $confirm -eq 0 ]
    then
        rm -rf ${abs_temp_lib_dir}
        continue
    fi  
    cd ${abs_temp_lib_dir}
    zip -qry ../new.jar ./*
    cd ..
    mv new.jar $jar
    rm -rf ${abs_temp_lib_dir}
  done
}

function repair_version() {
  SRC_DIR=$1
  LIB_DIR=${SRC_DIR}/BOOT-INF/lib
  for jar in $(find $LIB_DIR -name "*.jar"); do
    suffix='.jar';
    filename=$(basename "$jar")
    unzip_temp_lib_dir=temp_${filename%${suffix}*}
    abs_temp_lib_dir=${SRC_DIR}/${unzip_temp_lib_dir}
    unzip -qn $jar -d ${abs_temp_lib_dir}
    confirm=0
    if [[ ${filename} == spring-core-* ]]
    then
        continue
    else
        if [ -d ${abs_temp_lib_dir}/META-INF/maven ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/maven
        fi
        if [ -e ${abs_temp_lib_dir}/META-INF/MANIFEST.MF ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/MANIFEST.MF
            confirm=`expr ${confirm} + 1`
        fi
        if [ -e ${abs_temp_lib_dir}/META-INF/licenses ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/licenses
            confirm=`expr ${confirm} + 1`
        fi
        if [ -e ${abs_temp_lib_dir}/META-INF/LICENSE ]; then
            echo 【REPAIR】: ${abs_temp_lib_dir}
            rm -rf ${abs_temp_lib_dir}/META-INF/LICENSE
            confirm=`expr ${confirm} + 1`
        fi
    fi
    if [ $confirm -eq 0 ]
    then
        rm -rf ${abs_temp_lib_dir}
        continue
    fi  
    cd ${abs_temp_lib_dir}
    zip -qry ../new.jar ./*
    cd ..
    mv new.jar $jar
    rm -rf ${abs_temp_lib_dir}
  done
}
# 升级依赖版本号
function ver_upd() {
    if [ $# -eq 0 ]
    then
        return 0
    fi
    sub_path_name=$1
    single_upd ${sub_path_name} snakeyaml-1.25.jar snakeyaml-2.2.jar 
    single_upd ${sub_path_name} commons-collections-3.2.1.jar commons-collections-3.2.2.jar
    single_upd ${sub_path_name} mybatis-3.5.3.jar mybatis-3.5.6.jar
    single_upd ${sub_path_name} velocity-engine-core-2.2.jar velocity-engine-core-2.3.jar
    single_upd ${sub_path_name} velocity-engine-core-2.2.jar velocity-engine-core-2.3.jar
    single_upd ${sub_path_name} logback-classic-1.2.3.jar logback-classic-1.2.9.jar
    single_upd ${sub_path_name} postgresql-42.2.16.jar postgresql-42.2.27.jar
    single_upd ${sub_path_name} spring-cloud-function-context-3.0.6.RELEASE.jar spring-cloud-function-context-3.2.3.RELEASE.jar
    single_upd ${sub_path_name} spring-data-mongodb-2.2.10.RELEASE.jar spring-data-mongodb-3.3.5.RELEASE.jar
    single_upd ${sub_path_name} spring-cloud-function-context-3.0.6.RELEASE.jar spring-cloud-function-context-3.2.6.RELEASE.jar
    single_upd ${sub_path_name} commons-text-1.9.jar commons-text-1.10.0.jar
    single_upd ${sub_path_name} commons-fileupload-1.4.jar commons-fileupload-1.5.jar 
}

function run() {
    ROOT_DIR=$1
    if [ -n "$3" ];
    then
        SERVICE_NAME=$2
        VER=$3
        JAR_NAME=${SERVICE_NAME}-$VER.jar;
    else
        filename=$2
        SERVICE_NAME=${filename%.jar}
        JAR_NAME=${filename}
    fi
    if [ ! -f "${ROOT_DIR}/${JAR_NAME}" ]
    then
        echo "【SKIP】找不到文件或目录: ${ROOT_DIR}/${JAR_NAME}"
        return 1
    fi
    if [ ! $? -eq 0 ]
    then
        exit 1
    fi
    cd ${ROOT_DIR}
    mkdir -p ${SERVICE_NAME}
    mv ${JAR_NAME} ${SERVICE_NAME}
    cd $SERVICE_NAME
    jar -xf $JAR_NAME
    sub_path_name=${ROOT_DIR}/${SERVICE_NAME}
    ver_upd $sub_path_name
    repair_version ${sub_path_name}
    spring_boot_upd ${sub_path_name}
    # manifest ${sub_path_name}
    if [ $? -eq 0 ]
    then
        jar -cfm0 ${JAR_NAME} META-INF/MANIFEST.MF .
        mv $JAR_NAME ..
        cd ${ROOT_DIR}
        rm -rf $SERVICE_NAME
    fi
}

# Usage
fun_print_usage() {
	printf "\033[33mUSAGE OPTION: $0 [-a service-dir] or [service-dir jar-name] or [service-dir service-name version]\033[0m\n"
}

if [ $# = 0 ]
then
    fun_print_usage
    exit 1
fi

#0-执行指定目录下所有服务、指定的服务和版本, 1-执行指定目录下所有服务
RUN_MODE=0
# 截取参数
fun_shift() {
  while getopts ":a:" opt
  do 
    case $opt in
    a)
        RUN_MODE=1
        ;;
    ?)
        ;;
    esac
  done
}
CUT=$(tput cols)
# 分割线长度
if [ -z "$CUT" ]
then
    CUT=130
fi
function print_default_minus() {
    if [ $# -eq 0 ]
    then
        length=$CUT
    else 
        length=$1
    fi
    for i in $(seq $length)
    do
        printf "\033[33m-\033[\0m"
    done
    echo
}
fun_shift $*
if [ "$RUN_MODE" -eq 1 ]
then
    shift
fi
if [ ! -d $1 ]
then
    echo "找不到目录: $1"
    exit 1
fi
ROOT_DIR=$1
shift 
if [ "$RUN_MODE" -eq 0 ]
then
    filename=$1
    if [ $# -eq 1 ]
    then
        run $ROOT_DIR $filename
    elif [ $# -ge 2 ]
    then
        run $ROOT_DIR $filename $2
    else
        echo mode 1 run error
    fi
    exit 0
fi

for file in $(find $ROOT_DIR -name "*.jar")
do
    filename=$(basename "$file")
    print_default_minus
    printf "\033[33mVERIFY START: $ROOT_DIR $filename\033[0m\n"
    print_default_minus
    run $ROOT_DIR $filename
done