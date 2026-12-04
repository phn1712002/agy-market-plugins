#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

ok=0
skipped=0
failed=0

for dir in "$ROOT_DIR"/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"

  if [ ! -d "$dir/.git" ]; then
    echo "[SKIP] $name (not a git repository)"
    ((skipped++))
    continue
  fi

  echo "----------------------------------------"
  echo "[SYNC] $name"

  if ! git -C "$dir" fetch --all --prune; then
    echo "[FAIL] $name: fetch failed"
    ((failed++))
    continue
  fi

  # Only pull if the working tree is clean (no uncommitted changes)
  if [ -n "$(git -C "$dir" status --porcelain)" ]; then
    echo "[WARN] $name: uncommitted/unstashed changes detected, skipping pull to avoid conflicts"
    ((failed++))
    continue
  fi

  if git -C "$dir" pull --ff-only; then
    echo "[OK]   $name: updated"
    ((ok++))
  else
    echo "[FAIL] $name: fast-forward pull failed (manual check required)"
    ((failed++))
  fi
done

echo "========================================"
echo "Summary -> Updated: $ok | Skipped: $skipped | Needs attention: $failed"