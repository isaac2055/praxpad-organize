---
type: "study"
aliases: []              # Alternative names for this study
project: ""              # REQUIRED: "[[Project Name]]"
status: "Planned"        # Planned | Building | Piloting | In Field | Data Collected | Analyzing | Writing | Done
line: ""                 # Inherit from parent project (e.g., "Memory & Ageing") — enables cross-line study queries
priority: "Medium"       # High | Medium | Low
design: ""               # between | within | mixed
platform: "Qualtrics"    # Qualtrics | Lab | Prolific | MTurk | Other
n_target: 0
n_collected: 0
preregistered: false
prereg_link: ""
ethics: ""               # "[[Ethics Note]]"
qualtrics_link: ""
osf_link: ""
dataset_path: ""
script_path: ""
stage_started: ""        # ISO date — when `status` above last changed. Reset it every time status changes.
next_deadline: ""        # ISO date — target date for the CURRENT status to complete (also the Hub app's timeline end-date)
next_deadline_label: ""  # What the deadline is for (e.g., "Prolific launch", "Analysis due")
next_action: ""          # One sentence: the single next concrete step. Not a task list — see Open Tasks / Issues Log for that.
blocked_by: ""           # One line naming the active blocker, if any
contributors: []         # [{name: "[[Name]]", role: "analysis"}, ...]
external_links:          # External tool links (add keys as needed)
  # prolific: ""
  # overleaf: ""
  # gdrive: ""
created: "2026-02-19"
---

# Study Name

**Project**: [[Project Name]]

## Overview

Brief description of what this study tests and why.

---

## Steps

> Ordinary checkboxes. The Desktop Hub app reads and toggles these directly — add
> or check items here or in the app, either way it's the same file.

- [ ]

---

## Design

| Property | Details |
|----------|---------|
| Design | (between/within/mixed) |
| Platform | |
| N Target | |
| N Collected | |
| Preregistered | No / [[prereg link]] |
| Ethics | [[]] |

---

## Conditions / Stimuli

| Condition | Description | N |
|-----------|-------------|---|
| | | |

---

## Measures

| Measure | Construct | Items | Notes |
|---------|-----------|-------|-------|
| [[Measure Name]] | | | |

---

## Manipulations

| Manipulation | Type | Notes |
|-------------|------|-------|
| [[Manipulation Name]] | | |

---

## Survey Flow

1. Consent
2. ...
3. Debrief

---

## File Index

> Non-md files are also registered in the project's [[_files|File Register]].
> All paths are vault-relative (see [[_System/CONVENTIONS]]).

| File | Path | Description |
|------|------|-------------|
| Raw data | | Qualtrics export |
| Cleaned data | | After exclusions + recoding |
| Analysis data | | Analysis-ready subset |
| Codebook | [[{study}_codebook]] | Variable documentation |
| Analysis script | | Primary models |
| Qualtrics QSF | | Survey export |

---

## Analysis Plan

### Exclusions
- 

### Primary Analyses
- 

### Robustness Checks
- 

---

## Labeling & Archive Notes

> ⚠️ Document block naming, embedded data fields, variable naming conventions, and anything future-you needs to reconstruct this study.

- Block names:
- Embedded data fields:
- Condition variable name/coding:
- Key scale variable names:

---

## Provenance Chain

> Traces the full path from raw data to published outputs. Update this section after analysis is complete so future-you (or Codex) can reconstruct exactly how each result was produced — even if scripts are refactored.

| Output | Produced By | Input Data | Key Decisions |
|--------|------------|------------|---------------|
| *e.g., Figure 2* | `{study}_04_figures.R` | `{study}_analysis.Rds` | Excluded condition C; used log-transformed DV |
| *e.g., Table 1* | `{study}_03_analysis.R` | `{study}_analysis.Rds` | Mixed-effects model with random intercepts |
| *e.g., Reported N* | `{study}_01_clean.R` | `{study}_raw.csv` | 12 exclusions per exclusion log |

> **When to fill this in**: After `03_analysis.R` is finalized and you know which results will appear in the manuscript. This is a *summary* of the pipeline — the scripts themselves are the authoritative record, but this table survives script refactoring.

---

## Key Results

*(Populate after analysis)*

---

## Issues Log

| Date | Issue | Resolution |
|------|-------|-----------|
| | | |

---

## Status Log

| Date | Status | Notes |
|------|--------|-------|
| 2026-02-19 | Planned | Created |

---

[[{Project}|← Back to Project]]
