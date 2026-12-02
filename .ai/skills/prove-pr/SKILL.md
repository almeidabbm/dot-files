---
name: prove-pr
description: Take a finished draft PR to ready-for-review with evidence: independent reviews on three or more models in a loop until clean, manual tests with recordings, a size pass, and a proof page. Ends by babysitting without merging. Load when the user says prove it, ship it, or asks for reviews plus proof of work on a PR.
---

# Prove PR

Start from a draft PR with its risk map (`git-workflow`). Each step's agents run in parallel (`delegate`).

1. **Review.** At least three fresh-context reviewers, each on a different model. Same brief for all: the diff, the ticket, the risk map, `delegate/review-standards.md`. Never your reasoning or the implementers' reports.
2. **Test by hand.** Testers drive the change on a running preview (`dev-stack`), one per risky flow in the risk map. Each returns a screen recording, screenshots, and the API or database output it checked, and says what it did not test.
3. **Fix and loop.** Fix every blocker and should-fix, then run steps 1 and 2 again with new agents: never resume or message an earlier reviewer or tester. Rerun manual tests only for flows the fixes touch. The loop ends when a whole fresh round finds no blocker or should-fix. After three rounds that still find them, stop and tell me instead of starting a fourth.
4. **Size pass.** Run /ponytail on the final diff. Cut what it finds unless it removes something the ticket asked for; a cut sends you back to step 3.
5. **Proof page.** An artifact built only from step 2 and 3 captures and outputs: per risk, what was tested, the recording, the result. Anything not tested is listed as not tested. Nothing written from memory.
6. **Ready.** `gh pr ready`, then `babysit-pr` in babysit mode. Never merge unless the user said ship it; then use `babysit-pr`'s merge mode.

Report: the PR link, the proof page link, and each finding with what happened to it (fixed, answered, left open).
