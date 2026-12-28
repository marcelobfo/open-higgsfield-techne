#!/bin/sh
set -eu
cd /app
PORT=3001 HOSTNAME=127.0.0.1 /app/node_modules/.bin/next start -p 3001 -H 127.0.0.1 &
next_pid=$!
trap 'kill $next_pid 2>/dev/null || true' INT TERM EXIT
exec node /app/gateway.cjs
