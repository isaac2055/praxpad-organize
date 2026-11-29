---
type: "stimuli"
stimulus_type: ""        # text | image | video | vignette | word-list
n_items: 0
created: "{{date}}"
used_in: []              # ["[[Study Name]]"]
source: ""
file_path: ""
---

# Stimuli Set Name

**Type**: 
**N Items**: 
**Source**: 

---

## Overview

Brief description of what this stimulus set contains and its purpose.

---

## Item List or Description

List items or provide description of stimuli.

---

## Selection/Generation Criteria

Describe how items were selected or generated.

---

## Norming Data

If applicable, describe norming, validation, or psychometric data.

---

## File Locations

| File | Path |
|------|------|
| Stimuli | |
| Mapping table | |

---

## Used In

```dataview
LIST FROM "Projects"
WHERE type = "study" AND contains(stimuli, this.file.link)
```

---

[[Methods Map|← Back to Methods]]
