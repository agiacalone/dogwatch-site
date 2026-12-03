---
title: The roadmap
summary: What comes next for Dog Watch, what play-testers have now, and what is already in the game.
---

# The roadmap

*What comes next, what is on trials now, and what is already in the game.*

Dog Watch is built in small steps, as Ghost Boat is. Each step that adds features is followed by one that adds none: it fixes, balances and tests what came before. The aim is a patience people still play in twenty years, held up by its play.

## Coming next

The plan as it stands. After each step that adds features comes a step of fixes and testing.

- **Finishing the step on trials.** Redo beside undo, at every table. Every game's odds from Dog Watch's own solver, checked first against the published figures, so every game shows Solvable. Cards sized to fit each table better. The help, the manual and the records pages name the cipher that dealt each deal.
- **Hints that tell the truth.** A hint from the solver says whether the deal can still be won from where you are, and a move that keeps it winnable.
- **Winnable deals, proved.** A choice to deal only deals the solver has proved can be won.
- **The day's deal, with no server.** Every player gets the same deal each day, made from the date, offline, and anyone can check how.
- **The laboratory of chance.** Watch any game again from its seed and its moves. Explore seeds. Look inside the shuffle, step by step, and deal a game by another program's generator to see the difference.
- **Dice games.** Liar's Dice first, a bluffing game of hidden cups; then Ship, Captain and Crew, the sailors' own; Yacht; craps; poker dice; and backgammon. Every die is an exact, unbiased draw from the same cipher as the cards.
- **Iron mode,** as Ghost Boat's: the game for real, with no point guides and records of its own.
- **More games.** La Belle Lucie and Montana. More of the crew at the cribbage board. Hearts, Spades, Gin Rummy, Euchre and Canasta, and Bridge last.
- **Two players at the cribbage board,** each at their own terminal, and a game by email, on hold for activation.
- **Full accessibility before 1.0,** Windows speech first.
- **1.0.** From 1.0 a deal number is frozen: "Klondike, deal 1cec-f10e-fcc4-ee6f" deals the same cards in every later release.
- **Later.** Board games the crew would have aboard, acey-deucey, checkers, chess and dominoes, with chess against the engines chess players already use.

## On trials

The next release is with play-testers now, and their reports shape it. It brings:

- **Solaine teaches.** Six lessons: the mess table's keys, a hand she plays both sides of while you watch, the crib, the play, the show, and a whole game to 121. She shows each move and waits for your `a`.
- **The count at the show.** Each hand's total at the end of its row, and the count under the cards in players' words.
- **Point guides** for new players, in the play, at the discard and at the show. Facts, never advice; Options turns them off.
- **Eight more games of patience:** Canfield, three at a time and one at a time, Forty Thieves, Yukon, Spider in four suits, two and one, Golf, Calculation, Pyramid and TriPeaks.
- **The patiences by family,** as David Parlett groups them.
- **A variant is a copied file:** every rule a field, and a guide to making your own.
- **Solvable:** a solver's figure says it is one, with every card known; a floor says it is our automatic player's.
- **Play by ear:** listening orders in the screen-reader mode, and the computer's own voice in the full screen, saying the news and the card under the cursor. `F2` or `Ctrl-R` says it again.
- **ASCII cards and monochrome,** for any terminal: `--ascii`, `--mono`, and `NO_COLOR` honoured.
- **Records in open formats:** a spreadsheet, a page to print, and a Gemini page. Your own log entries, kept in a Markdown logbook.
- **Your own time** beside the boat's clock.
- **Both Lunas in their own characters,** the cat deadpan and the dog eager, and their lines as a data file you can rewrite.
- **`N` deals a new game** at every table, the cribbage board included.

## In the game

What Dog Watch already does, from the first play-test release on.

### The tables

- **Cribbage against Solaine,** the featured game: the deal, the crib, the play and the show, scored in full, on a board with pegs.
- **Klondike,** drawing one or three. **FreeCell,** with Microsoft's 32,000 classic deals as an option. **Amazons,** in a corner of the screen, and its harder way with two passes.
- **Each patience is one file,** and your own games load from your own folder.
- **Each game introduces itself,** with its rules in help, and its odds beside your record.
- A stuck deal is told.

### The deals

- Every deal is shuffled by ChaCha20, the cipher, with exactly uniform draws.
- A fresh deal's seed comes from the operating system, and every deal is named by its number in the header, to play again.

### The console

- The screen in windows, as Ghost Boat's console: the table, CARDS in text, and the LOG.
- CARDS says what you can know without peeking: the cards unseen, the plays open, the odds an unseen card plays.
- The order line: every action as a typed order, and a key for each.
- Ghost Boat's keys, its key bar and its action menu. `Space` pauses at every table.
- A title screen and menu, Options, and the palettes all our games share.
- The mouse, as a shortcut, and it can be turned off.
- Help at every table, and the manual in the game.
- The boat's clock and the ship's bell, on the half hour.
- Luna the cat at the table, and Luna the dog when you fetch her.
- Saves of a game in progress, and your records at every game.
- The screen-reader mode.
