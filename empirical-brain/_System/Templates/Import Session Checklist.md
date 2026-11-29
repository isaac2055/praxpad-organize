---
type: "checklist"
session_date: ""
project: ""
files_imported: []
status: "In Progress"   # In Progress | Complete
created: ""
---

# Import Session — {Project Name} — {Date}

> **Purpose**: Use this checklist each time you sit down to import a batch of files for a project. Fill it in as you go. When every box is checked, the import session is complete and this note can be filed or deleted.
>
> **Template location**: `_System/Templates/Import Session Checklist.md`

---

## Session Context

- **Project**: 
- **Date**: 
- **Files being imported** (describe batch): 
- **Where files are coming from** (e.g., desktop, Dropbox, old drive): 

---

## Step-by-Step Checklist

### Phase 1: Place Files

- [ ] Reviewed the canonical project folder layout (see [[CONVENTIONS]])
- [ ] Created any missing subfolders (`Data/raw/`, `Scripts/`, `Materials/qualtrics/`, etc.)
- [ ] Moved all files to their correct folder destination
- [ ] Verified no files remain in an ambiguous location

### Phase 2: Register Critical Files

- [ ] Opened `Projects/{Name}/_files.md`
- [ ] Added wiki-links for any new **critical anchors** (primary analysis script, final dataset, codebook, manuscript, ethics approval)
- [ ] Did NOT add links for intermediate or transient files (raw imports, draft scripts — MCP finds these live)
- [ ] Updated `last_updated` date in the File Register frontmatter

### Phase 3: Create or Update Codebooks

- [ ] Identified any new datasets entering the vault
- [ ] Created a `{study}_codebook.md` for each new dataset (use [[Codebook]] template)
- [ ] At minimum: variable name, type, values/range, description for each variable
- [ ] Codebook saved to `Projects/{Name}/Data/{study}_codebook.md`

### Phase 4: Update Study and Project Notes

- [ ] Updated relevant Study note(s) with vault-relative paths to key new files
- [ ] Updated Project note if overall project status has changed
- [ ] Added/updated any relevant `#needs-codebook`, `#needs-register`, or `#todo` tags

### Phase 5: R Environment (if importing scripts)

- [ ] `99_packages.R` exists at `Projects/{Name}/Scripts/99_packages.R`
  - [ ] If new packages were used: added them to `99_packages.R`
  - [ ] If no `99_packages.R` exists: created one from template (`_System/Templates/99_packages.R`)
- [ ] `_codex_init.R` exists or noted as TODO (template: `_System/Templates/_codex_init.R`)
- [ ] If project uses `renv`: `renv.lock` is present and up to date

### Phase 6: Verify & Tag

- [ ] Ran a quick Dataview query to confirm new notes appear correctly
- [ ] Cleared any `#imported` tags on notes that have been fully processed
- [ ] Any files that couldn't be processed right now tagged with `#needs-import` or `⚠️ TODO` in `_files.md`

---

## Files Imported This Session

| File | Destination | Notes |
|------|------------|-------|
| | | |
| | | |
| | | |

---

## Issues Encountered

| Issue | Resolution | Status |
|-------|-----------|--------|
| | | |

---

## Next Import Session

- **What's still pending**: 
- **Estimated time needed**: 

---

*When complete: archive or delete this note. The vault notes themselves are the record.*
