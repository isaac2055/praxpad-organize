# Empirical Brain — schema

Canonical field names and values. Every note carries a `type`, and a matching template lives
in `_System/Templates/`. Read an existing note of that type before creating a new one.

---

## Core types

| Type | Lives in | Template |
|---|---|---|
| `project` | `Projects/<Name>/` | `Project.md` |
| `study` | `Projects/<Name>/Studies/` | `Study.md` |
| `measure` | `Methods/Measures/` | `Measure.md` |
| `paradigm` | `Methods/Paradigms/` | `Paradigm.md` |
| `manipulation` | `Methods/Manipulations/` | `Manipulation.md` |
| `stimuli` | `Methods/Stimuli/` | `Stimuli.md` |
| `analysis-pipeline` | `Methods/Analysis/` | `Analysis Pipeline.md` |
| `preregistration` | beside its study | `Preregistration.md` |
| `codebook` | beside its data | `Codebook.md` |
| `ethics` | `Ethics/` | `Ethics.md` |
| `manuscript` | `Outputs/` | `Manuscript.md` |
| `collaborator` | `People/` | `Collaborator.md` |
| `meeting` | `Meetings/` | `Meeting.md` |
| `review` | `Reviews/` | `Review.md` |

---

## Study status

```
Planned → Building → Piloting → In Field → Data Collected → Analyzing → Writing → Done
```

Three fields keep this honest, and they are the ones people skip:

- **`stage_started`** — reset it *every time* `status` changes. Without it you cannot tell a
  study that is moving from one that has been "Analyzing" for fourteen months.
- **`next_action`** — one sentence, one concrete step. Not a task list.
- **`blocked_by`** — one line naming the live blocker, empty when there is none.

A study note whose `next_action` you cannot act on today is a study note that is out of date.

---

## Data tiers

The structure the `.gitignore` is built around:

| Tier | Folder | Contains | Syncs? |
|---|---|---|---|
| 0 | `Data/raw/` | as collected, identifiable | **never** |
| 1 | `Data/deidentified/` | direct identifiers removed | **never** |
| 2 | `Data/analysis/` | analysis-ready, quasi-identifiers checked | yes, after a check |
| 3 | `Outputs/tables/` | aggregates only | yes |

**Tier 2 is not automatic.** "De-identified" is not the same as "not re-identifiable" — a
postcode, a birth date and a job title will frequently single someone out between them.
Someone looks before it moves.

---

## Conventions

- **Dates** are ISO, always.
- **Paths** in frontmatter are vault-relative.
- **Projects own their studies**; studies inherit `line` from the parent project, which is
  what makes cross-project queries possible.
- **`_System/` depends on nothing outside itself.**
- **Every number in a manuscript traces to a script that produced it.** If you cannot point
  at the line, it is not a result yet.
