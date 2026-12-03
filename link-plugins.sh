#!/bin/bash

# Install the canonical user-level agent plugins for Claude Code, Codex, and OpenCode.
#
#   ponytail     DietrichGebert/ponytail   smallest complete change; /ponytail-review, /ponytail-audit
#   impeccable   impeccable.style          /impeccable design skill plus its design-check hooks
#   matt skills  mattpocock/skills         /tdd, /grilling, /to-spec, /triage, ...; per repo run /setup-matt-pocock-skills
#
# Each host's plugin CLI (or the vendor's installer) owns the install and its updates; this script only declares the set.

set -uo pipefail

PONYTAIL_REPO="DietrichGebert/ponytail"
PONYTAIL_NPM="@dietrichgebert/ponytail"
PONYTAIL_CURSOR_DIR="$HOME/.local/share/ponytail"

run() {
    local label="$1"
    shift
    if "$@" >/dev/null 2>&1; then
        echo "  ✅ $label"
    else
        echo "  ⚠️  Failed: $label ($*)"
    fi
}

echo "🔌 Setting up agent plugins..."

echo ""
echo "🤖 Claude Code..."
if command -v claude >/dev/null; then
    if claude plugin marketplace list 2>/dev/null | grep -q "$PONYTAIL_REPO"; then
        echo "  ℹ️  ponytail marketplace already configured"
    else
        run "ponytail marketplace" claude plugin marketplace add "$PONYTAIL_REPO"
    fi
    run "ponytail plugin" claude plugin install ponytail@ponytail
else
    echo "  ℹ️  claude not installed, skipping"
fi

echo ""
echo "🧠 Codex..."
if command -v codex >/dev/null; then
    if codex plugin marketplace list 2>/dev/null | grep -q '^ponytail '; then
        echo "  ℹ️  ponytail marketplace already configured"
    else
        run "ponytail marketplace" codex plugin marketplace add "$PONYTAIL_REPO"
    fi
    run "ponytail plugin" codex plugin add ponytail@ponytail
    echo "  📝 Open /hooks in Codex once and trust ponytail's two lifecycle hooks"
else
    echo "  ℹ️  codex not installed, skipping"
fi

echo ""
echo "⚡ OpenCode..."
if command -v opencode >/dev/null; then
    run "ponytail plugin" opencode plugin add "$PONYTAIL_NPM"
else
    echo "  ℹ️  opencode not installed, skipping"
fi

echo ""
echo "🖱️  Cursor..."
if [ -d "$HOME/.cursor" ] && command -v node >/dev/null; then
    # Cursor's hooks run node from this checkout, so it must stay put; re-running updates it.
    if [ -d "$PONYTAIL_CURSOR_DIR/.git" ]; then
        run "ponytail checkout updated" git -C "$PONYTAIL_CURSOR_DIR" pull --ff-only
    else
        run "ponytail checkout" git clone "https://github.com/$PONYTAIL_REPO" "$PONYTAIL_CURSOR_DIR"
    fi
    run "ponytail hooks" node "$PONYTAIL_CURSOR_DIR/scripts/cursor-hooks.js" install
else
    echo "  ℹ️  Cursor or node not installed, skipping"
fi

echo ""
echo "🎨 Skills for Claude Code, Codex, OpenCode, and Cursor..."
if command -v npx >/dev/null; then
    # Old Impeccable shipped as separate skills (/polish, /critique, ...); the new one is a single /impeccable.
    OLD_IMPECCABLE=$(node -e 'try{const l=require(process.argv[1]);console.log(Object.keys(l.skills).filter(k=>l.skills[k].source==="pbakaus/impeccable").join(" "))}catch{}' "$HOME/.agents/.skill-lock.json")
    if [ -n "$OLD_IMPECCABLE" ]; then
        # shellcheck disable=SC2086
        run "old Impeccable skills removed" npx -y skills remove -g -y $OLD_IMPECCABLE
    fi
    run "impeccable" npx -y impeccable install --providers=claude,codex,opencode,cursor --scope=global --yes
    run "matt pocock skills" npx -y skills add mattpocock/skills -g -a claude-code codex opencode cursor --skill '*' -y
    echo "  📝 In Codex, open /hooks once and trust Impeccable's two checks"
    echo "  📝 Per repo: run /setup-matt-pocock-skills, and /impeccable init in UI projects"
else
    echo "  ℹ️  npx not installed, skipping"
fi

echo ""
echo "📝 Restart Claude Code, Codex, OpenCode, and Cursor to load plugins."
echo ""
echo "🎉 Plugin setup complete!"
