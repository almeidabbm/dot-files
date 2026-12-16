# Setup

Getting a machine from nothing to a working shell, editor, and agent tooling.

Two parts, each usable on its own:

1. [The machine](#the-machine) — clone, link, verify
2. [Git and GitHub](#git-and-github) — identity, defaults, auth, keys

---

## The machine

```bash
git clone git@github.com:almeidabbm/dot-files.git ~/Develop/dot-files
cd ~/Develop/dot-files
./link.sh          # symlinks everything into $HOME
./doctor.sh        # read-only check; non-zero if any link check fails
```

`link.sh` projects [`.ai/shared-instructions.md`](../.ai/shared-instructions.md) into each
agent tool's native path (`~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`,
`~/.config/opencode/AGENTS.md`) and the skills in `.ai/skills/` into `~/.claude/skills/` and
`~/.agents/skills/`, so Claude Code, Codex, and OpenCode share the same operating rules and
skills.

Dependencies worth having before you start:

```bash
brew install git gh tmux
```

If `~/.local/bin` is not on your `PATH`, add it to `.zshrc` (the linked `.zshrc` already
does this).

---

## Git and GitHub

A fresh machine needs identity, defaults, an authenticated `gh`, an SSH key, and the
stacking extension. Work through this top to bottom.

### 1. Identity

```bash
git config --global user.name "Your Name"
git config --global user.email "you@personal.example"
```

The global identity is the fallback. Repositories cloned for work should carry the work
address instead, set per repository so a commit never lands under the wrong name:

```bash
cd ~/Develop/some-work-repo
git config user.email "you@company.example"
git config user.email   # verify before the first commit
```

Getting this wrong is expensive after the fact — the address is baked into every commit
object, and changing it means a rewrite. Check `git config user.email` in a new clone
before committing.

### 2. Global defaults

```bash
git config --global init.defaultBranch main
git config --global pull.rebase true
git config --global push.autoSetupRemote true
git config --global rerere.enabled true
git config --global fetch.prune true
git config --global diff.colorMoved zebra
```

| Setting | Value | Why |
| --- | --- | --- |
| `init.defaultBranch` | `main` | matches GitHub's default |
| `pull.rebase` | `true` | linear history, no merge commits from `git pull` |
| `push.autoSetupRemote` | `true` | `git push` works on a new branch without `-u` |
| `rerere.enabled` | `true` | replays a conflict resolution you already made — the same conflict recurs on every branch above it in a stack |
| `fetch.prune` | `true` | drops remote-tracking refs for deleted branches |
| `diff.colorMoved` | `zebra` | colours moved code differently from added code |

`rerere` earns its place the moment you work in stacks: a cascading rebase replays the
same conflict once per layer, and rerere resolves the repeats from the resolution you
gave the first time. `gh stack init` turns it on for you, but setting it globally means
it also covers plain rebases.

### 3. GitHub CLI

```bash
brew install gh
gh auth login      # choose GitHub.com, HTTPS or SSH, authenticate in browser
gh auth status     # verify: account, protocol, token scopes
```

`gh auth status` is the check that matters — it prints the active account, the git
protocol `gh` will use, and the token scopes. If a later `gh` command fails on
permissions, re-run it here first.

### 4. SSH keys

```bash
ssh-keygen -t ed25519 -C "you@personal.example"
eval "$(ssh-agent -s)"
ssh-add --apple-use-keychain ~/.ssh/id_ed25519    # macOS; use `ssh-add` elsewhere
```

Upload the public half through `gh` rather than the web UI, then test:

```bash
gh ssh-key add ~/.ssh/id_ed25519.pub --title "$(hostname -s)"
ssh -T git@github.com
```

A successful test greets you by username and exits non-zero — that is expected, GitHub
does not grant a shell.

On macOS, persist the key across reboots by adding to `~/.ssh/config`:

```
Host github.com
  AddKeysToAgent yes
  UseKeychain yes
  IdentityFile ~/.ssh/id_ed25519
```
