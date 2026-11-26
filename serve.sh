#!/usr/bin/env bash
# 本地静态服务：python3 -m http.server，挂掉自动重启
set -uo pipefail
cd "$(dirname "$0")"
PORT="${PORT:-8080}"
LOG="${PORTFOLIO_LOG:-/tmp/portfolio-serve.log}"
PIDFILE="${PORTFOLIO_PID:-/tmp/portfolio-serve.pid}"

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
  echo "作品集服务已在运行（PID $(cat "$PIDFILE")，端口 $PORT）"
  exit 0
fi

echo $$ > "$PIDFILE"
child=""
cleanup() { [ -n "$child" ] && kill "$child" 2>/dev/null; rm -f "$PIDFILE"; }
trap cleanup EXIT
trap 'cleanup; exit 0' INT TERM

while true; do
  echo "[$(date '+%F %T')] 启动静态服务 :$PORT" >> "$LOG"
  python3 -m http.server "$PORT" --bind 0.0.0.0 >> "$LOG" 2>&1 &
  child=$!
  wait "$child"
  echo "[$(date '+%F %T')] 服务退出（code $?），5 秒后重启" >> "$LOG"
  sleep 5
done
