---
title: Accessibility
summary: What Dog Watch does today for players with a disability, what does not work yet, and how to tell us.
---

# Accessibility

*What Dog Watch does today for players with a disability, what does not work yet, and how to tell us.*

Dog Watch is all text, and text can be read aloud. Card games have long had blind players, and the aim is a game every player can enjoy by eye or by ear. This page says plainly what the game does today. It claims conformance to no standard. The [manual](manual.html) has the details of every mode below, and in the game `F1` opens it.

## Keyboard only

- **The keyboard does everything.** Every action has a key, and every key is a shortcut for an order you can type at the order line in plain words: `7 to 3`, `waste to 4`, `discard 5h jc`, `play 7d`. `help` lists the orders at each table.
- **The mouse is optional.** It is a shortcut and never the only way, and Options turns it off.
- **The keys are named for what they do.** The arrows, `Enter`, `Space` and letters; no vim keys. The keys for the table on show are along the foot, and `M` lists every action with its key.

## Time and pace

- **Nothing is urgent.** The cards wait for an order, and nothing at a table asks for a quick reaction. `Space` pauses the clocks at the cribbage board; a patience has no pause, and its clocks hold by themselves after a minute with no key.
- **Lessons go at your pace.** When Solaine plays a hand for you to watch, she shows each move and waits for your `a`.
- **The point guides,** in Solaine's lessons, say what each card would score. They state facts and never choose for you. The drills show a wrong count a score at a time, in words, with the cards that make it.

## The screen-reader mode

`dogwatch --screen-reader` plays in plain lines of text under an `Order:` prompt. It never redraws the screen, so a screen reader reads each line once. Cards are said in words, "the seven of hearts", and every order is answered in words.

- `look` reads the whole table; `score`, `hand`, `count` and `time` read their parts.
- `again` says the last thing again; `log` says the last five lines, and `log 12` the last twelve.
- `help` reads the orders and the table's rules; `manual` reads the whole manual.
- `quit` keeps the game and stops, and Continue brings it back later.

It has been played with VoiceOver on a Mac.

## Speech

Press capital `S` (Shift and s) anywhere but a line you are typing, or give the order `speech on`, or turn on **Speech** in Options, or start with `--speak`, and the computer speaks the game in its own voice. `S` again, or `speech off`, turns it off; the game says which way it went and remembers it. It speaks the log's news as it comes, the answer to every order, and what is under the cursor whenever it moves, the most important words first. At a patience it says the card, where it is and what lies under it; at the board, the card, its place in your hand and what it would make the count.

- **The windows are read too.** The help, the manual and the whole log say their name and their keys as they open, then each paragraph once, whole, as it comes into view. In the log, `↑` and `↓` step through the entries and the voice reads each.
- Any key cuts the voice short, so arrowing quickly says only where you stop.
- `F2` or `Ctrl-R` says the last thing again, or the page again, from anywhere. `Ctrl-R` is for keyboards with no function keys.
- **Voice** in Options chooses who speaks, from the voices your computer has for English, each saying its own name as you step through them; `--voice NAME` names one when you start.
- The clocks wait while the voice speaks, up to ten seconds, so the game never runs ahead of the words.
- **Voice speed** and **Voice pitch** in Options, from -100 to +100.
- It is off unless you turn it on.

It uses the computer's own speech command: `spd-say` on Linux, from speech-dispatcher, and `say` on a Mac. Where there is none, the game says so once in the log and stays silent. The voice speaks on the computer the game runs on, so to hear it, play on your own computer, not over SSH.

## Colour, contrast and cards

- **Colour never works alone.** A suit is told by its glyph and its letter as well as its colour.
- **Monochrome.** `--mono`, or Colour mode in Options, uses no colour at all: only your terminal's own ink and ground, with bold, dim, reverse video and underline. The cursor is reverse video; a card you hold is reverse and underlined. If `NO_COLOR` is set, the game starts in mono.
- **ASCII cards.** `--ascii`, or Cards in Options, draws everything in printable ASCII, the suits as letters, black in capitals and red in small letters: `QS`, `7h`. Red and black differ even with no colour at all.
- **High contrast.** Two themes, **High Contrast Dark** and **High Contrast Light**, put every letter and line at 7 to 1 or more against its ground, the strictest of the web's standards (WCAG AAA). `T` chooses them, or the order `theme high contrast dark`.
- **43 palettes,** dark and light, chosen with `T`, and every one is measured. In each, text stands at 4.5 to 1 or more against its ground and faint text at 3 to 1, by [WCAG 2.2](https://www.w3.org/TR/WCAG22/), and the two card colours stay apart for players with each common kind of colour blindness. `dogwatch --readability` shows the figures.
- **256 colours** are enough, if your terminal has no 24-bit colour.
- **Text size is your terminal's.** Every screen fits 80 columns by 24 rows; a larger terminal shows more, never different, information.

## Sound and motion

- **Sound is never needed.** The only sound is the terminal's bell, and it only repeats what the screen and the log say.
- **Nothing flashes.** A card just played is lit for a moment, then plain.
- **Luna's remarks** never change the game, and `m` hushes her.

## What does not work today

- **Windows has no voice yet.** On Windows, `--speak` says once that it cannot speak. The screen-reader mode is the way to play by ear there, with your own screen reader such as NVDA; nobody has tried that yet.
- **The newest speech,** the windows read aloud and the choice of voice, has been tested only against a stand-in, not yet heard by a person.
- **The keys cannot be changed yet.**
- **Braille displays** have not been tried.
- **Over SSH,** speech plays on the computer the game runs on, not yours.

## This website

The site is text, in one monospaced face. Body text stands out from the dark ground by about 8.5 to 1. The game's screens are drawn as text, each with a written description, and the title art has a text label. A skip link leads past the header, and the site has not been tested with a screen reader.

## Tell us

If something stops you playing, or plays badly with your screen reader, magnifier or other aid, write to Records, [records@ghost-boat.net](mailto:records@ghost-boat.net). Say which aid and which terminal you use, your operating system, and what happened. Nobody is named in the credits without asking.
