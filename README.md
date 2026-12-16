# DOG WATCH

*The smoking lamp is lit. Peg out by eight bells.*

[![The Dog Watch title screen: DOG WATCH in block letters, and the mess table with two cards fanned, a cribbage board, Luna the cat in her purple collar and a mug, in deep purple](assets/social.png)](https://dog-watch.net)

*The game's own title screen, as the website shows it.*

*Out of uniform:* Dog Watch is a card game for your terminal: cribbage against a computer player, by the house rules a wartime submarine's wardroom played, and twenty-six games of patience in David Parlett's families. It runs on Linux, macOS and Windows, in any terminal of 80 by 24 or more, over SSH too. The keyboard does everything, and the mouse is optional. Every deal is shuffled with ChaCha20 and has a number you can share and play again. It is the companion to [Ghost Boat](https://ghost-boat.com): the card games the boat's crew play in the dog watches of a long, quiet patrol.

This repository is the website, [dog-watch.net](https://dog-watch.net). Dog Watch is in play-testing; write to [command@ghost-boat.net](mailto:command@ghost-boat.net) for a build. Talk cards in #dog-watch on [the Ghost Boat Discord](https://discord.gg/xZev6bc79A).

## What is here

The site is built by GitHub Pages with Jekyll, with no theme: it draws its own console, in Dog Watch's Luna colours.

| Path | What it is |
|---|---|
| `index.html` | The home page: the mess deck's notice board |
| `manual.md`, `game-files.md`, `phone.md`, `modern-vs-wahoo-cribbage.md`, `licence.md` | Papers copied from the game by `scripts/refresh-from-game.sh` |
| `roadmap.md`, `accessibility.md`, `deals.md` | Papers written for players by hand |
| `_config.yml` | The tagline, in `description`, and the only copy of it: every page title, the home page and the link previews read it |
| `_data/tokens.json` | The shared palettes as design tokens, Luna first; the stylesheet takes its colours from them |
| `_data/screens.json` | Each of the game's screens on the site: which frame, the crop, its description and its caption |
| `_includes/screens/` | The screens as HTML text, written by `scripts/screens.py` |
| `assets/fonts/` | JetBrains Mono, served from the site, under the SIL Open Font License (`OFL.txt`); and Dog Watch Braille (`DogWatchBraille.woff2`), the braille block of DejaVu Sans narrowed to the 0.6 em cell, for the card art, under DejaVu's licence (`DejaVu-LICENSE.txt`) |
| `assets/social.png` | The link-preview picture, made by `scripts/social.sh` |
| `CNAME` | `dog-watch.net` |

### The scripts

| Script | What it does |
|---|---|
| `scripts/refresh-from-game.sh REF` | Brings the papers, screens and colours up to a branch or tag of the game (at `../dev`). Runs the next two. |
| `scripts/game-dump.sh REF` | Builds the game at `REF` in a scratch folder and plays the scenes in `scripts/scenes/` through its own regression harness, writing each screen's cells and the manual as the game shows it. `HOME` and the XDG folders point into the scratch folder, so no player's saves or settings are touched. |
| `scripts/screens.py` | Turns those cells into HTML text, coloured from the game's own 24-bit colours. |
| `scripts/comparison.py` | Makes the game's comparison of modern and Wahoo cribbage public: its status table, attributions, dates and links into the game's repository taken out. It stops, publishing nothing, if any are left. |
| `scripts/tokens.py` | Writes `_data/tokens.json` from Ghost OS's `crates/ui/palettes.ron`. |
| `scripts/social.sh` | Photographs the title art for `assets/social.png`, with a headless Chromium on 127.0.0.1. |
| `scripts/pngs.sh OUTDIR NAME...` | Photographs screens as PNG pictures in the site's own stylesheet, for the game's README, which cannot show the HTML screens: `scripts/pngs.sh ../dev/docs/screenshots crib-show klondike`. |
| `scripts/check.py` | Checks the built site offline: internal links and anchors, headings, landmarks, labels and alt text, and the stylesheet's contrast. |

`scripts/dump.rs` is the piece `game-dump.sh` adds to the scratch copy of the game; the game's own repository is never changed.

## Keeping the site in step

At each release of the game:

1. **Refresh.** `scripts/refresh-from-game.sh v0.4.0` (a tag or a branch). It copies the manual (with every game written in, as the game shows it), the guide to game files and the licence, cleaned of version numbers, dates and attributions; draws every screen again; and takes the palettes at the Ghost OS tag the game pins. It warns if the game's tagline and `_config.yml`'s differ.
2. **Look at every screen.** A change to the game's layout or a deal can move a moment. Adjust its scene in `scripts/scenes/`, then its description and caption in `_data/screens.json`, which must say what the screen shows.
3. **Move the roadmap on.** In `roadmap.md`, the lines under *On trials* fold into *In the game*; the next release's lines take their place, from the changelog's *Unreleased* section; *Coming next* follows the game's `docs/roadmap.md`. Short lines, no version numbers or dates.
4. **Check the hand-written papers** (`accessibility.md`, `deals.md`) and the home page against the game's manual, `docs/design/comparison.md` and Ghost OS's accessibility description (GO-ACC-001). They describe only what a release build does; only the roadmap looks ahead.
5. **Build and check.** `docker run --rm -v "$PWD":/srv/jekyll jekyll/jekyll:4.2.2 jekyll build`, then `scripts/check.py`, then `scripts/social.sh` if the title changed.
6. **The game's README pictures.** `scripts/pngs.sh ../dev/docs/screenshots crib-show klondike`, the two screens at the top of the home page, and commit them in the game.

To change the tagline, edit `description` in `_config.yml` (and the game's `TAGLINE` in `crates/tui/src/menu.rs`, which its title screen shows).

---

*Posted on the mess deck by the chief of the boat, by order of [RADM A. Giacalone](https://github.com/agiacalone), COMGHOSTFLT. Correspondence: [command@ghost-boat.net](mailto:command@ghost-boat.net). The kitty: [requisition@ghost-boat.net](mailto:requisition@ghost-boat.net).*
