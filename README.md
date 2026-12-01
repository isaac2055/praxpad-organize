# Praxpad · Organize

The vault structure behind [praxpad.com](https://praxpad.com), published free, for anyone,
with no account.

Two Obsidian vaults and the conventions that let an AI assistant read and write them
coherently:

| | For |
|---|---|
| **`research-brain/`** | What you have read and what you know. Papers, concepts, authors, courses. |
| **`empirical-brain/`** | What you are doing. Projects, studies, data, ethics, outputs. |

It works with [Obsidian](https://obsidian.md), which already does its job well and does not
need replacing. Nothing here is a product you install instead of Obsidian; it is the
**schema, the templates, and the agent instructions** — the part that usually takes someone a
weekend and some swearing.

---

## The one rule

> **Nothing in `_System/` may depend on anything outside it.**

Links go both ways. Load-bearing dependency goes one way. That is what keeps the operational
half stable while the exploratory half stays free to move fast.

---

## Why two vaults

Reading and doing have different lifecycles. A paper you read in 2019 is still true; a study
you ran in 2019 is finished. Keeping them apart means the literature side can grow without
dragging project state behind it, and the project side can be archived without losing what
you learned.

They link to each other freely. Neither imports the other.

---

## Install

```bash
git clone https://github.com/isaac2055/praxpad-organize.git
cd praxpad-organize
```

Then open `research-brain/` and `empirical-brain/` as two vaults in Obsidian
(**Open folder as vault**). That is the whole installation. The folders are empty on purpose —
they are yours to fill.

An installer that does this plus the MCP wiring in one step is coming. It will be **unsigned**,
so macOS will warn you it is from an unidentified developer and Windows SmartScreen will show
a "more info" prompt. Both are expected; neither means anything is wrong with the download.

**Next:** [`mcp/README.md`](mcp/README.md) to connect an assistant ·
[`github/README.md`](github/README.md) to back it up.

---

## What is in here

```
research-brain/
  _System/Templates/     note templates (concept, …)
  Concepts/ Literature/ People/ Methods/ Learning/ …

empirical-brain/
  _System/Templates/     27 templates: project, study, measure, paradigm,
                         preregistration, ethics, codebook, manuscript, …
  .gitignore             data-ignored-by-default; see below
  Projects/ Methods/ Ethics/ Outputs/ Reviews/ …

mcp/                     assistant wiring
github/                  backup and the data-safety hooks
```

### The gitignore is the important file

`empirical-brain/.gitignore` ignores research data **by default** and allowlists only the
tiers that are safe to sync. If you are putting a research vault on GitHub, read it before
you change it. The default is deliberately paranoid: it is much easier to add a folder later
than to purge one from git history after the fact.

---

## Licence

MIT. Use it, fork it, strip the bits you do not want.

It is published free because it is not the product — the hosted engine at
[praxpad.com](https://praxpad.com) is. If this saves you a weekend, that is the entire
intention.

## Setting it up by hand

If you would rather not run someone else's script, [MANUAL-SETUP.md](MANUAL-SETUP.md)
has every step the installer takes, in order, with the reasoning.
