---
title: About
summary: Who builds Dog Watch, and the key he signs his work with.
---

# About

*Who builds Dog Watch, and the key he signs his work with.*

## Anthony Giacalone

I'm Anthony Giacalone. By day I lecture in computer science at Cal State Long Beach, where I teach operating systems and computer security. I'm also a ham radio operator, N6SH.

Dog Watch is the companion to [Ghost Boat](https://ghost-boat.com), my submarine game set in space: the card games its crew play in the dog watches, the two short evening watches of a long, quiet patrol. Cribbage is the Navy's game, so it leads. Both games run in a terminal on Linux, macOS and Windows, and I'm their only developer. They are built the way a professional team builds software, with requirements, design documents, reviews and tests. Dog Watch shows its workings, from the cipher that shuffles the deck to the odds of every game, so you can check the maths yourself.

The two Lunas, the boat's cat and the Kelpie, are named for real ones.

Write to me at [command@ghost-boat.net](mailto:command@ghost-boat.net). Players gather on [the Ghost Boat Discord](https://discord.gg/xZev6bc79A), where Dog Watch has its own channel, #dog-watch; come and say hello.

## The signing key

I sign my work with this OpenPGP key: the commits and release tags in the game's repositories, and the commits to this website, which GitHub shows as Verified. It is the same key that signs Ghost Boat.

| Key | [anthony-giacalone-ghost-boat.asc](assets/keys/anthony-giacalone-ghost-boat.asc) |
| User ID | Anthony Giacalone (Ghost Boat) &lt;anthony@ghost-boat.net&gt; |
| Fingerprint | `48E7 0D30 E266 1E39 417F ED78  8077 14CC 06F7 408D` |
| Type | Ed25519, for signing only: it cannot encrypt, so write to me in ordinary mail |
| Valid until | 8 November 2028 |

Compare the fingerprint you import with the one above, character by character, before you trust it. This website's source is public, so you can check its signatures yourself:

```sh
curl -sO https://dog-watch.net/assets/keys/anthony-giacalone-ghost-boat.asc
gpg --import anthony-giacalone-ghost-boat.asc
gpg --fingerprint anthony@ghost-boat.net
git clone https://github.com/agiacalone/dogwatch-site
git -C dogwatch-site log --show-signature -1
```

A commit I signed shows `Good signature from "Anthony Giacalone (Ghost Boat)"`. The play-test builds are not signed yet.
