#!/bin/sh
# refresh-from-game.sh: bring the site's papers, screens and colours up to a
# build of the game.
#
# Usage: scripts/refresh-from-game.sh REF [GAME_REPO]
#
# REF is a branch or tag of the game's repository, such as 0.4.0 or v0.4.0.
# GAME_REPO defaults to ../dev beside this repository. It runs
# scripts/game-dump.sh REF (a scratch build; see there), then writes:
#
#   manual.md            the manual as the game shows it, the games written in
#   game-files.md        docs/game-files.md, the guide to writing a game
#   phone.md             docs/phone.md, the guide to playing on a phone
#   modern-vs-wahoo-cribbage.md
#                        docs/modern-vs-wahoo-cribbage.md, modern cribbage
#                        beside the wardroom's, first through
#                        scripts/comparison.py
#   licence.md           LICENSE, the terms of issue
#   _includes/screens/   every shot in _data/screens.json (scripts/screens.py)
#   _data/tokens.json    the shared palettes at the Ghost OS tag the game
#                        pins (scripts/tokens.py), if ../../ghost-os/dev is there
#
# The copies are cleaned for the public, as the site's rule asks: no
# version numbers, no dates and no attributions of who decided what.
# Links to other papers point at the site's pages (.md becomes .html), and
# the technical references are linked to their sources (scripts/refs.py).
#
# Not copied: roadmap.md, accessibility.md and deals.md, written for
# players by hand from the game's roadmap, accessibility facts and teaching
# notes; check them against the game at each release (README.md).
#
# Then it compares the tagline in _config.yml with the game's own
# (crates/tui/src/menu.rs, TAGLINE) and says if they differ.
# Review with git diff, then commit.

set -eu

prog=$(basename "$0")
site=$(cd "$(dirname "$0")/.." && pwd)

case "${1:-}" in
-h | --help)
	sed -n '2,34p' "$0" | sed 's/^# \{0,1\}//'
	exit 0
	;;
'')
	echo "usage: $prog REF [GAME_REPO]" >&2
	exit 2
	;;
esac

ref=$1
game=${2:-$site/../dev}
out=$("$site/scripts/game-dump.sh" "$ref" "$game")

# For the public: no "(Anthony, 2026-12-01: "...")", no release numbers.
clean() {
	python3 -c '
import re, sys
s = sys.stdin.read()
s = re.sub(r" ?\((?:Anthony|Anthony\x27s call)[^()]*?\d{4}-\d{2}-\d{2}[^()]*?\)", "", s)
s = re.sub(r",? each planned for \d+\.\d+\.\d+ with", ", each planned with", s)
s = re.sub(r" (?:in|for|from|since) \d+\.\d+\.\d+\b", "", s)
s = s.replace("[LICENSE](../LICENSE)", "the [terms of issue](licence.html)")
s = re.sub(r"\]\(([a-z0-9-]+)\.md(#[^)]*)?\)", lambda m: "](" + m.group(1) + ".html" + (m.group(2) or "") + ")", s)
sys.stdout.write(s)
' | python3 "$site/scripts/refs.py" # the references, linked to their sources
}

paper() { # TITLE SUMMARY
	printf -- '---\ntitle: "%s"\nsummary: "%s"\n---\n\n' "$1" "$2" # quoted: a summary may hold a colon
}

{
	paper "The manual" "Every key, order and table in Dog Watch, and every game with its rules and odds."
	clean <"$out/manual.md"
} >"$site/manual.md"

{
	paper "Your own games" "How a game of patience is written as one file, and how to make a variant of your own."
	git -C "$game" show "$ref:docs/game-files.md" | clean
} >"$site/game-files.md"

{
	paper "On a phone" "How to play Dog Watch from a phone's terminal app, over SSH."
	git -C "$game" show "$ref:docs/phone.md" | clean
} >"$site/phone.md"

{
	paper "Cribbage, then and now" "How the cribbage clubs play today differs from the game a submarine's wardroom played in 1943, and where Dog Watch plays each."
	git -C "$game" show "$ref:docs/modern-vs-wahoo-cribbage.md" | python3 "$site/scripts/comparison.py" | clean
} >"$site/modern-vs-wahoo-cribbage.md"

{
	paper "Terms of issue" "What you may do with Dog Watch: the licence."
	printf '# Terms of issue\n\n*Dog Watch is source-available, not open source. These are its terms, as they come with the game.*\n\n```text\n'
	git -C "$game" show "$ref:LICENSE"
	printf '```\n'
} >"$site/licence.md"

python3 "$site/scripts/screens.py" "$out"

ghost=$site/../../ghost-os/dev
pin=$(git -C "$game" show "$ref:crates/tui/Cargo.toml" | sed -n 's/^ghost-ui = .*tag = "\([^"]*\)".*/\1/p')
if [ -n "$pin" ] && git -C "$ghost" rev-parse --verify --quiet "$pin^{commit}" >/dev/null 2>&1; then
	python3 "$site/scripts/tokens.py" --ref "$pin" "$ghost"
else
	echo "$prog: colours not refreshed: no Ghost OS ${pin:-tag} in $ghost" >&2
fi

theirs=$(git -C "$game" show "$ref:crates/tui/src/menu.rs" | sed -n 's/^pub(crate) const TAGLINE: &str = "\(.*\)";$/\1/p')
ours=$(sed -n 's/^description: //p' "$site/_config.yml")
if [ -n "$theirs" ] && [ "$theirs" != "$ours" ]; then
	echo "$prog: the tagline differs: the game says \"$theirs\", _config.yml \"$ours\"" >&2
fi
