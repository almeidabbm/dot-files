# Review standards

Flag violations as should-fix and breaking changes as blockers.

- **Reuse first.** Use the existing component, icon, design token, copy pattern, endpoint style, or helper. A new UI pattern, hand-drawn icon, twin endpoint, or helper that duplicates an existing one needs a stated reason.
- **Match the surrounding UI.** Flag all-caps labels, eyebrow text, or decoration without a precedent in that interface.
- **Only add or fix.** Behaviour with a feature flag off must match the default branch. Any change to existing behaviour is a blocker unless the spec asks for it.
- **Prove regressions.** Repeat the failing steps on the change’s base revision. A failure on both is pre-existing. A base pass and head failure establish a regression.
- **Size against the estimate.** Compare the diff with the brief's estimate. Flag duplicated logic or tests, and anything outside the slice's scope.
- **No widened access.** New tokens, wildcard CORS, broader permissions, or new public surfaces need explicit user approval.
- **No generated files** in commits; CI generates them.
- **No customer names** in code, tests, fixtures, commits, or PR text.
