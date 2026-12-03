# dot-files

> Shared configuration for shell, Neovim, Claude Code, Codex, and OpenCode — symlinked into `$HOME` so everything stays version-controlled.

---

## Quick start

New machine? [`docs/SETUP.md`](docs/SETUP.md) walks through git, GitHub, and optional stacked PRs.

```bash
git clone <repo-url> ~/Develop/dot-files
~/Develop/dot-files/link.sh          # everything
```

Each piece installs on its own if you'd rather not touch your shell or editor:

| Install | Remove | What it touches |
| --- | --- | --- |
| `link.sh` | `unlink.sh` | Everything below |
| `link-nix.sh` | `unlink-nix.sh` | `~/.config/nix/` |
| `link-claude.sh` | `unlink-claude.sh` | `~/.claude/`, plus the shared `~/.agents/` links |
| `link-codex.sh` | `unlink-codex.sh` | `~/.codex/`, plus the shared `~/.agents/` links |
| `link-opencode.sh` | `unlink-opencode.sh` | `~/.config/opencode/`, plus the shared `~/.agents/` links |
| `link-plugins.sh` | `unlink-plugins.sh` | Third-party agent plugins and skills ([ponytail](https://github.com/DietrichGebert/ponytail), [Impeccable](https://impeccable.style), [Matt Pocock's skills](https://github.com/mattpocock/skills)), installed through each host's plugin CLI or the vendor's installer (all three also reach Cursor) |

Every host script installs the shared `~/.agents/` links (skills for Codex and OpenCode). Only `unlink.sh` removes them, so uninstalling one host never breaks another.

Check an install with `./doctor.sh` (read-only, runs every check and exits non-zero if any failed) or `./list-symlink.sh`. Run `./tests/run.sh` after changing the link scripts.

---

## Shared AI rules

Operating rules for agents live under [`.ai/`](.ai/) and are projected into each tool's native path by the `link-*.sh` scripts. One source, three hosts:

| What | Source | Claude Code | Codex | OpenCode |
| --- | --- | --- | --- | --- |
| Always-loaded rules | [`shared-instructions.md`](.ai/shared-instructions.md) | `~/.claude/CLAUDE.md` | `~/.codex/AGENTS.md` | `~/.config/opencode/AGENTS.md` |
| On-demand skills | [`skills/`](.ai/skills/) | `~/.claude/skills/` | `~/.agents/skills/` | `~/.agents/skills/` |

The always-loaded file holds task, verification, and style rules plus one-line hooks into the skills. Each host lists skill descriptions every turn and loads the body on demand, instead of relying on a "read this path" pointer the agent has to act on itself:

| Skill | Fires when |
| --- | --- |
| [`git-workflow`](.ai/skills/git-workflow/SKILL.md) | First branch, commit, worktree, or PR operation in a task; a rebase fails. Owns layered commits ([`LAYERS.md`](.ai/skills/git-workflow/LAYERS.md)), when to split PRs, and the PR risk map |
| [`babysit-pr`](.ai/skills/babysit-pr/SKILL.md) | The user says to merge or babysit a PR: wait for all CI green, fix failures, answer review threads, merge |
| [`delegate`](.ai/skills/delegate/SKILL.md) | Delegating a bounded investigation, parallel implementation, or independent review; choosing a worker's provider, model, or effort |

Third-party plugins are installed, not vendored: `link-plugins.sh` runs each host's plugin CLI, so the host owns updates. [ponytail](https://github.com/DietrichGebert/ponytail) keeps changes to the smallest complete diff and adds `/ponytail-review` and `/ponytail-audit`; in Codex, trust its two hooks once under `/hooks`. [Impeccable](https://impeccable.style) adds `/impeccable` and design-check hooks that run in every repo (trust them in Codex too); run `/impeccable init` in UI projects. [Matt Pocock's skills](https://github.com/mattpocock/skills) add `/tdd`, `/grilling`, `/to-spec` and more; run `/setup-matt-pocock-skills` once per repo.

There are no custom worker agents. Workers are each host's built-in subagents (an explorer for investigation, a general agent for implementation, a fresh-context review before a PR), briefed by the `delegate` skill. The main agent chooses provider, model, and effort per spawn and can run a worker on either provider from any host: native subagents for the host's own provider, `codex exec` or `claude -p` for the other one, with read-only set by the CLI flag.

Start your preferred agent normally. The workflow does not depend on the main agent's model or require a custom launcher. Paths assume `~/Develop/dot-files`, matching the install scripts. This layer instructs agents; it does not enforce against them. Branch policy belongs to each repository.

For Cursor Agent chat, add this pointer to **User Rules** in Cursor's rules settings:

```text
At the start of each task, read and follow ~/Develop/dot-files/.ai/shared-instructions.md.
```

Cursor's global User Rules apply to Agent chat, not Tab or inline editing ([Cursor rules](https://cursor.com/docs/rules)). The `link-*.sh` scripts install the shared rules for the three tools in the table only. For Cursor they set up MCP servers (`link-mcp.sh`), ponytail's hooks, Impeccable, and Matt Pocock's skills (`link-plugins.sh`), and the shared `~/.agents/skills/` links reach it too; the rules still need the User Rules pointer above. They do not configure Grok.

The [research and audit notes](docs/ai-workflow-research.md) record the evidence, including a one-day transcript baseline taken before moving procedures into skills. To evaluate a rule change, use a small direct edit, an independent investigation, and a scoped implementation/review task, and check whether the skill actually loaded and which worker, provider, and model were chosen.

---

## Neovim

Simplified Neovim 0.11 config with [lazy.nvim](https://github.com/folke/lazy.nvim). Optimized for TypeScript/JavaScript web development.

|                |                                                                                         |
| -------------- | --------------------------------------------------------------------------------------- |
| **LSP**        | ts_ls, eslint, html, cssls, jsonls, yamlls, dockerls, lua_ls (auto-installed via Mason) |
| **Completion** | Neovim 0.11 native LSP completion                                                      |
| **Navigation** | Telescope (fuzzy finder) + Harpoon 2 (file marks)                                       |
| **Git**        | Gitsigns + Diffview (diffs) + git-conflict (merge resolution)                           |
| **AI**         | claudecode.nvim + opencode.nvim (AI CLI integrations)                                   |
| **Buffers**    | Bufferline (buffer tabs with pin/close support)                                         |
| **Formatting** | conform.nvim (oxfmt > prettier for JS/TS, stylua for Lua)                               |
| **Theme**      | Kanagawa (wave)                                                                         |
| **Leader**     | `Space`                                                                                 |

Full keybindings in [`.config/nvim/KEYBINDINGS.md`](.config/nvim/KEYBINDINGS.md).

## tmux

Stock tmux with comfort settings only — every default key binding is left alone,
so what you learn transfers to any machine. Mouse on, 50k lines of scrollback, Kanagawa status bar to match Neovim.

Keys and a troubleshooting table in [`.config/tmux/CHEATSHEET.md`](.config/tmux/CHEATSHEET.md).

## Shell

Zsh with [oh-my-zsh](https://ohmyz.sh/) + [Starship](https://starship.rs/) prompt, configured in [`.config/starship/starship.toml`](.config/starship/starship.toml). Includes the git plugin, personal [Nix](https://nixos.org/) tools, [fzf](https://github.com/junegunn/fzf) integration, Go path setup, and bun completions.

## Personal Nix tools

[`.config/nix/flake.nix`](.config/nix/flake.nix) defines Node 24, pnpm 12, and
Python 3.11 for Apple Silicon macOS. Its lock file pins the package collection;
`nix.conf` enables `nix-command` and flakes.

After installing Nix, link the configuration and install the tools:

```bash
./link-nix.sh
nix profile add "path:$HOME/Develop/dot-files/.config/nix#default"
```

`link-nix.sh` backs up an existing configuration directory before replacing it
with a symlink. Open a new terminal to use the tools. The linked `.zshrc` puts
personal tools on PATH before direnv loads project environments, so a project's
flake can select its own versions.

The flake also installs [Starship](https://starship.rs/) and [nix-direnv](https://github.com/nix-community/nix-direnv), and `.zshrc` points
`DIRENV_CONFIG` at [`.config/direnv`](.config/direnv), which loads it. Project flakes
are cached, so nix only re-evaluates them when the flake changes.

To update the tools:

```bash
nix flake update --flake "path:$HOME/Develop/dot-files/.config/nix"
nix profile upgrade --all
```

The commands address the flake directly in dot-files because Nix does not accept
a `path:` flake whose root is a directory symlink. `unlink-nix.sh` removes only
this repository's configuration link; installed tools remain in the Nix profile.

## Prerequisites

| Tool | Required for |
| --- | --- |
| [Neovim](https://neovim.io/) >= 0.11 | Editor config |
| [oh-my-zsh](https://ohmyz.sh/) | Shell config |
| A [Nerd Font](https://www.nerdfonts.com/) | Prompt icons |
| [Nix](https://nixos.org/download/) | Node, pnpm, and Python |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finding |
| [tmux](https://github.com/tmux/tmux) | Terminal multiplexing |
| [GitHub CLI](https://cli.github.com/) + `gh stack` | PRs; optional stacked PRs |
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | Claude integration |
| [Codex](https://developers.openai.com/codex/) | Codex integration |
