#!/bin/bash

# 检查系统内存使用情况并输出到文件

# 获取内存信息
memory_info=$(free -h)

# 生成随机文件名
random_filename="memory_usage_$(date +%s%N).txt"

# 将内存信息保存到随机命名的文件中
echo "$memory_info" > "$random_filename"

echo "内存使用情况已保存到文件: $random_filename"