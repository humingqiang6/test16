#!/bin/bash
# 获取当前用户信息并打印
echo "当前用户名: $(whoami)"
echo "当前用户ID: $(id -u)"
echo "当前用户的家目录: $HOME"
echo "当前用户的登录shell: $SHELL"