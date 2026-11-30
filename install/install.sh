#!/usr/bin/env bash
# Praxpad Organize installer (macOS and Linux).
#
#   bash install/install.sh
#
# Creates the two vaults, installs the Obsidian plugins they rely on, and
# wires an MCP server into whichever assistant you use. Everything it does is
# visible below; nothing is downloaded except the plugins, from GitHub.
set -uo pipefail

BOLD=$'\033[1m'; DIM=$'\033[2m'; GRN=$'\033[32m'; YEL=$'\033[33m'; RED=$'\033[31m'; OFF=$'\033[0m'
say(){ printf "%s\n" "$*"; }
ok(){  printf "  ${GRN}✓${OFF} %s\n" "$*"; }
warn(){ printf "  ${YEL}!${OFF} %s\n" "$*"; }
err(){ printf "  ${RED}✗${OFF} %s\n" "$*"; }
ask(){ printf "%s " "$1"; read -r REPLY; }

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# --dry-run copies the vaults and plugins but never touches an assistant's
# config file. Added after a test run wrote real entries into a live config.
DRY=0
for a in "$@"; do [ "$a" = "--dry-run" ] && DRY=1; done

say ""
say "${BOLD}Praxpad Organize${OFF}"
say "${DIM}Two Obsidian vaults, the plugins they need, and an MCP hookup.${OFF}"
say ""

# ---------- 1. where do the vaults go ----------
DEFAULT_DIR="$HOME/Praxpad"
ask "Where should the vaults live? [${DEFAULT_DIR}]"
TARGET="${REPLY:-$DEFAULT_DIR}"
TARGET="${TARGET/#\~/$HOME}"
mkdir -p "$TARGET" || { err "Cannot create $TARGET"; exit 1; }

for v in research-brain empirical-brain; do
  if [ -e "$TARGET/$v" ]; then
    warn "$v already exists — leaving it alone"
  else
    cp -R "$HERE/$v" "$TARGET/$v" && ok "created $TARGET/$v"
  fi
done

# ---------- 2. Obsidian ----------
say ""
say "${BOLD}Obsidian${OFF}"
OBS=""
for p in "/Applications/Obsidian.app" "$HOME/Applications/Obsidian.app" "/usr/bin/obsidian" "/snap/bin/obsidian"; do
  [ -e "$p" ] && OBS="$p" && break
done
if [ -n "$OBS" ]; then
  ok "found at $OBS"
else
  warn "not installed. These vaults are Obsidian vaults, so you will want it:"
  say  "      ${BOLD}https://obsidian.md/download${OFF}"
  ask  "Install it now and press return, or press return to carry on without it."
fi

# ---------- 3. plugins ----------
# Only what the vaults actually depend on. Dataview powers the dashboards,
# obsidian-git is the backup path, and the MCP plugin is how an assistant
# reaches the vault.
say ""
say "${BOLD}Plugins${OFF}"
# The plugin id is the folder name Obsidian expects; it is NOT always the repo
# name -- the MCP plugin ships as "semantic-vault-mcp" out of a repo called
# obsidian-mcp-plugin -- so both are listed.
PLUGINS=(
  "dataview|blacksmithgu/obsidian-dataview|dashboards and queries"
  "obsidian-git|Vinzent03/obsidian-git|version control and backup"
  "semantic-vault-mcp|aaronsb/obsidian-mcp-plugin|serves the vault to an assistant over MCP"
)
install_plugin(){
  local id="$1" repo="$2" vaultdir="$3"
  local dest="$vaultdir/.obsidian/plugins/$id"
  [ -d "$dest" ] && { warn "$id already present"; return 0; }
  mkdir -p "$dest"
  local api="https://api.github.com/repos/$repo/releases/latest"
  local tag; tag="$(curl -fsSL "$api" 2>/dev/null | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -1)"
  [ -z "$tag" ] && { err "could not reach GitHub for $id"; rmdir "$dest" 2>/dev/null; return 1; }
  local base="https://github.com/$repo/releases/download/$tag"
  local got=0
  for f in main.js manifest.json styles.css; do
    curl -fsSL -o "$dest/$f" "$base/$f" 2>/dev/null && got=1
  done
  [ -f "$dest/main.js" ] || { err "$id download incomplete"; rm -rf "$dest"; return 1; }
  ok "$id ($tag)"
}
for v in research-brain empirical-brain; do
  mkdir -p "$TARGET/$v/.obsidian/plugins"
  for row in "${PLUGINS[@]}"; do
    IFS='|' read -r id repo _ <<< "$row"
    install_plugin "$id" "$repo" "$TARGET/$v"
  done
  # Merge into the enabled list rather than overwriting it: a vault that
  # already exists may have plugins of its own switched on.
  python3 - "$TARGET/$v/.obsidian/community-plugins.json" dataview obsidian-git semantic-vault-mcp <<'PYCP'
import json, os, sys
path, want = sys.argv[1], sys.argv[2:]
cur = []
if os.path.exists(path):
    try: cur = json.load(open(path))
    except Exception: cur = []
if not isinstance(cur, list): cur = []
for w in want:
    if w not in cur: cur.append(w)
json.dump(cur, open(path, 'w'), indent=2)
PYCP
done
say "  ${DIM}Obsidian asks you to trust plugins on first launch; that prompt is expected.${OFF}"

# ---------- 4. MCP ----------
# Each assistant keeps its MCP servers in a different place and a different
# FORMAT. These three paths were read off a machine with all three installed,
# not guessed:
#
#   Claude Desktop  ~/Library/Application Support/Claude/claude_desktop_config.json
#                   (Linux: ~/.config/Claude/...)          JSON, "mcpServers"
#   Codex           ~/.codex/config.toml                   TOML, [mcp_servers.x]
#   Antigravity     ~/.gemini/config/mcp_config.json       JSON, "mcpServers"
#
# Antigravity is Google's, so it shares the Gemini config root rather than
# having a directory of its own; ~/.gemini/antigravity/mcp_config.json is a
# SYMLINK to the file above. Writing that path with a naive create-and-replace
# would turn the symlink into a regular file and quietly split one config into
# two, so everything below writes through the resolved real path.
say ""
say "${BOLD}Connect an assistant${OFF}"
say "  1) Claude Desktop"
say "  2) Codex"
say "  3) Antigravity"
say "  4) Skip"
ask "Which? [1]"
CHOICE="${REPLY:-1}"

CFG=""; KIND=""
case "$CHOICE" in
  1) KIND="json"
     CFG="$HOME/Library/Application Support/Claude/claude_desktop_config.json"
     [ "$(uname)" != "Darwin" ] && CFG="$HOME/.config/Claude/claude_desktop_config.json" ;;
  2) KIND="toml"; CFG="$HOME/.codex/config.toml" ;;
  3) KIND="json"; CFG="$HOME/.gemini/config/mcp_config.json" ;;
  *) CFG="" ;;
esac

if [ -n "$CFG" ] && [ "$DRY" = "1" ]; then
  warn "dry run: would have added two servers to $CFG (left untouched)"
  CFG=""
fi

if [ -n "$CFG" ]; then
  mkdir -p "$(dirname "$CFG")"
  python3 - "$CFG" "$TARGET" "$KIND" <<'PYMCP'
import json, os, shutil, sys

cfg, target, kind = sys.argv[1], sys.argv[2], sys.argv[3]
# Follow a symlink to the file it points at, so we edit the real config and
# leave the link in place.
cfg = os.path.realpath(cfg)

SERVERS = {
    "research-brain":  os.path.join(target, "research-brain"),
    "empirical-brain": os.path.join(target, "empirical-brain"),
}
CMD  = "npx"
ARGS = lambda path: ["-y", "@modelcontextprotocol/server-filesystem", path]

# Always keep a copy before touching a file somebody else's tools depend on.
if os.path.exists(cfg):
    shutil.copy2(cfg, cfg + ".praxpad-backup")
    print("  backed up -> %s.praxpad-backup" % os.path.basename(cfg))

if kind == "json":
    data = {}
    if os.path.exists(cfg):
        try:
            data = json.load(open(cfg))
        except Exception:
            # Do NOT rename the file: on Antigravity it may be a symlink, and
            # renaming would move the link rather than the content. The backup
            # above already protects the original.
            print("  ! existing config was not valid JSON; starting from the backup copy")
            data = {}
    servers = data.setdefault("mcpServers", {})
    added = []
    for name, path in SERVERS.items():
        # Never replace a server somebody already has under this name. They may
        # have "research-brain" pointing at a vault of their own, reached some
        # other way, and overwriting it would break their setup silently.
        if name in servers:
            print("  %s already declared; left as it is" % name)
            continue
        servers[name] = {"command": CMD, "args": ARGS(path)}
        added.append(name)
    if added:
        with open(cfg, "w") as f:
            json.dump(data, f, indent=2)
        print("  \033[32m✓\033[0m added %s to %s" % (", ".join(added), cfg))
    else:
        print("  nothing to add")

else:
    # TOML, and there is no TOML writer in the standard library. Rewriting the
    # file from a parsed tree would also throw away every comment Codex and the
    # user have in there. So: append the blocks we need, and only the ones that
    # are not already declared.
    text = open(cfg).read() if os.path.exists(cfg) else ""
    added = []
    for name, path in SERVERS.items():
        header = "[mcp_servers.%s]" % name
        if header in text:
            print("  %s already declared; left as it is" % name)
            continue
        args = ", ".join(json.dumps(a) for a in ARGS(path))
        block = '\n%s\ncommand = %s\nargs = [%s]\n' % (header, json.dumps(CMD), args)
        text = text.rstrip("\n") + "\n" + block
        added.append(name)
    if added:
        with open(cfg, "w") as f:
            f.write(text)
        print("  \033[32m✓\033[0m appended %s to %s" % (", ".join(added), cfg))
    else:
        print("  nothing to add")
PYMCP
  say "  ${DIM}Quit and reopen the app fully — most only read this at launch.${OFF}"
fi

say ""
say "${BOLD}Done.${OFF} Open these as two separate vaults in Obsidian:"
say "  $TARGET/research-brain"
say "  $TARGET/empirical-brain"
say ""
say "${DIM}Start with each vault's _System/SCHEMA.md. Before your first git push,"
say "read empirical-brain/.gitignore — research data is excluded by default.${OFF}"
say ""
