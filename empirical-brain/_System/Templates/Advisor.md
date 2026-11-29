---
type: "advisor"
affiliation: ""
role: ""                 # e.g., "Primary Supervisor", "Committee Member"
status: "Active"         # Active | Inactive
projects: []             # ["[[Project Name]]"]
email: ""
website: ""
created: "{{date}}"
---

# Advisor Name

**Affiliation**: 
**Role**: 
**Status**: 
**Email**: 

---

## Overview

Brief description of advisory relationship and responsibilities.

---

## Active Projects

```dataview
LIST FROM "Projects"
WHERE contains(collaborators, this.file.link)
```

---

## Research Interests

- 
- 

---

## Collaboration Notes

| Date | Note |
|------|------|
| | |

---

## Meetings

```dataview
LIST FROM "Meetings"
WHERE contains(attendees, this.file.link)
SORT file.name DESC
LIMIT 5
```

---

## Related

[[People Map|← Back to People]]
