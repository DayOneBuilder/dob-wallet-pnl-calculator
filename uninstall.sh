#!/usr/bin/env bash
set -euo pipefail

rm -rf \
  "$HOME/.agents/skills/dob-wallet-pnl-calculator" \
  "$HOME/.codex/skills/dob-wallet-pnl-calculator" \
  "$HOME/.claude/skills/dob-wallet-pnl-calculator"

rm -f "$HOME/.local/bin/dob-wallet-pnl-calculator"

echo "Removed standalone installs for dob-wallet-pnl-calculator"
