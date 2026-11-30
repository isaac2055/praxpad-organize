# Installer

```bash
bash install/install.sh              # macOS / Linux
bash install/install.sh --dry-run    # everything except touching your config
```

```powershell
powershell -ExecutionPolicy Bypass -File install\install.ps1    # Windows
```

It will:

1. Copy both vaults wherever you choose, **skipping any that already exist**
2. Look for Obsidian and point you at the download if it is missing
3. Install **Dataview** (dashboards) and **obsidian-git** (backup) from their GitHub releases
4. **Merge** two filesystem MCP servers into your assistant's config — Claude, Codex or Antigravity

## It will not

Overwrite a vault, overwrite your MCP config, or install anything the vaults do not actually use. If your config is not valid JSON it is moved aside as `.broken` rather than destroyed.

## The warnings are expected

Both scripts are **unsigned**. macOS may say the script is from an unidentified developer; Windows SmartScreen may show a "more info" prompt. That means nobody paid for a certificate — not that anything is wrong. Every line is readable before you run it, which is rather the point.

## Afterwards

Open the two folders as separate vaults in Obsidian (**Open folder as vault**). Obsidian will ask you to trust the plugins on first launch.

Then read each vault's `_System/SCHEMA.md`, and `empirical-brain/.gitignore` before your first `git push`.
