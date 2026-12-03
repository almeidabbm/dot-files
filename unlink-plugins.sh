#!/bin/bash

# Remove the canonical agent plugins this repo installs. Marketplaces stay configured.
# Impeccable has no uninstaller; remove ~/.claude/skills/impeccable and its hooks in ~/.claude/settings.json by hand.

set -uo pipefail

run() {
    local label="$1"
    shift
    if "$@" >/dev/null 2>&1; then
        echo "  ✅ Removed $label"
    else
        echo "  ℹ️  $label not installed"
    fi
}

echo "🧹 Removing agent plugins..."

echo ""
command -v claude >/dev/null && run "ponytail from Claude Code" claude plugin uninstall --keep-data ponytail@ponytail
command -v codex >/dev/null && run "ponytail from Codex" codex plugin remove ponytail@ponytail
command -v opencode >/dev/null && run "ponytail from OpenCode" opencode plugin remove @dietrichgebert/ponytail
PONYTAIL_CURSOR_DIR="$HOME/.local/share/ponytail"
if [ -f "$PONYTAIL_CURSOR_DIR/scripts/cursor-hooks.js" ]; then
    run "ponytail hooks from Cursor" node "$PONYTAIL_CURSOR_DIR/scripts/cursor-hooks.js" uninstall
    rm -rf "$PONYTAIL_CURSOR_DIR"
fi
if command -v npx >/dev/null; then
    MATT_SKILLS=$(node -e 'try{const l=require(process.argv[1]);console.log(Object.keys(l.skills).filter(k=>l.skills[k].source==="mattpocock/skills").join(" "))}catch{}' "$HOME/.agents/.skill-lock.json")
    # shellcheck disable=SC2086
    [ -n "$MATT_SKILLS" ] && run "matt pocock skills" npx -y skills remove -g -y $MATT_SKILLS
fi

echo ""
echo "🎉 Plugin cleanup complete!"
