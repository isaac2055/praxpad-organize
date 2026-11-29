---
type: "measure"
aliases: []              # Acronyms, common names, informal references
construct: ""            # Construct name (can reference Research Brain concept)
scale_type: "self-report" # self-report | behavioral | implicit | RT
items: 0
response_scale: ""
reliability: ""
source: ""
used_in: []             # ["[[Study Name]]"]
created: "2026-02-19"
---

# Measure Name

**Construct**: 
**Scale Type**: 
**Source/Citation**: 

---

## Items

1. 
2. 
3. 

**Response scale**: (e.g., 1 = *Strongly disagree* — 7 = *Strongly agree*)

**Reverse-scored**: Items X, Y

**Scoring**: Mean / Sum of items X–Z

---

## Psychometrics

| Metric | Value | Sample |
|--------|-------|--------|
| α | | |
| ω | | |
| Test-retest r | | |

---

## Administration Notes

- Estimated time: 
- Special instructions:
- Counter-balancing considerations:

---

## Used In

```dataview
LIST FROM "Projects"
WHERE type = "study" AND contains(measures, this.file.link)
```

---

## Variable Concordance

> Document how this measure's variables are named across different studies and datasets. This section is the authoritative reference for cross-study analysis — prevents silent mismatches when combining data.

| Study / Dataset | R Variable Name | Qualtrics Field | Notes |
|----------------|----------------|-----------------|-------|
| | | | |

**Instructions**: Fill in one row per study that uses this measure. The "R Variable Name" is what appears in the analysis-ready `.Rds` file after your pipeline runs. The "Qualtrics Field" is the raw export column name (e.g., `Q12_1`). Notes should record any deviations: different response scale, items dropped, scoring changes.

**When to update**: Each time a new study uses this measure, add a row. If scoring changes between studies, note it clearly — this is the place you'll thank yourself for when combining datasets years later.

---

## Version History

| Version | Change | Date |
|---------|--------|------|
| v1 | Created | 2026-02-19 |

---

[[Methods Map|← Back to Methods]]
