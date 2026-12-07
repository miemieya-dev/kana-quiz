#!/usr/bin/env bash
# macOS 双击启动入口：把 start.sh 的正确路径交给终端执行
cd "$(dirname "$0")" || exit 1
exec bash "$(dirname "$0")/start.sh"