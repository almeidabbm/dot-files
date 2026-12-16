---
name: project-state
description: Load when starting or handing off tracked work, before compaction, or when recording a decision, customer promise, release step, spec, risk map, or idea.
---

# Project state

## Where

The private plans folder is git-ignored and shared by every worktree:

```bash
plans_dir="$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")/.local/plans"
```

Use one folder per tracked project: `<project>/STATE.md`, with specs, slice lists and risk maps beside it. A task inside a project is a line in that project's file. A ticket folder (`<ticket-id>/`) is only for standalone work with no project, and is deleted once it ships. If the plans folder does not exist, ask the user before creating it. Nothing in it goes to a tracker, PR, or public repository.

## Tracker and private state

The repository's issue tracker owns ticket scope, status and ownership; use its native fields (project, milestone, relations, customer records) where it has them. Record private context here.

- **Decided**: decisions and the reason behind each.
- **Promises**: what someone told a customer about timing, with who, when, and a link. Any timeframe counts ("next", "few weeks", "few months").
- **Waiting on the user**: open questions with your recommendation.
- **In flight**: local work the tracker cannot see: worktrees, branches, sessions, agents, environments.
- **Could break**: existing behaviour the work touches and how it is verified.

Reach for a link to the ticket or PR wherever a status, assignee, check count or ticket list would go: these change independently. With the user's approval, make these tracker updates.

- A scope change agreed in a comment: fold it into the ticket description.
- Shipped work: close the ticket.
- A promise to a customer: record it on the tracker's internal customer record when it has one.

Tracker writes can reach people outside the team: synced public issues, integrations that post to customer channels, watchers. Before assigning, starting, or commenting on a ticket, check what it is linked to, and ask the user when a write would notify anyone outside the team.

## Specs

Work that touches anything hard to undo (the list in the shared instructions) is settled with the user before implementation starts: grill the open questions, write the spec and its vertical slices beside `STATE.md`, then run one worker or session per slice. Slices stay in this folder, out of the tracker. UI work behind a feature flag can skip this and iterate on options instead.

## STATE.md

```markdown
# <project>
Last checked: <YYYY-MM-DD> (<sources checked>)
Release type: <experimental behind a flag | full launch | behaviour change | fix>, step <n> of <m>
Tracker: <project or epic link>. Channel: <team chat channel, if any>.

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
- Update sections in place and remove finished items. PRs and the tracker retain history.
- Keep it under about 60 lines. Longer means it is being used as a log or a copy of the tracker.
- If `Last checked` is older than 7 days, reconcile before trusting it: read the tracker and every linked conversation (chat, support, customer records) since that date. Record new promises and asks, and flag discrepancies: a promise missing from the tracker's customer record, scope that only lives in a comment, an owner who is not doing the work, shipped work still open.
- Every claim carries a link; mark anything not read directly as inferred.
- When the release reaches its last step, delete the project folder.

## Ideas

`ideas.md` in the plans folder holds only ideas that could shape the product's future: a new product area, a change in how customers work, or something that spans several quarters. Add a two-line entry (the idea, the evidence) when you notice one, then return to the task. Smaller ideas go to the normal backlog or nowhere.
