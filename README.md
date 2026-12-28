# MATRIX for Irssi

**5.5.0 FINAL** · [Download the script](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/matrix-5.5.0.pl) · [Download the ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/MATRIX-5.5.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/SHA256SUMS) · [Release notes](https://github.com/emiksel/matrix-irssi/releases/tag/v5.5.0) · [Website](https://matrixirc.org) · [Documentation](https://docs.matrixirc.org) · [Roadmap](https://roadmap.matrixirc.org) · [Issues](https://issues.matrixirc.org)

MATRIX brings your networks, channels, private messages and reminders into one Irssi sidebar. Click a conversation to switch windows, open `[i]` to manage the current channel or use the Inbox to find a mention across networks.

[![MATRIX browser demo with two networks, conversations and a nicklist](website/assets/poster.jpg)](https://matrixirc.org/#demo)

[Watch the guided tour](https://matrixirc.org/#demo) · [Try it in your browser](https://matrixirc.org/#interactive) · [See the Irssi panels](docs/demo.md)

The browser examples use fictional traffic. The [website source](website/README.md) runs locally without a build step.

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The first switch to ANSI 16 maps existing colours to their closest basic or bright equivalents. Each palette keeps its own style and colour choices. On a narrow sidebar look for Mode. The mark `[x]` shows the active choice. Select **Save As** for a new profile, then **Save Matrix** or **Auto Save** to keep changes. Irssi’s `/save` alone does not save a MATRIX profile.

## Install

Use Irssi with Perl support and a UTF-8 terminal. For the right-hand nicklist, start Irssi inside GNU Screen. The left sidebar works independently.

**Upgrading?** Back up your Irssi configuration, scripts and `~/.irssi/matrix/`. Check `/script list` and unload the previous MATRIX script by its actual name. Remove its old autorun link. Keep one active copy. See [setup and recovery](docs/setup.md).

Run the first block in a fresh directory in your shell. Verify the script before loading it. If you use `irssi --home`, adjust the configuration paths. Enable autorun only after a successful manual load.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/matrix-5.5.0.pl &&
printf '%s\n' '371ac395b3483f121de9f19b8ee3f536d85c5d3b44352d5980da12a22051e10d  matrix-5.5.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.5.0.pl "$HOME/.irssi/scripts/matrix-5.5.0.pl"
```

**Irssi**

```text
/script load matrix-5.5.0.pl
/matrix doctor
/matrixhelp
```

**Autorun**

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.5.0.pl "$HOME/.irssi/scripts/autorun/matrix-5.5.0.pl"
```

## What changed since 5.4.0

- **Two colour palettes.** Auto selects 256 Colours when the terminal entry advertises 256, direct or truecolor support. Otherwise it selects ANSI 16. Switch to ANSI 16 for a terminal’s basic and bright colours. Each palette keeps its own style, nickname colours and reminder colour. Saved profiles keep their mode, including Auto.
- **Menu and sidebar.** Set network brackets, Status brackets, the channel separator and selection lines separately. The six Personalisation entries now group related controls. Back remembers the parent page. Activity options appear when that sort order is selected.
- **Privacy.** Set Rain, Stars and the clock independently of the conversation. Restore the reading position after wrapping, resizing or `/clear`. Selecting a channel just after unlocking starts its Window transition in the same redraw.
- **Notes.** New notebooks follow the Irssi process time zone. Switching between Local, UTC and Europe/London preserves reminder deadlines. Alert colours are shared across profiles within each palette.
- **Message protection.** Recognised server NOTICE messages, including connection messages and server CTCP replies, no longer count towards user flood limits. User limits and Irssi ignore rules remain in effect. Log filtering also recognises sensitive commands separated by tabs.
- **Navigation and display.** A channel drag or undo schedules a single save after 1.1 seconds of inactivity. The GNU Screen nicklist recovers faster after resizing. Switching palettes cancels incomplete clicks and refreshes the colours of existing Status lines.

[Release notes](docs/release-5.5.0.md) · [Test report](docs/testing-5.5.0.md) · [Source map](docs/source-map.md)

## Documentation

| Language | Guide | Navigation | Commands | Code | Release | Roadmap |
| --- | --- | --- | --- | --- | --- | --- |
| English | [User guide](docs/user-guide.md) | [Menu map](docs/menu-map.md) | [Commands](docs/commands.md) | [Source map](docs/source-map.md) | [Release notes](docs/release-5.5.0.md) | [Roadmap](docs/roadmap.md) |
| Polski | [Instrukcja obsługi](docs/user-guide-pl.md) | [Mapa Menu](docs/menu-map-pl.md) | [Polecenia](docs/commands-pl.md) | [Mapa skryptu](docs/source-map-pl.md) | [Opis wydania](docs/release-5.5.0-pl.md) | [Plan rozwoju](docs/roadmap-pl.md) |
| Italiano | [Guida utente](docs/user-guide-it.md) | [Mappa dei menu](docs/menu-map-it.md) | [Comandi](docs/commands-it.md) | [Mappa dello script](docs/source-map-it.md) | [Note di rilascio](docs/release-5.5.0-it.md) | [Piano di sviluppo](docs/roadmap-it.md) |
| Deutsch | [Benutzerhandbuch](docs/user-guide-de.md) | [Menüübersicht](docs/menu-map-de.md) | [Befehle](docs/commands-de.md) | [Skriptübersicht](docs/source-map-de.md) | [Versionshinweise](docs/release-5.5.0-de.md) | [Entwicklungsplan](docs/roadmap-de.md) |

Menu section headings group the items below them. The text of controls is preserved in English to match Irssi. For project links, type `/matrixhelp` or `/matrix help`.

## Quick checks

| Task | Where to start |
| --- | --- |
| Check terminal, Screen and mouse state | `/matrix doctor` |
| Open settings | `/matrix menu` |
| Read an alert | `/inbox` |
| Save your colours | Menu → Save As |
| Set a reminder | Menu → Messages → Notes → + Add note |
| Change inactivity settings | Menu → Automation → Privacy |
| Copy text with native terminal selection | Hold Shift while dragging or use `/matrixmouse off` |

Privacy masks the interface. Network traffic and enabled logging can continue. Keep your Irssi data directory private. Before reporting a problem, remove any real conversations, note text, hostnames and credentials.

[Changelog](CHANGELOG.md) · [Development roadmap](ROADMAP.md) · [Previous releases](https://github.com/emiksel/matrix-irssi/releases) · [File an issue](https://github.com/emiksel/matrix-irssi/issues/new/choose)

## Credits

Developed by **[mxl](https://github.com/emiksel)**. The integrated nicklist builds on Wouter Coekaerts’ nicklist 0.4.6. MATRIX is distributed under the [GNU General Public License, version 2](LICENSE). The site includes separate licences for [Inter](website/assets/Inter-LICENSE.txt) and [DM Mono](website/assets/DMMono-LICENSE.txt).
