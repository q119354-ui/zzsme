#!/usr/bin/env bash
set -uo pipefail
PIDFILE="${PORTFOLIO_PID:-/tmp/portfolio-serve.pid}"
if [ -f "$PIDFILE" ] && kill "$(cat "$PIDFILE")" 2>/dev/null; then
  sleep 1
  rm -f "$PIDFILE"
  echo "已停止作品集服务"
else
  echo "没有找到运行中的作品集服务"
fi
