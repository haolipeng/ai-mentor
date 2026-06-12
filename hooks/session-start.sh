#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTRUCTIONS_DIR="$SCRIPT_DIR/../instructions"

cat "$INSTRUCTIONS_DIR/core.md"
printf '\n\n'
cat "$INSTRUCTIONS_DIR/collaborative.md"
