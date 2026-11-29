# Backing it up

A vault that exists only on one laptop is one spilled coffee from gone. Git fixes that, and
it gives you something better than backup: a dated, append-only record of what you knew and
when you knew it.

## Setup

```bash
cd empirical-brain
git init
git add .
git commit -m "Initial vault"
```

Then create a **private** repository and push to it:

```bash
gh repo create my-empirical-brain --private --source=. --remote=origin --push
```

Repeat for `research-brain/`.

## Before your first push — read this

`empirical-brain/.gitignore` **ignores research data by default** and allowlists only the
tiers that are safe to sync. That default is deliberately paranoid, for one reason:

> Adding a folder to git later is trivial. Removing one from git history after the fact is
> not, and until you finish, the data is still on GitHub's servers and in every clone.

So the cost of being too cautious is a minute. The cost of being too casual is a disclosure.

**Private, always**, if the vault holds anything about human participants — even
de-identified. Public repositories are indexed, cloned and archived by third parties within
minutes.

## Keeping it current

The [obsidian-git](https://github.com/Vinzent03/obsidian-git) plugin commits and pulls on a
timer from inside Obsidian. A ten-minute auto-pull interval is a reasonable default: it keeps
two machines in step without turning every keystroke into a commit.

## Safety hooks

A pre-commit hook that refuses commits containing files matching your ignored data patterns
is worth the ten minutes it takes to write. Git's ignore rules only apply to *untracked*
files — once something is tracked, adding it to `.gitignore` changes nothing, and that is
exactly how data ends up committed by accident.

## What not to commit, ever

- `.obsidian/plugins/*/data.json` — plugin config, frequently holds API keys
- `.obsidian/workspace.json` — machine-specific, conflicts constantly, worthless in history
- Anything under a raw or identifiable data tier
- Your MCP client config once it contains real keys
