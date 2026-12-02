#!/bin/sh
# game-dump.sh: draw the site's screens and write the manual from the game.
#
# Usage: scripts/game-dump.sh REF [GAME_REPO]
#
# REF is a branch or tag of the game's repository, such as 0.4.0 or v0.4.0.
# GAME_REPO defaults to ../dev beside this repository. The game's tree at
# REF is exported (git archive) to a scratch folder, never checked out in
# the game's own repository. There, scripts/dump.rs is added to the tui
# crate as a test-only module, the regression harness gains a `shot NAME
# WxH` step, and the scenes in scripts/scenes/ are played. Out, in
# $DW_WORK/out (default ${TMPDIR:-/tmp}/dogwatch-site-work/out):
#
#   NAME.json   each shot's cells: symbol, colours, bold and the rest
#   SCENE.txt   each scene's transcript, as the harness records it
#   manual.md   the manual as the game shows it, the games written in
#
# HOME, XDG_DATA_HOME, XDG_CONFIG_HOME, XDG_STATE_HOME and TMPDIR all point
# into the scratch folder before anything runs, so nothing reads or writes
# a player's own saves, records or settings. Cargo builds offline from the
# cache in CARGO_HOME (default ~/.cargo); set DW_ONLINE=1 to let it fetch.
#
# Then scripts/screens.py turns the frames into HTML, and
# scripts/refresh-from-game.sh takes the manual.

set -eu

prog=$(basename "$0")
site=$(cd "$(dirname "$0")/.." && pwd)

case "${1:-}" in
-h | --help)
	sed -n '2,27p' "$0" | sed 's/^# \{0,1\}//'
	exit 0
	;;
'')
	echo "usage: $prog REF [GAME_REPO]" >&2
	exit 2
	;;
esac

ref=$1
game=${2:-$site/../dev}
work=${DW_WORK:-${TMPDIR:-/tmp}/dogwatch-site-work}
case "$(basename "$work")" in
*dogwatch-site*) ;;
*)
	echo "$prog: DW_WORK must name a folder with 'dogwatch-site' in its name" >&2
	exit 2
	;;
esac

if ! git -C "$game" rev-parse --verify --quiet "$ref^{commit}" >/dev/null; then
	echo "$prog: $ref: no such branch or tag in $game" >&2
	exit 1
fi

real_home=$HOME
rm -rf "$work/src" "$work/out" "$work/home" "$work/tmp"
mkdir -p "$work/src" "$work/out" "$work/home/data" "$work/home/config" "$work/home/state" "$work/tmp"
git -C "$game" archive "$ref" | tar -x -C "$work/src"
echo "$prog: $ref is $(git -C "$game" rev-parse --short "$ref^{commit}")" >&2

tui=$work/src/crates/tui/src
cp "$site/scripts/dump.rs" "$tui/dump.rs"
printf '\n#[cfg(test)]\nmod dump;\n' >>"$tui/main.rs"
python3 - "$tui/scenarios.rs" <<'EOF'
import sys
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
anchor = '            "screen" => {\n'
arm = '''            "shot" => {
                let (name, size) = rest.split_once(' ').ok_or_else(|| bad("shot NAME WxH"))?;
                let (w, h) = size_named(size).ok_or_else(|| bad("not a size"))?;
                crate::dump::shot(&app, name, w, h);
            }
'''
if s.count(anchor) != 1:
    sys.exit("game-dump.sh: the harness has changed; find where `screen` is played")
open(p, "w", encoding="utf-8").write(s.replace(anchor, arm + anchor))
EOF

offline=--offline
[ "${DW_ONLINE:-}" = 1 ] && offline=
cd "$work/src"
env HOME="$work/home" \
	XDG_DATA_HOME="$work/home/data" \
	XDG_CONFIG_HOME="$work/home/config" \
	XDG_STATE_HOME="$work/home/state" \
	TMPDIR="$work/tmp" \
	CARGO_HOME="${CARGO_HOME:-$real_home/.cargo}" \
	RUSTUP_HOME="${RUSTUP_HOME:-$real_home/.rustup}" \
	CARGO_TARGET_DIR="${DW_TARGET:-$work/target}" \
	DW_SCENES="$site/scripts/scenes" \
	DW_OUT="$work/out" \
	cargo test $offline -q -p tui dump::site_dump -- --exact >&2
echo "$work/out"
