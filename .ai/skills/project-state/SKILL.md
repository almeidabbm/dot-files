---
name: project-state
description: Keep a short private state file per project so any session or tool can resume without asking the user where things stand. Load at the start of work on a tracked project, before compaction or handoff, when a decision is made, a promise is made to a customer, or a release step changes, and when writing a spec, slices, a risk map, or an idea.
---

# Project state

## Where

The private plans folder is git-ignored and shared by every worktree:

```bash
"$(git rev-parse --path-format=absolute --git-common-dir)/../.local/plans/"
```

One folder per Linear project: `<project>/STATE.md`, with specs, slice lists and risk maps beside it. A task inside a project is a line in that project's file. A ticket folder (`prod-1234/`) is only for standalone work with no project, and is deleted once it ships. If the plans folder does not exist, ask the user before creating it. Nothing in it goes to a tracker, PR, or public repository.

## What lives here and what lives in Linear

Linear is the source of truth for tickets: scope, status, owner, project, milestone, customer needs, relations. The state file holds only what Linear cannot or should not hold:

- **Decided**: decisions and the reason behind each.
- **Promises**: what someone told a customer about timing, with who, when, and a link. Any timeframe counts ("next", "few weeks", "few months").
- **Waiting on the user**: open questions with your recommendation.
- **In flight**: local work Linear cannot see: worktrees, branches, sessions, agents, environments.
- **Could break**: existing behaviour the work touches and how it is verified.

Reach for a link to the ticket or PR wherever a status, assignee, check count or ticket list would go: those are caches of Linear and GitHub and go stale. Put what Linear can hold into Linear (the user approves each write):

- A scope change agreed in a comment: fold it into the ticket description.
- Shipped work: close the ticket.
- A promise to a customer: record it on that customer's need, which stays internal.

Many PROD tickets mirror public GitHub issues, so descriptions and synced comments are public: they carry the problem and acceptance criteria only. Customer names and internal reasoning stay in customer needs and in this folder.

## STATE.md

```markdown
# <project>
Last checked: <YYYY-MM-DD> (<sources checked>)
Release type: <experimental behind a flag | full launch | behaviour change | fix>, step <n> of <m> (see ../release-playbook.md)
Linear project: <name>. Slack: <#channel>.

## Decided
- <decision> (<who, date>): <why, one line>. <ticket link>

## Promises
- <customer>: "<words used>" by <person> on <date>, <link>. <ticket link>

## Waiting on the user
- <question>. Recommendation: <pick>, because <evidence with link>.

## In flight
- <worktree or branch, session or agent, environment URL>: <what it is doing>

## Could break
- <existing behaviour>: <how it is verified>
```

## Rules

- Read it before starting work on the project; update it before ending the session.
- Overwrite, never append. Delete finished items; history lives in PRs and Linear.
- Keep it under about 60 lines. Longer means it is being used as a log or a copy of Linear.
- If `Last checked` is older than 7 days, reconcile before trusting it: read the Linear project, its customer needs and linked threads, and Slack and Pylon mentions of its tickets since that date. Record new promises and asks, and list for the user where Linear disagrees with what was said: a promise missing from a customer need, scope that only lives in a comment, an owner who is not doing the work, shipped work still open.
- Every claim carries a link; mark anything not read directly as inferred.
- Assigning or starting a Linear ticket that mirrors a GitHub issue makes a bot announce it in every linked customer channel: ask the user before doing either.
- When the release reaches its last step, delete the project folder.
- Customer names may appear here, never in anything that leaves this folder.

## Ideas

`ideas.md` in the plans folder holds only ideas that could shape the product's future: a new product area, a change in how customers work, or something that spans several quarters. Add a two-line entry (the idea, the evidence) when you notice one; never act on it. Smaller ideas go to the normal backlog or nowhere.
