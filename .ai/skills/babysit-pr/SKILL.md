---
name: babysit-pr
description: Load when asked to monitor, babysit, land, or merge an open PR, including requests with extra merge conditions.
---

# Babysit PR

Push and sync follow the `git-workflow` skill. The user's words pick the mode:

- **babysit**: run the loop until the gate passes, then report. Do not merge.
- **merge**: babysit, then merge that one PR once the gate passes.

## Gate

Default: **every** check on the head commit is green (not only required ones), no review thread is unresolved, and no review requests changes. A PR with no checks at all (`gh pr checks` reports none) has nothing to wait for; say so in the report. The user may add conditions (an approval, a deploy check, a command that must pass); the gate is all of them together.

End-to-end test jobs may be left pending only when every file the PR changes is new and reachable only behind a feature flag. Any change to an existing file, including one line that wires in the flag, waits for every check.

## Start

- Identify the PR (`gh pr view --json number,headRefName,baseRefName,mergeStateStatus,reviewDecision`) and work in its branch checkout.
- In merge mode, read the allowed merge methods with `gh repo view --json squashMergeAllowed,mergeCommitAllowed,rebaseMergeAllowed`. Match recent merges when several are available.

## Loop

Each round, until the gate passes or a stop condition fires:

1. **Check the gate.** Inspect the current head, checks and review threads. Handle actionable failures or comments now. When waiting is the only remaining work, use the host’s PR watcher. In standalone CLI sessions use `gh pr checks --watch` for pending CI.
2. **Failed check.** Read the failed job’s log. Fix a PR-caused failure, run the related checks, commit and push. For a suspected flake, rerun the failed jobs once and record the outcome. If the same check fails on the base, report the base failure.
3. **Review threads.** Fetch every page of unresolved threads through the host or GitHub’s GraphQL API. Read the full discussion before acting. Fix valid findings and explain disputed or out-of-scope ones. Resolve bot threads after fixing or answering. Human reviewers resolve their threads unless they ask you to do it.
4. **Behind base**: sync per `git-workflow`.

A push restarts CI, so the next round waits again.

## Merge (merge mode only)

When the gate passes on the current head commit, merge pinned to it: `gh pr merge <pr> --<method> --match-head-commit <sha>`. Confirm with `gh pr view <pr> --json state,mergeCommit`.

## Stop and ask

- A reviewer requests changes that need a product or design decision.
- Three fix rounds without the gate passing; reconsider the approach rather than a fourth round.
- A rebase conflicts: show the conflicts.
- The merge would need `--admin`, a skipped check, or a bypassed branch protection.

## Report

The gate result and, in merge mode, the confirmed merge commit. Include each fix pushed with the check or thread it addressed, threads answered without a change and why, reruns, and anything left open.
