# MATRIX for Irssi

**5.7.1 FINAL** · [Download the script](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl) · [Download the ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/MATRIX-5.7.1-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/SHA256SUMS) · [Release notes](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1) · [Website](https://matrixirc.org) · [Documentation](https://docs.matrixirc.org) · [Roadmap](https://roadmap.matrixirc.org) · [Issues](https://issues.matrixirc.org)

MATRIX brings your networks, channels, private messages and reminders into one Irssi sidebar. Click a conversation to switch windows, open `[i]` to manage the current channel or use the Inbox to find a mention across networks.

[![MATRIX inbox for mentions and private messages across IRC networks](docs/media/inbox.gif)](docs/demo.md)

[See the panels](docs/demo.md) · [Read the quick start](docs/quick-start.md) · [Visit the project website](https://matrixirc.org/)

## [5.7.1 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1) · 31 December 2026

**[Native Irssi logging](docs/user-guide.md#ch-26)** · Menu → System → Logs → Logging now controls `/set autolog ON` and `/set autolog OFF`. MATRIX no longer creates a second archive or replaces ordinary messages with `[redacted]`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings.

Check `/set autolog_path` for the file names, `/set autolog_level` for message types and `/set autolog_ignore_targets` for exclusions. Review these settings before enabling logging. Hidden channels, PMs and messages received during Privacy may be recorded. MATRIX no longer masks words or credentials in message text. Review separately opened logs with `/log`. They can continue when autolog is off.

**Reload** · With unchanged settings, `/reload` preserves Red Pill, drafts, window numbers, the last valid `/matrixundo` operation, colours and alignment. Compact menus keep the current page. The divider stayed clear in the reload tests. Changes saved on disk still apply.

**GNU Screen** · MATRIX checks additional installation directories and trusted absolute entries in `PATH`. Terminal sizing uses the operating system and Perl architecture. After resizing or reattaching with `screen -r`, check the right nicklist and mouse with `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

**Mouse input** · Clicking after Esc no longer leaves coordinates such as `0;126;28M` in the input line in the tested cases, including missing bindings and split reports. Irssi keeps its paste confirmation.

### Copy a conversation

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

**Alt+← / Alt+→** cycles through private conversations in MATRIX. In Red Pill it wraps through joined channels in window-number order, skipping Status and PMs. Use `/matrixnavleft` and `/matrixnavright` if your terminal intercepts the keys. Drafts and cursor positions stay with their conversations, even on identically named channels on different networks.

[How to copy in Windows Terminal, PuTTY and KiTTY](docs/user-guide.md#red-pill) · [Factory settings](docs/user-guide.md#factory57) · [Release notes](docs/release-5.7.1.md)

## On a phone or a narrow terminal

Use `/matrix mobile status` to see the current layout. In Mobile, tap **[#]** or type `/mm c`, then use the address shown in the list, for example `/mm go 2`. Open alerts with `/mm a` and return to the conversation with `/mm x`. If another script uses `/mm`, use `/matrix mobile menu` and `/matrix mobile c`.

Auto leaves Desktop below 90 columns or 21 rows. It returns at 100 × 24. Use `/matrix mobile off` for the full settings menu and `/matrix mobile auto` to restore automatic switching. **Auto Privacy pauses in Mobile.** Manual Privacy and the one-shot timer still work.

[Mobile guide](docs/user-guide.md#mobile) · [Polski](docs/user-guide-pl.md#mobile) · [Italiano](docs/user-guide-it.md#mobile) · [Deutsch](docs/user-guide-de.md#mobile)

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The palettes keep separate colour choices. A factory reset leaves Irssi autolog unchanged.

### [Terminal checks](docs/testing-5.7.1.md)

The 30-minute comparison used Irssi 1.4.5 on Debian 13, directly and in GNU Screen 4.9.1. Native macOS, BSD and Windows terminals were outside this test.

## Install

Use Irssi with Perl support and a UTF-8 terminal. For the right-hand nicklist, start Irssi inside GNU Screen. The left sidebar works independently.

**Upgrading?** Back up your Irssi configuration, scripts and `~/.irssi/matrix/`. Check `/script list` and unload the previous MATRIX script by its actual name. Remove its old autorun link. Keep one active copy. See [setup and recovery](docs/setup.md).

Run the first block in a fresh directory in your shell. Verify the script before loading it. If you use `irssi --home`, adjust the configuration paths. Enable autorun only after a successful manual load.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl &&
printf '%s\n' '800028aa2db154b1c2cd0e75a7e3405c647bb69f31824cbdf5d468f7427db2c9  matrix-5.7.1.pl' | sha256sum -c - &&
install -Dm644 matrix-5.7.1.pl "$HOME/.irssi/scripts/matrix-5.7.1.pl"
```

**Irssi**

```text
/script load matrix-5.7.1.pl
/matrix doctor
/matrix logs status
/matrixhelp
```

**Autorun**

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.7.1.pl "$HOME/.irssi/scripts/autorun/matrix-5.7.1.pl"
```

## Channel order, profiles and input

On Desktop, MATRIX groups ordinary channel windows by network and moves private windows after them. Joining or leaving a channel can renumber later networks. Empty buffers are reused or moved without losing history. Park (`/pin`) moves a channel into the pinned group at the top of its network. `/unpin` restores its previous position where possible. Fixed, named, sticky or special windows may still reserve numbers. Use `/window list` to check.

Pressing **Esc** just before a mouse click could insert a raw SGR mouse report into the input line. MATRIX now handles this sequence, including split reports. Bracketed Paste keeps pasted control characters from switching views. Irssi still handles multiline confirmation. Save As and Rename check the whole pasted name and require a separate confirmation. Unloading restores native bars, clock and theme.

| Control | 256 Colours | ANSI 16 |
| --- | --- | --- |
| Appearance → Style | Classic | Classic |
| Nicklist → Nick order | Activity · 20 · 10 min | Activity · 20 · 10 min |
| Nicklist → Nick colours / Activity / Divider | Classic / Lime / Default | Bright Green / Bright Cyan / Default |
| Nicknames → Nick colours / WHOIS | White / Active window | Bright White / Active window |
| Sidebar → Active arrow / Selection lines | Classic / Classic | Bright Green / Green |
| Sidebar → Menu | Neon | Bright Green |
| Effects → Typing Effects | On · Style · 35 ms | On · Style · 80 ms |
| Colour settings → Clock / Info Bar | Neon / Silver | Bright Green / White |
| Colour settings → Info Bar → Mentions | Classic | Green (ANSI 2) |
| Events → Quit / Event details → Brackets | Neon / Classic | Bright Green / Bright Green |
| Event details → JOIN / PART / QUIT Ident@Host | White / Minimal / Dark | Bright White / White / White |
| Event details → Reason | #40 | Bright Green |
| Privacy Timer / Auto Privacy / Auto Save | Off | Off |

Back up the active profile with **Save As**. **Menu → Manage profiles → Factory reset → Reset default** replaces `default` in both palettes, turns off Auto Save and both Privacy timers, and resets note options. Other named profiles, notes, reminder times and Irssi autolog stay intact. `/matrix profile reset` applies immediately.

[Full release notes](docs/release-5.7.1.md) · [Test report](docs/testing-5.7.1.md) · [Source map](docs/source-map.md)

## Documentation

| Language | Guide | Navigation | Commands | Code | Release | Roadmap |
| --- | --- | --- | --- | --- | --- | --- |
| English | [User guide](docs/user-guide.md) | [Menu map](docs/menu-map.md) | [Commands](docs/commands.md) | [Source map](docs/source-map.md) | [Release notes](docs/release-5.7.1.md) | [Roadmap](docs/roadmap.md) |
| Polski | [Instrukcja obsługi](docs/user-guide-pl.md) | [Mapa Menu](docs/menu-map-pl.md) | [Polecenia](docs/commands-pl.md) | [Mapa skryptu](docs/source-map-pl.md) | [Opis wydania](docs/release-5.7.1-pl.md) | [Plan rozwoju](docs/roadmap-pl.md) |
| Italiano | [Guida utente](docs/user-guide-it.md) | [Mappa dei menu](docs/menu-map-it.md) | [Comandi](docs/commands-it.md) | [Mappa dello script](docs/source-map-it.md) | [Note di rilascio](docs/release-5.7.1-it.md) | [Piano di sviluppo](docs/roadmap-it.md) |
| Deutsch | [Benutzerhandbuch](docs/user-guide-de.md) | [Menüübersicht](docs/menu-map-de.md) | [Befehle](docs/commands-de.md) | [Skriptübersicht](docs/source-map-de.md) | [Versionshinweise](docs/release-5.7.1-de.md) | [Entwicklungsplan](docs/roadmap-de.md) |

Menu section headings group the items below them. The text of controls is preserved in English to match Irssi. For project links, type `/matrixhelp` or `/matrix help`.

## Quick checks

| Task | Where to start |
| --- | --- |
| Check terminal, Screen and mouse state | `/matrix doctor` |
| Change the arrow and lines together | Menu → Sidebar → Channels → Active indicator |
| Adjust the cursor and input colours | Menu → Effects → Typing Effects |
| Show the right-hand separator | Menu → Nicklist → Colours → Divider → Style |
| Open desktop settings | `/matrix menu` |
| Read an alert | `/inbox` |
| Save your colours | Menu → Save As |
| Set a reminder | Menu → Messages → Notes → + Add note |
| Change inactivity settings | Menu → Automation → Privacy |
| Copy chat in full width | Ctrl+R, drag to select, then follow [your terminal’s copy settings](docs/user-guide.md#red-pill) |

Privacy masks the interface. Network traffic and enabled logging can continue. Keep your Irssi data directory private. Before reporting a problem, remove any real conversations, note text, hostnames and credentials.

[Changelog](CHANGELOG.md) · [Development roadmap](ROADMAP.md) · [Previous releases](https://github.com/emiksel/matrix-irssi/releases) · [File an issue](https://github.com/emiksel/matrix-irssi/issues/new/choose)

## Credits

Developed by **[mxl](https://github.com/emiksel)**. The integrated nicklist builds on Wouter Coekaerts’ nicklist 0.4.6. MATRIX is distributed under the [GNU General Public License, version 2](LICENSE).
