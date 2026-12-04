#!/bin/bash
# Exercise the exact fetch instructions against a local stand-in for upstream.
set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
export TMPDIR="$fixture" GIT_CONFIG_GLOBAL="$fixture/gitconfig" GIT_CONFIG_NOSYSTEM=1
upstream="$fixture/upstream"
git init -q -b main "$upstream"
git -C "$upstream" config uploadpack.allowFilter true
git config --global "url.file://$upstream.insteadOf" https://github.com/notgiorgi/skills.git
git config --global user.name Fixture
git config --global user.email fixture@example.invalid
skill=skills/proof-of-work/SKILL.md
mkdir -p "$upstream/skills/proof-of-work"
awk '/^```sh$/{inside=1; next} inside && /^```$/{exit} inside' \
  "$repo/.ai/skills/prove-pr/SKILL.md" > "$fixture/fetch.sh"
publish() {
    echo "$1" > "$upstream/$skill"
    git -C "$upstream" add "$skill"
    git -C "$upstream" commit -qm "$1"
}

publish first
first=$(sh "$fixture/fetch.sh")
publish second
second=$(sh "$fixture/fetch.sh")
[[ $(cat "$first") == first && $(cat "$second") == second ]]
mv "$upstream" "$fixture/offline"
if sh "$fixture/fetch.sh" >/dev/null 2>&1; then
    echo 'Expected an unavailable upstream to stop the proof.' >&2
    exit 1
fi
