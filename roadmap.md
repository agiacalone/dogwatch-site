---
title: The roadmap
summary: What comes next for Dog Watch, what play-testers have now, and what is already in the game.
---

# The roadmap

*What comes next, what is on trials now, and what is already in the game.*

Dog Watch is built in small steps, as Ghost Boat is. Each step that adds features is followed by one that adds none: it fixes, balances and tests what came before. The aim is a patience people still play in twenty years, held up by its play.

## Coming next

The plan as it stands. After each step that adds features comes a step of fixes and testing.

- **Dice games.** Liar's Dice first, a bluffing game of hidden cups; then Ship, Captain and Crew, the sailors' own; Yacht; craps; poker dice; and acey-deucey, the Navy's game of the board, with backgammon later. Every die is an exact, unbiased draw from the same cipher as the cards.
- **Bulls and Cows, the radio shack's way.** Break a four-figure code group by guesses sent in real radio procedure, in Morse if you like, every exchange kept in a radio log.
- **The laboratory of chance.** Watch any game again from its seed and its moves. Explore seeds. Look inside the shuffle, step by step, and deal a game by another program's generator to see the difference.
- **Pedro,** the first game of tricks, played four-handed in partnerships.
- **Cribbage puzzles,** after the drills: what to play on a count of 21, a drill of the day the same for every player, and drills at three and four hands.
- **More games.** Hearts, Spades, Euchre, Gin Rummy and Canasta, and Bridge last.
- **Saves you keep:** save a game under a name, list your saves, restore one, and export it as a small text file to archive or share.
- **Two players at the cribbage board,** each at their own terminal, and a game by email, on hold for activation.
- **Full accessibility before 1.0:** speech on Windows first, then keys you can change, play with a single switch, and Braille displays.
- **1.0.** From 1.0 a deal number is frozen: "Klondike, deal AZX2-H106-WRYK-N0WS-HG61-8B06-XQAJ-TD85-ADDA-A2F3-CJXT-1ZKX-70H0-4PC5" deals the same cards in every later release.
- **Later.** Board games the crew would have aboard, checkers, chess and dominoes, with chess against the engines chess players already use.

## On trials

The accessibility release is out to play-testers: everything under *In the game* below. Newest in it are speech turned on and off with `S` or an order, the help, the manual and the log read aloud, two high-contrast themes, and a choice of voice. It follows a step of fixes and testing, with no new features. Builds for Linux, macOS and Windows are in [#dog-watch](https://discord.gg/xZev6bc79A), Dog Watch's channel on the Ghost Boat Discord. The dice games come next.

## In the game

What Dog Watch does now.

### The tables

- **Cribbage against Solaine,** the featured game, by the Wahoo Rules: six cards each, to 61, in rubbers of three, a lurch worth two games. The deal, the crib, the play and the show, scored in full. Cribbage to 121 is on the menu too.
- **The lucky hands:** a 29 or a 28 is marked with its odds, and your records keep the deal.
- **The count at the show,** each hand's total at the end of its row and the count under the cards in players' words.
- **A board with pegs:** the score bars with the corner marked at 31 and each score coloured against par, and on a large screen the board itself, its streets ruled, front and back pegs leapfrogging: two straight tracks for a game to 61, and for a game to 121 a continuous track that winds as a modern board does.
- **Solaine trains.** Seven lessons, with point guides that show what each card and keep would score: the mess table's keys, a hand she plays both sides of while you watch, the crib, the play, the show, a whole game to 61, and the lucky hand.
- **Cribbage drills.** Count the hand and count the crib, hand after hand, until the count comes as automatically as it did to the wardroom's own players; and lay away, six cards and which two to throw, every choice ranked by its exact average. Your time and your best run of right answers are kept.
- **Twenty-six games of patience** in nine of David Parlett's families: Klondike, drawing one or three; Forty Thieves; Canfield, three at a time and one at a time; Yukon and Russian Solitaire; FreeCell, with Microsoft's 32,000 classic deals as an option, and Baker's Game; Fortress and Chessboard; Beleaguered Castle and Streets and Alleys; La Belle Lucie; Spider in four suits, two and one, and Spiderette; Amazons and its harder way; Golf, Pyramid, TriPeaks and Carpet; Calculation; and Montana.
- **Each patience is one file,** every rule a field: copy one, change it, and your own game joins the table.
- **Every game's odds** from Dog Watch's own solver, with every card known, checked against the published figures, beside your own record.
- **Undo and redo** at every table, and **`N` deals a new game** anywhere, asking first when it would give up a game in progress. A stuck deal is told.
- **Hints that tell the truth.** `H` asks the deal's own solver, with every card known: where the deal can still be won, a move from a winning line; where it cannot, that no line wins, and how many undos reach one that does; and where it cannot tell in time, that it cannot tell. A hint is free and never counts as a loss.
- **Iron mode,** as Ghost Boat's: the game as it is played for real. Fresh deals only, no undo, no hints and no odds in CARDS, and records of its own.

### The deals

- Every deal is shuffled by ChaCha20, the cipher, with exactly uniform draws, and the game says so where you look.
- A fresh deal's seed comes from the operating system: 256 bits, the cipher's whole key, with room for every order of a pack; three keys for two packs.
- Every deal is named by its seed, written like a serial code with a check that refuses a mistyped character, to share and play again.
- **The day's deal,** with no server: the same deal for every player in the world on the same day, at each patience, made from the date by SHA-256, so anyone can check it with `sha256sum`. Won on its day, it adds to a run of days in your records.
- **Winnable deals,** an option: each deal the game picks is proved winnable by the solver before it is dealt, at the twenty games where a proof is quick; the deals it gives stay equally likely among themselves.

### The console

- The screen in windows, as Ghost Boat's console: the table, CARDS in text, and the LOG. The cards are sized to fit each table and window, larger as the screen grows, and every screen is tested from 80 by 24 up.
- CARDS says what you can know without peeking: the cards unseen, the plays open, the odds an unseen card plays. Its piles go down in columns, as the table draws them, or across, as you like.
- The order line: every action as a typed order, and a key for each.
- Ghost Boat's keys, its key bar and its action menu. `Space` pauses the cribbage board; a patience has no pause, and its clocks hold by themselves when you step away.
- The mouse, as in Windows Solitaire: click, drag and drop, double-click a card home, right-click to put back or send all up; at the board, a click deals. It can be turned off.
- A title screen and menu, Options, and the palettes all our games share. On a large screen a mess-deck poster hangs beside the menu, in the theme's colours; add your own as a file.
- **ASCII cards and monochrome,** for any terminal: `--ascii`, `--mono`, and `NO_COLOR` honoured.
- **High contrast:** two themes with every letter and line at 7 to 1 or more against its ground, and every palette measured for contrast and for colour-blind players.
- Help at every table, and the manual in the game.
- The boat's clock and the ship's bell, on the half hour, and your own time beside it.
- **Both Lunas in their own characters,** the cat deadpan and the dog eager, and Solaine too, their lines a data file you can rewrite.
- **One game of each kind kept:** a game of cribbage and a game of patience in progress at once, each set aside as you left it while you play the other, and Continue lists both.
- Saves of a game in progress, and your records at every game, in open formats: a spreadsheet, a page to print, a Gemini page, and your own log entries in a Markdown logbook.
- **Play by ear:** the screen-reader mode, and the computer's own voice in the full screen, in the voice you choose. `S` turns it on and off, and the help, the manual and the log are read aloud as you scroll them.
