#!/bin/bash

# 脚本：check_memory.sh
# 功能：检查系统内存使用情况并以易于阅读的格式输出

echo "正在检查内存使用情况..."

# 使用 free 命令获取内存信息，并用 awk 格式化输出
free -h | awk 'NR==2{printf "总内存: %s\n已用内存: %s\n可用内存: %s\n", $2, $3, $7}'

# 显示内存使用百分比
MEMORY_PERCENT=$(free | awk 'NR==2{printf "%.2f", $3*100/$2 }')
echo "内存使用率: ${MEMORY_PERCENT}%"

# 可选：显示更详细的虚拟内存信息
echo ""
echo "虚拟内存 (Swap) 信息:"
free -h | awk 'NR==3{printf "总Swap: %s\n已用Swap: %s\n可用Swap: %s\n", $2, $3, $4}'