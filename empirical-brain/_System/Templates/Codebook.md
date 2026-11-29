---
type: "codebook"
study: ""                # REQUIRED: "[[Study Name]]"
project: ""              # REQUIRED: "[[Project Name]]"
dataset: ""              # Which dataset layer: "raw", "cleaned", or "analysis"
n_variables: 0
n_observations: 0
created: "2026-02-19"
last_updated: "2026-02-19"
---

# Codebook — Study Name

**Project**: [[Project Name]]
**Study**: [[Study Name]]
**Dataset**: `path/to/dataset.Rds`
**Layer**: cleaned / analysis-ready
**N observations**: 
**N variables**: 

---

## Identifiers

| Variable | Original Name | Type | Values | Description |
|----------|--------------|------|--------|-------------|
| `id` | `ResponseId` | string | Unique | Participant identifier |
| `condition` | `FL_X` | factor | 1=Control, 2=Treatment | Experimental condition (embedded data) |

## Demographics

| Variable | Original Name | Type | Values | Description |
|----------|--------------|------|--------|-------------|
| `age` | | numeric | 18–99 | Age in years |
| `gender` | | factor | | |

## Scale Variables — [Scale Name]

| Variable | Original Name | Type | Values | Description |
|----------|--------------|------|--------|-------------|
| `cw_1` | | numeric | 1–7 | Item 1 text |
| `cw_2` | | numeric | 1–7 | Item 2 text (R) |
| `cw_mean` | — | numeric | 1–7 | Mean composite (items 1–6; item 2 reverse-scored) |

## Scale Variables — [Scale Name 2]

| Variable | Original Name | Type | Values | Description |
|----------|--------------|------|--------|-------------|
| | | | | |

## Derived / Computed Variables

| Variable | Type | Formula / Derivation | Description |
|----------|------|---------------------|-------------|
| `att_extreme` | numeric | `abs(att_rating - midpoint)` | Attitude extremity (distance from midpoint) |

## Exclusion Flags

| Variable | Type | Values | Rule |
|----------|------|--------|------|
| `exclude_attn` | logical | TRUE/FALSE | Failed ≥1 attention check |
| `exclude_speed` | logical | TRUE/FALSE | Completion time < X% of median |
| `exclude_straight` | logical | TRUE/FALSE | SD across items < threshold |
| `exclude_any` | logical | TRUE/FALSE | TRUE if any flag is TRUE |

## Recoding Notes

| Variable | Recode Rule | Applied In |
|----------|-------------|-----------|
| `cw_2` | Reverse-scored: 8 − raw | `01_clean.R` |

---

## Exclusion Summary

| Criterion | N Excluded | N Remaining |
|-----------|-----------|-------------|
| Starting N | — | |
| Duplicate IDs | | |
| Failed attention | | |
| Speeders | | |
| Straightliners | | |
| **Final N** | — | |

---

## Notes

- Embedded data fields from Qualtrics:
- Block naming conventions:
- Known issues:

---

[[{Project Name}|← Back to Project]]
