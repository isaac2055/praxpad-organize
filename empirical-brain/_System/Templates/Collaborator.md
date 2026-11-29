---
type: "collaborator"
affiliation: ""
status: "Active"         # Active | Inactive
projects: []             # ["[[Project Name]]"]
email: ""
website: ""
created: "{{date}}"
---

# Collaborator Name

**Affiliation**: 
**Status**: 
**Email**: 

---

## Overview

Brief description of collaboration relationship and role.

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

## Contributions

> Track what this collaborator contributed to each project/study. Update when roles are assigned or work is completed. Cross-references the `contributors` field on Study notes.

| Project / Study | Role | Contribution | Date | Status |
|----------------|------|--------------|------|--------|
| | | | | Active / Complete |

### Role Key
- **design** — Study design and methodology
- **data collection** — Running participants, managing recruitment
- **analysis** — Primary data analysis
- **writing** — Manuscript drafting
- **review** — Manuscript review and feedback
- **materials** — Created stimuli, measures, or survey builds
- **supervision** — Supervisory oversight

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
