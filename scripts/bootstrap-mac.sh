#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
VSCODE_USER="$HOME/Library/Application Support/Code/User"

echo "Repository: $ROOT"
echo "Codex home: $CODEX_HOME"
echo "VS Code user: $VSCODE_USER"

mkdir -p "$CODEX_HOME"
if [ -d "$CODEX_HOME" ]; then
  cp -a "$CODEX_HOME" "$CODEX_HOME.backup-$STAMP"
  echo "Backed up Codex config to $CODEX_HOME.backup-$STAMP"
fi

mkdir -p "$VSCODE_USER"
if [ -d "$VSCODE_USER" ]; then
  cp -a "$VSCODE_USER" "$VSCODE_USER.backup-$STAMP"
  echo "Backed up VS Code user config to $VSCODE_USER.backup-$STAMP"
fi

if [ -d "$ROOT/codex" ]; then
  for item in AGENTS.md rules skills memories automations; do
    if [ -e "$ROOT/codex/$item" ]; then
      rsync -a "$ROOT/codex/$item" "$CODEX_HOME/"
    fi
  done

  if [ -f "$ROOT/codex/config.toml" ]; then
    cp "$ROOT/codex/config.toml" "$CODEX_HOME/config.windows.toml"
    echo "Saved Windows Codex config as $CODEX_HOME/config.windows.toml"
    echo "Mac Codex should inspect it before merging into config.toml."
  fi
fi

if [ -d "$ROOT/vscode" ]; then
  for item in settings.json keybindings.json snippets locale.json; do
    if [ -e "$ROOT/vscode/$item" ]; then
      rsync -a "$ROOT/vscode/$item" "$VSCODE_USER/"
    fi
  done
fi

cat <<EOF

Done.

Next:
1. Open Codex on the Mac.
2. Ask it: "Please read ~/codex-config/MAC_CODEX_PROMPT.md and finish adapting my config."
3. Open VS Code and let Settings Sync resolve anything it wants to update.

EOF

