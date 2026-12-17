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

## Proof rules

Send the proof worker the upstream brief exactly as its template defines it. Apply the rules below yourself when checking the returned proof and filling its gaps. If the worker lacked the upstream blast-radius or benchmarking skills, use [the review layers](../git-workflow/LAYERS.md) to assess regression risk and the repo’s benchmark method for performance claims. Record any measurement the evidence cannot establish. For security changes, use defensive tests and code review. Keep captures local unless their destination is authorized for this PR.

## Trim, review and prove

1. **Trim the diff.** Run `ponytail` on the whole PR diff and preserve the ticket's requirements. Commit and push the result before review and proof start.
2. **Review the code.** Give at least three fresh reviewers, each on a different model, the same independent-review brief from `delegate` and the risk map.
3. **Prove the behavior.** In parallel with review, follow the fetched skill. Its worker derives scenarios independently. Keep the checkout, branch and preview stable until the verdict returns.
4. **Reconcile and fix.** Compare the checked scenarios with the risk map. Test uncovered risks separately and add their evidence to the same proof before validating its verdict again. Fix every blocker and should-fix, trim and push the fixes, then get fresh reviews and rerun affected proof scenarios. Report incomplete evidence or unresolved decisions with the PR still in draft. At the `delegate` round limit, report the remaining findings to the user.
   - **Gate:** a clean review round and a checked passing verdict, both on the current change.
5. **Hand off.** Use the checked upstream proof document as the proof page. Summarize it on the PR following [the PR evidence rules](../git-workflow/PR.md). Mark the PR ready and run `babysit-pr` in the mode the user authorized. Return the PR link, proof location, verdict and disposition of each finding.
