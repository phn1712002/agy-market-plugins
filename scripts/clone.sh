#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
LIST_FILE="$ROOT_DIR/list_plugins.md"

if [ ! -f "$LIST_FILE" ]; then
  echo "[ERR] list_plugins.md not found!"
  exit 1
fi

urls=$(grep -oE 'https?://[^[:space:]|\)]+\.git' "$LIST_FILE" | sort -u)

if [ -z "$urls" ]; then
  echo "[WARN] No .git repository URLs found in list_plugins.md"
  exit 0
fi

for url in $urls; do
  name="$(basename "$url" .git)"
  target="$ROOT_DIR/$name"

  if [ -d "$target" ]; then
    echo "[SKIP] $name already exists"
  else
    echo "[CLONE] $name..."
    git clone "$url" "$target"
  fi
done