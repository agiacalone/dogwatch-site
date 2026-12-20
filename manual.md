---
title: "The manual"
summary: "Every key, order and table in Dog Watch, and every game with its rules and odds."
---

# Dog Watch

Dog Watch is the crew's card games aboard a ghost boat: cribbage, the Navy's favourite, against Solaine, the chief of the boat, and games of patience for a quiet corner of the mess table. It runs in a terminal beside your work, waits when you are elsewhere, and shows its workings: every deal's seed, every game's odds, and the cards you have not yet seen.

This manual is in the game: `?` at any table opens that table's help, and `h` there opens this. The same text is `docs/manual.md` in the source.

## Starting

`dogwatch` opens the menu. A game you left is kept, one of cribbage and one of patience, and Continue takes you back to them.

- `--screen-reader` plays in plain lines of text, for a screen reader (see "The screen-reader mode").
- `--speak` turns speech on, as the Options page and `S` do, and `--voice NAME` chooses who speaks, as `--voice Samantha` (see "Speech").
- `--ascii` draws the cards and the screen in plain ASCII, and `--mono` uses no colour, for this run (see "Cards and colour"). `--cards unicode` or `--cards ascii`, and `--colour full`, `--colour 256` or `--colour mono`, name either one.
- `--mobile` lays the game out for a phone's screen at any width, for this run (see "On a phone").
- `--game NAME` sits you down at a game straight away: `--game freecell`. `--game wahoo` is Wahoo's Cribbage and `--game cribbage` is Cribbage to 121.
- `--seed SEED` deals that seed: a number, or a seed's name as the order `seed` shows it.
- `--data DIR` reads the built-in games from another folder.
- `--survey` plays thousands of games headless and prints the figures: cribbage's, and how often each patience comes out for Dog Watch's careful hand and its automatic player (the odds each game states come from the solver, `--solve`).
- `--strength DEALS SAMPLES` measures how many points a hand Solaine gives away at cribbage: her discards against the exact best, and her play against a player who looks ahead, weighing SAMPLES hands you might hold for each card (1,000 deals and 200 samples unless given).
- `--win-rates PAIRS SAMPLES` plays whole games of cribbage, Solaine against each of seven reference players: a naive one, players that each differ from her in one way, one with exact discards and look-ahead play, and herself as she played up to 0.4.0. Each deal is played twice with the seats swapped, so both sides hold the same cards. It prints how often she wins, with its standard error and as an Elo difference, and how often her end game changes her choice near 121 (1,000 pairs and 100 samples unless given). A third word plays only the players whose names hold it: `--win-rates 2000 100 0.4.0` plays her against herself as she played up to 0.4.0. The exact discard is slow: a long run takes hours.
- `--readability` measures how readable the screen and the cards are in every theme: each colour's contrast against its ground by [WCAG 2.2](https://www.w3.org/TR/WCAG22/) (4.5:1 for text, 3:1 for hints and the parts of a card), whether the two card colours stay apart for players with each common kind of colour blindness, and how far apart the suits' braille pips are. `--readability NAME` gives one theme's every figure: `--readability "the dog watches"`.
- `--solve NAME` finds how many deals of a patience can be won with every card known, by the game's own rules, and prints the share, with the deals won, lost and unknown: `--solve klondike`. `--solve all` does every patience, your own games too. `--from K` starts at deal K and `--deals N` solves N deals (deals 1 to 10,000 unless given). `--limit M` sets how many positions it may search in one deal before it calls the deal unknown (1,000,000 unless given). `--microsoft` takes FreeCell's classic deals, Microsoft's 1 to 32,000. A long run takes time and memory.
- `--help` (or `-h`) lists every flag, a line each, and stops.

## The menu

The menu opens first, and `Esc` or `q` at any table brings it back, your game kept.

On a large enough window (about 120 by 40), a mess-deck notice hangs beside the list: one of the posters from `data/posters`, a new one each time the game starts, in the colours you wear. It hangs only where it fits whole, and not in the ASCII card style or in monochrome. With speech on, the menu reads it out as it opens. To pin up your own, see "Your own posters".

- **Continue** goes back to the game in progress. With two games in progress, one of cribbage and one of patience, it opens a page of them, the last played first; choose one to carry on with it.
- **Wahoo's Cribbage**, the featured game, sits you down at the board by the boat's house rules: to 61, in rubbers of three (see "Cribbage").
- **Cribbage to 121** sits you down at the board as most clubs play cribbage today: to 121, each game alone.
- **Cribbage for three** sits you down with two of the crew, each playing alone: to 61, a single game (see "Cribbage for three").
- **Cribbage for four** sits you down with Solaine as your partner, against Maren and Oskar: to 121, a single game (see "Cribbage for four").
- **Lowball cribbage** turns the game on its head: every point counts against whoever makes it, and the first to 61 loses (see "Lowball cribbage").
- **Patience** lists every patience by its family, after David Parlett's grouping of the patiences (packers, builders, spiders, planners and the rest), with a line on what makes each family; beside the list, the game chosen: its description, its family, odds, your record and its rules. Your own games join their family, or stand under YOUR OWN if they name none.
- **Trainer** holds Solaine's lessons and the drills (see "The trainer's drills"). In the lessons Solaine, the chief of the boat, teaches the mess table and cribbage a step at a time, as she teaches the trainer's first lessons in Ghost Boat. Each lesson says what to do and how, in the log and at the foot of the screen; when you have done it, she has her word and the next step comes up. Another game ends a lesson; take it again from here at any time. A lesson finished is marked done on the Trainer page and counted in your records; finish them all and Solaine signs you off for the mess table. In the second, you only watch: Solaine plays both hands of one deal and calls it as she goes. She goes a step at a time and waits for you: before she plays your hand she shows her choice (the two she throws to the crib light up; the cursor moves to the card) and says it; when she plays her own card it stays lit; and each count of the show comes on its own. Press `a` (acknowledge, as in Ghost Boat; Enter does the same) to go on. Space pauses; the log, help and the themes work as ever. In the third, once you lay your two in her crib, Solaine says how your keep compares with hers, by the point guides' figures, and what your two give her crib. In the fifth, the show, you watch again: Solaine plays two hands and counts every hand and crib aloud, a score at a time, lighting the cards that make each score, and you press `a` for each. In the seventh, Solaine deals you the lucky hand and tells its story. The point guides are always on in a lesson.
- **Records** shows your record at every game.
- **Options** sets the colours, the cards' style and the colour mode, who keeps you company at the table, whether she speaks, and the mouse.
- **Quit** leaves; the game in progress is kept for next time.

The menu's keys are Ghost Boat's: `↑` and `↓` choose, round from the last entry to the first and back, and `Enter`, `Space` or `→` picks. `Esc` or `q` goes back a page, and on the main menu `q` quits. On Options, `←` and `→` change the setting chosen, and on Colours they step through the palettes. In the list of palettes, `↑` and `↓` show each in turn, round from the last to the first, `PgUp` and `PgDn` jump a group, `Enter` keeps the palette shown and `Esc` puts back the one you had. From any page, `?` or `F1` opens this manual and `T` the palettes. A click chooses an entry and a second click picks it. The clocks stop while the menu is open.

## Keys, orders and the mouse

Everything can be done three ways: by keys, by typed orders, and by the mouse. Each is complete in itself; the mouse is a shortcut, never the only way.

### At a patience

- The arrows move the cursor; the number keys jump to a column. Where the foundations fill the top row (Amazons, Calculation, Canfield), the reserve, the stock and the waste sit at its right end. In orders, Canfield's reserve is `reserve` (`reserve to 2`, `reserve up`).
- At Pyramid, TriPeaks and Carpet the cards lie in a layout, each row over the one above: a card is free when no card lies over it. At Carpet no card lies over another, so every card is free, and a gap in the carpet takes any card from the waste. The arrows move among the free cards, Carpet's gaps, and the stock, the waste and home, as they are drawn; the number keys jump to the free cards, counted from the left. In orders, a place is its number, row by row from the top: `22 to 27`, `25 up`; `look` reads the numbers out.
- At La Belle Lucie the eighteen piles are drawn as fans, the cards of each overlapping left to right with the top card whole, and as many fans to a row as the screen holds. A fan is its number, as a column is (`7 to 3`, `fan 7`). `d` gathers the cards still on the table, shuffles them and deals them again in fans of three, twice a deal. After the second redeal the merci is yours, once: `merci 7c` draws that card out from under the cards on it and puts it on top of its fan.
- At Montana the pack lies in four rows of thirteen places, the aces taken away to leave four gaps. A gap takes the card one higher, in the same suit, than the card on its left; a gap at a row's left end takes any two; a gap after a king takes nothing. `Enter` on a card moves it to the gap it fits, and `Enter` on a gap brings the card that fits it. In orders a card is its name (`5h`), a gap its count in reading order (`gap 2`), and a place its number (`2c to 27`). `d` gathers every card not yet in its row's run from the two, shuffles them and deals them back with a gap after each run, twice a deal. There is no home: the deal is won when every row runs two to king in one suit.
- `Enter` picks cards up and puts them down, as Ghost Boat's `Enter` acts on what is chosen; `Esc` puts them back.
- `d` draws from the stock; at Amazons and Spider, deals a row; at Golf and TriPeaks, turns a card onto the heap; at Pyramid, turns the stock's face-up top onto the waste. At Calculation it turns one card, which must be placed before the next.
- `f` sends the card under the cursor up to its foundation (at Spider, a whole suit; at Golf and TriPeaks, onto the heap; at Pyramid, a king alone); `a` sends up every card that can go. At Chessboard the first card you send home, whatever its rank, sets the start of all four foundations; `a` sends nothing up until you have chosen, and `u` takes the first card back and the choice is free again. At Pyramid, `Enter` on a free card and `Enter` on its partner take the two away.
- `F` finishes a deal once all that is left is sending cards home: every card in sight, none face down, and the stock empty, or turned one card at a time with no limit on passes, where the order of its cards cannot change the end. The board says so once, "Every card can go home now: F finishes the deal.", and the key bar shows `F` while it can. `F` then turns the stock and sends every card home for you, each step a move that `u` can take back. The orders `finish` and `solve` do the same. The board never offers it on a card you have not seen, so it gives nothing away.
- `H` (Shift-h) asks the solver for a hint: what it knows of the deal as it stands, with every card known, the face-down cards and the stock's order too, and at La Belle Lucie and Montana how each redeal will fall. Where the deal can still be won, it names a move from a line that wins ("This deal can still be won, every card known: try 9♣ and 2 more from column 7 to column 3."), picks those cards up and puts the cursor where they go, so `Enter` makes the move and `Esc` puts them back. Where no line wins from here, it looks back through your moves and says how many `u` presses reach a position that could still be won, or that the deal could never be won. Where the solver cannot settle the deal within a million positions, it says so plainly; at Spider, Spiderette, Forty Thieves and Calculation that is the usual answer. The search takes under a second, or a few seconds when it looks back; "Working it out…" shows while it runs, and any key stops it. Asked again before you move, the same hint comes at once. The order `hint` does the same. A hint is free: it never counts as a loss or ends a streak. Your records count the hints you take, and a deal won after a hint counts as won but sets no best time or fewest moves. Iron gives no hints.
- `u` takes a move back. `U` (Shift-u) makes it again: the moves you took back come again in order, the last taken back first, until you make a new move, which clears them. A move made again counts as a move, as it did the first time, and leaves your count of undos as it was. The key bar shows `u/U undo/redo` where it fits on one row; at 80 columns with a stock it has room only for `u undo`, and `M` and `?` list both.
- `v` turns how CARDS writes the piles: down, each pile a column under the home row as the table draws them, where it fits the window; or across, a line a pile. Down is the default. Options keeps the choice too, as "CARDS piles".
- `N` (Shift-n) deals a new game, from a fresh seed; the Shift keeps a stray key from throwing a deal away. The order `next` deals the next numbered deal, and `deal 45` a deal by its number. Part way through a deal, each asks first (see "One game of each kind"). `g` goes to the next game.
- `l` opens the whole log, as at Ghost Boat's console; the arrows scroll it, and `l` or `Esc` closes it. The clocks wait while it is open.
- `Space` pauses the clocks at the cribbage board, as in Ghost Boat, and again carries on; any play carries on too. A patience has no pause, since nobody waits on you: its clocks hold by themselves after a minute with no key or click, so time away past that minute does not count. `m` hushes Luna.
- `S` (Shift-s) turns the computer's voice on and off, from anywhere (see "Speech"). Small `s` does nothing.
- `T` opens the themes over the table, as in Ghost Boat: the arrows show each palette on the table as you choose it, `Enter` (or a click, or its number) keeps it, and `Esc` puts the colours back. The clocks wait while it is open. Options, Colours, has the same list.
- `M` lists every action at the table with its key, as Ghost Boat's `M` does; `Enter`, a row's number or a click does it.
- `?` opens the help, and `h` there the whole manual; `Esc`, `q` or `?` closes it, and `M` closes it and lists every action. `F1` opens the manual at once. At the table, `Esc` or `q` opens the menu.

The keys for the table on show are along the foot, as on Ghost Boat's console; a click on one presses it.

### One game of each kind

Dog Watch keeps one game of each kind in progress: one of cribbage and one of patience. Choosing a game of the other kind sets the one you were playing aside. It is not counted as lost, its clock stops, and it waits, as you left it, for you to come back: choose it from the menu, or from Continue. It is kept on disk too, so it is there the next time you start.

Starting a new game of the same kind gives up the one in progress, and that counts as a loss. So it asks first, and says what would be given up: `N`, the orders `next`, `deal 45` and `today`, `g`, and choosing another game of that kind from the menu. The same again goes on; anything else keeps the game. A game not yet played, or already won or over, is replaced without a question. A lesson is never kept, and leaving one counts for nothing; a lesson or a drill sets your game aside, as another kind of game does.

### At the cribbage board

- Left and right move the cursor along your hand.
- `Enter`, or `1` to `6`, chooses a card for the crib or plays it; `c` lays the two chosen in the crib, and `Esc` takes them back.
- `n` deals the next hand, and after a game the next game: of the rubber, or a new one. `N` (Shift-n) starts a new game from a fresh seed. With a game under way, or a rubber not yet decided, it asks first: a second `N` gives them up, the game counted as a loss, and any other key plays on.
- There is no taking back a card at the board, so `u` and `U` (and the orders `undo` and `redo`) say so and change nothing.
- `g`, `l`, `Space`, `M`, `m`, `S`, `T`, `?`, `F1`, `Esc` and `q` as at a patience.

### Orders

`:` opens the order line at the foot of the screen (at a table `Enter` acts on the cards, as Ghost Boat's acts on what is chosen); `↑` brings back an order given before. An order refused says why.

- At a patience: `7 to 3`, `waste to 4`, `cell 1 to 4`, `3 up`, `3 to foundation 2`, `up`, `all up`, `finish`, `hint`, `draw`, `undo`, `redo`; at Pyramid, `22 to 27` (a pair), `waste to 23` and `stock to waste`; at La Belle Lucie, `gather` (or `d`) and `merci 7c`; at Montana, `5h`, `gap 2`, `2c to 27` and `gather`. `redeal` still deals a new game, at every table.
- At the board: `discard 5h jc` or `crib 1 4`, `play 7d` (or just `7d`, or `3` for your third card), `go`.
- A card is its rank and suit: `a`, `2` to `10` or `t`, `j`, `q`, `k`, then `c`, `d`, `h` or `s`.
- At any table: `deal`, `deal 42` (a deal by its number or seed), `today` (at a patience, the day's deal; see "Deals and seeds"), `seed`, `game klondike`, `records`, `theme gold key`, `fetch the dog`, `fetch the cat`, `pause`, `hush`, `help`.
- In FreeCell: `deals microsoft` and `deals strong` (see "Deals and seeds").

### The mouse

- In the menu, a click chooses an entry so its description shows, and a second click picks it; the wheel scrolls.
- At a patience, the mouse works as in Windows Solitaire:
  - A click picks cards up and a second click puts them down, as `Enter` does.
  - Or drag them: press on the cards, move to where they go, and let go. The cursor follows the drag to show where they would land. Let go on no place and they are put back.
  - A double-click makes the obvious move. Home comes first, as `f`. If the card cannot go home, it goes where it plainly fits: a move that turns a card or clears a pile, or a card from the waste, a cell or the reserve onto a pile, first; then another pile with cards; then an empty pile; then a free cell. Where it fits more than one place alike, the leftmost wins. At Pyramid it pairs the card with a partner. A card with no move stays, and the board says why.
  - A click on the stock draws, except at Pyramid, where the stock's top card is picked up like any other.
  - A right click puts back the cards you hold; with none held, it sends up every card that can go, as `a` does.
- At the board, a click on a card in your hand chooses it for the crib or plays it. A click on the middle pane does what the board waits on: it lays the two chosen in the crib, hurries Solaine and the count, and once the hands are counted deals the next hand. A new game still takes `N`.
- Anywhere else, a right click is `Esc`.

While the game has the mouse, a drag does not select text; hold `Shift` as you drag (`Option` in many Mac terminals), or turn the mouse off in Options.

## Cribbage

You play against Solaine, the chief of the boat, or one of the crew in her place (see "The crew at the board", below). The menu offers five games of cribbage. Wahoo's Cribbage, the featured game, is played by the boat's house rules, the Wahoo Rules: to 61, in rubbers of three, as USS Wahoo's wardroom played in 1943. Cribbage to 121 is the game as most clubs play it today, each game alone. Cribbage for three seats two of the crew with you, and Cribbage for four seats you with Solaine as partners; Lowball cribbage turns the game on its head (all three below). Each game keeps its own record. She thinks for a moment before each card; any key hurries her. She keeps the four worth most on average and plays the card that scores most now, as an average player does, until either of you is near the end, within 15 points of 61 or 30 of 121: from there she plays the score, choosing whatever is likeliest to win the game this hand. `--strength` and `--win-rates` measure how well she plays, and `--crew-rates` measures the crew against her.

- Each of you is dealt six and lays two in the dealer's crib. The cut is turned; a jack cut is heels, two for the dealer.
- In the play you lay cards in turn, the count never past 31. Fifteen or 31 scores two, a pair two, three alike six, four alike twelve, a run one a card.
- When neither can play, the last to play takes one for the go and the count starts again; the last card of all takes one, unless it made 31.
- When a count ends, at 31 or on a go, its cards stay on the table, the count beside them, until you press a key or tap the board. Then the count starts again from nothing. The last card of the play stays too, so you see it, and the show comes after the key.
- While Solaine is thinking, or a count or the show is being said, Enter or a tap only hurries it: her card, and the end of a game, stay on show until the next key. After a game is over, Continue deals the next one, of the rubber or a new rubber, as `n` would.
- In the show each hand counts with the cut: fifteens two each, pairs two, runs one a card, a flush four (five with the cut), and nobs, the jack of the cut's suit, one. The dealer's crib counts last, its flush only with all five.
- At Wahoo's Cribbage the first to 61 wins, once around the board. A loser short of the corner, 31, is lurched, and a lurch counts as two games.
- At Wahoo's Cribbage the first to win two games takes the rubber, so a lurch takes it alone. Options can make its games single instead. The title shows the rubber's games once one is won, and the log says the rubber's score after each game. `n`, or the order `deal`, after a game deals the rubber's next game, or a new rubber once one is decided.
- At Cribbage to 121 the first to 121 wins, twice around the board. A loser short of 91 is skunked, and one short of 61 double skunked.
- At the show the board counts every hand for you. To call your own, choose "Cribbage counts: you call them" in Options. The show then stops at your hand, and at your crib, and asks for the count, which stays hidden until you call it. Type the number and press Enter, or give the order `count 12`, or just `12`; Backspace or Esc takes it back. A count called short or over is put right, and you peg the right count. The log says what you called and shows the count in full. With muggins on, a count called short pegs only what you called: Solaine calls "Muggins!" and pegs the points you missed, which can win her the game. A count called over is only put right. Solaine's own counts are always right, and the lessons always count for you.
- With **Back up ten** on in Options, a hand or a crib that scores nothing with the cut, a nineteen, sends its owner back ten points at its turn in the show, never below nothing. The front peg goes back ten holes and the back peg marks where it was. Only a true nothing counts: if you call your counts, a hand of nothing goes back whatever you call, and a hand that scores never does. At four the side goes back together. A score sent back below the corner can be lurched after all. Solaine and the crew know the rule, and keep away from a hand that could score nothing. The rule is Cribbage Codex's; no rulebook of Wahoo's day has it.

**The lucky hands.** A hand of 29 is the most a hand can count: three fives and the jack of the cut's suit, with the fourth five cut. A 28 is the same count without the jack's point. When you or Solaine show either, in a hand or a crib, the log marks it with the chance of a kept hand making it, one in 216,580 for a 29 and one in 15,028 for a 28 (counted exactly in `docs/math/wahoo-hands.md`), and Solaine and Luna have their say. A crib's chances are not counted yet, so a crib's 29 is marked without them. Each is kept in your records with its game and hand number. A hand is dealt from its game's number and its own number alone, so the two name the deal. The `records` order lists them. Twenty-nine is the boat's lucky number, and the crew mark your twenty-ninth game won at each game of cribbage. Nothing changes the odds.

**The submariners' lucky hand.** Cribbage was the submariners' game, and the 29 is its legend. At 2030 on 18 March 1943, ten miles north of the Shantung Promontory in the Yellow Sea, Lieutenant Commander Dudley Morton, captain of USS Wahoo, dealt his executive officer, Richard O'Kane, three fives and the jack of spades. O'Kane cut the five of spades. The wardroom took it for an omen, and before dawn Wahoo sank a freighter. Three days later, after breakfast, O'Kane held four fives and the cut was a jack: 28, which ran out the rubber game. Morton swore he would never play him again, and kept his word for nearly two weeks (O'Kane, *Wahoo*, pages 200 to 211). O'Kane's cribbage board is now kept in the wardroom of the oldest fast-attack submarine in the Pacific Fleet, and passed on when she is decommissioned (COMSUBPAC, DVIDS, 2019; Horne, 2025). Lesson 7 deals you the hand, and Solaine tells the story in her own way.

**The crew at the board.** Options, Across the board, seats one of the crew in Solaine's place, from the next game of cribbage:

- **Kai Thackeray**, the sensors striker, the newest hand aboard and Solaine's pupil. Kai plays her way, but a learner's choice is sometimes only near the best. Measured against her in games to 61, Kai wins about 29 games in 100: about 150 Elo points below her.
- **Maren Iyer**, the navigator, who works out every discard exactly, over every cut and every two you could give the crib. She wins about 50 games in 100 from Solaine, level with her.
- **Oskar Mensah**, the chief engineer, who looks ahead in the play, trying each card against the hands you could hold. He wins about 54 games in 100 from Solaine: about 30 Elo points above her, the strongest player aboard.

A longer game leaves less to luck. To 121, Kai wins about 22 games in 100 from Solaine, Maren 51 and Oskar 55.

The skills are measured, not set: `--crew-rates` plays each against Solaine, deal for deal in both seats, and prints what it finds. Each plays the score near the end of the game as Solaine does, Kai excepted.

At the board the smoking lamp is lit, as on Wahoo, where the crew filled the doorways to watch the cut and all protocol was brushed aside. The crew call you "Skipper" and say what they think of your cards, though never of your command. Solaine lights the lamp the first time each sits down in a session, and Luna has a word for them. At eight bells they put the lamp out and call you "Captain" again. Whoever is not at the board watches from the doorway: a hand of 24 or more, or a lurch, brings a word from one of them, and a 29 or a 28 is kept in your records with their names as its witnesses. Each opponent's games have records of their own, apart from Solaine's. A game saved against one of the crew comes back with them across the board. Solaine teaches every lesson, whoever you have chosen.

**Cribbage for three.** The wardroom also played three-handed: O'Kane writes of a "triple hand" with Morton and George Grider. Cribbage for three seats you, Solaine and one more of the crew, each playing alone. The third player is whoever Across the board names in Options, or Maren when that is Solaine. The rules are Foster's *Complete Hoyle* (1914):

- Each of you is dealt five, and one card from the pack starts the crib. Each lays one card in it, so the dealer's crib holds four. To lay your card, choose it (`Enter`, a click, or its number) and press `c`, or give the order `crib 3`.
- The player on the dealer's left leads, and the play goes round to the left. A player who cannot play says go, and the next on the left plays or passes it on. When no one can play, the last to play takes one for the go.
- The show counts from the dealer's left round to the dealer, then the crib.
- The first to 61 wins, once around the board. Each game stands alone. A loser short of 31 is lurched.
- With muggins on, the points you miss go to the player on your left.

The other two hands sit side by side at the top, each named in the pane's title, from your left. The board has a track for each player, and CARDS a score bar for each, with the cards each still holds. Par is measured for two players only, so the scores are not coloured against it here. The table keeps its own record, by who sat at it: "Cribbage for three, against Solaine and Kai". `--table-rates` measures each of the crew at this table.

**Cribbage for four.** Four play as two sides, partners sitting opposite: you and Solaine, your partner, against Maren on your left and Oskar on your right. Whoever Across the board names, the table is always the same, and Kai watches from the doorway. The rules are Foster's *Complete Hoyle* (1914):

- Each of you is dealt five, and each lays one card in the dealer's crib, so it holds four. The crib counts for the dealer's side.
- The player on the dealer's left leads, and the play goes round to the left. A go passes on as at three.
- The show counts from the dealer's left round to the dealer, then the crib.
- Every point counts for the side: partners peg as one. The first side to 121 wins, twice around the board. Each game stands alone. A side short of 61 is lurched; there is no skunk at four.
- If you call your counts, you call your own hand, and your crib when you deal; Solaine counts her own. With muggins on, the points you miss go to the player on your left, Maren.

The other three hands sit side by side at the top, from your left: Maren, Solaine, Oskar. The board has two tracks, one a side ("Y+S" and "M+O"), and CARDS a score bar for each side. The crew lay their card by what the four left score and the average crib that card goes into, measured over four million deals (`docs/math/solaine-strength.md`, section 7), and play a card as Solaine does; of two cards that score the same, they play the one that sets up the next player, always an opponent, least. The end game and Oskar's look-ahead play two players only, so no one plays the score at four. The table keeps its own record: "Cribbage for four, against Maren and Oskar, with Solaine".

**Lowball cribbage.** Every rule is the ordinary game's and every point scores as before, but the aim is turned round: each point counts against whoever makes it, and the first to reach 61 loses. Players call it lowball, losing or backwards cribbage; this is Charlie Frost's form, to 61, from pagat.com's "Cribbage Variations". You play whoever Across the board names, two-handed.

- Keep the four that score least, and lay your two the other way round: in your own crib, cards that make little; in the other's crib, the best you can spare. Heels still goes to the dealer, wanted or not.
- In the play you must lay a card if you can. Lay the one that pegs least, and leave the other player something to peg.
- Each game stands alone, with no lurch and no rubber. The board counts every hand here: calls, muggins and back up ten are off whatever Options says, since each would work backwards.
- The end says who reached 61: "Solaine reaches 61 and loses. You win, 54 to 61."
- CARDS gives the `Least keep` in place of the `Best keep`. Scores are not coloured against par, which is the ordinary game's.
- Solaine and the crew play to score least, each with their own margin; nobody plays the end game here. They keep quiet about a big hand or a hand of nothing, since their usual words would run the wrong way, and the log keeps the facts. A 29 or a 28 is still marked and kept in the records.
- The deal is a burden: the crib's points are the dealer's. Played by Solaine on both sides, a hand gives the dealer about 10.8 points and the pone 4.2, against 16.0 and 10.2 in the ordinary game, and a game lasts about 7.8 hands, against 4.6.

**The count at the show.** As each hand is counted, in cribbage's order (the pone's hand, the dealer's, then the crib), its total appears at the right end of its row: Solaine's beside her cards, the crib's beside the crib, yours beside yours. Where the screen has room, the count is written under the cards as players say it, each score with the count so far: "fifteen 2, fifteen 4, a pair 6, his nobs 7". At 80 by 24 there is room for the totals alone; the log keeps every count in full.

**Point guides, in a lesson.** Solaine's lessons show the point guides, and the game does not: the game at the table is the crew's game, played as they play it, and the drills teach the count (see "The trainer's drills"). They teach the count as you play, and say only facts, never which card to choose:

- In the play, on your turn, beside your hand: what each card would score played now, by its number (`1 15 for 2`, `2 pair for 2`, `3 31 and run of 3 for 5`, `4 go for 1`); the count it would make if it scores nothing (`makes 21`); or that it would pass 31 (`over 31`). The go and the last card are shown only when they are certain, once Solaine has no cards left.
- At the discard, in CARDS: a table of what the four you keep would score by the cards alone, before the cut, for every two you could lay away, the two at row and column by their numbers; the two you have chosen are in brackets. `Best keep` above it is a different figure: the best keep's average over every card that could be cut. The table counts fifteens, pairs, runs and a flush of four; nobs waits on the cut.
- At the show: the whole count, even where only the totals would fit; where a row has no room under its cards, its count goes to CARDS, said fast ("fifteen 2, 4, 6, a pair 8").
- Why each score counts, in the log: the show a score at a time with the cards that make it ("How it counts: fifteen 2 (7♥ + 8♣), fifteen 4 (7♥ + 8♦), a pair 6 (8♣ 8♦), a run of four 10 (6♣ 7♥ 8♣ 9♠)"), each point in the play ("fifteen 2 (7♥ + 8♣ make 15)"), and the go and the last card with the rule that gives them.

In a lesson, the words for the card under the cursor say what it would score too.

At the board each hand has a pane of its own: Solaine's, her cards face down; THE PLAY, with the cut, the crib, the count and the pile; and YOUR HAND, numbered for the keys. The CARDS window keeps the score as bars, each with the corner marked where 31 falls (the skunk line where 91 falls, in the game to 121) while that player is short of it; once a hand has been played through, each score is coloured against par, what an average player has made by then: red behind par, amber on it, the accent colour ahead of it. Par adds about 16.3 points for each hand a player dealt and 10.4 for each they did not, the figures Dog Watch's own survey measures (Colvert's "Twenty-Six Theory": about 26 every two hands), and "on par" is within twice the square root of h points after h hands, so an average player sits in each colour about a third of the time. In the screen-reader mode, `score` says the same in words. CARDS also shows your hand, the cut and the count, the pile, and what you can work out: the best keep's average worth while you choose, and how many cards you can play and how many are unseen in the play. When the screen is large enough, about 116 by 40, the board itself has a window of its own, BOARD, under CARDS: two streets of thirty holes and the game hole at 61, once around, a row each for you and Solaine, ruled apart, the rule before 31 named as the corner; in the game to 121, four streets, the rule before 91 named as the skunk line. Each player's front peg is ● and the back peg ○, leapfrogging as on a real board, moving as the log tells each score.

## The trainer's drills

The drills are practice for the count, hand after hand, until it comes without working it out, as it came to O'Kane in Wahoo's wardroom ("the value of hands, and scoring had become quite automatic"). Choose one from the Trainer page, or give the order `drill hand`, `drill crib` or `drill discard`. The game on the table waits, set aside as it was; pick it from the menu, or give the order `game` with its name, to go back to it.

- **Count the hand.** Four cards and the cut. Type the count and press Enter: a digit opens the order line. `19`, or `nineteen`, is a hand that scores nothing.
- **Count the crib.** The same, counted as a crib: a flush counts only when all five cards, the cut too, are of one suit. A crib with four of a suit that the cut does not match says so when you miss it.
- **Lay away.** Six cards, and whose crib it is. Choose two with `1` to `6`, or the arrows and Enter, or a tap, then `c`; or give the order `lay 5h 6c`. The answer ranks all fifteen lay-aways by their exact average: the four you keep over every cut, with the crib over every cut and every two the other player could lay, added when the crib is yours and taken off when it is Solaine's. The best, or one within a hundredth of a point of it, is right.

A right answer says so with its time, "Right: 12, in 3.4 seconds.", and the next hand comes at once. A wrong one shows the count in TRAINER, a score at a time with the cards that make it, or every lay-away ranked with yours marked; Enter deals the next. There is no countdown; the time is shown after the answer. Every third hand to count is a harder one, drawn from the hands a game deals seldom: 12 or more, two runs or more, a pair royal or better, a flush, or six scores or more. `n` skips a hand and `N` starts the drill again from a fresh seed. The hands come from one ChaCha20 stream of the drill's seed, so `drill hand 7` deals the same hands every time.

A drill is never saved half way, never Iron, and never counts as a game played. The records keep each drill's hands, right answers and best run of right answers, and the median time of your last fifty right answers, which shows the count getting faster. When the drill ends, Solaine sums it up in the log.

## The games of patience

Each patience is one file in Dog Watch's `data/games` folder, and you can write your own (see "Your own games"). The games are grouped in families, as David Parlett groups the patiences in *The Penguin Book of Patience* (1979): by how much of the pack is in sight (closed, open, or half-open, hidden at first and open by the end) and by how the cards are built (builders build up on the foundations; packers pack down on the table first; reserved games feed the table from a reserve). These are the games on the table now:

### Simple packers

Pack the piles down, turn the hidden cards over, and draw from the stock for more.

#### Klondike

Klondike is the patience most people simply call solitaire: one player, one deck, and the aim of sending all fifty-two cards up to four foundations, one for each suit, from the ace to the king.

Seven piles are dealt, only the top card of each face up. You build down the piles in alternating colours, a red six on a black seven, turning the hidden cards over as you clear them, and draw from the stock when you are stuck.

Its rules were first printed in Hoyle's Games in 1907, and Windows made it famous from 1990.

Many deals can be won, but not all, and some only with care: think before you turn a card over.

- Build the seven columns down in alternate colours: a red six on a black seven.
- A run that builds moves as one, and only a king, or a run from a king, goes to an empty column.
- d turns one card from the stock onto the waste; when the stock is empty, the waste goes round again.
- Send every card home, by suit from the ace up to the king, to win.

Odds: 90.5% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Blake and Gent, The Winnability of Klondike Solitaire and Many Other Patience Games ([JAIR](https://doi.org/10.1613/jair.1.17167); [arXiv 1906.12314](https://arxiv.org/abs/1906.12314)): 90.480% ± 0.116% of deals drawing one, the stock gone round as often as needed, cards allowed back down from home. Dog Watch's own solver agrees: deals 1 to 2,000, 4,000,000 positions a deal, 1,740 won and 187 unknown, so between 87.0% and 96.4% (± 1.5% at 95%), 2026-12-01.

Sources: Wikipedia, "Klondike (solitaire)" (<https://en.wikipedia.org/wiki/Klondike_(solitaire)>), read 2026-11-30; its facts in our own words.

#### Klondike, draw three

Klondike is the patience most people simply call solitaire: one player, one deck, and the aim of sending all fifty-two cards up to four foundations, one for each suit, from the ace to the king.

Seven piles are dealt, only the top card of each face up. You build down the piles in alternating colours, a red six on a black seven, turning the hidden cards over as you clear them, and draw from the stock when you are stuck.

Its rules were first printed in Hoyle's Games in 1907, and Windows made it famous from 1990.

This is Klondike drawing three: the stock turns three cards at a time and only the top one plays, so a card you want can hide under others. It is the harder game.

- Build the seven columns down in alternate colours: a red six on a black seven.
- A run that builds moves as one, and only a king, or a run from a king, goes to an empty column.
- d turns three cards onto the waste, and only the top one of the three plays. When the stock is empty, the waste goes round again.
- Send every card home, by suit from the ace up to the king, to win.

Odds: 81.9% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Blake and Gent, The Winnability of Klondike Solitaire and Many Other Patience Games ([JAIR](https://doi.org/10.1613/jair.1.17167); [arXiv 1906.12314](https://arxiv.org/abs/1906.12314)): 81.945% ± 0.084% of deals drawing three, the stock gone round as often as needed, cards allowed back down from home. Dog Watch's own solver agrees: deals 1 to 2,000, 4,000,000 positions a deal, 1,567 won and 207 unknown, so between 78.4% and 88.7% (± 1.8% at 95%), 2026-12-01.

Sources: Wikipedia, "Klondike (solitaire)" (<https://en.wikipedia.org/wiki/Klondike_(solitaire)>), read 2026-11-30; its facts in our own words.

#### Forty Thieves

Forty Thieves is a big, hard patience for two decks: forty cards dealt face up in ten columns of four, and the other sixty-four in the stock.

You build down the columns by suit, one card at a time, and send the cards up to eight foundations, two for each suit, from the ace to the king. The stock is turned once, a card at a time; there is no second pass. An empty column takes any card, and every game turns on making one.

It is old. Annie Henshaw printed it in 1870, saying it had been a favourite of Napoleon on St Helena, and it is still called Napoleon at St Helena; David Parlett, after Ross and Healey, says the records of those years do not bear the story out. Its American names are Forty Thieves and Big Forty.

Hoyle's gives about one game in ten as won. Long enough to fill a dog watch, and then some.

- Two decks. Ten columns of four cards, all face up; the other sixty-four make the stock.
- Build the columns down by suit, one card at a time: a six of hearts on the seven of hearts. Any card goes to an empty column.
- d turns one card from the stock onto the waste, and its top card plays. The stock goes through once only.
- Send all 104 cards home, to eight foundations by suit from the ace up to the king, to win.

Odds: At least 1.4% of deals are solvable, with 95% confidence: a solver that knows where every card lies won 173 of the 10,000 deals it tried, and that bound is the lower end of the Wilson score interval. It could not settle 97.8% of them within its limit, so how many more can be won is not yet known. These are the game's mathematical odds as far as they are known; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, 2026-12-02: deals 1 to 10,000, each searched to at most 3,000,000 positions: 173 won, 49 lost, 9,778 not settled. The lower end of the Wilson score interval at 95% is 1.49% (Clopper and Pearson's exact bound, 1.48%, agrees). The share won is proved; the rest is not yet known. Earlier, the automatic player won 38 of 10,000 deals (0.38% ± 0.06%), a lower floor than the solver's, so it is not used; Hoyle's (Morehead, 2001) puts good play at about 1 in 10.

Sources: Wikipedia, "Forty Thieves (card game)" (<https://en.wikipedia.org/wiki/Forty_Thieves_(card_game)>), read 2026-12-01, citing Henshaw (1870), Cadogan (1874), Parlett (1990) and Morehead's Hoyle's Rules of Games (2001); its facts in our own words.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

### Reserved packers

Pack the piles down and feed them from a reserve; clearing the reserve is the game.

#### Canfield

Canfield is a patience with a reserve to beat. Thirteen cards are dealt into a reserve, only the top one face up; the next card starts the first foundation; four more start four piles, and the rest make the stock.

The foundations build up by suit from the rank of that first card, round the corner from king to ace: start on a seven and a foundation runs seven to king, then ace to six. The other three foundations start with the other cards of that rank as they come. The piles build down in alternating colours, a king on an ace too, and only a whole pile moves. A pile left empty is filled at once from the reserve. The stock is turned three at a time, as often as you like.

Mary Whitmore Jones printed it in England in 1891 as Demon Patience, and in Britain it is still the Demon. In America it took the name of Richard Canfield, who kept a gaming house at Saratoga Springs, though some think the game his house dealt was Klondike.

It comes out rarely: about one game in thirty is the figure usually given. Every card turned out of the reserve is a small victory.

- A reserve of thirteen cards, only the top one face up; one card to start the first foundation; four piles of one card; the other thirty-four make the stock.
- The foundations build up by suit from the first card's rank, round the corner from king to ace. The other three start with cards of that rank.
- Build the piles down in alternate colours, a king on an ace too. Only a whole pile moves. No card comes back down from home.
- The reserve's top card plays home or onto a pile. A pile left empty is filled from the reserve at once; once the reserve is gone, any card may fill it.
- d turns three cards onto the waste, and only the top one plays. When the stock is empty, the waste goes round again, as often as you like.
- Send all fifty-two home to win.

Odds: 67.6% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Blake and Gent, The Winnability of Klondike Solitaire and Many Other Patience Games ([JAIR 85](https://doi.org/10.1613/jair.1.17167), 2026; [arXiv 1906.12314](https://arxiv.org/abs/1906.12314)), Table 2: Canfield with whole-pile moves, 67.562% ± 0.034%, every card known. Dog Watch's own solver agrees, if loosely: deals 1 to 1,000, 4,000,000 positions a deal, 628 won and 231 unknown, so between 62.8% and 85.9% (± 3.0% at 95%), 2026-12-01. Wikipedia gives about 1 in 30 as the figure usually quoted for play.

Sources: Wikipedia, "Canfield (solitaire)" (<https://en.wikipedia.org/wiki/Canfield_(solitaire)>), read 2026-12-01, citing Parlett (1979, 1987) and Morehead and Mott-Smith (2001); its facts in our own words.

Sources: The rules as Blake and Gent tabulate Wolter's (2014) Canfield, with their whole-pile variant: [JAIR 85](https://doi.org/10.1613/jair.1.17167) (2026), [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), Tables 2 and 6. A space is filled from the reserve while it lasts; then by any card, the waste's included, at the player's choice (Wolter), not only from the waste.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Canfield, one at a time

Canfield is a patience with a reserve to beat. Thirteen cards are dealt into a reserve, only the top one face up; the next card starts the first foundation; four more start four piles, and the rest make the stock.

The foundations build up by suit from the rank of that first card, round the corner from king to ace: start on a seven and a foundation runs seven to king, then ace to six. The other three foundations start with the other cards of that rank as they come. The piles build down in alternating colours, a king on an ace too, and only a whole pile moves. A pile left empty is filled at once from the reserve. The stock is turned one card at a time, as often as you like.

Mary Whitmore Jones printed it in England in 1891 as Demon Patience, and in Britain it is still the Demon. In America it took the name of Richard Canfield, who kept a gaming house at Saratoga Springs, though some think the game his house dealt was Klondike.

This is Canfield turned one card at a time, as often as you like: every card of the stock comes within reach, so it comes out far more often than the classic, turned three at a time.

- A reserve of thirteen cards, only the top one face up; one card to start the first foundation; four piles of one card; the other thirty-four make the stock.
- The foundations build up by suit from the first card's rank, round the corner from king to ace. The other three start with cards of that rank.
- Build the piles down in alternate colours, a king on an ace too. Only a whole pile moves. No card comes back down from home.
- The reserve's top card plays home or onto a pile. A pile left empty is filled from the reserve at once; once the reserve is gone, any card may fill it.
- d turns one card onto the waste. When the stock is empty, the waste goes round again, as often as you like.
- Send all fifty-two home to win.

Odds: 88.9% to 99.4% of deals are solvable: a solver that knows where every card lies can win them. The solver could not settle 10.5% of the deals it tried within its limit, so the true share lies in that range. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, 2026-12-02: deals 1 to 10,000, each searched to at most 3,000,000 positions: 8,895 won, 57 lost, 1,048 not settled, so 88.95% (± 0.61%) to 99.43% (± 0.15%) at 95%. Wolter (2013) found 89% to 92% of 10,000 deals winnable with every card known, where parts of piles may move: inside our range. Earlier, the automatic player won 2,049 of 10,000 deals (20.49% ± 0.40%).

Sources: Wikipedia, "Canfield (solitaire)" (<https://en.wikipedia.org/wiki/Canfield_(solitaire)>), read 2026-12-01, citing Parlett (1979, 1987) and Morehead and Mott-Smith (2001); its facts in our own words.

Sources: The rules as Blake and Gent tabulate Wolter's (2014) Canfield, with their whole-pile variant: [JAIR 85](https://doi.org/10.1613/jair.1.17167) (2026), [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), Tables 2 and 6. A space is filled from the reserve while it lasts; then by any card, the waste's included, at the player's choice (Wolter), not only from the waste.

Sources: Jan Wolter, Experimental Analysis of Canfield Solitaire ([politaire.com/article/canfield.html](https://politaire.com/article/canfield.html), 2013), read 2026-12-01: the stock turned one at a time with unlimited passes, the redeals this file takes.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

### Half-open packers

No stock: some cards start hidden, and every one comes into sight as you dig.

#### Yukon

Yukon is a cousin of Klondike with no stock at all: every card is dealt into seven columns at the start, the hidden ones under five face-up cards in each column but the first.

You build down in alternating colours, as in Klondike, and send the cards up to four foundations by suit from the ace. The difference is in how cards move: any face-up card may be moved with every card lying on it, whether those cards are in order or not, so long as the card you take hold of builds on the column you move it to. Only a king, with whatever is on it, goes to an empty column.

So the game is all digging: free the aces early, turn over the hidden cards, and use the loose groups to get at what is under them. Nothing is left to the turn of a stock.

- Seven columns: the first holds one card face up; each other holds one more face down than the last, then five face up. There is no stock.
- Build down in alternate colours: a red six on a black seven.
- Any face-up card moves with every card on top of it, in order or not, if that card builds on the target. Where two cards would fit, the one nearer the face moves.
- Only a king, with whatever is on it, goes to an empty column.
- Send every card home, by suit from the ace up to the king, to win.

Odds: 85.3% to 94.9% of deals are solvable: a solver that knows where every card lies can win them. The solver could not settle 9.6% of the deals it tried within its limit, so the true share lies in that range. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, 2026-12-02: deals 1 to 10,000, each searched to at most 3,000,000 positions: 8,534 won, 508 lost, 958 not settled, so 85.34% (± 0.69%) to 94.92% (± 0.43%) at 95%. No published solver's figure was found. Earlier, the automatic player won 1,481 of 10,000 deals (14.81% ± 0.36%).

Sources: Wikipedia, "Yukon (solitaire)" (<https://en.wikipedia.org/wiki/Yukon_(solitaire)>), read 2026-12-01; its facts in our own words.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Russian Solitaire

Russian Solitaire is Yukon with its building rule made harder: a card goes on the next card up of its own suit, where Yukon takes the other colour.

Every card is dealt at the start into seven columns, the hidden ones under five face-up cards in each column but the first; there is no stock. Any face-up card may move, with every card on top of it, in order or not, so long as the card you take builds on the one you put it on. Only a king may go to an empty column.

With suits in place of colours, a card has one place to go where in Yukon it has two, and the game comes out far less often. Do not confuse it with Russian Patience or Nidgi Novgorod, older games sometimes given the same name.

- Seven columns: the first holds one card face up; each other holds one more face down than the last, then five face up. There is no stock.
- Build down by suit: the six of hearts on the seven of hearts.
- Any face-up card moves with all the cards on top of it, in order or not, if it builds on the card it goes to. Only a king goes to an empty column.
- Send every card home, by suit from the ace up to the king, to win.

Odds: 6.9% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 3,000,000 positions a deal, 691 won and 9,309 lost, none unknown (6.91% ± 0.50% at 95%), 2026-12-14. A plain search with no shortcuts agrees on deals 1 to 5. No published solver's figure was found; Yukon, building in colours, comes out at least twelve times as often.

Sources: Wikipedia, "Yukon (solitaire)" (<https://en.wikipedia.org/wiki/Yukon_(solitaire)>), its variants, read 2026-12-14 (its "Russian Solitaire" page leads there): "very similar in layout and play to Yukon. Its difference from Yukon is that building is by suit"; its facts in our own words.

Sources: Rory Heaney, "A Guide to Russian Solitaire", MobilityWare (2021), as Wikipedia cites it.

### Open packers

Every card face up from the start: nothing is luck once the cards are dealt, only thought.

#### FreeCell

FreeCell is a patience with every card dealt face up from the start: eight columns, and four free cells that each hold one card for a while.

You build down the columns in alternating colours and send the cards up to four foundations, ace to king, by suit. Nothing is hidden, so almost every deal can be won by thinking it through.

Paul Alfille wrote it as a computer game in 1978, on the PLATO system at the University of Illinois, from an older patience, Baker's Game, which Martin Gardner had described in 1968. Windows has carried it since 1995.

Microsoft numbered its deals from 1 to 32,000, and only one of them, 11982, cannot be won; deals microsoft plays them.

- Every card is dealt face up in eight columns. Build them down in alternate colours.
- Each of the four free cells holds one card, and any card or run may go to an empty column.
- A run moves only as far as the free cells and empty columns would let you move it one card at a time.
- Send every card home, by suit from the ace up to the king, to win.

Odds: 99.9988% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Fish (2018), as Blake and Gent give it ([arXiv 1906.12314](https://arxiv.org/abs/1906.12314)): about 99.9988% of deals. Of Microsoft's 32,000 deals, every one but deal 11982. Dog Watch's own solver agrees: it wins every one of Microsoft's deals but 11982, which it searches to the end and finds lost (deal 19912 won only past 1,000,000 positions), and deals 1 to 2,000 of Dog Watch's own shuffle, every one, 2026-12-01. Shlomi Fish's [Freecell Solver](https://fc-solve.shlomifish.org/) 6.16.0, a solver written apart, agrees deal for deal over all 32,000: 31,999 won, deal 11982 searched to the end and lost, 2026-12-01.

Sources: Wikipedia, "FreeCell" (<https://en.wikipedia.org/wiki/FreeCell>), read 2026-11-30; its facts in our own words.

#### Fortress

Fortress is a patience with nothing hidden and nothing held back: the whole pack is dealt face up into ten piles, and there is no stock to draw from and no cell to park a card in.

The aim is to send all fifty-two cards home to four foundations, each built up by suit from its ace to its king. On the table a card goes on the next card up or down of its own suit, and a pile may change direction whenever you like: the seven of clubs goes on the eight of clubs or on the six. Only one card moves at a time, and an empty pile takes any card, so a cleared pile is the way to turn a long run round.

It is one of the castle games, with Beleaguered Castle, whose piles build down only. Lady Adelaide Cadogan gave it in her Illustrated Games of Patience, and Hoyle's Rules of Games still prints it.

Every card is in sight, so every deal can be thought through; even so, few come out, because the kings and queens so often lie across the cards that must go home first.

- The whole pack is dealt face up into ten piles: two of six cards at the ends, and eight of five between them. There is no stock.
- The aces go home as they come free, and each foundation builds up by suit to the king.
- On the piles a card goes on the next card up or down of its own suit, and a pile may change direction as you please. No king goes on an ace, nor an ace on a king.
- One card moves at a time, and any card may go to an empty pile.
- Send all fifty-two home to win.

Odds: 19.6% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 1,000,000 positions a deal, 1,962 won and 8,038 lost, none unknown (19.62% ± 0.78% at 95%), 2026-12-01. It agrees with the published solvers: Jan Wolter's, 20.2% of a million deals ([politaire.com](https://politaire.com), "Experimental Analysis of Fortress", 2014), and Mark Masten's, 20.25% of ten million ([solitairewinrates.com](https://solitairewinrates.com), 2022), both inside our interval.

Sources: Wikipedia, "Fortress (card game)" (<https://en.wikipedia.org/wiki/Fortress_(card_game)>), read 2026-12-01; its facts in our own words.

Sources: Hoyle's Rules of Games, 3rd edition, ed. Philip D. Morehead (2001), "Fortress", page 199, as Wikipedia cites it.

Sources: Lady Adelaide Cadogan, Illustrated Games of Patience, new revised edition (David McKay, Philadelphia, 1914), as Wikipedia cites it: the two piles of six at the outer ends.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Chessboard

Chessboard is Fortress with the choice of a start. The whole pack is dealt face up into ten piles, two of six at the ends and eight of five between, with no stock and no free cells.

You choose where the foundations begin: the first card you send home starts a foundation, and the other three start from cards of the same rank. Send a nine home first, and every foundation runs nine to king, then on round the corner from the ace to the eight.

On the table a card goes on the next card up or down of its own suit, the direction changing as you please, and the ranks run round the corner there too: a king on an ace, an ace on a king. One card moves at a time, and an empty pile takes any card.

The choice of start is the whole art of it. Look for the rank whose cards come free soonest, and whose next cards lie where you can reach them; the corner makes far more deals come out than in Fortress.

- The whole pack is dealt face up into ten piles: two of six cards at the ends, and eight of five between them. There is no stock.
- Any card may go home first, to any foundation. Its rank is the start: the other three foundations start with cards of that rank.
- Each foundation builds up by suit from its start, round the corner from king to ace, until it holds thirteen.
- On the piles a card goes on the next card up or down of its own suit, and a pile may change direction as you please. A king and an ace are next to each other: a king goes on an ace, and an ace on a king.
- One card moves at a time, and any card may go to an empty pile.
- Send all fifty-two home to win.

Odds: 76.7% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 1,000,000 positions a deal, 7,670 won and 2,330 lost, none unknown (76.70% ± 0.83% at 95%), 2026-12-01; every won line of deals 1 to 2,000 was played again through the ordinary engine, and each wins. Mark Masten's solver found 73.2% of ten million deals ([solitairewinrates.com](https://solitairewinrates.com), 2022), more below ours than chance allows; his page says only that the player chooses the start, so his rules may differ from Hoyle's. Two likely differences were tried and neither explains it: without the corner turned on the piles, ours finds 58.9%; with no card coming back from home, 76.3%.

Sources: Wikipedia, "Fortress (card game)" (<https://en.wikipedia.org/wiki/Fortress_(card_game)>), read 2026-12-01, its section on Chessboard; its facts in our own words.

Sources: Hoyle's Rules of Games, 3rd edition, ed. Philip D. Morehead (2001), "Chessboard", page 200, as Wikipedia cites it: the first card home sets the rank of all four foundations.

Sources: Lady Adelaide Cadogan, Illustrated Games of Patience, new revised edition (David McKay, Philadelphia, 1914), as Wikipedia cites it, for the layout.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Baker's Game

Baker's Game is FreeCell before FreeCell: the whole pack dealt face up into eight columns, four free cells that each hold one card for a while, and four foundations built up by suit from the ace.

It differs from FreeCell in one rule only. The columns build down by suit, the six of hearts on the seven of hearts, where FreeCell builds in alternate colours. That one rule makes it much harder: about three deals in four can be won, against nearly every deal of FreeCell.

Martin Gardner described it in his Mathematical Games column in Scientific American in June 1968, as a game of C. L. Baker's, taught to Baker by his father, who learned it from an Englishman in the 1920s. That column led Paul Alfille to write FreeCell, with its alternate colours, on the PLATO system ten years later.

- Every card is dealt face up in eight columns, four of seven cards and four of six. Build them down by suit.
- Each of the four free cells holds one card, and any card or run may go to an empty column.
- A run moves only as far as the free cells and empty columns would let you move it one card at a time.
- Send every card home, by suit from the ace up to the king, to win.

Odds: 75.4% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 3,000,000 positions a deal, 7,541 won and 2,459 lost, none unknown (75.41% ± 0.84% at 95%), 2026-12-14. It agrees with Blake and Gent, The Winnability of Klondike Solitaire and Many Other Patience Games ([JAIR](https://doi.org/10.1613/jair.1.17167); [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), Table 1): 75.053% ± 0.028%, and Shlomi Fish's solver, 75.011% ± 0.028%, as they give it.

Sources: Wikipedia, "Baker's Game" (<https://en.wikipedia.org/wiki/Baker%27s_Game>), read 2026-12-14; its facts in our own words.

Sources: Martin Gardner, "Mathematical Games", Scientific American, vol. 218, no. 6 (June 1968), page 114, as Wikipedia cites it.

Sources: The odds beside it: Shlomi Fish's [Freecell Solver](https://fc-solve.shlomifish.org/) over the first ten million of Microsoft's numbered deals, 7,431,962 won (74.3%), as Wikipedia cites it from the solver's own lists.

#### Beleaguered Castle

Beleaguered Castle is the head of the castle family: an open patience with no stock, no cells and nothing hidden.

The four aces are laid out first, as the foundations, the castle; the other forty-eight cards are dealt face up into eight rows of six, the wings on either side, laying siege to it. A row builds down regardless of suit, the six of anything on the seven of anything, one card at a time, and a row emptied takes any card. Send every card home, by suit from the ace to the king.

William Dick first recorded it in 1883, in Dick's Games of Patience, and the compendia have carried it ever since. It is also called Laying Siege and Sham Battle, and Wikipedia calls it FreeCell without the cells. Streets and Alleys is the same game with the aces shuffled in; Fortress and Chessboard build by suit, both ways.

- The four aces go home first. The other forty-eight cards are dealt face up into eight rows of six. There is no stock.
- Each foundation builds up by suit from its ace to the king.
- On the rows a card goes on the next card up, whatever its suit. One card moves at a time, and any card may go to an empty row.
- Send all fifty-two home to win.

Odds: 68.2% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Blake and Gent, The Winnability of Klondike Solitaire and Many Other Patience Games ([JAIR](https://doi.org/10.1613/jair.1.17167); [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), Table 2): 68.170% ± 0.099% of deals, every card known, their solver's rules the same as ours. Dog Watch's own solver agrees: deals 1 to 1,000, 1,000,000 positions a deal, 653 won, 302 lost and 45 unknown, so between 65.3% and 69.8%, 2026-12-14.

Sources: Wikipedia, "Beleaguered Castle" (<https://en.wikipedia.org/wiki/Beleaguered_Castle>), read 2026-12-14; its facts in our own words.

Sources: William Brisbane Dick, Dick's Games of Patience, or Solitaire with Cards (Dick & Fitzgerald, New York, 1883), pages 70 to 72, as Wikipedia cites it.

Sources: David Parlett, The Penguin Book of Patience (1979), pages 314 and 315, for the castle family's variants, as Wikipedia cites it.

#### Streets and Alleys

Streets and Alleys is Beleaguered Castle with one help taken away: the aces are not laid out first but shuffled into the pack with the rest.

All fifty-two cards are dealt face up into eight rows, four of seven and four of six. A row builds down regardless of suit, one card at a time, and a row emptied takes any card. The aces go home as they come free, and each foundation builds up by suit to the king.

Parlett gives it among Beleaguered Castle's variants, and the Bicycle rules print it under its own name. Its streets and alleys are the rows on either side of the castle, now with the castle still buried in them.

- All fifty-two cards are dealt face up into eight rows: four of seven cards, then four of six. There is no stock.
- The aces go home as they come free, and each foundation builds up by suit to the king.
- On the rows a card goes on the next card up, whatever its suit. One card moves at a time, and any card may go to an empty row.
- Send all fifty-two home to win.

Odds: 51.2% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Blake and Gent, The Winnability of Klondike Solitaire and Many Other Patience Games ([JAIR](https://doi.org/10.1613/jair.1.17167); [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), Table 2): 51.187% ± 0.186% of deals, every card known, their solver's rules the same as ours. Dog Watch's own solver agrees: deals 1 to 1,000, 1,000,000 positions a deal, 460 won, 447 lost and 93 unknown, so between 46.0% and 55.3%, 2026-12-14.

Sources: Wikipedia, "Beleaguered Castle" (<https://en.wikipedia.org/wiki/Beleaguered_Castle>), its variants, read 2026-12-14 (its "Streets and Alleys" page leads there); its facts in our own words.

Sources: David Parlett, The Penguin Book of Patience (1979), pages 314 and 315, as Wikipedia cites it.

Sources: Joli Quentin Kansil, ed., Bicycle Official Rules of Card Games (1999), "Streets and Alleys", page 312, as Wikipedia cites it.

#### La Belle Lucie

La Belle Lucie, the lovely Lucy, is the best known of the fan games: an open patience in which every card is in sight from the deal, laid out like the fans of a card player's hand.

The whole pack is dealt face up in seventeen fans of three, with the last card a fan on its own. Only the top card of each fan plays, one at a time: home to the foundations, up by suit from the aces, or onto the top card of another fan, one rank higher in the same suit. A fan emptied stays empty, so a king can only ever go home.

When no move is left, the cards still on the table are gathered, shuffled and dealt again in fans of three, a short fan at the end; twice in all. After the second redeal comes the merci, French for thank you: one buried card may be drawn out from under the cards on it, once, to play. Some call the whole game Three Shuffles and a Draw.

It goes by many names, among them Clover Leaves, Midnight Oil and Alexander the Great, and it is hard to win: the kings that lie on lower cards of their own suit block them until a redeal moves them.

- The whole pack is dealt face up in seventeen fans of three, and the last card makes an eighteenth fan of one. There is no stock.
- Only the top card of a fan plays, one card at a time. It goes home, where each foundation builds up by suit from its ace to the king, or onto the top card of another fan, one rank higher in the same suit.
- An empty fan is never filled.
- Twice in a game, d redeals: the cards still on the table are gathered, shuffled and dealt again in fans of three.
- After the second redeal comes the merci, once: draw one buried card out from under the cards on it, and it goes on top of its fan to play. Click it, or give the order merci with the card.
- Send all fifty-two home to win.

Odds: 82.5% to 95.2% of deals are solvable: a solver that knows where every card lies can win them. The solver could not settle 12.7% of the deals it tried within its limit, so the true share lies in that range. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, the redeals' shuffles included, 2026-12-15: deals 1 to 10,000, each searched to at most 1,000,000 positions: 8,248 won, 478 lost, 1,274 not settled, so 82.48% (± 0.75%) to 95.22%. The solver knows how each redeal will fall, which a player cannot, so a player wins fewer. No published figure for La Belle Lucie was found. The solver was first checked on its nearest relative, The Fan as Blake and Gent dealt it (48.776% ± 0.099%, every card known): over 200 deals it proved 49.0% won, at most 52.5%, the published figure inside.

Sources: Wikipedia, "La Belle Lucie" (<https://en.wikipedia.org/wiki/La_Belle_Lucie>), read 2026-12-15; its facts in our own words.

Sources: David Parlett, The Penguin Book of Card Games (1987), "La Belle Lucie (Fan)", page 426, as Wikipedia cites it.

### Spiders

Build whole suits on the table, king down to ace; a finished suit leaves the table.

#### Spider

Spider is a patience for two decks in which everything is built on the table. Ten columns are dealt, face down but for their top cards, and the other fifty cards wait in the stock.

Any card goes on a card one higher, whatever its suit, but only a run in one suit moves as a whole. When a column ends in a whole suit, king down to ace, it goes home at once. Stuck, you deal a row: one card onto every column, but never while a column is empty. Put all eight suits home to win.

This is Spider in four suits, as David Parlett gives it, and it is hard: Hoyle's puts the chance of a win with good play at about one game in three. With every card known, a solver can win nearly every deal.

Windows brought it to millions with Plus! 98, and Sun had a version for its workstations about 1989.

- Two decks. Ten columns: four of six cards and six of five, only the top card of each face up; the other fifty make the stock.
- Any card goes on a card one rank higher, of any suit. A run moves as one only while it is all in one suit.
- Any card or suited run goes to an empty column.
- d deals a row: one card face up onto every column. No row is dealt while a column is empty, and there are five rows.
- A whole suit, king down to ace in one suit, at the face of a column goes home with f or a. Send all eight home to win.

Odds: 99.9886% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Robinson (2020), as Blake and Gent give it ([JAIR 85](https://doi.org/10.1613/jair.1.17167), 2026; [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), Table 1): 99.9886% ± 0.0114% of deals, every card known. Hoyle's (Morehead, 2001) puts good play without seeing them at about 1 in 3.

Sources: Wikipedia, "Spider (solitaire)" (<https://en.wikipedia.org/wiki/Spider_(solitaire)>), read 2026-12-01, citing Parlett's The Penguin Book of Card Games (1987) and Morehead's Hoyle's Rules of Games (2001); its facts in our own words.

Sources: The rules as Blake and Gent tabulate Parlett's (1980) Spider: The Winnability of Klondike Solitaire and Many Other Patience Games ([JAIR 85](https://doi.org/10.1613/jair.1.17167), 2026; [arXiv 1906.12314](https://arxiv.org/abs/1906.12314)), Table 6.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Spider, one suit

Spider is a patience for two decks in which everything is built on the table. Ten columns are dealt, face down but for their top cards, and the other fifty cards wait in the stock.

Build down, a card on one a rank higher; a run moves as a whole. When a column ends in a whole suit, king down to ace, it goes home at once. Stuck, you deal a row: one card onto every column, but never while a column is empty. Put all eight suits home to win.

This is Spider with one suit: all 104 cards are spades, eight sets of them, so every run you build is in suit. It is the gentle way in, the one Windows offered first; Spider in four suits is the real thing.

- Two decks, all spades. Ten columns: four of six cards and six of five, only the top card of each face up; the other fifty make the stock.
- Any card goes on a card one rank higher, and a run moves as one. Any card or run goes to an empty column.
- d deals a row: one card face up onto every column. No row is dealt while a column is empty, and there are five rows.
- A whole suit, king down to ace, at the face of a column goes home with f or a. Send all eight home to win.

Odds: 99.99% to 100.00% of deals are solvable: a solver that knows where every card lies can win them. The solver could not settle 0.010% of the deals it tried within its limit, so the true share lies in that range. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 3,000,000 positions a deal, 9,999 won, none lost and one unknown, so 99.99% to 100%, 2026-12-01. The one unknown, deal 6,303, was still open at 3,000,000 positions and 10 GB of memory. Before the solver, Dog Watch showed a floor: its automatic player won 1,406 of 10,000 deals (14.06%).

Sources: Wikipedia, "Spider (solitaire)" (<https://en.wikipedia.org/wiki/Spider_(solitaire)>), read 2026-12-01, which gives the one-suit variant, usually spades; its facts in our own words.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Spider, two suits

Spider is a patience for two decks in which everything is built on the table. Ten columns are dealt, face down but for their top cards, and the other fifty cards wait in the stock.

Build down, a card on one a rank higher; a run moves as a whole. When a column ends in a whole suit, king down to ace, it goes home at once. Stuck, you deal a row: one card onto every column, but never while a column is empty. Put all eight suits home to win.

This is Spider with two suits: the 104 cards are hearts and spades, four sets of each, so a run in suit takes some care but far less than in four. It is the middle game, between one suit and four.

- Two decks, hearts and spades only. Ten columns: four of six cards and six of five, only the top card of each face up; the other fifty make the stock.
- Any card goes on a card one rank higher, in either suit; only a run of one suit moves as one. Any card or run goes to an empty column.
- d deals a row: one card face up onto every column. No row is dealt while a column is empty, and there are five rows.
- A whole suit, king down to ace, at the face of a column goes home with f or a. Send all eight home to win.

Odds: At least 33.2% of deals are solvable, with 95% confidence: a solver that knows where every card lies won 706 of the 2,000 deals it tried, and that bound is the lower end of the Wilson score interval. It could not settle 64.7% of them within its limit, so how many more can be won is not yet known. These are the game's mathematical odds as far as they are known; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, 2026-12-02: deals 1 to 2,000, each searched to at most 3,000,000 positions: 706 won, 0 lost, 1,294 not settled. The lower end of the Wilson score interval at 95% is 33.2% (Clopper and Pearson's exact bound, 33.2%, agrees). The share won is proved; the rest is not yet known. Earlier, the automatic player won 1 of 10,000 deals (0.01% ± 0.01%): it rarely untangles two suits. No published solver's figure for two-suit Spider was found (Blake and Gent give one only for Spider in four suits, every card known); the higher figures quoted for play, about one deal in five, come from game sites whose methods are not given.

Sources: Wikipedia, "Spider (solitaire)" (<https://en.wikipedia.org/wiki/Spider_(solitaire)>), read 2026-12-01, which gives the two-suit variant, usually hearts and spades; its facts in our own words.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Spiderette

Spiderette is Spider made small: one pack in place of two, dealt in Klondike's layout of seven columns, from one card to seven, only the top card of each face up.

It plays as Spider does. A card goes on the next card up in any suit, but a run moves as one only while it is in one suit, and a whole suit, from the king down to the ace, leaves the table at once. The other twenty-four cards wait in the stock, dealt a row at a time, one card onto each column, and not while a column is empty; the last row is three cards.

With one pack there are four suits to make, not eight, but fewer columns to work with, and a single deck leaves no second card of a rank to fall back on.

- One deck. Seven columns of one card to seven, only the top card of each face up; the other twenty-four make the stock.
- Build down in any suit, but a run moves as one only while it is in one suit. Any card or run may go to an empty column.
- The stock deals a row, one card onto each column, and only when no column is empty; the last row is three cards.
- A whole suit, king down to ace in one suit, goes home at once. Make all four to win.

Odds: At least 5.7% of deals are solvable, with 95% confidence: a solver that knows where every card lies won 197 of the 3,000 deals it tried, and that bound is the lower end of the Wilson score interval. It could not settle 90.6% of them within its limit, so how many more can be won is not yet known. These are the game's mathematical odds as far as they are known; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, 2026-12-17: deals 1 to 3,000, each searched to at most 3,000,000 positions: 197 won, 84 lost, 2,719 not settled. The lower end of the Wilson score interval at 95% is 5.73% (Clopper and Pearson's exact bound, 5.71%, agrees). The share won is proved; the rest is not yet known. Blake and Gent (The Winnability of Klondike Solitaire and Many Other Patience Games, [JAIR](https://doi.org/10.1613/jair.1.17167); [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), Table 2) give 99.620% ± 0.018% for rules stated as these, so that about 11 of 3,000 deals would be lost, not 84; the five lost among deals 1 to 200 are lost under a second search written apart from the solver too. Until the difference is found, their figure is not used.

Sources: Wikipedia, "Spider (solitaire)" (<https://en.wikipedia.org/wiki/Spider_(solitaire)>), its variants, read 2026-12-14 (its "Spiderette" page leads there): "Only one pack, a Klondike layout with 7 stacks ranging from 1 to 7 cards in each"; the rest as Spider's; its facts in our own words.

Sources: "Spiderette", The Little Book of Solitaire (Running Press, 2002), pages 78 and 79, as Wikipedia cites it.

### Simple builders

Build up from the aces with few choices to make: quick, and mostly up to the cards.

#### Amazons

Amazons is an old, quick patience with a short deck of twenty-eight cards: the ace and the seven to the queen of each suit.

Four cards are dealt in a row below four foundations. Aces go up, and each foundation builds up by suit, ace, seven, eight and on to the queen, taking its cards from the pile below it. When you are stuck you deal a new row of four on top, and when the stock runs out the piles are gathered up and dealt again.

The queen is the highest card, and the game is named for her: the Amazons were the warrior women of Greek legend.

It was printed in Dick's Games of Patience in 1898, played with a piquet pack, and David Parlett calls it the short-deck form of Auld Lang Syne.

- Twenty-eight cards: the ace and the seven to the queen of each suit.
- Each foundation builds up by suit, ace, then seven to queen, and takes its cards only from the pile directly below it. An ace goes to the leftmost empty foundation from any pile.
- Nothing builds on the piles. d deals a row, one card onto each pile, but none onto a pile whose foundation is complete; when the stock is out, the piles are gathered left to right and dealt again.
- Bring all twenty-eight home, the queens on top, to win.

Odds: 100% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000 of the harder way (lost after two passes with nothing going up), 1,000,000 positions a deal, every one won, and a deal won the harder way is won this way too, by the same line; searched this way directly, 9,994 won and 6 unknown within the limit. At 95%, at least 99.97% of all deals can be won (no deal lost in 10,000). 2026-12-01. The careful hand, which sends up all it can and never plans, wins about 1 in 3 (6,297 of 20,000): the gap is how much planning the order of the aces and the deals is worth.

Sources: Wikipedia, "Amazons (card game)" (<https://en.wikipedia.org/wiki/Amazons_(card_game)>), read 2026-11-30; its facts in our own words.

#### Amazons, two passes

Amazons is an old, quick patience with a short deck of twenty-eight cards: the ace and the seven to the queen of each suit.

Four cards are dealt in a row below four foundations. Aces go up, and each foundation builds up by suit, ace, seven, eight and on to the queen, taking its cards from the pile below it. When you are stuck you deal a new row of four on top, and when the stock runs out the piles are gathered up and dealt again.

The queen is the highest card, and the game is named for her: the Amazons were the warrior women of Greek legend.

It was printed in Dick's Games of Patience in 1898, played with a piquet pack, and David Parlett calls it the short-deck form of Auld Lang Syne.

This is the harder way: if the stock goes round twice with no card going up, the deal is lost.

- Twenty-eight cards: the ace and the seven to the queen of each suit.
- Each foundation builds up by suit, ace, then seven to queen, and takes its cards only from the pile directly below it. An ace goes to the leftmost empty foundation from any pile.
- Nothing builds on the piles. d deals a row, one card onto each pile, but none onto a pile whose foundation is complete; when the stock is out, the piles are gathered left to right and dealt again.
- The deal is lost when the stock goes round twice with no card going up.
- Bring all twenty-eight home, the queens on top, to win.

Odds: 100% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 1,000,000 positions a deal, every one won. At 95%, at least 99.97% of all deals can be won (no deal lost in 10,000). 2026-12-01. The careful hand, which sends up all it can and never plans, wins about 1 in 9 (2,314 of 20,000), as Anthony's own tests found, about 1 in 10.

Sources: Wikipedia, "Amazons (card game)" (<https://en.wikipedia.org/wiki/Amazons_(card_game)>), read 2026-11-30; its facts in our own words.

### Reserved builders

Play up from a spread of cards in sight onto the home pile, as the stock allows.

#### Golf

Golf is a quick patience with every card on the table in sight: thirty-five cards dealt face up in seven columns of five, one card turned up to start the heap, and sixteen in the stock.

The bottom card of any column goes onto the heap if it is one rank above or below the heap's top card, whatever its suit: a six or an eight on a seven. Nothing goes on a king, and an ace takes only a two. When no card will go, turn the next card of the stock onto the heap and carry on. Clear all seven columns before the stock runs out to win.

It is called Golf because a game is scored as a round is: a point for every card left on the table, the fewest strokes winning, over nine deals. Hoyle's says it takes more skill than most patiences: choosing which card to play decides the run.

- Seven columns of five cards, all face up. One card starts the heap; the other sixteen make the stock.
- The bottom card of a column goes onto the heap if it is one rank above or below the heap's top, any suit. Nothing goes on a king, and an ace takes only a two.
- Nothing builds on the columns. d turns the stock's next card onto the heap; the stock goes through once.
- Clear all seven columns to win, whatever is left in the stock.

Odds: 26.1% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Jan Wolter, Experimental Analysis of Golf Solitaire ([politaire.com](https://politaire.com), 2013): 26.1% of 100,000 deals, every card known, nothing on a king (his Golf-A). Dog Watch's own solver agrees: deals 1 to 10,000, 3,000,000 positions a deal, 2,646 won (26.5% ± 0.9% at 95%), 289 unknown, 2026-12-01.

Sources: Wikipedia, "Golf (patience)" (<https://en.wikipedia.org/wiki/Golf_(patience)>), read 2026-12-01, citing Parlett's Card Games for One (1994) and Morehead's Hoyle's Rules of Games (2001); its facts in our own words.

Sources: Jan Wolter, "Experimental Analysis of Golf Solitaire" ([politaire.com/article/golf.html](https://politaire.com/article/golf.html), 2013-04-11), read 2026-12-01: the traditional rule, nothing on a king, is his Golf-A.

Sources: The family: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01.

#### Pyramid

Pyramid is a patience of adding up. Twenty-eight cards are dealt face up in a pyramid of seven rows, one card at the top and seven at the base, each row overlapping the one above it. The other twenty-four make the stock.

A card is free when no card lies over it: at the start, only the seven of the base. Take away two free cards whose ranks add up to 13, counting an ace as 1, a jack 11 and a queen 12: a six with a seven, a jack with a two. A king makes 13 alone and goes by itself. Taking cards away frees the ones above them.

The stock's top card lies face up and can make a pair, with a free card of the pyramid or with the top of the waste. Turn it onto the waste when it is no use. The stock goes through once. Clear the whole pyramid to win.

It is old and well loved, and one of the four patiences in Microsoft's Solitaire Collection. It comes out rarely: Morehead and Mott-Smith put the chance of taking away all fifty-two at about one in fifty.

- Twenty-eight cards face up in a pyramid of seven rows, each row overlapping the one above. The other twenty-four make the stock, its top card face up.
- A card is free when no card lies over it. Take away two free cards whose ranks add up to 13 (an ace is 1, a jack 11, a queen 12): pick one up and put it on the other. A king goes home alone with f.
- The stock's top card and the waste's top card are free too, and may pair with a card of the pyramid or with each other.
- d turns the stock's top card onto the waste. The stock goes through once.
- Clear the pyramid to win, whatever is left in the stock and the waste.

Odds: 8.3% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Michael Keller and Mark Masten, "Pyramid and Giza" (Solitaire Laboratory, [solitairelaboratory.com/pyramidgiza.html](https://www.solitairelaboratory.com/pyramidgiza.html), revised 2024-06-14): Masten's solver, knowing the order of the stock, cleared the pyramid in 82,735 of 1,000,000 one-pass deals (8.27%, ± 0.05% at 95% by our arithmetic), every card known, a card never paired with the one covering it. Blake and Gent's solver cannot play pairing games ([JAIR 85](https://doi.org/10.1613/jair.1.17167), 2026; [arXiv 1906.12314](https://arxiv.org/abs/1906.12314), section 9), so their tables give no Pyramid. Dog Watch's own solver, deals 1 to 5,000, 3,000,000 positions a deal, won 469 (9.4% ± 0.8% at 95%) with 2 unknown, 2026-12-01: a little above theirs, by 2.8 standard errors of our smaller sample; a solver written apart from the same rules agreed with ours on each of the first 120 deals (docs/design-notes.md, 0.4.0, item L).

Sources: Wikipedia, "Pyramid (solitaire)" (<https://en.wikipedia.org/wiki/Pyramid_(solitaire)>), read 2026-12-01, citing Morehead's Hoyle's Rules of Games (2001) and Galt's 101 Great Card Games (1999): the layout, pairs to 13, kings alone, and clearing only the pyramid as a recognised rule (its Relaxed Pyramid); its facts in our own words.

Sources: Michael Keller and Mark Masten, "Pyramid and Giza" ([solitairelaboratory.com/pyramidgiza.html](https://www.solitairelaboratory.com/pyramidgiza.html), revised 2024-06-14), read 2026-12-01: the stock dealt once, one card at a time; the card turned and the waste's top both available, so they may pair with each other; Morehead and Mott-Smith's estimate of one in fifty.

Sources: The family: Wikipedia files Pyramid among David Parlett's reserved builders, as its "Patience (game)" gives his classes, read 2026-12-01.

#### TriPeaks

TriPeaks is Golf played on three peaks. Twenty-eight cards are dealt in three overlapping peaks of six over a row of ten: the ten face up, the eighteen in the peaks face down until the cards over them are gone. One card starts the heap, and the other twenty-three make the stock.

Play a free card onto the heap if it is one rank above or below the heap's top card, whatever its suit: a six or an eight on a seven, and round the corner, a king or a two on an ace. A run can go on as long as the cards allow, up and down. When no card will go, turn the next card of the stock onto the heap. Clear all three peaks before the stock runs out to win.

Robert Hogue made it in 1989, and it shipped in Microsoft's Windows Entertainment Pack 3; it is one of the four patiences in Microsoft's Solitaire Collection today. Being newer than David Parlett's survey of 1979, it has no place in his list, but it is Golf's kin.

- Twenty-eight cards in three peaks over a row of ten. The ten are face up; a covered card lies face down and turns up when the cards over it are gone. One card starts the heap; the other twenty-three make the stock.
- A free card goes onto the heap if it is one rank above or below the heap's top, any suit. A king and an ace follow each other, round the corner.
- Nothing builds on the peaks. d turns the stock's next card onto the heap; the stock goes through once.
- Clear all three peaks to win, whatever is left in the stock.

Odds: 96.9% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 3,000,000 positions a deal, 9,685 won and 315 lost, none unknown (96.85% ± 0.34% at 95%), 2026-12-01. No other solver's figure was found: Blake and Gent's tables ([JAIR 85](https://doi.org/10.1613/jair.1.17167), 2026; [arXiv 1906.12314](https://arxiv.org/abs/1906.12314)) and Jan Wolter's analyses at [politaire.com](https://politaire.com) have no TriPeaks; Wikipedia's "over 90% of all the games dealt are completely solvable", from Robert Hogue's own analysis, gives no method or source, and agrees.

Sources: Wikipedia, "Tri Peaks (game)" (<https://en.wikipedia.org/wiki/Tri_Peaks_(game)>), read 2026-12-01: the layout, the play onto the waste a rank up or down regardless of suit, Robert Hogue in 1989, Windows Entertainment Pack 3; its facts in our own words. It does not say whether the ranks turn the corner; king and ace following each other is the rule of Microsoft's game, as most play it.

Sources: The family: Golf's, the reserved builders of David Parlett's The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01; the game is a decade younger than his list.

#### Carpet

Carpet is a quick, gentle patience. The four aces start the foundations, and twenty cards are dealt face up in a grid of four rows of five, the carpet. The other twenty-eight make the stock.

The aim is to build each foundation up by suit from its ace to its king. Any card of the carpet may go home when it is next in its suit, and so may the top card of the waste. Nothing is built on the carpet itself.

Turn the stock one card at a time onto the waste. A gap left in the carpet takes any card from the waste, so a card that is not wanted yet can wait there and free the waste beneath it. The stock is turned only once.

Every card of the carpet is in sight and free from the start, so the game is mostly about which gaps to fill, and with what. Wikipedia calls it a simple game that comes out more often than not.

- The four aces start the foundations. Twenty cards are dealt face up in four rows of five, the carpet; the rest make the stock.
- Each foundation builds up by suit, from the ace to the king. A card goes home from the carpet or from the top of the waste.
- Nothing is built on the carpet. A gap in it takes any card from the waste.
- Turn the stock one card at a time onto the waste. It is turned only once.
- Send all fifty-two home to win.

Odds: 95.1% of deals are solvable: a solver that knows where every card lies can win them. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, with every card known: deals 1 to 10,000, 1,000,000 positions a deal, 9,505 won, 494 lost and one unknown, deal 3,191, which 50,000,000 positions won (9,506 won, 95.06% ± 0.43% at 95%), 2026-12-14. No other solver's figure was found. SolSuite's "about 1 in 2" gives no study and is far under it; Wikipedia's "more often than not" agrees.

Sources: Wikipedia, "Carpet (card game)" (<https://en.wikipedia.org/wiki/Carpet_(card_game)>), read 2026-12-14; its facts in our own words. It cites Hoyle's Official Rules of Card Games for the grid of five by four.

Sources: PySolFC's Carpet (pysollib/games/royalcotillion.py, read 2026-12-14): the aces dealt home, twenty single places, and one pass of the stock onto a waste, agreeing with Wikipedia.

Sources: Basil Dalton's The Complete Patience Book leaves the aces in the pack, as Wikipedia notes; Dog Watch deals them home, as Wikipedia, Hoyle and PySolFC do.

Sources: The family: Wikipedia's "Carpet (card game)" files it among the reserved builders, read 2026-12-14.

### Planners

Every card turned must be placed at once: plan where each will wait for its turn.

#### Calculation

Calculation is a patience of planning, not luck, also called Broken Intervals or Hopscotch, and thought to have come from France. An ace, a two, a three and a four are laid out to start four foundations, and the other forty-eight cards make the stock.

The foundations build up regardless of suit, each by its own step: the first by ones (A 2 3 and on to the king), the second by twos (2 4 6 8 10 Q A 3 5 7 9 J K), the third by threes (3 6 9 Q 2 5 8 J A 4 7 10 K) and the fourth by fours (4 8 Q 3 7 J 2 6 10 A 5 9 K). Each ends on a king.

You turn the stock one card at a time, and each card must go at once either to a foundation or onto one of four waste piles. Only a waste pile's top card plays, and only to a foundation. There is no second pass.

So the whole game is where to put each card: keep a pile for the kings, and lay a card only on one that will be wanted later than it. It rewards care more than almost any other patience.

- An ace, a two, a three and a four start four foundations; the other forty-eight cards make the stock.
- The foundations build up regardless of suit: the first by ones, the second by twos, the third by threes and the fourth by fours, round past the king, each ending on a king.
- d turns one card. It must go at once to a foundation, or onto one of the four waste piles (waste to 2); d will not turn the next until it has.
- Only the top card of a waste pile plays, and only to a foundation. Nothing moves from pile to pile, and the stock goes through once.
- Send all fifty-two home to win.

Odds: At least 3.5% of deals are solvable, with 95% confidence: a solver that knows where every card lies won 390 of the 10,000 deals it tried, and that bound is the lower end of the Wilson score interval. It could not settle 96.1% of them within its limit, so how many more can be won is not yet known. These are the game's mathematical odds as far as they are known; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, 2026-12-02: deals 1 to 10,000, each searched to at most 3,000,000 positions: 390 won, 0 lost, 9,610 not settled. The lower end of the Wilson score interval at 95% is 3.54% (Clopper and Pearson's exact bound, 3.53%, agrees). The share won is proved; the rest is not yet known. Earlier, the automatic player won 221 of 10,000 deals (2.21% ± 0.15%); Calculation rewards planning that the automatic player does not do.

Sources: David Parlett, The Penguin Book of Patience (1979), as Wikipedia's "Patience (game)" gives his classes, read 2026-12-01: Calculation is one of his planners.

Sources: Wikipedia, "Calculation (card game)" (<https://en.wikipedia.org/wiki/Calculation_(card_game)>), read 2026-12-01: its rules, and its other names, Broken Intervals, Hopscotch and Four Kings; its facts in our own words.

Sources: The rules as Anthony gave them, 2026-12-01, where the sources leave a choice: the stock goes through once.

### Non-builders

Nothing is built: put the cards in order where they lie, filling the gaps one card at a time.

#### Montana

Montana is a patience of gaps: nothing is built on a foundation, and the whole game is putting the cards in order where they lie.

The pack is dealt face up in four rows of thirteen, and the four aces are taken away, leaving four gaps. A gap takes the card one rank higher, in the same suit, than the card on its left: after the six of hearts, only the seven of hearts. A gap at the left end of a row takes any two, and a gap after a king is dead. The aim is four rows, each running from two to king in one suit, the gap at the right-hand end.

When no card can move, the cards out of place are gathered, shuffled and dealt back, leaving each row's run from its two in place and a gap after it; three rounds in all. The rows' suits are the player's to choose, by the twos laid at their starts.

It is also called Gaps, Spaces, Addiction and Blue Moon. Each move frees the gap it came from, so a good player watches which gap each move opens; a run that reaches a king kills its gap.

- The whole pack is dealt face up in four rows of thirteen, and the four aces are taken away, leaving four gaps.
- A gap takes the card one rank higher, in the same suit, than the card on its left. A gap at the left end of a row takes any two. A gap after a king is dead.
- Move a card by choosing it, or choose a gap and the one card that fits goes in.
- Twice in a game, d redeals: every card not in its row's run from the two is gathered, shuffled and dealt back, a gap left after each run.
- Win with every row running from two to king in one suit.

Odds: 96.87% to 100.00% of deals are solvable: a solver that knows where every card lies can win them. The solver could not settle 3.1% of the deals it tried within its limit, so the true share lies in that range. These are the game's mathematical odds; a player who cannot see the hidden cards wins fewer. Source: Dog Watch's own solver, every card known, the redeals' shuffles included, 2026-12-15: deals 1 to 10,000, each searched to at most 1,000,000 positions: 9,687 won, none lost, 313 not settled, so 96.87% (± 0.34%) to 100%. The solver knows how each redeal will fall, which a player cannot: Wikipedia says an experienced player wins "perhaps one game in 20", and gives no source. The solver was first checked on the published games: with no redeal it proved 45.5% to 99.0% of 200 deals won, against Mark Masten's 85.697% ([solitairewinrates.com](https://solitairewinrates.com), "Gaps", 2024); with each row's suit fixed, 24.0% to 27.0%, against 24.851% (Masten) and 24.902% (Blake and Gent).

Sources: Wikipedia, "Gaps" (<https://en.wikipedia.org/wiki/Gaps>), read 2026-12-15; its facts in our own words.

Sources: David Parlett, The Penguin Book of Patience (1979), for the family of non-builders, as Wikipedia's "Patience (game)" gives his classes.

At every patience the CARDS window gives the table in notation, a line a pile, the cards in columns (in a narrow window a ten is written T, so the columns still fit), and what you can know without peeking: the cards home, face down and unseen; the plays open, your undos (a redo does not count as one) and your record; how many unseen cards would play at once if they turned up now; and the game's odds beside your own record. The table tells you, once, when a deal is stuck: no play is left and nothing unseen can change that.

## Deals and seeds

Every deal is named by its seed, shown in the header, so it can be played again. A fresh deal's seed comes from your computer's own random source: 256 bits, the cipher's whole key, at a game of one pack. Two packs have far more orders than that, so a fresh deal at Spider or Forty Thieves takes three such keys, 768 bits, and Spider in one or two suits takes two. A seed is written like a serial code, in groups of four letters and digits, `7K4Q-2MXD-…`, 56 characters a key; the last four are a check. The header shows only its last four, after an ellipsis (`…MS09`): enough to tell one deal from the last, since the check changes whenever the seed does. The order `seed` and the log show it whole. Type it back, or paste it, to play that deal again. Small letters, spaces and missing dashes are fine, and I, L and O read as 1, 1 and 0; but a wrong character, or two swapped, is refused, so a mistyped name never deals another deal. A wide seed from before was written as 64 hex digits, and it still deals the same cards. A shorter seed is a deal too: a plain number, `deal 42`, or up to 16 hex digits, `deal 29ed-93fe-47a3-582e`, as every deal was named before 0.6.0, and each still deals the same cards. The order `seed` says where the deal came from and how to come back to it, and a won or stuck deal tells you the same.

The cards are shuffled by ChaCha20, the cipher of [RFC 8439](https://www.rfc-editor.org/rfc/rfc8439), at its full twenty rounds. The help (`?`) and the records pages say it in one sentence, the same in every Ghost OS game: "Drawn by ChaCha20, the cipher of [RFC 8439](https://www.rfc-editor.org/rfc/rfc8439), from seed 45." No known test can tell ChaCha20's output from true randomness, and every draw from it is exact, so the shuffle has no bias. Cribbage shuffles and cuts each hand from a stream of its own of the game's seed. A fresh seed is the cipher's whole 256-bit key, one of 2^256 seeds, each exactly as likely as any other. That is about 1.4 billion seeds for each of the 52! ways to order a pack (about 8 × 10^67), so every order of the cards can come. That room is one pack's. Spider and Forty Thieves shuffle two packs, more than 10^150 orders, and a 256-bit seed reaches fewer than one in 10^73 of them; at those games the help and the records say so. A 64-bit seed, as Dog Watch used before 0.6.0, could reach only a vanishing share of them: a cipher cannot add to the bits of its seed. The teaching notes (docs/teaching/random.md) and the proofs (docs/math/shuffle.md, section 6) say what each claim rests on.

The seed is shown on purpose. The cipher's strength here is the quality and fairness of the draws, not secrecy: the same seed deals the same cards on every computer, which is what lets you play a deal again or share it. Anyone with the seed can work out the whole deck.

In FreeCell, `deals microsoft` switches to Microsoft's 32,000 numbered deals, dealt by Microsoft's own old generator, not ChaCha20: the weak kind the teaching notes take apart. The help says so for each of those deals, and `deals strong` returns to Dog Watch's own. Deal 11982 is the one that cannot be won.

### The day's deal

`today`, or "the day's deal" in the `M` list, deals the day's deal of the game on the table: the same deal for every player in the world on the same day, with no server and nothing sent anywhere. The day is the date in UTC, so it turns over at the same moment everywhere (4 pm in California, midnight in London). The header says "the day's deal, 2026-12-15". It has no key of its own, so a stray key never throws away the deal you are playing.

The deal comes from a line of plain text, `ghost-os daily v2 dogwatch klondike 2026-12-15`: the rule, the game and the date. Its seed is that line's SHA-256, all 256 bits. At Spider and Forty Thieves, which take three keys, the line is hashed again with ` 2` and ` 3` after it. `seed` gives the lines, and you can check them yourself:

```
printf 'ghost-os daily v2 dogwatch klondike 2026-12-15' | sha256sum
```

The 64 hex digits it prints are the deal's key. Each game has its own day's deal; its word in the line is its name in small letters with dashes (`klondike-draw-three`, `bakers-game`).

Won on its own day, the day's deal counts toward a run of days in your records: the days won, the run of days in a row up to the last, and the best run. Each day counts once. Played again, or won after its day, it is an ordinary deal. Anyone can work out any day's deal in advance, so the run is for you, not a competition: a fair competition would need a secret revealed on the day. Iron does not deal it, since it is a chosen deal.

### Winnable deals

With **Winnable deals** on in Options, each deal the game picks for you (`N`, the next deal, or a game you sit down to) is first solved with every card known, and dealt only if the solver proves it can be won. A deal it cannot prove is set aside unseen and a fresh one drawn. The status line says what the proof found: "Proved winnable before it was dealt: the solver found a line of 112 moves." Finding one takes under half a second on average; "Finding a winnable deal…" shows if it takes longer, and any key deals an ordinary deal instead.

It holds at the 20 games where the solver is quick enough. At Pyramid, Calculation, Spider, Spider in two suits, Spiderette and Forty Thieves a proof takes from two seconds to forever, so their deals come as they are. A deal you choose is always dealt as asked: a number, Microsoft's deals, the day's deal. Winnable deals keep records of their own, as "Klondike, winnable", since their share won is not comparable with the game's own. Iron ignores the option: a real table's shuffle is not checked first.

Setting deals aside keeps the shuffle fair among the deals it gives: each is exactly as likely as any other it can give. But a winnable deal the solver cannot settle within its million positions is never given. At Klondike that is roughly one winnable deal in sixteen: the solver proved 85 of 100 deals, and about 90.5% of deals can be won (Blake and Gent). It is at most one in seven, if every deal it left unsettled could be won. The teaching notes (docs/teaching/random.md) and the proofs (docs/math/shuffle.md, section 9) say why.

Each game's odds come with their source: a solver's figure for Klondike and FreeCell, from the literature, and Dog Watch's own survey for Amazons. `records` gives the full sentence and the source.

## The windows

- **TABLE** holds a patience's cards; at the board the hands and the play have panes of their own. The cards grow with your terminal, at the board too: small at 80 by 24, and on a larger screen as large as each table's windows fit with every card whole, usually larger at about 100 by 30, larger again at 120 by 40, and largest at about 160 by 50, where most tables have room for cards 13 columns wide.
- **CARDS** gives the table in text and the figures beside it.
- **BOARD**, at the cribbage board, holds the pegs. A game to 61 is played on two straight tracks, out and back, once around, the corner at 31 marked. A game to 121 is played on a continuous track of four streets of thirty that winds back on itself at each turn, as on a modern board, each player's lane in their own colour, the skunk line marked above its street (at four, the corner at 61), and a key under it naming the tracks.
- **LOG**, along the foot of the screen as in Ghost Boat, tells what was done and said, by your own clock (the boat's, when your computer's time zone cannot be read), the newest last.
- The header names the game, the deal and the moves, then the time this game has run and your own time: `0:00 played · 23:35 your time`. When your computer's time zone cannot be read, it shows the boat's clock instead: `0:00 played · 16:00 aboard`. In the screen-reader mode, `time` says both. The bell strikes on the half hour, as aboard.
- The foot says what the table last did, and shows the keys or the order line.

## On a phone

Dog Watch plays in a phone's terminal, such as ShadowTerm or Blink, held upright: 40 columns by 24 rows is the least it promises. [phone.md](phone.html) tells how to set one up: the SSH connection, the terminal app's settings, and what to do when something looks wrong. Below 80 columns the game takes its mobile layout by itself; Options, Mobile, turns it on at any width or off.

- **One column.** The windows stand one above another, each the full width. The cards being played always show: TABLE at a patience, and at the board Solaine's hand, the play and yours. At the board BOARD comes next, the score bars with the peg board under them where its 50 columns fit; then CARDS; and the log at the foot takes the rows left, its newest lines last. At a patience CARDS comes under TABLE, then the log. As the rows run short, CARDS goes to a tab first, then the log, then BOARD.
- **Tabs.** The windows that do not fit become tabs on a line under the header: `[table]  cards  log`. Tap a tab to show it, and tap `table` to come back; or press `Tab` and `Shift+Tab` to step through them, and `Esc` to come back. `l` shows the log's tab, and `l` again the whole log. A tab with news since you last saw it is marked: `log•`, or `log*` in ASCII.
- **Narrow cards.** Where the cards drawn in full will not fit, each card is three cells on one row, its rank and suit in the suit's colour: `10♥`, `A♠`. A card face down is two shaded cells. In ASCII they are `10h`, `AS` and `##`. Each pile reads down its column. Ten piles, as in Spider, close up so all ten fit 40 columns. The cribbage board keeps its small cards, where six fit across.
- **Taps.** A tap on the log, at the foot of the column or on its tab, opens the whole log, and a tap anywhere on it closes it. At the cribbage board, once a hand is counted, a tap anywhere else deals the next hand, as `n` does, and the status line says so. A tap never deals in the middle of a hand, and never starts a new game: at the end of a game, and at a patience, the next deal still takes `N`.
- **CARDS's piles down.** At a patience, CARDS takes the rows it needs to write the piles down, as on a larger screen, where the phone's screen has them; where it does not, it writes them across, a line a pile. In its own tab it has the whole screen. `v` turns them across and back, as everywhere.
- **The status line.** A line too long for the screen ends with an ellipsis, three dots, so it reads as cut.
- **The keys.** The key bar keeps what fits in two rows, and always `M`, which lists every action. Every key on it takes a tap, and so does every row of a menu. The menus, the manual and the log have key bars of their own on a phone.
- **The keyboard up.** With the on-screen keyboard up, below 16 rows, only the header, the log's last lines and the order line stay, so you see what you type and the answer. Everything comes back when the keyboard goes away.

The screen reader hears the tab line in words when its tabs change: "Tabs: table, shown; cards; log, new."

## Options

- **Colours.** The palettes all our games share, Ghost Boat's own: the house colours, the fleet's looks, old terminals and home computers. The Themes page shows each as you choose it; `Enter` keeps it, and `Esc` goes back to the one you had. `T` at any table opens it, or give the order `theme` and a name. The Dog Watches, Dog Watch's own, is the default and stands at the top: Luna's evening purple made flatter, a dusk sky, with the titles in amber, the sunset over the mess table. `theme default` brings it back. Luna, the deep purple it grew from, is still in the list. **High Contrast Dark** and **High Contrast Light**, in a group of their own, put every letter and line at 7:1 or more against its ground, the strictest of the web's standards (WCAG AAA): `theme high contrast dark`.
- **At the table.** Luna the cat, the boat's CDO, Cat Duty Officer, or Luna the dog, who has at last turned up for the dog watch. `fetch the dog` and `fetch the cat` change over too.
- **Luna speaks.** Whether Luna remarks on the game. Her lines never change it; `m` hushes her.
- **Mouse.** On, the game takes clicks; off, the terminal keeps them, and a drag selects text as usual.
- **Speech.** On, the computer speaks the game aloud (see "Speech"). Off unless you turn it on. `S` turns it on and off from anywhere.
- **Voice.** Who speaks: the computer's own voice, or another it has (see "Speech").
- **Voice speed** and **Voice pitch.** How the voice sounds (see "Speech").
- **Cards.** Unicode or ASCII (see "Cards and colour").
- **Colour mode.** Full, 256 or mono (see "Cards and colour").
- **Wahoo's Cribbage.** Rubbers of three, the default, or single games (see "Cribbage"). A rubber under way keeps its own. Cribbage to 121 is always single games.
- **Cribbage counts.** By the board, the default, or you call them, your hand and your crib at the show (see "Cribbage"), at every game of cribbage but lowball, which keeps the board's count. A game under way keeps its own.
- **Muggins.** Off, the default, or on: a count you call short loses the points you missed to the player on your left, who calls "Muggins!": your opponent at two, Solaine at three, Maren at four. Lowball cribbage never plays it. A game under way keeps its own.
- **Back up ten.** Off, the default, or on: a hand or crib of nothing sends its owner back ten points (see "Cribbage"), at every game of cribbage. A game under way keeps its own.
- **Across the board.** Solaine, the default, or Kai, Maren or Oskar of the crew, from the next game of cribbage (see "The crew at the board" under "Cribbage"). `←` and `→` choose.
- **CARDS piles.** Down or across (see "At a patience").
- **Mobile.** Auto, on or off: the layout for a phone's screen (see "On a phone"). Auto uses it below 80 columns; on uses it at any width; off keeps the desktop layout at any width. `--mobile` turns it on for one run.
- **Keywords in colour.** On or off: in the log, CARDS, the status line and the help, each card in its suit's colour, who speaks in bold, the scores in the value colour, and go, his heels, his nobs, a skunk, a lurch, a rubber, muggins and a win in the caution colour, as a code editor colours its words. The words say it all without the colour. On by default.
- **Iron.** On or off, from the next game or deal: the challenge, with no help and no second tries (see "Iron").
- **Winnable deals.** On or off, from the next deal: each deal the game picks is proved winnable first, at the games where the solver is quick enough (see "Winnable deals" under "Deals and seeds"). Off by default.

Your choices are kept between sessions.

## Cards and colour

**Cards** in Options chooses how the cards are drawn. **Unicode**, the default, draws them with box drawing, the suits' own glyphs and their pips in braille. **ASCII** draws them in printable ASCII alone, for a terminal or font without those, a serial line or an old console, or for the look of it:

- Outlines are `+`, `-` and `|`; a back is `#`; an empty place has a dashed outline, `+ - +`.
- Suits are letters: black suits in capitals, `S` and `C`, red suits in small letters, `h` and `d`. So `7h` is the seven of hearts and `QS` the queen of spades, and red and black differ even with no colour at all. Orders take the same notation.
- Medium and large cards draw the suit large in ASCII; small cards show its letter.
- The rest of the screen is ASCII too: the frames, the peg board (`*` the front peg, `o` the back one, `.` a hole), the title, help, the log and this manual. The arrows and `Enter` are named in words (`Up/Down`, `Left/Right`, `Enter`) wherever there is room; in a tight spot an arrow is `^`, `v`, `<` or `>`. The dot between items is `-`.

**Card colours** come with the theme. Each theme draws hearts and diamonds in a warm colour of its own and spades and clubs in a cool one, two of its own colours from near opposite sides of the colour wheel: Deep Signal's amber and blue, Solarpunk's Solarized yellow and blue, a home computer's own magenta and green. The backs take the same pair, turning with each deal. Every theme's pair reads at 4.5:1 or better on its ground and stays well apart for players with each common kind of colour blindness (`--readability` shows the figures). A theme of your own that names no card colours gets a pair chosen from its own colours.

**Colour mode** chooses how much colour the screen uses. Full colour, **full**, draws the palette as it is. **256** brings each colour to the nearest of a terminal's 256, for a terminal without full colour. Monochrome, **mono**, uses no colour at all: only the terminal's own ink and ground, with bold, dim, reverse video and underline. In mono:

- The cursor is reverse video.
- A card held, or chosen for the crib, is reverse video and underlined.
- The card just played at the board, or a watched hand's move, is bold and underlined.
- Red cards and the bell are bold; empty places, counts and hints are dim.
- The chosen row of a menu is reverse video.

Everything a colour marks is also said in words or shown by a letter, so nothing is lost. Either card style works with any colour mode.

`--ascii` and `--mono` (or `--cards` and `--colour` with a name) choose for one run, over what Options keeps; a change in Options then replaces the flag and is kept. If the `NO_COLOR` environment variable is set and not empty (no-color.org), the game starts in mono, unless a flag or your choice in Options says otherwise.

## Iron

Iron is the challenge: the game as it is played at a real table, with no help and no second tries. Turn it on in Options; it applies from the next game or deal. A game in progress keeps the mode it began in, so Iron cannot be turned off halfway through, and its save keeps it too. While a game is Iron, the header says **IRON**.

- **No second tries.** No undo and no redo. No chosen deal: `deal 11982`, Microsoft's deals and the day's deal are refused, and every deal or game is fresh, never checked for a win first. Its number is hidden until it ends: when a patience is won, or a game of cribbage is over, the status line says "It was deal 24301."; a deal or game left before then has its number in the log.
- **No help.** No point explanations at the show. CARDS keeps what you could count at a real table (the stock, home, the cards face down and unseen) and leaves out the plays open and the odds. No hints from the solver. A double-click's obvious move and `F`'s finish stay: they choose nothing you could get wrong.
- **You count your own hands.** At the cribbage board Iron calls your own hand and crib, with muggins on, whatever Options says (see "Cribbage counts" under "Options"). The board still counts the pegging for you. Lowball keeps its board count, since there calls and muggins would work backwards.
- **Records of its own.** A game in Iron is recorded apart, as "Klondike, iron" or "Wahoo's Cribbage, iron", on the Records page and in `records.csv`. Its bests, streaks and lucky hands count only there.
- **Lessons are never Iron.** A lesson teaches, so it keeps its help with Iron on, and keeps no Iron record.
- **Nothing from another game.** Iron takes no bonus from owning or playing another game, now or later.

## Your own games

Put a game's file in your own games folder, and Dog Watch loads it after its own games the next time it starts: `~/.local/share/dogwatch/games/` on Linux and macOS (or `$XDG_DATA_HOME/dogwatch/games/`), `%APPDATA%\dogwatch\games\` on Windows. Copying one of Dog Watch's own from `data/games` and changing a few fields is the quickest start: a variant is only values, and each built-in file says in its comments which of its fields make it differ from Klondike. A file that will not load is named in the log with the reason. `docs/game-files.md` is the guide, family by family, and the full reference.

## Your own posters

Put a poster's file in your own posters folder, beside your games folder (`~/.local/share/dogwatch/posters/` on Linux and macOS, `%APPDATA%\dogwatch\posters\` on Windows), and it joins the game's posters the next time Dog Watch starts. Copy one from `data/posters` to start. A poster is a line of copy, at most 41 characters, and a scene of 26 rows of 43 letters each, two rows to a line on the screen. Each letter names an ink, never a colour, so the poster takes the colours of any theme: `.` is open space, `F` a card's face, `R` and `K` the red and black suits, `W` wood, and the rest are listed at the top of `scripts/posters/draw.py`. A file with the wrong size, a letter that is no ink, or copy too long is named in the log and left off the bulkhead.

## Your records as a spreadsheet, a page and a Gemini page

Your records are kept in `records.ron`, and, each time the game is kept, also in `records.csv` beside it in your data folder: a row a game, each game of cribbage first (and again for each of the crew you have played it against, with their name in the Opponent column), with how many you have played and won, your streaks, best times and fewest moves, and cribbage's skunks and best hands, and,, its lurches, double skunks and rubbers, and the counts you called, those called right, and the points muggins took, the 29s and 28s you have held, and your nineteens that sent you back ten; and at each patience the hints you have taken, and the day's deals you have won on their day: how many, your run of days in a row up to the last day won, your best run and that last day. Winnable deals have rows of their own, as "Klondike, winnable". `records.ron` keeps each 29 and 28, yours and the other player's, with its date, game and hand number, and the crew who witnessed it from the doorway. A column that does not apply to a game is empty. Any spreadsheet opens it. Records kept at cribbage before 0.6.0 are Cribbage to 121's, the game they were played at.

The same records are written as `records.html`, a page in your colours that any browser opens and prints, and `records.gmi`, a gemtext page for a Gemini capsule. Each says it was written by Dog Watch, and Dog Watch replaces only its own: a file of yours with either name is left alone, and the game says so once.

## The crew's lines

Both Lunas' lines are in `data/luna.ron`: a list of lines for each moment at the table (a deal, a refused move, a win, the bell and the rest), for the cat and for the dog, with a note at the top on each one's character. Solaine's lines at the cribbage board are in `data/solaine.ron`, the same way; her lessons' lines are in the lesson files. The crew's are in `data/crew/` (`kai.ron`, `maren.ron` and `oskar.ron`), the same way again; to change one, copy it to a `crew` folder in your data folder. To rewrite them, or put them in another language, copy a file to your data folder (`~/.local/share/dogwatch/luna.ron` or `solaine.ron` on Linux) and change the lines: the game reads yours first. A moment you leave out keeps the game's own lines, and every line must be a whole sentence; if your file does not read, the game says why in the log and the crew keep their own lines.

## Your own log entries

`log` and your own words writes them into the log as your line, capitals and all, as a captain keeps a log in Ghost Boat: `:log Solaine owes me a grog`. It shows as `CAPTAIN` in the log, and it is also kept in `logbook.md` in your data folder (`~/.local/share/dogwatch` on Linux), plain Markdown that any editor reads, one line an entry with the date, the boat's time and the game. The logbook only grows: an entry once written is never rewritten. `log` and a number alone is not an entry: in the screen-reader mode it says that many lines again.

## The screen-reader mode

`dogwatch --screen-reader` plays in plain lines under an `Order:` prompt, with cards in words: "the seven of hearts". Every order works as on the screen, and every order is answered in words. Some orders are for this mode:

- `look` reads the whole table; `score`, `hand`, `count` and `time` read their parts.
- `help` reads the orders and the table's rules; `manual` reads this manual.
- `again` says the last thing again; `log` says the last five lines again, and `log 12` the last twelve.
- `quit` keeps the game and stops.

## Speech

`S` (Shift-s) turns speech on, and off again, from anywhere but a line you are typing. So do the orders `speech on` and `speech off`, the **Speech** row in Options, and `--speak` when you start the game. The game says which way it went, and remembers it.

With speech on, the computer speaks the game aloud in its own voice: the log's news as it comes, the answer to every order, and **what is under the cursor** whenever it moves, in the same words as the screen-reader mode. At a patience it says the pile's top card first, then where it is and what lies under it, and whether the card can go home now: "Seven of hearts, on column 3: 2 more face up, 1 face down." At the board it says the card, its place in your hand, whether it is chosen for the crib, and in the play what it would make the count. In a menu it says the chosen row and its place: "Options. 4 of 6."

Any key cuts the voice short, so arrowing quickly says only where you stop. **F2 or Ctrl-R says the last thing again**, from anywhere, even while you type an order; Ctrl-R is for keyboards with no function keys, such as a Mac laptop's (where F2 needs Fn) or an iPad's. The clocks wait while the voice speaks, ten seconds at most, so the game never runs ahead of the words. **Voice** in Options chooses who speaks, from the voices your computer has for English, each saying its own name as you step through them. A Mac has many, and more can be had in System Settings, under Accessibility. If the voice you chose is taken off the computer, the game speaks in the computer's own. **Voice speed** and **Voice pitch** set how it sounds, from -100 to +100; 0 is the computer's own.

It uses the computer's own speech command: `spd-say` on Linux, from speech-dispatcher, which most desktops install; `say` on a Mac. Where there is none, the game says so once in the log and stays silent. The voice speaks on the computer the game runs on, so play on your own computer to hear it, not over SSH.

**The windows are read too.** The help, this manual and the whole log each say their name and their keys as they open, then what they show. As you scroll, each paragraph is said once, whole, when it comes into view. `PgDn` goes on by a page. `Tab` in the manual goes to the next part and reads from there. In the log, `↑` and `↓` step through the entries, and the voice reads the one you reach. F2 or Ctrl-R says the page again.

## Where things are kept

In your data folder (`~/.local/share/dogwatch` on Linux and macOS, `%APPDATA%\dogwatch` on Windows): `save.ron`, the game in progress as its seed and your moves; `kept/`, the game of the other kind set aside, in the same form; `records.ron`, your records; `settings.ron`, your options; `games/`, your own games; and `posters/`, your own posters. A file that will not read is set aside, never lost, and the log says so.

## For the curious

The workings are written down for anyone who wants to check them. In the source, `docs/teaching/` explains the probability, the random generators and the algorithms, with exercises against the code, and `docs/math/` proves the claims: the shuffle exactly uniform, the odds of an unseen card, cribbage's scoring and its 29, and the survey's margins.
