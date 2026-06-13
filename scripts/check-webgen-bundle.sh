#!/usr/bin/env bash
set -euo pipefail

BUNDLE_DEFAULT="/Users/za-stanlexu/Desktop/openclaw/webgen-bundle"
BUNDLE="$BUNDLE_DEFAULT"

usage() {
  cat <<'EOF'
Usage:
  check-webgen-bundle.sh [--bundle <path>]

Checks:
  - manifest.json exists
  - required bundle directories exist
  - manifest runtimeFiles exist under agent-bootstrap/
  - key bundle-owned files still exist
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --bundle)
      BUNDLE="$2"
      shift 2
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

MANIFEST="$BUNDLE/manifest.json"
if [[ ! -f "$MANIFEST" ]]; then
  echo "MISS manifest.json -> $MANIFEST"
  exit 1
fi

echo "OK   manifest.json -> $MANIFEST"

for dir in agent-bootstrap webgen webgen-install; do
  if [[ -d "$BUNDLE/$dir" ]]; then
    echo "OK   bundle dir -> $dir/"
  else
    echo "MISS bundle dir -> $dir/"
    exit 1
  fi
done

IFS=$'\n' RUNTIME_FILES=($(python3 - "$MANIFEST" <<'PY'
import json, sys
with open(sys.argv[1], 'r', encoding='utf-8') as f:
    data = json.load(f)
for item in data.get('runtimeFiles', []):
    print(item)
PY
))

for file in "${RUNTIME_FILES[@]}"; do
  if [[ -f "$BUNDLE/agent-bootstrap/$file" ]]; then
    echo "OK   runtime file -> agent-bootstrap/$file"
  else
    echo "MISS runtime file -> agent-bootstrap/$file"
    exit 1
  fi
done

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
    echo "OK   bundle-owned file -> $path"
  else
    echo "MISS bundle-owned file -> $path"
    exit 1
  fi
done

echo "OK   bundle dry-check complete"
