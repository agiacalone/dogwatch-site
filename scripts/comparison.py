#!/usr/bin/env python3
"""comparison.py: the game's docs/modern-vs-wahoo-cribbage.md, made public.

Reads the paper on standard input and writes it for the site: the
document's own table of status and dates taken out, the project's
attributions and dates removed, and its links to papers that are not on
the site (the design notes, the mathematics, the survey's record) turned
into plain words. refresh-from-game.sh runs it before its usual cleaning.

Each change names the words it replaces. If the game's paper has
changed so that one no longer applies, or if anything private is left
(a name, a date of ours, a path into the repository), it stops with an
error rather than publish it: then update the changes below.
"""

import re
import sys

STANDFIRST = (
    "*How the cribbage clubs play today differs from the game USS Wahoo's "
    "wardroom played in 1943, and where Dog Watch plays each.*"
)

# (old, new): each old must be found, at least once.
CHANGES = [
    ("This document ties Dog Watch", "This page ties Dog Watch"),
    ("the project's Wahoo Rules:", "Dog Watch's Wahoo Rules:"),
    ("a house rule of the project", "a house rule of Dog Watch's"),
    ("A house rule of the project", "A house rule of Dog Watch's"),
    (
        "Dog Watch proves them by counting (`docs/math/wahoo-hands.md`).",
        "Dog Watch proves them by counting every hand.",
    ),
    (
        "The full sourcing is in the Wahoo Rules spec, "
        "[`docs/design/wahoo-rules.md`](design/wahoo-rules.md). "
        'The section "The four real differences" above could also supply '
        'short in-game notes, such as "Why 61" and "Lurch, not skunk"; '
        "the game has none yet.",
        "The [manual's cribbage](manual.html#cribbage) tells the wardroom's "
        "story: the 29 of 18 March 1943, and the games the crew played "
        "three- and four-handed.",
    ),
    (
        "Anthony's simulation (the project's cribbage scripts, extended to "
        "whole games at 61 and 121; 40,000 games at each length, seed 1943)",
        "A simulation (a scorer and simple simulated players, whole games "
        "at 61 and 121; 40,000 games at each length, seed 1943)",
    ),
    (
        "(`dogwatch --survey`, `docs/math/survey.md`)",
        "(`dogwatch --survey`)",
    ),
    (
        "- The simulation: the project's cribbage scripts (a scorer and "
        "simulated players), extended to whole games at 61 and 121, 40,000 "
        "games each, seed 1943. The scripts for single hands and sittings "
        "are in [`docs/math/wahoo-scripts`](math/wahoo-scripts/README.md); "
        "the whole-game extension is not yet in the repository.",
        "- The simulation: a scorer and simple simulated players, whole "
        "games at 61 and 121, 40,000 games each, seed 1943.",
    ),
    (
        "- Dog Watch's survey: `dogwatch --survey 2000` on verse, 2026-12-13 "
        "([`docs/math/survey.md`](math/survey.md), section 7).",
        "- Dog Watch's survey: `dogwatch --survey 2000`, 2,000 games of "
        "each kind.",
    ),
]

# Lines dropped whole: the list of the project's own papers.
DROP = [r"^- The project's documents: .*\n"]

# Nothing of these may reach the site.
PRIVATE = [
    r"Anthony",
    r"\bverse\b",
    r"\b20[2-9]\d-\d\d-\d\d\b",
    r"docs/",
    r"\]\([^)]*\.md\b",
    r"the project",
    r"\bDraft\b",
    r"branch `",
]


def fail(why):
    sys.exit(f"comparison.py: {why}")


def main():
    s = sys.stdin.read()

    # The paper's own table of fields (Document, Status, Companions).
    s, n = re.subn(
        r"\n\| Field \| Value \|\n(?:\|.*\|\n)+",
        "\n" + STANDFIRST + "\n",
        s,
        count=1,
    )
    if n != 1:
        fail("the table of fields under the title was not found")

    for old, new in CHANGES:
        if old not in s:
            fail(f"not found, so not changed: {old[:70]!r}")
        s = s.replace(old, new)

    for pattern in DROP:
        s, n = re.subn(pattern, "", s, flags=re.M)
        if n == 0:
            fail(f"no line to drop: {pattern!r}")

    for pattern in PRIVATE:
        m = re.search(pattern, s)
        if m:
            line = s[: m.start()].count("\n") + 1
            fail(f"line {line} still holds {m.group(0)!r}; add a change for it")

    sys.stdout.write(s)


if __name__ == "__main__":
    main()
