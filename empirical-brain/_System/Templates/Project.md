---
type: "project"
aliases: []              # Alternative names, acronyms, informal references
description: ""          # 1-2 sentence summary for MCP scanning
status: "Planned"        # Doing | Ongoing | On Hold | Planned | Done
line: ""                 # REQUIRED: see SCHEMA.md for canonical values
priority: "Medium"       # High | Medium | Low
collaborators: []        # ["[[Name]]"]
ethics: ""               # "[[Ethics Note]]"
ethics_status: "N/A"    # Drafting | Submitted | Approved | Expired | N/A
preregistered: false
osf_link: ""
concepts: []             # Theoretical constructs from Research Brain (plain strings, not wiki-links)
started: ""
data_collected: ""       # Date primary data collection completed
analysis_completed: ""   # Date primary analysis finalized
submitted: ""            # Date manuscript first submitted
completed: ""            # Date project reached Done status
next_deadline: ""        # ISO date — next action deadline
next_deadline_label: ""  # What the deadline is for (e.g., "R&R due", "Abstract submission")
next_action: ""          # One sentence: the single next concrete step
blocked_by: ""           # One line naming the active blocker, if any
external_links:          # External tool links (add keys as needed)
  # prolific: ""
  # overleaf: ""
  # gdrive: ""
  # github: ""
  # zotero: ""
created: "2026-02-19"
---

# Project Title

## Overview

Brief 2-3 sentence description of what this project is about and what question it addresses.

## Research Question(s)

- RQ1:
- RQ2:

## Hypotheses

- H1:
- H2:

---

## Studies

```dataview
TABLE status, platform, n_collected, n_target
FROM "Projects"
WHERE type = "study" AND project = this.file.link
SORT file.name ASC
```

---

## Key Methods

**Design**: 
**Platform**: 
**Population**: 
**Key Measures**: 
**Key Manipulations**: 

---

## File Index

> Full non-markdown asset inventory lives in [[_files|File Register]].
> Below are the key paths for quick reference. All paths are vault-relative.

### Data & Analysis
- **Raw data**: `Projects/{Name}/Data/raw/`
- **Cleaned data**: `Projects/{Name}/Data/cleaned/`
- **Analysis data**: `Projects/{Name}/Data/analysis/`
- **Codebook**: [[{study}_codebook]]
- **Scripts**: `Projects/{Name}/Scripts/`

### Survey Materials
- **Qualtrics QSF**: `Projects/{Name}/Materials/qualtrics/`
- **Stimuli**: `Projects/{Name}/Materials/stimuli/`

### Documents
- **Preregistration**: 
- **OSF project**: 

---

## Related Ethics

- Ethics application: [[]]
- REB number: 
- Approval date: 
- Expiry date: 

---

## Related Outputs

```dataview
LIST FROM "Outputs"
WHERE project = this.file.link
```

---

## Meetings

```dataview
LIST FROM "Meetings"
WHERE contains(projects, this.file.link)
SORT file.name DESC
LIMIT 10
```

---

## Notes & Design Decisions

| Date | Decision | Rationale |
|------|----------|-----------|
| | | |

---

## Open Tasks

- [ ] 
- [ ] 

---

## Status Log

| Date | Status | Notes |
|------|--------|-------|
| 2026-02-19 | Planned | Project created |

---

[[Projects Map|← Back to Projects]]
