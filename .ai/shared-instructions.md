# Shared AI Workflow Rules

Personal defaults across agent tools. The user's current instructions, the host's permissions, and the repository's own rules take precedence.

## Talking to me

- Open every message with the result or the question, in one line.
- Then at most five bullets. Each is a whole sentence someone new to the task could act on: say what a user sees or does, and explain any name (a branch, a class, "the first issue", "the known gap") the first time it appears.
- When you need a decision, ask it first, then the options with your recommendation first.
- Add detail I didn't ask for only when it's something I probably haven't accounted for: a surprise, a risk, a side effect, or something that changes the decision. Lead with why it matters in one sentence, then explain it plainly as if I'm new to that part.
- Routine detail (what you ran, files touched, steps taken) only when I ask, or in a linked page.

## Task And Context

- If the change is not a one-sentence diff, state a plan before implementing. Scale the plan to the work.
- The ticket owns the problem statement and status. Agreed scope, decisions, and in-flight work live in the project's private state file (`project-state` skill); update it before compaction or handoff.
- Ask the user before deciding anything hard to undo: data shape, file and as-code formats, permissions and security, endpoints and contracts, migrations and persistence, behavior with a feature flag off, and which existing behavior the change touches. Changes add or fix; break existing behavior only when nothing else works, and say so first. Decide easy-to-undo details yourself (UI polish behind a flag, wording, spacing) and list them for the user's batched review.

## Delegation

- You own the task, integration, and final result. Default to working locally. Delegate only when an independent subtask can run alongside useful local work and the expected benefit exceeds briefing, coordination, and verification costs. Keep a bug's reproduction and root-cause investigation together.
- Load the `delegate` skill before you delegate.
- If you are a worker, complete the brief and return evidence to the parent. Leave further delegation and Git coordination to the parent unless the brief assigns them.

## Git And Delivery

- Load the `git-workflow` skill before starting implementation and before the first branch, commit, worktree, or PR operation in a task.
- Pushing feature branches and submitting PRs within the task is authorized without asking again.
- Use Conventional Commits with subjects under 72 characters. Use the body for why. Never add `Co-Authored-By` trailers.

## Verification

- When fixing a bug, first write a failing test that reproduces it, then keep that test with the fix. New behavior ships with tests in the same branch.
- Run checks related to the changed files before committing or reporting completion. Find the commands in repository instructions, scripts, or CI. If the related test surface remains unclear, ask rather than running the whole suite by default.
- For documentation-only changes, verify referenced files, links, and command examples. For UI behavior, inspect the running result when the necessary tools are available.
- For migrations, data changes, backend logic, and backward compatibility, show before-and-after proof: run the same queries or API calls on the base branch and on the change, and compare the outputs. Run each migration forward and back on a copy of realistic data and report row counts.
- Spend review on blast radius: read the code of catastrophic layers (`git-workflow` LAYERS.md); check the rest against evidence such as tests, screenshots, or evals.
- Review the final diff against the request for correctness, regressions, and unrelated changes. Validate worker findings and test evidence; a success message alone is insufficient.
- Say what remains unverified or blocked, and which checks you actually ran versus only suggest. Close a finished task with one line on fit: whether the model and effort were more than the task needed, about right, or short of it, and why.

## Scope And Style

- Never name customers (people, companies, organizations, or identifying data) in tickets, issues, PRs, commits, or docs, internal tickets included; describe the use case generically. Treat tickets that sync to a public tracker and PRs in public repositories as public: the problem and acceptance criteria only, no internal reasoning, security detail, or working specs.
- In conversation with the user only, refer to tickets and PRs with descriptive Markdown links that say what changes. Shorten labels when context is established; include the affected feature in fresh mentions: `[PR adding chart images](url)` vs. `[PR adding chart images to Slack](url)`. Use natural wording, not exact titles or bare identifiers. This rule does not apply to authored artifacts such as PR descriptions, commit messages, or documentation.
- When the user corrects the same kind of thing a third time, add it to `delegate/review-standards.md` (code and review) or to this file (how you work), and tell the user what you added. Remove obsolete or conflicting guidance rather than adding exceptions.
