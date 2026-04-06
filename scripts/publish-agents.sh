#!/usr/bin/env bash
# Copies local .claude/agents/ to the global ~/.claude/agents/
# Run this after fine-tuning agents in this repo to publish them globally.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
SOURCE_DIR="$PROJECT_ROOT/.claude/agents"
TARGET_DIR="$HOME/.claude/agents"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "ERROR: Source directory not found: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"

COPIED=0
for file in "$SOURCE_DIR"/*.md; do
  [[ -e "$file" ]] || continue
  name="$(basename "$file")"
  cp "$file" "$TARGET_DIR/$name"
  echo "  copied: $name"
  ((COPIED++))
done

echo ""
echo "Published $COPIED agent(s) from .claude/agents/ → ~/.claude/agents/"
