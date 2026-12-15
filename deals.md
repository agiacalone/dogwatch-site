---
title: How the deals are made
summary: How Dog Watch shuffles with ChaCha20, where its seeds come from, and what a seed can and cannot promise.
---

# How the deals are made

*The cipher, the seed, and what they can and cannot promise.*

Card players check the shuffle, and engineers check the arithmetic. This page is for both. The proofs behind it come with the game's source: `docs/math/` proves each claim, and `docs/teaching/` walks through the code with exercises.

## In short

- Every deal is shuffled with **ChaCha20**, the stream cipher the IETF standardises in [RFC 8439](https://www.rfc-editor.org/rfc/rfc8439), at its full twenty rounds.
- Each card's place is drawn **exactly**, so the shuffle favours no order of the deck.
- A fresh deal's **seed comes from your computer's own random source**, never the clock: 256 bits, the cipher's whole key, with room for every order of a pack. A game of two packs takes three keys.
- Every deal is **named by its seed**, so it can be shared and played again.

## A deal has a number

The header names the deal by its seed's first two groups, `deal EJ4E-WE12…`. The order `seed` and the log show the whole name, written like a serial code, in groups of four letters and digits:

`EJ4E-WE12-6QGM-XHQ6-0FDV-VGNT-E8HN-9VDZ-VAGM-54BK-6X44-34BW-QDG0-CF0V`

Where the name is wider than the log, it breaks between its groups of four, so every character shows, even on a phone. Type it at a table, or paste it, and you get that deal, so a shipmate can play the same cards. The name is 56 characters for each of the seed's keys, and the last four are a check: a wrong character, or two swapped, is refused, so a mistyped name never deals another deal. Small letters, spaces and missing dashes are fine, and I, L and O are read as 1, 1 and 0. A plain number such as `deal 45` is a deal too, and so is a seed in up to 16 hex digits, as deals were named before. The order `seed` says where the deal you are playing came from and how to come back to it, and a won or stuck deal says the same.

The name is long because the seed is wide. A deck of 52 has 52! orders, about 8.07 × 10<sup>67</sup>, or 2<sup>225.6</sup>. A fresh seed has 256 bits, about 1.4 billion seeds for each order, so there is room for every one.

## The shuffle

The deck is shuffled by Fisher and Yates's method: each place in turn takes a card drawn from those not yet placed. With exactly uniform draws, that gives every order of the deck the same chance.

Turning a generator's 32-bit words into a draw from, say, 52 cards is where most programs go slightly wrong. Taking the remainder, `random % 52`, favours some cards, because 2<sup>32</sup> is not a multiple of 52. Dog Watch builds its random library, [`rand`](https://docs.rs/rand/0.10.4/rand/), with [the feature that makes each draw exact](https://docs.rs/crate/rand/0.10.4/features): [Canon's method](https://docs.rs/rand/0.10.4/src/rand/distr/uniform_int.rs.html), run until the carry is settled. Given uniform words from the generator, every card's place is drawn exactly, and so is every deal.

## The cipher

A random number generator in a program is almost never random. It is a small machine with a state, a rule that steps it, and a rule that reads a number out. Start it from the same seed and it gives the same numbers, which is what makes a deal replayable. A good generator's numbers cannot be told from true randomness by any practical test; a bad one's have patterns.

ChaCha20 is a cipher, designed so that its output cannot be told from random without its key. Cryptographers have attacked ChaCha in public since [Bernstein published it in 2008](https://cr.yp.to/chacha.html). The best published attacks reach reduced versions of seven rounds, and ChaCha20 runs twenty. That is the evidence. It is not a proof, and nobody has a proof for any practical cipher.

## What a seed cannot promise

- **A deal you can replay is not a secret.** The header shows the seed on purpose. Anyone with the number and the code can work out every face-down card. The cipher is there so the deals behave like a fair deck, not to hide them.
- **Room is a count; that every order comes is a belief about the cipher.** A seed of *b* bits can deal at most 2<sup>*b*</sup> orders, whatever the cipher does. That is why Dog Watch's seeds are wide: a 64-bit seed, as Dog Watch's seeds once were, reaches at most 2<sup>64</sup> of a deck's 2<sup>225.6</sup> orders. The [`rand_chacha` documentation](https://docs.rs/rand_chacha/0.10.0/rand_chacha/) warns about exactly that: "`seed_from_u64` is not suitable for usage where security is important". With 256 bits there is room for every order. That every order then comes, each about equally often, rests on ChaCha20 behaving like a random function of its key: a standard assumption, not a theorem.
- **Two packs need more.** Spider and Forty Thieves shuffle 104 cards, about 2<sup>499.5</sup> distinct orders. One 256-bit key reaches fewer than one in 10<sup>73</sup> of them, so a fresh deal there takes three keys, 768 bits, and Spider in one or two suits takes two. The generator combines the keys' ChaCha20 streams with XOR, which is never weaker than its strongest key: anyone who could tell the combined stream from random could tell that key's stream from random too, by working out the others and XORing them in.
- **A short seed reaches less.** A number you type, a lesson's deal and Microsoft's numbered deals are short seeds, and each deals the cards it always dealt.

## Microsoft's FreeCell deals

In FreeCell, `deals microsoft` switches to Microsoft's 32,000 numbered deals, dealt by the generator Microsoft's FreeCell used, reproduced to the bit and checked against the layouts players have published. `deals strong` switches back. Deal 11982 is the one that cannot be won.

They are there for fun, and to show the difference between a good generator and a weak one. Microsoft's deal *n* came from the C library's `rand`, seeded with *n*: a linear congruential generator that multiplies its state by 214013, adds 2531011, keeps 31 bits, and gives out only 15 of them.

- **Only 32,000 deals.** The deal is a function of its number.
- **A small bias.** A draw from 0 to 32,767, taken modulo 52, gives the first eight places 631 chances in 32,768 and the other 44 places 630. That is about 1.6 parts in a thousand, and it would be there even if the draws were perfect.
- **A few cards give the deal away.**

| First cards known | Deals named by them alone |
|---|---|
| 2 | 0 |
| 3 | 25,034 |
| 4 | 31,924 |
| 5 | all 32,000 |

So five cards tell you the deal, and the deal tells you every card. In FreeCell every card is face up anyway, so this costs nothing. If this generator dealt Klondike, a player who noted five cards could know every face-down card.

## How other programs deal

The patience programs first, read from each program's source where it is public. Microsoft's Solitaire and the Solitaire Collection do not say how they deal.

| Program | Generator | A fresh seed from | Shuffle |
|---|---|---|---|
| **Dog Watch** | ChaCha20, a stream cipher | The operating system, 256 bits a key, the cipher's whole key; three keys for two packs | Fisher-Yates, exactly uniform |
| PySolFC 3.7 | Mersenne Twister; Microsoft's for deals below 32,000 | The clock | Fisher-Yates, with a bias near *n* / 2<sup>53</sup> |
| PySol 4.82 | A 64-bit linear congruential generator | The clock | Fisher-Yates, with a bias near *n* / 2<sup>31</sup> |
| Microsoft FreeCell, Windows 3.1 to 7 | The C library's, 15 bits of output | Not documented | A Fisher-Yates variant, with modulo bias |
| AisleRiot (GNOME) | Mersenne Twister | 128 bits from the operating system | Fisher-Yates, unbiased; deals have no numbers |
| KPatience (KDE) | Microsoft's, for every game | The operating system | Fisher-Yates, with modulo bias |
| tty-solitaire | The C library's `rand()` | The clock, every deal | Not Fisher-Yates: it cannot be even |
| csol | The C library's `rand()` | The clock | Uniform but for modulo bias |

Of these, only Dog Watch and AisleRiot draw without bias and seed from the operating system, and AisleRiot's deals cannot be named or shared. Of these, only Dog Watch uses a cryptographic generator. A Mersenne Twister passes ordinary statistical tests, but anyone who sees 624 of its outputs can predict the rest.

Sources: [PySolFC](https://github.com/shlomif/PySolFC) and [`pysol_cards`](https://pypi.org/project/pysol-cards/); [Debian's copy of PySol 4.82.1](https://sources.debian.org/src/pysol/); Jim Horne's FreeCell shuffle and Michael Keller's FreeCell FAQ, at [solitairelaboratory.com](https://www.solitairelaboratory.com/fcfaq.html); [AisleRiot](https://gitlab.gnome.org/GNOME/aisleriot) and GLib's [`grand.c`](https://gitlab.gnome.org/GNOME/glib/-/blob/main/glib/grand.c); [KPatience](https://invent.kde.org/games/kpat) and Qt's [`QRandomGenerator` documentation](https://doc.qt.io/qt-6/qrandomgenerator.html); [tty-solitaire](https://github.com/mpereira/tty-solitaire); [csol](https://github.com/nielssp/csol).

## How a cribbage program deals

Cribbage Pro is the one cribbage program we know of that publishes its whole method, Fair Shuffle version 1: a specification, a reference verifier in Python, test vectors and a statistical audit. We read its published release, not the app itself.

| | Dog Watch | Cribbage Pro |
|---|---|---|
| Generator | ChaCha20, a stream cipher | HMAC-DRBG with SHA-256, a generator NIST standardises (SP 800-90A) |
| A fresh secret from | The operating system, 256 bits, the cipher's whole key | The operating system, 256 bits, mixed with a quantum source when one is to hand; the player adds a value, and online so does the opponent |
| Deals possible | Room for every order of the pack | Room for every order of the pack |
| Shuffle | Fisher-Yates, each draw exact | Fisher-Yates, each draw exact by rejection |
| The player can check | The seed, shown from the first card: any deal can be replayed, shared or studied | A commitment shown before play and the secret after it, so every deck can be recreated and checked; signed receipts online, and an offline verifier |

- **Level:** both draw without bias from a cryptographic generator, and both seed with 256 bits, enough for every order of a pack.
- **Where Cribbage Pro is ahead:** its commitment lets a player online prove that the server did not choose the cards, which a game with a server must offer. And it publishes statistics from 100,000 rounds, with the tests chosen before the results were seen; Dog Watch publishes its proofs, but no such audit of its own deals.
- **Where Dog Watch is ahead:** its seed is in plain view from the first card, so a deal is a name you can replay or share, and its source is public. It has no server, so a game alone needs no commitment.

Source: Cribbage Pro's [fairness page](https://www.cribbagepro.net/fairness.html) and its published release, from its [verification page](https://www.cribbagepro.net/fairness/verify.html): the specification's sections on the fresh secret and on deriving the deck.
