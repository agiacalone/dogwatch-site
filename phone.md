---
title: "On a phone"
summary: "How to play Dog Watch from a phone's terminal app, over SSH."
---

# Playing Dog Watch on a phone

Dog Watch runs on a computer: Linux, macOS or Windows. There is no app for the phone itself. You play from the phone by connecting to that computer with a terminal app, over SSH. The game sees the phone's narrow screen and lays itself out for it.

It has been played this way in ShadowTerm on an iPhone, held upright. Other terminal apps should work if they do what step 2 asks.

## What you need

- A computer that runs Dog Watch and that you can reach over SSH.
- A terminal app on the phone that speaks SSH. On an iPhone or iPad, ShadowTerm and Blink are two. On Android, Termux has SSH built in; we have not tried it yet.

## 1. Let the phone connect to the computer

Turn on the computer's SSH server:

- **macOS:** System Settings, General, Sharing, then turn on Remote Login.
- **Linux:** install and start the OpenSSH server (the package is usually `openssh-server`, the service `sshd`).
- **Windows 10 and 11:** add the optional feature OpenSSH Server, then start the `sshd` service.

Find the computer's address on your network, and add it to the phone's terminal app as a new connection, with your user name on the computer. A key is safer than a password: most terminal apps can make one and show you the public half to add to the computer's `~/.ssh/authorized_keys`.

To play away from home, reach your home network through a VPN such as WireGuard. Opening SSH to the whole internet invites strangers to guess your password.

## 2. Set up the terminal app

- **Touches as mouse clicks.** Look for a setting called mouse reporting, mouse mode, or touches as mouse. With it on, a tap on a card, a tab, a key on the key bar or a menu row works as a click. Dog Watch's own Options, Mouse, must be on too; it is unless you turned it off.
- **A row of extra keys.** Most apps add a bar above the on-screen keyboard with `Esc`, `Tab`, `Ctrl` and the arrows. Dog Watch needs `Esc` and the arrows most.
- **The font size.** Pick a size that gives about 40 to 50 columns with the phone upright. 40 columns by 24 rows is the least Dog Watch promises.

## 3. Start the game

Connect, then start Dog Watch as you do at the computer, from its folder:

```
./dogwatch
```

Below 80 columns it takes the phone layout by itself. If your screen is wider than that and you still want it, start with `--mobile`, or turn on Options, Mobile.

## Playing

The manual's part "On a phone" tells what you will see: the windows in one column, tabs for what does not fit, narrow cards, and the key bar. In short:

- Tap a card to choose it, and tap the keys on the key bar. At a patience, a double tap on a card makes its obvious move, home first, as a double-click does.
- At a patience, tap `H hint` on the key bar for a hint from the solver: it picks the cards up, and a tap where they go makes the move.
- Tap a tab to show that window. `Esc` brings back the table.
- Tap the log to read all of it, and tap again to close it.
- At cribbage, once a hand is counted, a tap anywhere deals the next one.
- Iron, the challenge with no undo and no help, is in Options; the header says IRON while a game is played in it.
- With the on-screen keyboard up, the screen keeps only the header, the log's last lines and the line you type on.

The game is kept after every move. If the connection drops, connect again and choose Continue: you lose nothing.

The flat themes, Combat Box and CAVU, read especially well on a small screen. Press `T` to try them.

## If something looks wrong

- **The windows sit side by side, squeezed.** The screen is 80 columns or wider. Make the font larger, or start with `--mobile`.
- **Taps do nothing.** Turn on the app's mouse reporting, and check Options, Mouse.
- **The colours look wrong or washed out.** Some apps show only 256 colours. Start with `--colour 256`, or set it in Options.
- **The card suits show as boxes or question marks.** The app's font lacks them. Start with `--cards ascii`, which writes `10h` and `AS`.
- **A few characters stay behind after a change of theme.** That should not happen any more; if it does, the app's own refresh clears it. Tell us which app it was.
