# Setting it up by hand

The installer does all of this for you (`bash install/install.sh`). This file
is for people who would rather not run someone else's script — every step is
here, in order, with the reasoning.

Twenty minutes, most of it waiting for Obsidian.

---

## What you are building

Two Obsidian vaults, and a bridge that lets an AI assistant read and write them.

```
praxpad/
├── research-brain/     literature, methods, people, ideas
├── empirical-brain/    studies, data, analysis, outputs
└── .praxpad/
    └── obsidian-mcp-bridge.js
```

**The split is the point.** `research-brain` is what you read; `empirical-brain`
is what you produce. Keeping them apart means the second can have a strict
`.gitignore` — research data should not reach a remote by accident — while the
first can be as loose as you like.

Inside each vault, `_System/` is operational and `Emergent/` is yours. **One
rule: nothing in `_System/` may depend on anything in `Emergent/`.** Links go
both ways; load-bearing-ness goes one way. That is what keeps the exploratory
half free to change without breaking anything.

---

## 1 · The vaults

Copy `research-brain/` and `empirical-brain/` from this repository to wherever
you keep things. Then in Obsidian: **Open folder as vault**, once for each.
They are separate vaults, not one vault with two folders — Obsidian only runs
one MCP server per vault.

Read `_System/SCHEMA.md` in each before writing anything. It defines the note
types and the frontmatter the dashboards query. A note with the wrong `type:`
is invisible to every Dataview block in the vault, and nothing warns you.

**Before your first `git push`, read `empirical-brain/.gitignore`.** It excludes
research data by default. That is deliberate, and it is an allowlist rather than
a blocklist, so new folders are excluded until you say otherwise.

---

## 2 · Plugins

Three, in each vault. Community plugins must be enabled first:
**Settings → Community plugins → Turn on**.

| Plugin | Why |
|---|---|
| **Dataview** | Every dashboard and index is a Dataview query. Without it the hub notes render as empty code blocks. |
| **Obsidian Git** | Version control, and the backup story. The vault is the record; everything else is a cache. |
| **Semantic Notes Vault MCP** | Serves the vault to an assistant. This is the one that matters. |

The first two are in the community browser under those names. The third is
published as **Semantic Notes Vault MCP** but its folder id is
`semantic-vault-mcp` and its repository is `aaronsb/obsidian-mcp-plugin` — three
different names for one thing, which is worth knowing when you go looking.

To install by hand, drop `main.js`, `manifest.json` and `styles.css` from the
GitHub release into:

```
<vault>/.obsidian/plugins/<plugin-id>/
```

then add the id to `<vault>/.obsidian/community-plugins.json` and restart
Obsidian.

---

## 3 · Start the MCP server

In each vault: **Settings → Semantic Notes Vault MCP**. Turn the HTTP server on.

It generates an **API key** and picks a **port** the first time it runs, and
writes both to:

```
<vault>/.obsidian/plugins/semantic-vault-mcp/data.json
```

Open that file and note `apiKey` and `httpPort`. **Give each vault a different
port** — 3001 and 3002 are fine. Two vaults on one port is the most common way
this goes wrong, and the symptom is that one vault silently answers for both.

Leave `bindMode` as `loopback`. The server then refuses connections from
anywhere but your own machine.

---

## 4 · The bridge

Assistants speak MCP over **stdio**; the plugin speaks it over **HTTP**.
`mcp/obsidian-mcp-bridge.js` sits between them. Copy it somewhere stable and
note the full path.

```bash
node /path/to/obsidian-mcp-bridge.js <apiKey> <port>
```

It takes the key and port as arguments — nothing is hardcoded and nothing is
stored. It needs Node and it only works while Obsidian is running, because the
plugin *is* the server.

---

## 5 · Wire it to your assistant

Each one differs in **path and format**. Getting the format wrong is the usual
failure, and it fails silently.

### Claude Desktop — JSON

```
macOS    ~/Library/Application Support/Claude/claude_desktop_config.json
Linux    ~/.config/Claude/claude_desktop_config.json
Windows  %APPDATA%\Claude\claude_desktop_config.json
```

```json
{
  "mcpServers": {
    "research-brain": {
      "command": "node",
      "args": ["/path/to/obsidian-mcp-bridge.js", "YOUR_KEY", "3001"]
    },
    "empirical-brain": {
      "command": "node",
      "args": ["/path/to/obsidian-mcp-bridge.js", "OTHER_KEY", "3002"]
    }
  }
}
```

### Codex — **TOML, not JSON**

```
~/.codex/config.toml
```

```toml
[mcp_servers.research-brain]
command = "node"
args = ["/path/to/obsidian-mcp-bridge.js", "YOUR_KEY", "3001"]

[mcp_servers.empirical-brain]
command = "node"
args = ["/path/to/obsidian-mcp-bridge.js", "OTHER_KEY", "3002"]
```

Note `mcp_servers` with an underscore, not `mcpServers`. Writing JSON into this
file produces something Codex cannot parse at all.

### Antigravity — JSON, behind a symlink

```
~/.gemini/config/mcp_config.json
```

Antigravity is Google's, so it shares the Gemini config root rather than having
a directory of its own. `~/.gemini/antigravity/mcp_config.json` is a **symlink**
to the file above — edit the real path, or edit through the link with an editor
that follows it. A tool that writes by create-and-replace will turn the symlink
into a regular file and quietly split one config into two.

Same shape as Claude Desktop: `mcpServers`, `command`, `args`.

---

## 6 · Check it

Quit and reopen the assistant **fully** — most read their config only at launch.
Then, with Obsidian running, ask it to list the notes in one of your vaults. If
it comes back empty or errors:

- Is Obsidian open? The plugin is the server.
- Is the HTTP server on, in **that** vault's settings?
- Do the key and port in your config match that vault's `data.json`?
- Did both vaults get the same port?
- Is `node` on your PATH where the assistant runs?

---

## Why a bridge rather than a remote server

Your vault stays on your machine. The plugin binds to loopback, the bridge runs
as a local subprocess, and nothing is uploaded anywhere. The only thing that
leaves your computer is whatever you choose to send in a conversation.

Praxpad hosts the learning application. It does not host your notes, and this
setup is the reason it does not have to.
