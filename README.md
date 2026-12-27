# MATRIX for Irssi

**5.4.1 RC1** · [Download the script](https://github.com/emiksel/matrix-irssi/releases/download/v5.4.1-rc1/matrix-5.4.1-rc1.pl) · [Release notes](https://github.com/emiksel/matrix-irssi/releases/tag/v5.4.1-rc1) · [Website](https://matrixirc.org) · [Documentation](https://docs.matrixirc.org) · [Roadmap](https://roadmap.matrixirc.org) · [Issues](https://issues.matrixirc.org)

MATRIX brings your networks, channels, private messages and reminders into one Irssi sidebar. Click a conversation to switch windows, open `[i]` to manage the current channel or use the Inbox to find a mention across networks.

[![MATRIX 5.4.0 browser demo with two networks, conversations and a nicklist](website/assets/poster.jpg)](https://matrixirc.org/#demo)

[Watch the guided tour](https://matrixirc.org/#demo) · [Try it in your browser](https://matrixirc.org/#interactive) · [See the Irssi panels](docs/demo.md)

The browser examples use fictional traffic. The [website source](website/README.md) runs locally without a build step.

## Colour fix for 5.4.0

Returning to the same GNU Screen session from PuTTY or KiTTY could turn Pink and Amber red, and Violet and Ice blue. Screen could reduce colours even when Irssi reported a 256-colour terminal. Your saved profile kept its original colours.

**5.4.1 RC1** is the main download for testing. Leave **Colours** on **Auto**. MATRIX checks the newly attached display and restores indexed colours on supported layouts. After the initial update, you can switch clients without restarting Irssi or changing `.screenrc`.

[How to test the fix](docs/release-5.4.1-rc1.md) · [Download the ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.4.1-rc1/MATRIX-5.4.1-RC1.zip) · [Previous stable release · 5.4.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.4.0)

## Install

Use Irssi with Perl support and a UTF-8 terminal. For the right-hand nicklist, start Irssi inside GNU Screen. The left sidebar works independently.

**Upgrading?** Back up your Irssi configuration, scripts and `~/.irssi/matrix/`. Check `/script list` and unload the previous MATRIX script by its actual name. Remove its old autorun link. Keep one active copy. See [setup and recovery](docs/setup.md).

Run the first block in a fresh directory in your shell. Verify the script before loading it. If you use `irssi --home`, adjust the configuration paths. Enable autorun only after a successful manual load.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.4.1-rc1/matrix-5.4.1-rc1.pl
printf '%s\n' 'ae235347054a8f9649292a81a559637f05c2066a5aedaafd84eb294229170852  matrix-5.4.1-rc1.pl' | sha256sum -c - &&
install -Dm644 matrix-5.4.1-rc1.pl "$HOME/.irssi/scripts/matrix-5.4.1-rc1.pl"
```

**Irssi**

```text
/script load matrix-5.4.1-rc1.pl
/matrix doctor
/matrixhelp
```

**Autorun**

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.4.1-rc1.pl "$HOME/.irssi/scripts/autorun/matrix-5.4.1-rc1.pl"
```

## Features introduced in 5.4.0

- **Channel controls.** Use `[i]` beside Menu for Hide, Park, Mute, topic, key, limit and the three access lists. Check Current, select one to three changes and review Pending before confirming. Information, People and Statistics follow the access lists.
- **Networks and people.** People separates channel privileges from IRC operators identified by the network. One left click selects a channel. Repeated left clicks add no Hide or Mute action. Check Confirm close before right-clicking.
- **Event visibility and colours.** Set JOIN, PART, QUIT and netsplit visibility across networks or per channel. Pick a colour for the active arrow and separate Ident@Host colours for JOIN, PART and QUIT.
- **Notes and reminders.** Keep plain notes or add a date and time. A bottom-left REMINDER stays active until handled. Click OK to keep the note and stop the alert.
- **Privacy.** Arm a one-shot timer or enable Auto Privacy after local inactivity. Both controls live under Automation. Pending reminders wait for unlock.
- **Window recovery.** Guard the sidebar when windows disappear, change networks or are renumbered. Preserve the active conversation when recovering the panel.

## Documentation

| Language | Guide | Navigation | Commands |
| --- | --- | --- | --- |
| English | [User guide](docs/user-guide.md) | [Menu map](docs/menu-map.md) | [Commands](docs/commands.md) |
| Polski | [Instrukcja obsługi](docs/user-guide-pl.md) | [Mapa Menu](docs/menu-map-pl.md) | [Polecenia](docs/commands-pl.md) |
| Italiano | [Guida utente](docs/user-guide-it.md) | [Mappa dei menu](docs/menu-map-it.md) | [Comandi](docs/commands-it.md) |
| Deutsch | [Benutzerhandbuch](docs/user-guide-de.md) | [Menüübersicht](docs/menu-map-de.md) | [Befehle](docs/commands-de.md) |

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
