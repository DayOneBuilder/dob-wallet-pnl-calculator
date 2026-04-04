#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <target-dir>" >&2
  exit 1
fi

TARGET_DIR="$1"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$ROOT/app"

mkdir -p "$TARGET_DIR"
cp -R "$APP_DIR"/. "$TARGET_DIR"/

echo "Copied calculator bundle to $TARGET_DIR"
