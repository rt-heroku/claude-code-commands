#!/bin/bash
set -euo pipefail

# Install Claude Code thinking commands globally
REPO="rt-heroku/claude-code-commands"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/$REPO/$BRANCH"
DEST="$HOME/.claude/commands"

commands=(
  "lets-think.md"
  "lets-discuss.md"
  "architect.md"
  "debug-hypothesis.md"
  "rubber-duck.md"
  "scope-it.md"
  "challenge-me.md"
)

mkdir -p "$DEST"

echo "Installing Claude Code commands to $DEST..."
echo ""

# Detect if running locally (cloned repo) or via curl
SOURCE="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd)"

for cmd in "${commands[@]}"; do
  name="${cmd%.md}"
  if [ -f "$SOURCE/$cmd" ] 2>/dev/null; then
    cp "$SOURCE/$cmd" "$DEST/$cmd"
  else
    curl -fsSL "$BASE_URL/$cmd" -o "$DEST/$cmd"
  fi
  echo "  ✓ /$name"
done

echo ""
echo "Done! Available in any Claude Code session:"
echo ""
echo "  /lets-think        → Deep ideation, no code"
echo "  /lets-discuss      → Casual exploration"
echo "  /architect         → System design mode"
echo "  /debug-hypothesis  → Diagnose before fixing"
echo "  /rubber-duck       → I talk, you ask questions"
echo "  /scope-it          → Feature scoping before coding"
echo "  /challenge-me      → Stress-test my idea"
