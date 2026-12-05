#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-}"; SCOPE="${2:-project}"
NAME=specforge
SOURCE="$(cd "$(dirname "$0")/.." && pwd)"
case "$TARGET" in
  claude) REL=.claude/skills;; codex|agents) REL=.agents/skills;; cursor) REL=.cursor/skills;; gemini) REL=.gemini/skills;; copilot) REL=.github/skills;; opencode) REL=.opencode/skills;; antigravity) REL=.agent/skills;; *) echo "Usage: $0 {claude|codex|cursor|gemini|copilot|opencode|antigravity|agents} [project|global]" >&2; exit 2;;
esac
if [[ "$SCOPE" == global ]]; then
  case "$TARGET" in claude) BASE="$HOME/.claude/skills";; codex|agents) BASE="$HOME/.agents/skills";; cursor) BASE="$HOME/.cursor/skills";; gemini) BASE="$HOME/.gemini/skills";; copilot) BASE="$HOME/.copilot/skills";; opencode) BASE="$HOME/.config/opencode/skills";; antigravity) BASE="$HOME/.gemini/antigravity/skills";; esac
else BASE="$PWD/$REL"; fi
DEST="$BASE/$NAME"
mkdir -p "$BASE"
if [[ -e "$DEST" ]]; then echo "Destination exists: $DEST. Back it up/remove it intentionally first." >&2; exit 1; fi
cp -R "$SOURCE" "$DEST"
echo "Installed to $DEST"
echo "Reload the CLI if needed and verify the skill appears in its skill list."
