---
type: "file-register"
project: ""              # REQUIRED: "[[Project Name]]"
last_updated: ""
created: ""
---

# File Register — {Project Name}

**Project**: [[{Project Name}]]
**Last updated**: {date}

> **Purpose**: This file is a lightweight graph anchor — not an exhaustive inventory.
> Its only job is wiki-linking the critical end-products of this project so they
> appear as connected nodes in the Obsidian Graph View.
>
> **MCP discovers all other files dynamically** by listing the project's folders directly.
> Do NOT register every script or data layer here — that creates maintenance burden with no benefit.

---

## Critical Anchors

Link only the five categories below. Leave a row blank if that file doesn't exist yet.

### Primary Analysis Script

| File | Path | Notes |
|------|------|-------|
| [[{study}_03_analysis.R]] | Projects/{Name}/Scripts/{study}_03_analysis.R | Primary models |

### Final Dataset

| File | Path | Layer |
|------|------|-------|
| [[{study}_analysis.Rds]] | Projects/{Name}/Data/analysis/{study}_analysis.Rds | Analysis-ready |

### Master Codebook

[[{study}_codebook]] — `Projects/{Name}/Data/{study}_codebook.md`

### Final Manuscript

| File | Path | Status |
|------|------|--------|
| [[{project}_manuscript.docx]] | Projects/{Name}/Outputs/manuscripts/{project}_manuscript.docx | Draft |

### Ethics Approval

| File | Path | Notes |
|------|------|-------|
| [[{project}_approval.pdf]] | Projects/{Name}/Ethics/approval/{project}_approval.pdf | REB certificate |

---

## Import Log

| Date | Action | Notes |
|------|--------|-------|
| {date} | Created | |

---

> **Everything else** (import scripts, cleaning scripts, raw data, QSF files, stimuli, draft figures)
> lives in the project subfolders and is fully accessible to MCP via live folder discovery.
> You do not need to list it here.

[[{Project Name}|← Back to Project]]
