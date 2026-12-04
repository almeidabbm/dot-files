---
name: workflow-retro
description: Run a workflow retrospective when asked how the agent workflow is performing or when its scheduled review runs.
---

# Workflow retro

Private paths, all git-ignored:

- `WORK=~/Develop/dot-files/.local/workflow/` holds `metrics.json`, `weekly.json`, `proposals.md`, `config.md`, and `friction.md` (the user's one-line notes on what annoyed them).
- `config.md` names the scorecard artifact's URL and the plans folder (`project-state` skill) to count weekly sync packs from. If it is missing, ask.

## Weekly

1. From this skill’s directory, set `WORK` to the private workflow folder and `plans_dir` to the path in its config. Run the following to produce the scorecard’s array of weekly rows.

   ```sh
   python3 -I metrics.py --weeks 12 --plans "$plans_dir" > "$WORK/metrics.json" &&
     jq '.weeks' "$WORK/metrics.json" > "$WORK/weekly.json"
   ```

2. Upload `weekly.json` to the scorecard as an asset, point its `weekly` dataset at the new `/_blob/` URL with `updated` set to now, and verify the scorecard reads the new rows before retiring the previous asset.
3. Compare the latest full week with the targets on the scorecard. For each metric off target two weeks running, find the cause in that week's sessions (read the user's messages that matched), then name the smallest fix: a rule to reword, a skill step agents skip, or something to delete.
4. Friction notes: read the week's lines in `friction.md`. Group the ones that recur and treat each group as evidence for a proposal.
5. Agent fit: for each tool, compare its friction counts with its message count (`<pattern>_<tool>` over `messages_<tool>`), and read available end-of-task fit assessments from that week’s sessions. When one tool draws clearly more friction for a kind of work, or the fit lines keep saying the model was more or less than needed, say which choice to change.
6. Repeated corrections: when the user corrected the same thing three or more times across the week's sessions and it is not yet in `delegate/review-standards.md` or the shared instructions, propose adding it.
7. Rules that keep failing: a rule broken again after it was written is a wording or placement problem. Propose moving it, shortening it, or deleting it, not restating it louder.
8. Append to `$WORK/proposals.md` under the date: at most three proposals, each with the evidence (counts, quoted messages), the exact edit, and what it removes or replaces.

## Monthly (first run of the month)

Scan for practices people actually use when working with coding agents: sources like practitioner write-ups, talks, and maintained skill repositories with sustained use (months, not launch week). Keep a candidate only if all hold:

- It solves friction the metrics or proposals already show.
- It is small: a rule, a skill step, or one skill. Frameworks that install dozens of skills, agents, or hooks are out; the user found a large plugin pack mostly bloat.
- It fits the shared instructions (provider-neutral, owner-reviewed, smallest complete change) or says which instruction it would replace.
- Someone reports using it for real work, with results.

Add at most three to `proposals.md`, each with sources, the friction it targets, and what it replaces or deletes. Proposing nothing is a valid outcome.

## Hand off

Return the updated scorecard and the path to `proposals.md`. The user chooses which proposals to apply. Keep private paths and customer details in the private record.
