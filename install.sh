#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  ./install.sh [target-project] [--force]

Examples:
  ./install.sh
  ./install.sh /home/work/suricata-8.0.4-study
  ./install.sh /home/work/suricata-8.0.4-study --force
EOF
}

TARGET_PROJECT=""
FORCE=0

for arg in "$@"; do
  case "$arg" in
    --force)
      FORCE=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      if [[ -n "$TARGET_PROJECT" ]]; then
        echo "error: multiple target paths provided" >&2
        usage >&2
        exit 1
      fi
      TARGET_PROJECT="$arg"
      ;;
  esac
done

if [[ -z "$TARGET_PROJECT" ]]; then
  TARGET_PROJECT="$(pwd)"
fi

if [[ ! -e "$TARGET_PROJECT" ]]; then
  echo "error: target project does not exist: $TARGET_PROJECT" >&2
  exit 1
fi

if [[ ! -d "$TARGET_PROJECT" ]]; then
  echo "error: target path is not a directory: $TARGET_PROJECT" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_DEST="$TARGET_PROJECT/.claude/plugins/ai-mentor"
FILES_TO_COPY=(
  ".claude-plugin"
  "commands"
  "hooks"
  "instructions"
  "README.md"
  "install.sh"
)

if [[ -e "$PLUGIN_DEST" ]]; then
  if [[ "$FORCE" -ne 1 ]]; then
    echo "error: plugin already exists at $PLUGIN_DEST" >&2
    echo "rerun with --force to replace it" >&2
    exit 1
  fi
  rm -rf "$PLUGIN_DEST"
fi

mkdir -p "$(dirname "$PLUGIN_DEST")"
mkdir -p "$PLUGIN_DEST"

for entry in "${FILES_TO_COPY[@]}"; do
  cp -R "$SCRIPT_DIR/$entry" "$PLUGIN_DEST/"
done

echo "installed ai-mentor to $PLUGIN_DEST"
