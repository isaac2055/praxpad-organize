---
type: "concept"
domain: "JDM"  # REQUIRED: Choose ONE from canonical list: Self, Attitudes, Persuasion, JDM, Culture, Social Cognition, Methodology
status: "stub"  # REQUIRED: stub, developing, or mature
confidence: "low"  # REQUIRED: high (mature+evidence), medium (developed), or low (placeholder)
created: "2026-01-19"
parent: ""  # OPTIONAL: Parent concept for hierarchy
aliases: []  # OPTIONAL: Alternative names for wiki-linking
---

# Concept Title

## Definition

Clear, concise definition of the concept. 1-2 sentences explaining the core idea.

## Concept Hierarchy

**Parent**: _None defined yet_ (or [[ParentConcept]] if applicable)

**Children**:
- _None defined yet_

## Related Concepts

- [[Related Concept 1]] - How related
- [[Related Concept 2]] - How related

## Key Authors

- [[Author Name]] - Contribution or role in developing this concept
- [[Another Author]] - Specific contribution

## Key Distinctions

- How this differs from [[Similar Concept]]
- Common misconceptions
- Boundary with related concepts

## How It is Measured

Methods or instruments used to assess this construct:
- Measurement approach 1
- Measurement approach 2

```dataview
LIST
FROM "Methods"
WHERE contains(measures, "CONCEPT_NAME") OR contains(manipulates, "CONCEPT_NAME")
LIMIT 5
```

## Used in Projects

Links to research projects or applications:

```dataview
LIST
FROM "Projects"
WHERE contains(file.outlinks, this.file.link)
LIMIT 5
```

## Learned in Courses

Courses where this concept appears:

```dataview
LIST
FROM "Teaching"
WHERE contains(file.outlinks, this.file.link)
LIMIT 5
```

## Key Papers

Foundational or important papers about this concept:

```dataview
LIST
FROM "Literature/Papers"
WHERE contains(concepts, this.file.name)
SORT year DESC
LIMIT 10
```

## Open Questions

- [ ] Unanswered question 1
- [ ] Unanswered question 2
- [ ] What would strengthen understanding?

## Notes

Additional thoughts, controversies, or development notes.

---

## Changelog

| Date | Change |
|------|--------|
| 2026-01-19 | Created from template |

---

[[Concepts Map|← Back to Concepts]]

