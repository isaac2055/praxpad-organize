# Agent instructions

Drop this at the root of a vault as `CLAUDE.md` or `AGENTS.md`, and edit to taste.

---

## What this vault is

<one paragraph: whose it is, what it holds, what it is for>

## Before you write anything

- **Read `_System/SCHEMA.md`.** Every note carries a `type` in frontmatter. Match it.
- **Read an existing note of the same type before creating a new one.** Matching a real
  example beats following a description.
- Use the template in `_System/Templates/` when one exists for that type.
- Paths in frontmatter are **vault-relative**, resolvable from the vault root.

## Rules

- **Verify, don't recall.** Before asserting a fact about this vault, read the file. State
  goes stale; the source does not.
- **Never reorganise on your own initiative.** Propose it. A vault reshuffled by an assistant
  that misread the taxonomy is expensive to undo.
- **Never invent a citation, a result, or a participant number.** If it is not in the vault
  or in a source you just read, say so.
- **Nothing in `_System/` may depend on anything outside it.**
- Preserve existing content. Add rather than replace unless asked.
- **Never commit data.** Read `_System/DATA_GOVERNANCE.md` before touching anything under
  `Data/`.

## Done means

- The note has correct frontmatter for its type
- It links to the notes it should link to, both directions where that makes sense
- Inferences and open questions are flagged as such, not smoothed over
