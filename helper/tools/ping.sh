#!/bin/bash
# 临时目录
TEMP_DIR=$(mktemp -d /tmp/ping.XXXXX)
TEMP_FILE=$TEMP_DIR/1
echo > $TEMP_FILE
#!/bin/bash
# 创建一个命名管道，用于进程间的通信，由于每个进程的 PID 号($$)是唯一的，所以使用$$
# 作为命名管道的名称可以避免命名冲突，使用$$作为文件名是创建临时文件的典型用法。
mkfifo $$.fifo

# 打开 fd 8，用于读写命名管道
exec 8<>$$.fifo

# 脚本执行完毕后删除命名管道，是为了清理临时文件，
# 避免脚本执行完毕后留下不需要的文件。
rm -rf $$.fifo

# 定义hostping函数，用于ping指定的主机
# 参数$1: 主机的编号
function hostping() {
    # 使用ping命令检查主机是否可达，-c指定发送的ICMP报文请求次数，-i指定间隔，-w指定超时时间
    # -w 为所有数据包超时时间的总和，-W 指定每个数据包的超时时间
    ping -c 3 -i 0.2 -w 1 $1 &> /dev/null

    # 检查ping命令的返回值，0表示成功，非0表示失败
    if [ $? -eq 0 ] ;then
        # 如果主机可达，输出ok，使用ANSI转义序列设置文本颜色为红色
        # 存储结果到临时文件中
        echo -e "\033[32m$1 \t YES\033[0m" >> $TEMP_FILE 
    else
        # 如果主机不可达，输出no，使用ANSI转义序列设置文本颜色为绿色
        echo -e "\033[31m$1 \t NO\033[0m"
    fi  
}

# 定义thread函数，用于在管道中写入指定数量的信号
# 参数$1: 要写入的信号数量
function thread() {
    for i in $(seq 1 $1)
    do
        # 向管道中写入一个信号，通知reader进程可以开始读取
        echo >& 8
    done
}

# 调用thread函数，指定要发送的信号数量为参数$2
thread $1

# 循环读取管道中的信号，并执行hostping函数
for i in $(seq 1 $1)
do 
{
    # 从管道中读取一个信号
    read -u8

    # 调用hostping函数，参数为当前循环的计数器i
    hostping $2.$i

    # 向管道中写入一个信号，通知writer进程可以继续发送
    echo >& 8
}&
done 

# 等待所有子进程执行完毕
wait

# 关闭文件描述符8
exec 8>&-

# 输出结果
cat $TEMP_FILE | sort -n -k1 && rm -rf $TEMP_DIR
