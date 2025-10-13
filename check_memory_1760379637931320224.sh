#!/bin/bash

# 检查系统内存使用情况并打印

echo "当前内存使用情况："
free -h

echo ""
echo "当前 Swap 使用情况："
swapon --show

echo ""
echo "详细内存信息："
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"
