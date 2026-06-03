#！ /bin/bash
function insert() {
        cd $1
        for filename in `ls`
        do
            if [ "${filename#*.}" == 'sql' ];then
                db="${filename%.*}"
                echo ${filename%.*}
                sed -i "1i CREATE DATABASE IF NOT EXISTS ${db} default charset utf8mb4 COLLATE utf8mb4_general_ci;" ${filename}
                sed -i "2i USE ${db};" ${filename}
        fi
        done
}
insert /opt/install/templates/backend_local/mysql