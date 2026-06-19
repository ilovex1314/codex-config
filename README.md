# codex-config

Portable Codex and VS Code configuration exported from the Windows machine.

This repository intentionally excludes Codex login state, logs, sessions, caches,
and other machine-local runtime data. Mac setup should keep the Codex login that
already exists on the Mac, then merge only portable configuration.

## Mac quick start

```bash
git clone https://github.com/ilovex1314/codex-config.git ~/codex-config
cd ~/codex-config
bash scripts/bootstrap-mac.sh
```

After the script finishes, open Codex on the Mac and ask it to read
`MAC_CODEX_PROMPT.md` in this repository. That prompt tells Mac Codex what to
inspect and how to adapt Windows-specific paths safely.

## Layout

- `codex/` - portable Codex configuration from Windows.
- `vscode/` - VS Code user settings and snippets from Windows.
- `scripts/bootstrap-mac.sh` - Mac merge script with backups.
- `codex-mac-migration.zip` - original portable Codex migration archive.

