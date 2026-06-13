#!/bin/zsh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
GUARD_SCRIPT="$SCRIPT_DIR/project-guard.sh"
PREVIEW_SCRIPT="$SCRIPT_DIR/project-preview.sh"
STATUS_SCRIPT="$SCRIPT_DIR/project-preview-status.sh"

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

if [ ! -f "$CONFIG_JSON" ]; then
  echo "Missing .webgen/config.json under $PROJECT_ROOT/.webgen" >&2
  exit 1
fi

printf '[delivery-gate] ensure preview is started\n'
sh "$PREVIEW_SCRIPT" "$SLUG"

printf '[delivery-gate] inspect preview status\n'
STATUS_OUTPUT=$(sh "$STATUS_SCRIPT" "$SLUG") || {
  printf '%s\n' "$STATUS_OUTPUT" >&2
  echo "[delivery-gate] preview status check failed; delivery is blocked." >&2
  exit 1
}
printf '%s\n' "$STATUS_OUTPUT"

PREVIEW_STATUS=$(printf '%s\n' "$STATUS_OUTPUT" | sed -n 's/^Preview status: //p' | tail -n 1)
HTTP_STATUS=$(printf '%s\n' "$STATUS_OUTPUT" | sed -n 's/^HTTP: //p' | tail -n 1)
HEALTHCHECK=$(printf '%s\n' "$STATUS_OUTPUT" | sed -n 's/^Healthcheck: //p' | tail -n 1)

if [ -z "$HEALTHCHECK" ] || [ "$HEALTHCHECK" = "unassigned" ]; then
  echo "[delivery-gate] healthcheck URL is missing; delivery is blocked." >&2
  exit 1
fi

if [ "$PREVIEW_STATUS" != "running" ]; then
  echo "[delivery-gate] preview state is not running; delivery is blocked." >&2
  exit 1
fi

if [ "$HTTP_STATUS" != "ready" ]; then
  echo "[delivery-gate] preview HTTP state is not ready; delivery is blocked." >&2
  exit 1
fi

printf '[delivery-gate] curl healthcheck\n'
HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' "$HEALTHCHECK") || {
  echo "[delivery-gate] curl healthcheck failed; delivery is blocked." >&2
  exit 1
}

if [ "$HTTP_CODE" != "200" ]; then
  echo "[delivery-gate] healthcheck returned HTTP $HTTP_CODE; delivery is blocked." >&2
  exit 1
fi

printf '[delivery-gate] PASS %s (HTTP %s)\n' "$HEALTHCHECK" "$HTTP_CODE"
