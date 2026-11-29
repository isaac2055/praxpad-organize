---
type: "review"
review_period: ""
review_date: ""
next_review: ""
---

# Review — {Period}

> **Naming**: Save this note as `Reviews/{YYYY}-{MM} {Type}.md` (e.g., `Reviews/2026-09 Fall Semester.md`)
> **Cadence**: Semester (Sep, Jan, May) · Annual (Apr/May) · Ad hoc (transitions). See [[Reviews/Reviews Index|Reviews Index]].

**Reviewed**: {date}
**Next review**: {date + ~4 months for semester, ~12 months for annual}

---

## Project Status Audit

Open [[Projects Dashboard]] and verify each project's `status` is accurate.

- [ ] All "Doing" projects are genuinely active right now
- [ ] Any stalled "Doing" projects moved to "Ongoing" or "On Hold"
- [ ] Any completed projects moved to "Done" (run [[PROJECT_COMPLETION_CHECKLIST]])
- [ ] "On Hold" projects reviewed — still worth holding? Archive or drop?
- [ ] "Planned" projects reviewed — still planned? Priorities shifted?

### Status changes made this review

| Project | Old Status | New Status | Reason |
|---------|-----------|-----------|--------|
| | | | |

---

## Ethics Audit

Open [[Ethics Dashboard]] and check all expiry dates.

- [ ] No ethics approvals have expired without renewal or closure
- [ ] Upcoming expiry dates (next 6 months) have renewal plans
- [ ] All active data collection has valid, current ethics approval
- [ ] Amendments needed for any protocol changes are filed or in progress

### Ethics actions needed

| Ethics Note | Action | Deadline |
|------------|--------|----------|
| | | |

---

## Data & Pipeline Audit

Open [[Data Dashboard]] and check for gaps.

- [ ] All studies with status "Data Collected" or later have codebooks
- [ ] All File Registers link to actual existing files (no broken anchors)
- [ ] No `#needs-codebook` or `#needs-register` tags remain unresolved
- [ ] R scripts for active projects run without errors

### Data actions needed

| Project/Study | Issue | Action |
|--------------|-------|--------|
| | | |

---

## Output Pipeline Audit

Open [[Outputs Dashboard]].

- [ ] All manuscripts have accurate statuses
- [ ] Any "Under Review" manuscripts checked — response received?
- [ ] "Revise & Resubmit" deadlines tracked
- [ ] Presentations upcoming in next 6 months have projects attached

---

## Vault Hygiene

- [ ] `_Inbox/` is empty (all items triaged)
- [ ] No `#todo` tags older than 2 months remain
- [ ] No `#imported` tags remain (all imported files processed)
- [ ] `_System/SCHEMA_LOCKED.md` next_review date updated
- [ ] `_System/CHANGELOG.md` has entries for any structural changes since last review
- [ ] Research line navigation pages still accurately describe the line's focus

### Schema Integrity Audit

Run these three checks each review to catch silent drift before it compounds:

- [ ] **Validation query** — Run the following and confirm zero unexpected results:

  ```dataview
  LIST FROM "Projects"
  WHERE type = "project" AND (line = "" OR line = null)
  ```
  *(Any project with a blank `line` field is invisible to the research line dashboards — fix immediately.)*

- [ ] **Tag drift check** — Search for tags used fewer than 2 times across the vault. Tags that appear once may be orphaned variants of a canonical tag. Cross-reference against `_System/TAG_TAXONOMY.md` and either merge or add to the taxonomy.

  ```
  vault.search("#needs-", {searchStrategy: "content"})
  ```
  *(Lists all `#needs-*` maintenance flags. Each should have a resolution plan or be cleared.)*

- [ ] **Template–schema alignment check** — Open `_System/SCHEMA.md` and `_System/Templates/` side by side. Confirm that every field listed in the schema for each entity type exists in the corresponding template's frontmatter. If a field was added to the schema after a template was created, update the template now. Log any changes in `_System/CHANGELOG.md`.

---

## Reflections

### Research trajectory

> Where is the program heading? Which lines are producing results? Which are stalling? Are priorities shifting?

**Lines gaining momentum**: 

**Lines stalling or on hold**: 

**Strategic priorities for next period**: 

### What's working well

-

### What needs changing (process, schema, conventions)

-

### New research lines or entity types needed?

- (If yes, see [[EXTENDING_THE_SCHEMA]])

---

## Summary of Actions

| # | Action | Owner | Deadline |
|---|--------|-------|----------|
| 1 | | | |
| 2 | | | |

---

[[Start Here|← Home]]