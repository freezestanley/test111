#!/bin/zsh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
GUARD_SCRIPT="$SCRIPT_DIR/project-guard.sh"

usage() {
  echo "Usage: $0 <project-slug>" >&2
  exit 1
}

if [ "$#" -ne 1 ]; then
  usage
fi

SLUG=$1
PROJECT_ROOT=$(sh "$GUARD_SCRIPT" "$SLUG")
CONFIG_JSON="$PROJECT_ROOT/.webgen/config.json"
PID_FILE="$PROJECT_ROOT/.webgen/preview.pid"

if [ ! -f "$CONFIG_JSON" ]; then
  echo "Missing .webgen/config.json under $PROJECT_ROOT/.webgen" >&2
  exit 1
fi

pid_alive() {
  kill -0 "$1" >/dev/null 2>&1
}

STATUS=$(node -e "const fs=require('fs'); const data=JSON.parse(fs.readFileSync(process.argv[1], 'utf8')); const preview=data.preview||{}; const state=preview.state||{}; process.stdout.write(JSON.stringify({host:preview.host||'127.0.0.1', port:preview.port, healthcheck:preview.healthcheck, status:state.status||'stopped', pid:state.pid||null, readyAt:state.readyAt||null, startedAt:state.startedAt||null, lastError:state.lastError||null}));" "$CONFIG_JSON")

write_state() {
  next_status=$1
  next_pid=$2
  next_error=$3
  node -e "const fs=require('fs'); const file=process.argv[1]; const status=process.argv[2]; const pidRaw=process.argv[3]; const lastError=process.argv[4]; const data=JSON.parse(fs.readFileSync(file, 'utf8')); const now=new Date().toISOString(); const pid=pidRaw ? Number(pidRaw) : null; data.preview.state={...(data.preview.state||{}), status, pid, lastError: lastError || null}; if (status==='running') { data.preview.state.readyAt=data.preview.state.readyAt||now; } if (status==='stopped' || status==='error') { data.preview.state.lastStoppedAt=now; } fs.writeFileSync(file, JSON.stringify(data, null, 2) + '\n');" "$CONFIG_JSON" "$next_status" "$next_pid" "$next_error"
}

HOST=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.host);')
PORT=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.port === null ? "" : String(data.port));')
HEALTHCHECK=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.healthcheck || "");')
PID=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.pid === null ? "" : String(data.pid));')
STATE=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.status);')
READY_AT=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.readyAt || "");')
STARTED_AT=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.startedAt || "");')
LAST_ERROR=$(printf '%s' "$STATUS" | node -e 'const data=JSON.parse(require("fs").readFileSync(0,"utf8")); process.stdout.write(data.lastError || "");')

HTTP_STATUS="unknown"
PID_ALIVE=0

if [ -n "$HEALTHCHECK" ] && curl -fsS "$HEALTHCHECK" >/dev/null 2>&1; then
  HTTP_STATUS="ready"
  PID_ALIVE=1
  if [ "$STATE" != "running" ]; then
    write_state "running" "$PID" ""
    STATE="running"
  fi
elif [ -n "$PID" ] && pid_alive "$PID"; then
  HTTP_STATUS="pid-alive-http-unverified"
  PID_ALIVE=1
  if [ "$STATE" = "running" ]; then
    write_state "starting" "$PID" "preview pid alive but healthcheck not ready"
    STATE="starting"
    LAST_ERROR="preview pid alive but healthcheck not ready"
  fi
else
  HTTP_STATUS="unreachable"
  if [ "$STATE" != "stopped" ]; then
    write_state "stopped" "" "preview process is not alive and healthcheck is unreachable"
    STATE="stopped"
    PID=""
    LAST_ERROR="preview process is not alive and healthcheck is unreachable"
  fi
fi

printf 'Preview status: %s\n' "$STATE"
printf 'Host: %s\n' "$HOST"
printf 'Port: %s\n' "${PORT:-unassigned}"
printf 'Healthcheck: %s\n' "${HEALTHCHECK:-unassigned}"
printf 'PID: %s\n' "${PID:-none}"
printf 'HTTP: %s\n' "$HTTP_STATUS"
printf 'Ready At: %s\n' "${READY_AT:-n/a}"
if [ -n "$LAST_ERROR" ]; then
  printf 'Last Error: %s\n' "$LAST_ERROR"
fi

if [ "$PID_ALIVE" -eq 1 ]; then
  exit 0
fi

exit 1
