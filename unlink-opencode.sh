#!/bin/bash

# Script to unlink and remove OpenCode configuration.

DOTFILES_DIR="$HOME/Develop/dot-files"
shopt -s nullglob

remove_symlink() {
    local target="$1"
    local description="$2"

    if [[ -L "$target" ]]; then
        local link_target
        link_target=$(readlink "$target")
        if [[ "$link_target" == *"$DOTFILES_DIR"* ]]; then
            echo "  🗑️  Removing: $target -> $link_target"
            rm "$target"
        else
            echo "  ⚠️  Skipping: $target (points to $link_target, not dot-files)"
        fi
    elif [[ -e "$target" ]]; then
        echo "  ⚠️  Skipping: $target (exists but is not a symlink)"
    else
        echo "  ✅ Already clean: $target"
    fi
}


echo "🗑️  Removing OpenCode configuration..."
remove_symlink "$HOME/.config/opencode/AGENTS.md" "OpenCode global rules"

echo ""
echo "  ℹ️  Shared ~/.agents links stay until unlink.sh removes them"
echo ""
echo "🎉 OpenCode configuration removed!"
