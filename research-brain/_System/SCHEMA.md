# Research Brain — schema

Canonical field names and values. Every note carries a `type`. When adding a note, read an
existing note of that type first; matching a real example is more reliable than following
this table.

---

## Concepts — `Concepts/`

An idea, effect, theory or construct. One per note.

| Field | Required | Values |
|---|---|---|
| `type` | ✓ | `concept` |
| `domain` | ✓ | see Domains below |
| `status` | ✓ | `stub` · `developing` · `mature` |
| `created` | ✓ | ISO date |
| `parent` | | a broader concept |
| `confidence` | | `low` · `medium` · `high` |
| `aliases` | | list, for search and linking |

```markdown
## Key Authors
- [[Author Name]] — brief note on their contribution

## Related Concepts
- [[Concept]] — how it relates
```

---

## Papers — `Literature/Papers/`

| Field | Required | Values |
|---|---|---|
| `type` | ✓ | `literature` |
| `authors` | ✓ | list, wiki-linked where the person has a note |
| `year` | ✓ | 4-digit |
| `status` | ✓ | `Unread` · `Imported` · `In Progress` · `Read` · `Summarized` |
| `domain` | | |
| `journal` | | |
| `doi` | | |
| `concepts` | | list of `[[Concept]]` links |

**`Imported` vs `Summarized` is the distinction that matters.** `Imported` means a note was
generated from an abstract by a pipeline — no synthesis, nobody has thought about it yet.
`Summarized` means a human filled in `## Analysis & Notes`. Collapsing the two makes your
vault look better read than it is, which defeats the point of having it.

---

## People — `People/Authors/`

| Field | Required | Values |
|---|---|---|
| `type` | ✓ | `author` |
| `affiliation` | | |
| `aliases` | | name variants, so citations resolve |

---

## Domains

Pick a closed set and keep it closed. An open-ended domain list stops being useful at about
thirty entries, because you can no longer remember which one you used.

Replace these with your own:

- `Methodology`
- `Theory`
- `Applications`

---

## Conventions

- **Dates** are ISO (`2026-11-29`), always, everywhere.
- **Paths** in frontmatter are vault-relative from the vault root.
- **Links** go both directions when the relationship is genuinely mutual. One direction when
  it is not — a paper cites a concept; a concept does not cite a paper.
- **`_System/` depends on nothing outside itself.**

## Extending this

Add fields freely; add *types* reluctantly. Every new type needs a template, a place in this
file, and a reason the existing types could not carry it. Most things that feel like a new
type are an existing type with one more field.
