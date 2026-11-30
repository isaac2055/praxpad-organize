# Praxpad Organize installer (Windows).
#
#   powershell -ExecutionPolicy Bypass -File install\install.ps1
#   powershell -ExecutionPolicy Bypass -File install\install.ps1 -DryRun
#
# Creates the two vaults, installs the Obsidian plugins they rely on, and
# wires an MCP server into whichever assistant you use.
#
# This script is UNSIGNED, so SmartScreen may warn you. That warning means
# "nobody paid for a certificate", not "this is unsafe" -- every line is here
# to read before you run it.

# -DryRun copies the vaults and plugins but never touches an assistant's config.
param([switch]$DryRun)

$ErrorActionPreference = 'Continue'
function Say($m){ Write-Host $m }
function OK($m){ Write-Host "  [ok] $m" -ForegroundColor Green }
function Warn($m){ Write-Host "  [!]  $m" -ForegroundColor Yellow }
function Err($m){ Write-Host "  [x]  $m" -ForegroundColor Red }

$Here = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

Say ""
Say "Praxpad Organize"
Say "Two Obsidian vaults, the plugins they need, and an MCP hookup."
Say ""

# ---------- 1. where ----------
$Default = Join-Path $HOME "Praxpad"
$Target = Read-Host "Where should the vaults live? [$Default]"
if ([string]::IsNullOrWhiteSpace($Target)) { $Target = $Default }
New-Item -ItemType Directory -Force -Path $Target | Out-Null

foreach ($v in @("research-brain","empirical-brain")) {
  $dest = Join-Path $Target $v
  if (Test-Path $dest) { Warn "$v already exists - leaving it alone" }
  else { Copy-Item (Join-Path $Here $v) $dest -Recurse; OK "created $dest" }
}

# ---------- 2. Obsidian ----------
Say ""
Say "Obsidian"
$obs = @(
  (Join-Path $env:LOCALAPPDATA "Obsidian\Obsidian.exe"),
  "C:\Program Files\Obsidian\Obsidian.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($obs) { OK "found at $obs" }
else {
  Warn "not installed. These are Obsidian vaults, so you will want it:"
  Say  "      https://obsidian.md/download"
  Read-Host "Install it now and press Enter, or just press Enter to carry on"
}

# ---------- 3. plugins ----------
Say ""
Say "Plugins"
$plugins = @(
  @{ id="dataview";           repo="blacksmithgu/obsidian-dataview" },
  @{ id="obsidian-git";       repo="Vinzent03/obsidian-git" },
  # The plugin id is the folder Obsidian expects and is not the repo name here.
  @{ id="semantic-vault-mcp"; repo="aaronsb/obsidian-mcp-plugin" }
)
foreach ($v in @("research-brain","empirical-brain")) {
  $pdir = Join-Path $Target "$v\.obsidian\plugins"
  New-Item -ItemType Directory -Force -Path $pdir | Out-Null
  foreach ($p in $plugins) {
    $dest = Join-Path $pdir $p.id
    if (Test-Path $dest) { Warn "$($p.id) already present"; continue }
    try {
      $rel = Invoke-RestMethod "https://api.github.com/repos/$($p.repo)/releases/latest" `
             -Headers @{ "User-Agent" = "praxpad-installer" }
      New-Item -ItemType Directory -Force -Path $dest | Out-Null
      foreach ($f in @("main.js","manifest.json","styles.css")) {
        $url = "https://github.com/$($p.repo)/releases/download/$($rel.tag_name)/$f"
        try { Invoke-WebRequest $url -OutFile (Join-Path $dest $f) -UseBasicParsing } catch {}
      }
      if (Test-Path (Join-Path $dest "main.js")) { OK "$($p.id) ($($rel.tag_name))" }
      else { Err "$($p.id) download incomplete"; Remove-Item $dest -Recurse -Force }
    } catch { Err "could not reach GitHub for $($p.id)" }
  }
  '[
  "dataview",
  "obsidian-git",
  "semantic-vault-mcp"
]' | Set-Content (Join-Path $Target "$v\.obsidian\community-plugins.json")
}
Say "  Obsidian asks you to trust plugins on first launch; that prompt is expected."

# ---------- 4. MCP ----------
Say ""
Say "Connect an assistant"
Say "  1) Claude Desktop"
Say "  2) Codex"
Say "  3) Antigravity"
Say "  4) Skip"
$choice = Read-Host "Which? [1]"
if ([string]::IsNullOrWhiteSpace($choice)) { $choice = "1" }

# Each assistant stores MCP servers in a different place AND a different format.
# Codex uses TOML; the other two use JSON. Antigravity is Google's, so it lives
# under the shared Gemini config root rather than a directory of its own.
$cfg = $null; $kind = "json"
switch ($choice) {
  "1" { $cfg = Join-Path $env:APPDATA "Claude\claude_desktop_config.json" }
  "2" { $cfg = Join-Path $env:USERPROFILE ".codex\config.toml"; $kind = "toml" }
  "3" { $cfg = Join-Path $env:USERPROFILE ".gemini\config\mcp_config.json" }
}

if ($cfg -and $DryRun) {
  Warn "dry run: would have added two servers to $cfg (left untouched)"
  $cfg = $null
}

if ($cfg) {
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $cfg) | Out-Null

  # Always keep a copy before editing a file other tools depend on.
  if (Test-Path $cfg) {
    Copy-Item $cfg "$cfg.praxpad-backup" -Force
    Say "  backed up -> $(Split-Path -Leaf $cfg).praxpad-backup"
  }

  $servers = [ordered]@{
    "research-brain"  = (Join-Path $Target "research-brain")
    "empirical-brain" = (Join-Path $Target "empirical-brain")
  }

  if ($kind -eq "toml") {
    # No TOML writer here, and rewriting the file from a parsed tree would throw
    # away Codex's own comments. So append only the blocks not already declared.
    $text = if (Test-Path $cfg) { Get-Content $cfg -Raw } else { "" }
    $added = @()
    foreach ($name in $servers.Keys) {
      if ($text -match [regex]::Escape("[mcp_servers.$name]")) {
        Say "  $name already declared; left as it is"; continue
      }
      $path = ($servers[$name] -replace '\\','\\')
      $text = $text.TrimEnd("`r","`n") + "`n`n[mcp_servers.$name]`ncommand = ""npx""`nargs = [""-y"", ""@modelcontextprotocol/server-filesystem"", ""$path""]`n"
      $added += $name
    }
    if ($added.Count) { Set-Content -Path $cfg -Value $text -NoNewline; OK ("appended " + ($added -join ", ") + " to $cfg") }
    else { Say "  nothing to add" }
  }
  else {
    if ($PSVersionTable.PSVersion.Major -lt 6) {
      Warn "This step needs PowerShell 7+ (ConvertFrom-Json -AsHashtable)."
      Warn "Install it with:  winget install Microsoft.PowerShell   then rerun in 'pwsh'."
      Warn "Your vaults and plugins are already installed; only the MCP hookup is skipped."
    } else {
      $data = @{}
      if (Test-Path $cfg) {
        try { $data = Get-Content $cfg -Raw | ConvertFrom-Json -AsHashtable }
        catch { Warn "existing config was not valid JSON; the backup above holds the original"; $data = @{} }
      }
      if (-not $data.ContainsKey("mcpServers")) { $data["mcpServers"] = @{} }
      $added = @()
      foreach ($name in $servers.Keys) {
        # Never replace a server they already have under this name.
        if ($data["mcpServers"].ContainsKey($name)) { Say "  $name already declared; left as it is"; continue }
        $data["mcpServers"][$name] = @{
          command = "npx"
          args    = @("-y","@modelcontextprotocol/server-filesystem",$servers[$name])
        }
        $added += $name
      }
      if ($added.Count) {
        $data | ConvertTo-Json -Depth 10 | Set-Content $cfg
        OK ("added " + ($added -join ", ") + " to $cfg")
      } else { Say "  nothing to add" }
    }
  }
  Say "  Quit and reopen the app fully - most only read this at launch."
}

Say ""
Say "Done. Open these as two separate vaults in Obsidian:"
Say "  $Target\research-brain"
Say "  $Target\empirical-brain"
Say ""
Say "Start with each vault's _System\SCHEMA.md. Before your first git push,"
Say "read empirical-brain\.gitignore - research data is excluded by default."
Say ""
