# Connecting an assistant

These vaults are plain markdown, so any assistant that can read files can use them. The
wiring below is what makes it *good* rather than merely possible.

## Option 1 — filesystem access (simplest)

If your assistant can already read and write local files (Claude Code, Codex, Cursor and
similar), point it at the two vault folders and give it `_System/` as context. Nothing else
is required.

Add a `CLAUDE.md` or `AGENTS.md` at the root of each vault telling it the rules — a starting
point is in [`agent-instructions.md`](agent-instructions.md).

## Option 2 — MCP server (for desktop assistants)

For assistants that talk to tools over MCP rather than touching the filesystem, run a small
server per vault. Copy [`claude_desktop_config.example.json`](claude_desktop_config.example.json)
to your client's config location and edit the paths.

**macOS:** `~/Library/Application Support/Claude/claude_desktop_config.json`
**Windows:** `%APPDATA%\Claude\claude_desktop_config.json`

Restart the client fully after editing — most only read the config at launch.

### If it stops working

In practice the failure is almost always one of three things, in this order:

1. **A stale API key** in the config, if your server uses one. Rotating the key in the
   plugin without updating the config fails silently and looks like the server is down.
2. **The client was reloaded rather than restarted.** Quit it properly.
3. **A path with a space in it** that is not quoted. `Research Brain` has one.

## What to tell the assistant

The single most useful instruction is the schema. Point it at `_System/SCHEMA.md` and tell it
that every note carries a `type` in frontmatter, and that it should read an existing note of
that type before creating a new one. Assistants are much better at matching an example than
at following a description.

The second most useful: **do not let it reorganise things on its own initiative.** A vault
reshuffled by an assistant that misunderstood the taxonomy is a bad afternoon.
