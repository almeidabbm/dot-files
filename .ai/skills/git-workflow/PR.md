# PR Description

The description is a set of claims, each backed by evidence a reviewer can check. Write it after the final commit and update the affected sections whenever new commits are pushed, so it never describes code the diff no longer holds.

Keep the sections in this order and leave out any section with nothing to say:

```markdown
<ticket> | <issue> | <stack position: bottom of a stack; next: #N (what it adds)>

## Why

1–3 sentences: the problem, and why the change takes this shape.

## Before you review

- The intended behaviour change, or "No visible change is intended" plus what must stay identical.
- Each fix that rides along, in one line.
- Deliberate gaps a reviewer would otherwise assume are covered ("cell tests arrive with #N").

## Change outline

File tree as a `diff` block, one line per file saying what it now does.
Before/after control flow as a second `diff` block, only when the flow changes.
Review order: commits that need reading first; mechanical commits marked skippable.

## Proof

**Verdict: <verdict and tally from the proof>.** Tested on <revision>, with <baseline> for comparisons.

- Each claim with its evidence: test name, CI run, replay, numbers table (base → head).
- Before/after screenshots or a recording for UI changes.
- **Not covered:** surfaces, data sizes and modes not exercised.
```

Rules:

- Every sentence under Proof names its evidence. A claim with none moves to **Not covered**.
- For before-and-after claims, run the same check on the named base and head revisions. Label carried evidence with the revision actually tested.
- Keep the PR self-contained. Follow the [risk map placement rules](SKILL.md#pull-requests) for the repository’s visibility. Keep private proof paths in the user handoff.
- Use an approved image host accessible to the PR’s audience. When captures must stay private, publish the allowed verdict and keep the captures in the private proof.
