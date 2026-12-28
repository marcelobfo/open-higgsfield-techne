#!/bin/sh
set -eu
PORT=3001 HOSTNAME=127.0.0.1 ./node_modules/.bin/next start -p 3001 -H 127.0.0.1 &
next_pid=$!
trap 'kill $next_pid 2>/dev/null || true' INT TERM EXIT
exec node gateway.cjs
