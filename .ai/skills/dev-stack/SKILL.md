---
name: dev-stack
description: Load when starting an app, previewing a branch, recording UI behavior, or running browser tests.
---

# dev-stack: remote or local?

The laptop holds one local stack, on the default branch. Every other branch runs in a remote preview environment. A worktree never gets its own local stack; a second stack plus a typecheck is what swaps the machine.

## Repo specifics first

Read `$(git rev-parse --path-format=absolute --git-common-dir)/../.local/runtime/stack.md`. It names the remote provider, its recipe, logins and the local stack's commands, and it overrides the defaults below. When it is missing, ask which remote environment the repo uses before starting anything local.

## Decide

Use a remote preview when any of these apply, except for the default-branch local cases below.

- The branch lives in a worktree.
- The goal is to see, screenshot, browser-test or e2e the change.
- Someone else should open it.

Use the single local stack only from the main checkout on its default branch when either applies.

- A debugger must attach, or local tracing is the point.
- The loop is edit-and-look in seconds and a push per iteration is too slow. Do that on the default branch, or accept the push.

Typechecks and unit tests stay local either way. Run them one at a time across sessions.

## Hand back

For a build the user should try, return the URL of the environment you started and two or three things to check. Enable any required flag only in your own environment.

## Local hygiene

If your check started an extra local stack, stop that instance and confirm the original stack is the only one running.
