#!/usr/bin/env bash
set -euo pipefail

SLUG="dob-wallet-pnl-calculator"
SKILL_NAME="dob-wallet-pnl-calculator"
TITLE="DayOneBuilder Wallet P&L Calculator by Ben Ison"
REPO_URL="https://github.com/DayOneBuilder/dob-wallet-pnl-calculator"
PRODUCT_URL="https://dayonebuilder.online/products/wallet-pnl-calculator/"
SUPPORT_URL="https://checkout.dayonebuilder.online/donate/wallet-pnl-calculator"

INSTALL_CODEX=1
INSTALL_CLAUDE=1
INSTALL_LAUNCHER=1

while [ $# -gt 0 ]; do
  case "$1" in
    --codex-only)
      INSTALL_CLAUDE=0
      ;;
    --claude-only)
      INSTALL_CODEX=0
      ;;
    --no-launcher)
      INSTALL_LAUNCHER=0
      ;;
    *)
      echo "Unknown flag: $1" >&2
      echo "Usage: ./install.sh [--codex-only|--claude-only] [--no-launcher]" >&2
      exit 1
      ;;
  esac
  shift
done

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_SKILL_DIR="$ROOT/skills/$SKILL_NAME"
if [ ! -d "$SRC_SKILL_DIR" ]; then
  echo "Skill directory not found: $SRC_SKILL_DIR" >&2
  exit 1
fi

choose_codex_base() {
  if [ -n "${CODEX_SKILLS_DIR:-}" ]; then
    printf "%s\n" "$CODEX_SKILLS_DIR"
  elif [ -d "$HOME/.codex/skills" ]; then
    printf "%s\n" "$HOME/.codex/skills"
  else
    printf "%s\n" "$HOME/.agents/skills"
  fi
}

install_skill() {
  local base="$1"
  local dest="$base/$SKILL_NAME"
  mkdir -p "$base"
  rm -rf "$dest"
  cp -R "$SRC_SKILL_DIR" "$dest"
  chmod +x "$dest/scripts/"* 2>/dev/null || true
  printf "%s\n" "$dest"
}

CODEX_DEST=""
CLAUDE_DEST=""
if [ "$INSTALL_CODEX" -eq 1 ]; then
  CODEX_DEST="$(install_skill "$(choose_codex_base)")"
fi
if [ "$INSTALL_CLAUDE" -eq 1 ]; then
  CLAUDE_DEST="$(install_skill "${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}")"
fi

if [ "$INSTALL_LAUNCHER" -eq 1 ]; then
  LAUNCHER_PATH="$HOME/.local/bin/$SLUG"
  mkdir -p "$HOME/.local/bin"
  cat > "$LAUNCHER_PATH" <<'LAUNCHER'
#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="dob-wallet-pnl-calculator"

resolve_skill_dir() {
  for base in "${CODEX_SKILLS_DIR:-}" "$HOME/.codex/skills" "$HOME/.agents/skills" "${CLAUDE_SKILLS_DIR:-}" "$HOME/.claude/skills"; do
    [ -n "$base" ] || continue
    if [ -x "$base/$SKILL_NAME/scripts/serve-local-calculator.sh" ]; then
      printf "%s\n" "$base/$SKILL_NAME"
      return 0
    fi
  done
  return 1
}

SKILL_DIR="$(resolve_skill_dir || true)"
if [ -z "$SKILL_DIR" ]; then
  echo "Installed skill not found for $SKILL_NAME." >&2
  exit 1
fi

show_help() {
  cat <<HELP
DayOneBuilder Wallet P&L Calculator by Ben Ison
Repo: https://github.com/DayOneBuilder/dob-wallet-pnl-calculator
Product page: https://dayonebuilder.online/products/wallet-pnl-calculator/
Support: https://checkout.dayonebuilder.online/donate/wallet-pnl-calculator

Installed skill path:
- $SKILL_DIR

Commands:
- path                 Print the bundled calculator HTML path
- serve [port]         Serve the calculator locally (default: 8937)
- copy <target-dir>    Copy the standalone calculator bundle to a directory
HELP
}

case "${1:-help}" in
  help|--help|-h)
    show_help
    ;;
  path)
    printf "%s\n" "$SKILL_DIR/app/index.html"
    ;;
  serve)
    shift || true
    exec "$SKILL_DIR/scripts/serve-local-calculator.sh" "${1:-}"
    ;;
  copy)
    shift || true
    exec "$SKILL_DIR/scripts/copy-calculator.sh" "$@"
    ;;
  *)
    echo "Unknown command: ${1:-}" >&2
    echo "Run '$0 --help' for usage." >&2
    exit 1
    ;;
esac
LAUNCHER
  chmod +x "$LAUNCHER_PATH"
fi

echo "Installed $TITLE"
echo "- Repo: $REPO_URL"
echo "- Product page: $PRODUCT_URL"
if [ -n "$CODEX_DEST" ]; then echo "- Codex skill: $CODEX_DEST"; fi
if [ -n "$CLAUDE_DEST" ]; then echo "- Claude skill: $CLAUDE_DEST"; fi
if [ "$INSTALL_LAUNCHER" -eq 1 ]; then echo "- Launcher: $HOME/.local/bin/$SLUG"; fi
echo
echo "Notes:"
echo "- Codex repo-scoped use: launch Codex inside this repo; it auto-discovers .agents/skills/"
echo "- Claude plugin use: launch Claude with --plugin-dir . inside this repo"
