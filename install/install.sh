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
PLUGINS=(
  "dataview|blacksmithgu/obsidian-dataview|dashboards and queries"
  "obsidian-git|denolehov/obsidian-git|version control and backup"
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
  printf '[\n  "dataview",\n  "obsidian-git"\n]\n' > "$TARGET/$v/.obsidian/community-plugins.json"
done
say "  ${DIM}Obsidian asks you to trust plugins on first launch; that prompt is expected.${OFF}"

# ---------- 4. MCP ----------
say ""
say "${BOLD}Connect an assistant${OFF}"
say "  1) Claude Code / Claude Desktop"
say "  2) Codex"
say "  3) Antigravity"
say "  4) Skip"
ask "Which? [1]"
CHOICE="${REPLY:-1}"

CFG=""
case "$CHOICE" in
  1) CFG="$HOME/Library/Application Support/Claude/claude_desktop_config.json"
     [ "$(uname)" != "Darwin" ] && CFG="$HOME/.config/Claude/claude_desktop_config.json" ;;
  2) CFG="$HOME/.codex/config.json" ;;
  3) CFG="$HOME/.antigravity/mcp.json" ;;
  *) CFG="" ;;
esac

if [ -n "$CFG" ] && [ "$DRY" = "1" ]; then
  warn "dry run: would have merged two servers into $CFG (unchanged)"
  CFG=""
fi
if [ -n "$CFG" ]; then
  mkdir -p "$(dirname "$CFG")"
  # Merge rather than overwrite: clobbering an existing config would silently
  # remove every other server the user already relies on.
  python3 - "$CFG" "$TARGET" <<'PY'
import json, os, sys
cfg, target = sys.argv[1], sys.argv[2]
data = {}
if os.path.exists(cfg):
    try: data = json.load(open(cfg))
    except Exception:
        os.rename(cfg, cfg + ".broken")
        print("  ! existing config was not valid JSON; moved aside as .broken")
servers = data.setdefault("mcpServers", {})
for name, folder in (("research-brain", "research-brain"), ("empirical-brain", "empirical-brain")):
    servers[name] = {"command": "npx",
                     "args": ["-y", "@modelcontextprotocol/server-filesystem",
                              os.path.join(target, folder)]}
json.dump(data, open(cfg, "w"), indent=2)
print("  \033[32m✓\033[0m wrote %d server(s) to %s" % (len(servers), cfg))
PY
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
