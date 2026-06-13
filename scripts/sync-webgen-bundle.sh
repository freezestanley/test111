#!/usr/bin/env bash
set -euo pipefail

WORKSPACE_DEFAULT="/Users/za-stanlexu/.openclaw/agents/webgen-workspace"
BUNDLE_DEFAULT="/Users/za-stanlexu/Desktop/openclaw/webgen-bundle"
MODE="apply"
WORKSPACE="$WORKSPACE_DEFAULT"
BUNDLE="$BUNDLE_DEFAULT"
VERBOSE=0

usage() {
  cat <<'EOF'
Usage:
  sync-webgen-bundle.sh [--dry-run] [--apply] [--workspace <path>] [--bundle <path>] [--verbose]

Behavior:
  - Sync workspace runtime docs into bundle agent-bootstrap/
  - Sync workspace scripts/ and templates/ into bundle agent-bootstrap/
  - Verify required bundle structure before copying

Examples:
  sync-webgen-bundle.sh --dry-run
  sync-webgen-bundle.sh --apply
  sync-webgen-bundle.sh --bundle /path/to/webgen-bundle
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      MODE="dry-run"
      shift
      ;;
    --apply)
      MODE="apply"
      shift
      ;;
    --workspace)
      WORKSPACE="$2"
      shift 2
      ;;
    --bundle)
      BUNDLE="$2"
      shift 2
      ;;
    --verbose)
      VERBOSE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown arg: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

log() {
  echo "$*"
}

vlog() {
  if [[ "$VERBOSE" -eq 1 ]]; then
    echo "$*"
  fi
}

require_path() {
  local path="$1"
  local label="$2"
  if [[ ! -e "$path" ]]; then
    echo "ERROR: missing $label: $path" >&2
    exit 1
  fi
}

require_path "$WORKSPACE" "workspace"
require_path "$BUNDLE/manifest.json" "bundle manifest"
require_path "$BUNDLE/agent-bootstrap" "bundle agent-bootstrap"

MANIFEST="$BUNDLE/manifest.json"
mapfile_compat() {
  python3 - "$1" "$2" <<'PY'
import json, sys
path = sys.argv[1]
field = sys.argv[2]
with open(path, 'r', encoding='utf-8') as f:
    data = json.load(f)
for item in data.get(field, []):
    print(item)
PY
}

IFS=$'\n' RUNTIME_FILES=($(mapfile_compat "$MANIFEST" runtimeFiles))
IFS=$'\n' RUNTIME_DIRS=($(mapfile_compat "$MANIFEST" runtimeDirs))

copy_file() {
  local src="$1"
  local dst="$2"
  if [[ ! -f "$src" ]]; then
    vlog "SKIP missing source file: $src"
    return 0
  fi
  if [[ "$MODE" == "dry-run" ]]; then
    echo "DRY  file  $src -> $dst"
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "SYNC file  $src -> $dst"
  fi
}

copy_dir() {
  local src="$1"
  local dst="$2"
  if [[ ! -d "$src" ]]; then
    vlog "SKIP missing source dir: $src"
    return 0
  fi
  if [[ "$MODE" == "dry-run" ]]; then
    echo "DRY  dir   $src -> $dst"
  else
    mkdir -p "$dst"
    cp -R "$src/." "$dst/"
    echo "SYNC dir   $src -> $dst"
  fi
}

log "==> sync workspace runtime docs to bundle"
for file in "${RUNTIME_FILES[@]}"; do
  copy_file "$WORKSPACE/$file" "$BUNDLE/agent-bootstrap/$file"
done

log "==> sync workspace runtime dirs to bundle"
for dir in "${RUNTIME_DIRS[@]}"; do
  copy_dir "$WORKSPACE/$dir" "$BUNDLE/agent-bootstrap/$dir"
done

# Extra workspace-owned docs that are useful in bundle bootstrap.
for extra in \
  WEBGEN_BUNDLE_RELEASE_NOTES_1.1.0.md \
  WEBGEN_BUNDLE_PRERELEASE_CHECKLIST.md \
  WEBGEN_POSTINSTALL_CHECKLIST.md \
  WEBGEN_ROUTE_IMPLEMENTATION_TEMPLATE.md \
  WEBGEN_SKILL_FINAL_DRAFT.md \
  WEBGEN_ROUTING.md \
  WEBGEN_SKILL_DEPENDENCIES.md \
  WEBGEN_CHANGELOG.md \
  TOOLS.md \
  SKILLS.md \
  AGENTS.md \
  WEBGEN_BUNDLE_SYNC.md \
  webgen-auto-delegation-setup.md; do
  copy_file "$WORKSPACE/$extra" "$BUNDLE/agent-bootstrap/$extra"
done

log "==> validate bundle references that may need manual maintenance"
for path in \
  "$BUNDLE/webgen/SKILL.md" \
  "$BUNDLE/webgen/references/routing-contract.md" \
  "$BUNDLE/webgen/references/route-implementation-template.md" \
  "$BUNDLE/webgen/references/webgen-skill-final-draft.md" \
  "$BUNDLE/webgen-install/SKILL.md" \
  "$BUNDLE/webgen-install/references/doctor-checklist.md" \
  "$BUNDLE/webgen-install/references/install-flow.md" \
  "$BUNDLE/webgen-install/references/postinstall-checklist.md" \
  "$BUNDLE/webgen-install/references/prerelease-checklist.md"; do
  if [[ -e "$path" ]]; then
    echo "OK   manual-check $path"
  else
    echo "MISS manual-check $path"
  fi
done

log "==> done ($MODE)"
