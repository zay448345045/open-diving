#!/usr/bin/env bash
# 启动本地 HTTP 服务并打开浏览器（离线游玩用）
set -e
cd "$(dirname "$0")"
PORT="${1:-8080}"

open_browser() {
  sleep 1
  if command -v xdg-open >/dev/null 2>&1; then xdg-open "http://localhost:$PORT/" >/dev/null 2>&1 || true
  elif command -v open >/dev/null 2>&1; then open "http://localhost:$PORT/"
  fi
}

open_browser &
if command -v python3 >/dev/null 2>&1; then
  exec python3 -m http.server "$PORT"
elif command -v python >/dev/null 2>&1; then
  exec python -m http.server "$PORT"
elif command -v npx >/dev/null 2>&1; then
  exec npx --yes http-server -p "$PORT" .
else
  echo "未找到 python3 / python / npx，请先安装 Python，或使用任意静态服务器托管本目录。" >&2
  exit 1
fi
