#!/usr/bin/env bash
# 五十音 読み方チェック · macOS / Linux 一键启动
# 用法：./start.sh    （或双击 start.command）

cd "$(dirname "$0")" || exit 1

PORT=8123
while lsof -i :"$PORT" >/dev/null 2>&1; do
  PORT=$((PORT + 1))
  if [ "$PORT" -gt 8143 ]; then break; fi
done

open_url() {
  sleep 1
  if [ "$(uname)" = "Darwin" ]; then
    open "$1" 2>/dev/null
  elif command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$1" >/dev/null 2>&1
  fi
}

echo ""
echo "  五十音 読み方チェック · 本地启动"
echo "  ------------------------------------"

if command -v python3 >/dev/null 2>&1; then
  echo "  检测到 python3，1 秒后自动打开浏览器"
  open_url "http://localhost:$PORT/" &
  python3 -m http.server "$PORT"
elif command -v python >/dev/null 2>&1; then
  echo "  检测到 python，1 秒后自动打开浏览器"
  open_url "http://localhost:$PORT/" &
  python -m http.server "$PORT"
elif command -v node >/dev/null 2>&1; then
  echo "  检测到 node"
  node server.js "$PORT"
else
  echo "  未检测到 python3 或 node，直接用浏览器打开 index.html"
  open_url "index.html"
  sleep 2
fi