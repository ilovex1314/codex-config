# Prompt for Mac Codex

You are running on the Mac mini after the Windows configuration repository has
been cloned.

Please inspect this repository and help finish the migration:

1. Review `codex/config.toml` and identify Windows-specific paths such as
   `C:\Users\Administrator`, `G:\work`, or OpenAI desktop runtime paths.
2. Compare those settings with the current Mac `~/.codex/config.toml`.
3. Preserve the Mac login/auth state. Do not copy `auth.json`, sessions, logs,
   caches, or runtime databases from this repository.
4. Merge useful portable settings, rules, skills, memories, and automations into
   the Mac Codex configuration.
5. Check VS Code settings under `vscode/` and merge anything useful into
   `~/Library/Application Support/Code/User`.
6. Report any settings that need a human decision before changing them.

Start by running:

```bash
pwd
find . -maxdepth 3 -type f | sort
grep -R "C:\\\\Users\\|G:\\\\|AppData\\|OpenAI\\\\Codex" codex vscode 2>/dev/null || true
```

