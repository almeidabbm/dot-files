---
name: delegate
description: Load before delegating investigation, implementation, or independent review, including when the user specifies the worker’s provider, model, or effort.
---

# Delegate

Keep the main conversation on the user's goal and decisions. Workers return evidence, not their exploration logs.

## Workers

Use each host's built-in subagents; the kind of work, not a named role, decides the agent and its write access.

| Work | Built-in agent | Writes | Returns |
| --- | --- | --- | --- |
| Investigate | Claude `Explore`, Codex `explorer`, OpenCode `explore` | No | The answer with `path:line` evidence, what was verified versus inferred, and false assumptions in the brief |
| Implement | Claude `general-purpose`, Codex `worker`, OpenCode `general` | Yes | Files changed, checks run with results, what is unverified |
| Review | A fresh-context read-only worker, or the host’s review skill | No | Findings ranked by user impact, each tied to a changed path and a triggering input or state. Name any risky code that needs a human read and the relevant evidence or gaps. |

Check the selected worker's actual permissions. When the host shares the parent's writable workspace, read-only is a brief constraint unless the host enforces it.

## Choose Provider, Model, And Effort

Choose the agent and provider for the assignment, using models and effort levels supported by the current host or CLI. Honor the user's explicit model, tool, quality, speed, and usage preferences. Select from current availability rather than a model list cached in this skill.

- Match capability and cost to the task. Use the model's default effort unless the assignment warrants an override; increase effort or capability when evidence shows the first choice was insufficient.
- Investigate on the native route unless another provider fits better or the user requests it.
- Implement on whichever provider fits. When several fit and their usage limits are visible, choose the one with more of its weekly limit left.
- Review on a different provider from the implementer's. If none is available, use a different model and say so in the verdict.
- Check the actual model when the tool reports it; aliases can resolve differently across hosts and accounts. Use an exact model ID when that distinction matters.
- Briefly explain what is delegated and why. Mention model and effort only when requested or when the choice involves a meaningful tradeoff.

## Decide

- Work that touches anything hard to undo (the list in the shared instructions) is settled with the user before an implementer starts: grill the open questions, write the spec and its vertical slices to the project's state folder (`project-state` skill), then run one worker or session per slice. Slices are never created as tracker sub-issues. UI work behind a feature flag can skip this and iterate on options instead.
- When the assignment is to draft a specification, give an investigation the problem and open questions; give an implementation the agreed behavior and acceptance criteria. Keep unresolved product decisions visible to the user.

## Brief

Write a self-contained brief. Check which tools and files the worker can reach. Include the following.

1. **Role and goal:** the bounded objective and what is outside scope.
2. **Context:** relevant decisions, file or source references, applicable skill names, and necessary facts from the conversation.
3. **Workspace and ownership:** exact repository or worktree directory, allowed edits or read-only, and whether Git actions are assigned.
4. **Done when:** observable acceptance criteria and the verification commands where known.
   For implementation, add the files expected to change and an estimated diff size. If the real diff grows past about twice the estimate, the worker stops and reports why instead of finishing.
5. **Return:** findings or changes with file references, checks actually run with their results, unresolved issues, and the session identifier when available.

Ask them to report missing context or capabilities instead of inventing requirements. Pass the brief as a structured tool argument. For a CLI, write it to a file and redirect stdin from that file.

## Run

Use the host’s delegation route for the requested provider and settings. In standalone Claude Code, use the Agent tool for a built-in worker. When the host permits a CLI worker, Claude accepts a brief on stdin.

```bash
cd "$workdir" && claude -p --model "$model" --effort "$effort" \
  --permission-mode "$permission_mode" --output-format json < "$brief_file"
```

Set the variables from the assignment. Use `plan` for investigation and review, or `acceptEdits` for authorized implementation. A follow-up on an implementation can use the returned `session_id`. Each independent review starts fresh.

- Keep the worker inside the parent's authorized scope. A denied action stays denied across agents, providers, and tools; use the host's approval mechanism instead of a bypass flag.
- Other installed agent CLIs (`cursor-agent -p`, `grok -p`) are eligible after reading their help for model selection, working directory, output format, and permissions. They are not part of the default routes.
- If a route or model is unavailable, distinguish model access from authentication, permissions, and task failure. Report the missing capability. Honor a requested provider or model when choosing how to proceed.

## Coordinate And Verify

- Parallelize independent work. Assign disjoint write ownership; use separate worktrees when edits, Git state, or build artifacts can interfere. Sequence work when isolation would cost more than it saves.
- Keep branch changes, commits, pushes, and integration with the parent unless explicitly assigned. Git operations follow the `git-workflow` skill.
- Do independent work or wait while a worker runs; collect required results before dependent decisions.
- Review actual diffs and source evidence against the brief. Reuse valid test evidence, run missing checks, and recheck affected behavior after integration.
- For an independent review, give the worker the spec, diff, estimate when available, repo rules and [review standards](review-standards.md). Leave out the implementer’s reasoning. Have the worker trace the changed behaviour through its callers, choose checks for its likely failure modes, and report findings that affect correctness or the spec. If the evidence supports the change, a clean review is sufficient. Every review round, re-reviews of fixes included, uses new workers; never resume or message an earlier reviewer. After three review-and-fix rounds, step back and reconsider the approach instead of another round. When several reviewers ran, merge their reports into one verdict for the user: what to read yourself (or nothing), the test link, and any disagreement between reviewers.
- When a worker's result is off course, restart it from the last good commit with a corrected brief rather than patching its output; patch only when the fix is small and clear.
- When the implementation approach is genuinely uncertain, run two or three workers on the same brief in separate worktrees and keep the best, then delete the rest. Skip this when the approach is clear; it multiplies cost.
- If a worker fails, inspect its output and partial changes before retrying. Correct the brief, execution problem, model, or effort; after repeated failure, reassess the approach instead of relaunching the same task.
