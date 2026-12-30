# MATRIX for Irssi

**5.7.0 FINAL** · [Download the script](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl) · [Download the ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/SHA256SUMS) · [Release notes](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.0) · [Website](https://matrixirc.org) · [Documentation](https://docs.matrixirc.org) · [Roadmap](https://roadmap.matrixirc.org) · [Issues](https://issues.matrixirc.org) · [Website ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-Website.zip)

MATRIX brings your networks, channels, private messages and reminders into one Irssi sidebar. Click a conversation to switch windows, open `[i]` to manage the current channel or use the Inbox to find a mention across networks.

[![MATRIX inbox for mentions and private messages across IRC networks](docs/media/inbox.gif)](docs/demo.md)

[See the panels](docs/demo.md) · [Read the quick start](docs/quick-start.md) · [Visit the project website](https://matrixirc.org/)

## [5.7.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.0) · 30 December 2026

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

On Desktop, **Profiles** now precedes **System**. The last item is **Menu → System → Take the Red Pill** (Ctrl+R), just below Help. A narrow sidebar may show **Red Pill**. GNU Screen appears only inside Screen. Mobile keeps its previous order and has no Red Pill entry.

**Alt+← / Alt+→** cycles through private conversations in MATRIX. In Red Pill it wraps through joined channels in window-number order, skipping Status and PMs. Use `/matrixnavleft` and `/matrixnavright` if your terminal intercepts the keys. Drafts and cursor positions stay with their conversations, even on identically named channels on different networks.

[How to copy in Windows Terminal, PuTTY and KiTTY](docs/user-guide.md#red-pill) · [Factory settings](docs/user-guide.md#factory57) · [Release notes](docs/release-5.7.0.md)

**[Local logs](docs/user-guide.md#ch-26)** · An unusually long network or conversation name no longer stops MATRIX logging or clears pending messages from other conversations. Actions such as `* oper waves` keep the sender’s name. MATRIX still masks sensitive message content and ambiguous phrases such as `secret recipe`.

## On a phone or a narrow terminal

Use `/matrix mobile status` to see the current layout. In Mobile, tap **[#]** or type `/mm c`, then use the address shown in the list, for example `/mm go 2`. Open alerts with `/mm a` and return to the conversation with `/mm x`. If another script uses `/mm`, use `/matrix mobile menu` and `/matrix mobile c`.

Auto leaves Desktop below 90 columns or 21 rows. It returns at 100 × 24. Use `/matrix mobile off` for the full settings menu and `/matrix mobile auto` to restore automatic switching. **Auto Privacy pauses in Mobile.** Manual Privacy and the one-shot timer still work.

[Mobile guide](docs/user-guide.md#mobile) · [Polski](docs/user-guide-pl.md#mobile) · [Italiano](docs/user-guide-it.md#mobile) · [Deutsch](docs/user-guide-de.md#mobile)

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The palettes keep separate colour choices. Back up your setup with **Save As** before resetting the default profile. A reset also turns off MATRIX logging and both privacy timers.

### [Terminal checks](docs/testing-5.7.0.md)

Tested on Debian with Irssi, directly and in GNU Screen. The previous build also ran in PuTTY GTK on Linux. Native Windows builds of PuTTY, KiTTY and Windows Terminal, macOS and BSD were outside this test run. The test report lists which terminal profiles were exercised on Linux. For the right-hand nicklist, 5.7.0 checks `/usr/bin/screen` and `/bin/screen`. [Additional installation paths and platform support](https://github.com/emiksel/matrix-irssi/issues/2) are planned for 5.7.1.

## Install

Use Irssi with Perl support and a UTF-8 terminal. For the right-hand nicklist, start Irssi inside GNU Screen. The left sidebar works independently.

**Upgrading?** Back up your Irssi configuration, scripts and `~/.irssi/matrix/`. Check `/script list` and unload the previous MATRIX script by its actual name. Remove its old autorun link. Keep one active copy. See [setup and recovery](docs/setup.md).

Run the first block in a fresh directory in your shell. Verify the script before loading it. If you use `irssi --home`, adjust the configuration paths. Enable autorun only after a successful manual load.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl &&
printf '%s\n' '29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.7.0.pl "$HOME/.irssi/scripts/matrix-5.7.0.pl"
```

**Irssi**

```text
/script load matrix-5.7.0.pl
/matrix doctor
/matrixhelp
```

**Autorun**

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.7.0.pl "$HOME/.irssi/scripts/autorun/matrix-5.7.0.pl"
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
| Logging / Privacy Timer / Auto Privacy / Auto Save | Off | Off |

Use **Save As** to back up your setup first. **Menu → Manage profiles → Factory reset → Reset default** replaces `default` for both palettes. Auto Save, MATRIX logging, Privacy Timer and Auto Privacy switch off. Log filters and note options return to factory values. Other named profiles, existing logs, notes and reminder times are preserved. Irssi’s own logging is independent. **`/matrix profile reset` applies immediately.**

[Full release notes](docs/release-5.7.0.md) · [Test report](docs/testing-5.7.0.md) · [Source map](docs/source-map.md)

## Documentation

| Language | Guide | Navigation | Commands | Code | Release | Roadmap |
| --- | --- | --- | --- | --- | --- | --- |
| English | [User guide](docs/user-guide.md) | [Menu map](docs/menu-map.md) | [Commands](docs/commands.md) | [Source map](docs/source-map.md) | [Release notes](docs/release-5.7.0.md) | [Roadmap](docs/roadmap.md) |
| Polski | [Instrukcja obsługi](docs/user-guide-pl.md) | [Mapa Menu](docs/menu-map-pl.md) | [Polecenia](docs/commands-pl.md) | [Mapa skryptu](docs/source-map-pl.md) | [Opis wydania](docs/release-5.7.0-pl.md) | [Plan rozwoju](docs/roadmap-pl.md) |
| Italiano | [Guida utente](docs/user-guide-it.md) | [Mappa dei menu](docs/menu-map-it.md) | [Comandi](docs/commands-it.md) | [Mappa dello script](docs/source-map-it.md) | [Note di rilascio](docs/release-5.7.0-it.md) | [Piano di sviluppo](docs/roadmap-it.md) |
| Deutsch | [Benutzerhandbuch](docs/user-guide-de.md) | [Menüübersicht](docs/menu-map-de.md) | [Befehle](docs/commands-de.md) | [Skriptübersicht](docs/source-map-de.md) | [Versionshinweise](docs/release-5.7.0-de.md) | [Entwicklungsplan](docs/roadmap-de.md) |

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

Developed by **[mxl](https://github.com/emiksel)**. The integrated nicklist builds on Wouter Coekaerts’ nicklist 0.4.6. MATRIX is distributed under the [GNU General Public License, version 2](LICENSE). The site includes separate licences for [Inter](website/assets/Inter-LICENSE.txt) and [DM Mono](website/assets/DMMono-LICENSE.txt).
