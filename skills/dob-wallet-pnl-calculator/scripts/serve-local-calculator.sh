#!/usr/bin/env bash
set -euo pipefail

PORT="${1:-8937}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$ROOT/app"

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required to serve the calculator locally." >&2
  exit 1
fi

echo "Serving wallet P&L calculator from $APP_DIR"
echo "Open http://127.0.0.1:$PORT/"
cd "$APP_DIR"
exec python3 -m http.server "$PORT" --bind 127.0.0.1
