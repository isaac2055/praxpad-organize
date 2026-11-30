# Installer

```bash
bash install/install.sh              # macOS / Linux
bash install/install.sh --dry-run    # everything except touching your config
```

```powershell
powershell -ExecutionPolicy Bypass -File install\install.ps1            # Windows
powershell -ExecutionPolicy Bypass -File install\install.ps1 -DryRun    # same, without touching your config
```

On Windows the MCP step for Claude and Antigravity needs **PowerShell 7+**
(`winget install Microsoft.PowerShell`, then rerun in `pwsh`). The vaults and
plugins install fine on the built-in PowerShell 5.1; only that last step is
skipped, with a message saying so.

It will:

1. Copy both vaults wherever you choose, **skipping any that already exist**
2. Look for Obsidian and point you at the download if it is missing
3. Install **Dataview** (dashboards), **obsidian-git** (backup) and
   **Semantic Notes Vault MCP** (serves the vault to an assistant) from their
   GitHub releases, and add them to the vault's enabled-plugins list
4. **Add** two filesystem MCP servers to your assistant's config

### Where that config lives

These were read off a machine with all three assistants installed, rather than
guessed, because each one differs in both path and format:

| Assistant | File | Format |
|---|---|---|
| Claude Desktop | `~/Library/Application Support/Claude/claude_desktop_config.json`<br>Linux `~/.config/Claude/...` · Windows `%APPDATA%\Claude\...` | JSON, `mcpServers` |
| Codex | `~/.codex/config.toml` | **TOML**, `[mcp_servers.x]` |
| Antigravity | `~/.gemini/config/mcp_config.json` | JSON, `mcpServers` |

Antigravity is Google's, so it shares the Gemini config root instead of having a
directory of its own, and `~/.gemini/antigravity/mcp_config.json` is a *symlink*
to the file above. The installer resolves that link and writes the real file, so
the link survives instead of being replaced by a copy.

## It will not

Overwrite a vault, replace a server you already have, or install anything the
vaults do not actually use. Before editing your config it writes
`<name>.praxpad-backup` beside it, and a server name that is already declared is
left exactly as it is — if you already have a `research-brain` pointing
somewhere of your own, it stays pointing there. Codex's config is *appended to*,
not rewritten, so the comments in it survive.

## The warnings are expected

Both scripts are **unsigned**. macOS may say the script is from an unidentified developer; Windows SmartScreen may show a "more info" prompt. That means nobody paid for a certificate — not that anything is wrong. Every line is readable before you run it, which is rather the point.

## Afterwards

Open the two folders as separate vaults in Obsidian (**Open folder as vault**). Obsidian will ask you to trust the plugins on first launch.

Then read each vault's `_System/SCHEMA.md`, and `empirical-brain/.gitignore` before your first `git push`.
