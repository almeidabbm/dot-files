# Review standards

Apply these preferences when the change touches the corresponding behaviour.

- **Feature flags.** For a gated change, compare the affected flow with the flag off against the PR’s base. Treat an unrequested change to existing behaviour as a blocker.
- **Regressions.** Run the same failing case on base and head. Report which result changed. If both fail, label it pre-existing. If the comparison is unavailable, state what remains unverified.
- **UI conventions.** When a change introduces a visible pattern, compare it with a neighbouring screen or component. Flag inconsistent labels or decoration with a concrete example.
