#!/bin/bash

# Install Claude Code thinking commands globally
DEST="$HOME/.claude/commands"
SOURCE="$(dirname "$0")"

mkdir -p "$DEST"

commands=(
  "lets-think.md"
  "lets-discuss.md"
  "architect.md"
  "debug-hypothesis.md"
  "rubber-duck.md"
  "scope-it.md"
  "challenge-me.md"
)

echo "Installing Claude Code commands to $DEST..."
echo ""

for cmd in "${commands[@]}"; do
  cp "$SOURCE/$cmd" "$DEST/$cmd"
  name="${cmd%.md}"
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
