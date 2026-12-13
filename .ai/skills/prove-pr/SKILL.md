---
name: prove-pr
description: Use on a draft PR when the user says “prove it”, “ship it”, or asks for independent reviews and product proof.
---

# Prove a PR

Start with the draft PR and its risk map from `git-workflow`. “Ship it” authorizes merging once ready. “Prove it” ends with a ready PR and its checks and reviews monitored.

## Load product proof

At the start of **every invocation**, fetch the current [proof-of-work skill](https://github.com/notgiorgi/skills/tree/main/skills/proof-of-work). Run this block once and keep the printed absolute path for every round of this PR run. A new invocation gets a fresh snapshot, including its templates, scripts and references.

```sh
set -e
snapshot=$(mktemp -d)
git clone --quiet --depth 1 --branch main --filter=blob:none --sparse \
  https://github.com/notgiorgi/skills.git "$snapshot/skills"
git -C "$snapshot/skills" sparse-checkout set skills/proof-of-work
proof_skill="$snapshot/skills/skills/proof-of-work/SKILL.md"
test -r "$proof_skill"
printf '%s\n' "$proof_skill"
```

Read that file directly. Its slash command is user-invoked. If the fetch or read fails, report the failure and keep the PR in draft. Remove this run's temporary checkout after the final handoff data has been collected. Keep the proof document and captures at their durable paths.

## Repo-specific proof

Give the worker these execution rules alongside the upstream procedure. Use Lightdash recipes on Lightdash and the target repo’s test or preview instructions elsewhere. If the upstream blast-radius or benchmarking skills are unavailable, use [the review layers](../git-workflow/LAYERS.md) to assess regression risk and the repo’s benchmark method for performance claims. Record any measurement the evidence cannot establish. For security changes, use defensive tests and code review. Keep captures local unless their destination is authorized for this PR.

## Review and prove

1. **Review the code.** Give at least three fresh reviewers on different models, at least one from a different provider than the implementer’s, the same independent-review brief from `delegate` and the risk map.
2. **Prove the behavior.** In parallel with review, follow the fetched skill and give its proof worker the absolute path. The worker gets the user's words and source pointers and derives scenarios independently. Keep the checkout, branch and preview stable until the verdict returns.
3. **Reconcile and fix.** Compare the checked scenarios with the risk map. Test uncovered risks separately and add their evidence to the same proof before validating its verdict again. Fix every blocker and should-fix, then get fresh reviews and rerun affected proof scenarios. Advance only on a clean review round and a checked passing verdict for the current change. Report incomplete evidence or unresolved decisions with the PR still in draft. After three unsuccessful rounds, report the remaining findings to the user.
4. **Trim the diff.** Run `ponytail` on the final diff. Preserve the ticket's requirements. Any edit needs a fresh review and proof of the affected flows before proceeding.
5. **Hand off.** Use the checked upstream proof document as the proof page. Summarize it on the PR following [the PR evidence rules](../git-workflow/PR.md). Mark the PR ready and run `babysit-pr` in the mode the user authorized. Return the PR link, proof location, verdict and disposition of each finding.
