# MATRIX for Irssi

**5.6.0 HOTFIX** · [Download the script](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl) · [Download the ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/MATRIX-5.6.0-HOTFIX.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/SHA256SUMS) · [Release notes](https://github.com/emiksel/matrix-irssi/releases/tag/v5.6.0-hotfix) · [Website](https://matrixirc.org) · [Documentation](https://docs.matrixirc.org) · [Roadmap](https://roadmap.matrixirc.org) · [Issues](https://issues.matrixirc.org)

MATRIX brings your networks, channels, private messages and reminders into one Irssi sidebar. Click a conversation to switch windows, open `[i]` to manage the current channel or use the Inbox to find a mention across networks.

[![MATRIX browser demo with two networks, conversations and a nicklist](website/assets/poster.jpg)](https://matrixirc.org/#demo)

[Watch the guided tour](https://matrixirc.org/#demo) · [Try it in your browser](https://matrixirc.org/#interactive) · [See the Irssi panels](docs/demo.md)

The browser examples use fictional traffic. The [website source](website/README.md) runs locally without a build step.

## [5.6.0 HOTFIX](https://github.com/emiksel/matrix-irssi/releases/tag/v5.6.0-hotfix) · 29 December 2026

Windows Terminal could underline empty space after a URL or report “Invalid URI” when a shorter link replaced a longer one. When a visible link appears, moves or disappears, MATRIX briefly pauses Rain and Stars for 200 ms so the terminal can refresh its links. Normal and Fast keep their original speeds. Chat and typing continue during the pause.

The Privacy screen no longer shows the unlock command or the Ctrl+U hint. Type `/matrix privacy off` and press Enter to return. If you mistype, press Ctrl+U to clear the pending command and start again. Your saved settings stay intact.

If you switched to Slow as a workaround, run `/rain speed normal` or `/rain speed fast`. No colour, profile or menu defaults have changed.

## On a phone or a narrow terminal

Use `/matrix mobile status` to see the current layout. In Mobile, tap **[#]** or type `/mm c`, then use the address shown in the list, for example `/mm go 2`. Open alerts with `/mm a` and return to the conversation with `/mm x`. If another script uses `/mm`, use `/matrix mobile menu` and `/matrix mobile c`.

Auto leaves Desktop below 90 columns or 21 rows. It returns at 100 × 24. Use `/matrix mobile off` for the full settings menu and `/matrix mobile auto` to restore automatic switching. **Auto Privacy pauses in Mobile.** Manual Privacy and the one-shot timer still work.

[Mobile guide](docs/user-guide.md#mobile) · [Polski](docs/user-guide-pl.md#mobile) · [Italiano](docs/user-guide-it.md#mobile) · [Deutsch](docs/user-guide-de.md#mobile)

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The first switch to ANSI 16 maps existing colours to their closest basic or bright equivalents. Each palette keeps its own style and colour choices. On a narrow sidebar look for Mode. The mark `[x]` shows the active choice. Select **Save As** for a new profile, then **Save Matrix** or **Auto Save** to keep changes. Irssi’s `/save` alone does not save a MATRIX profile.

## Install

Use Irssi with Perl support and a UTF-8 terminal. For the right-hand nicklist, start Irssi inside GNU Screen. The left sidebar works independently.

**Upgrading?** Back up your Irssi configuration, scripts and `~/.irssi/matrix/`. Check `/script list` and unload the previous MATRIX script by its actual name. Remove its old autorun link. Keep one active copy. See [setup and recovery](docs/setup.md).

Run the first block in a fresh directory in your shell. Verify the script before loading it. If you use `irssi --home`, adjust the configuration paths. Enable autorun only after a successful manual load.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl &&
printf '%s\n' 'dd40aec6f7d3f200b2b89ddca5980720f1a10cc5f378173f463b1f1118a846b9  matrix-5.6.0-hotfix.pl' | sha256sum -c - &&
install -Dm644 matrix-5.6.0-hotfix.pl "$HOME/.irssi/scripts/matrix-5.6.0-hotfix.pl"
```

**Irssi**

```text
/script load matrix-5.6.0-hotfix.pl
/matrix doctor
/matrixhelp
```

**Autorun**

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.6.0-hotfix.pl "$HOME/.irssi/scripts/autorun/matrix-5.6.0-hotfix.pl"
```

## Other changes since 5.5.0

- **Mobile SSH.** Auto switches to Compact or Safe on narrow terminals. Tap **[#]** to find conversations by network, or use `/mm` for windows, names, alerts, history, notes and reminders.
- **Sidebar → Channels.** Active indicator changes the arrow and selection lines together. Set either separately to mix colours. Mixed displays the difference. Selection lines also apply to private messages.
- **Effects → Typing Effects.** Set flashes, cursor shape and colour, prompt and input text in one place. Cursor and text controls remain available with flashes off.
- **Nicklist → Colours → Divider.** The line beside the GNU Screen nicklist follows Sidebar → Panel → Dividers by default. Choose Style, an independent colour, Default for the previous look or Off.
- **Reload and navigation.** Fixed the extra blue border after `/reload` with the default theme. Improved conversation targeting, paste handling and restoration of the draft, cursor, scrollback and desktop panels across resizing and Privacy.

[Full release notes](docs/release-5.6.0-hotfix.md) · [Test report](docs/testing-5.6.0-hotfix.md) · [Source map](docs/source-map.md)

## Documentation

| Language | Guide | Navigation | Commands | Code | Release | Roadmap |
| --- | --- | --- | --- | --- | --- | --- |
| English | [User guide](docs/user-guide.md) | [Menu map](docs/menu-map.md) | [Commands](docs/commands.md) | [Source map](docs/source-map.md) | [Release notes](docs/release-5.6.0-hotfix.md) | [Roadmap](docs/roadmap.md) |
| Polski | [Instrukcja obsługi](docs/user-guide-pl.md) | [Mapa Menu](docs/menu-map-pl.md) | [Polecenia](docs/commands-pl.md) | [Mapa skryptu](docs/source-map-pl.md) | [Opis wydania](docs/release-5.6.0-hotfix-pl.md) | [Plan rozwoju](docs/roadmap-pl.md) |
| Italiano | [Guida utente](docs/user-guide-it.md) | [Mappa dei menu](docs/menu-map-it.md) | [Comandi](docs/commands-it.md) | [Mappa dello script](docs/source-map-it.md) | [Note di rilascio](docs/release-5.6.0-hotfix-it.md) | [Piano di sviluppo](docs/roadmap-it.md) |
| Deutsch | [Benutzerhandbuch](docs/user-guide-de.md) | [Menüübersicht](docs/menu-map-de.md) | [Befehle](docs/commands-de.md) | [Skriptübersicht](docs/source-map-de.md) | [Versionshinweise](docs/release-5.6.0-hotfix-de.md) | [Entwicklungsplan](docs/roadmap-de.md) |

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
| Copy text with native terminal selection | Hold Shift while dragging or use `/matrixmouse off` |

Privacy masks the interface. Network traffic and enabled logging can continue. Keep your Irssi data directory private. Before reporting a problem, remove any real conversations, note text, hostnames and credentials.

[Changelog](CHANGELOG.md) · [Development roadmap](ROADMAP.md) · [Previous releases](https://github.com/emiksel/matrix-irssi/releases) · [File an issue](https://github.com/emiksel/matrix-irssi/issues/new/choose)

## Credits

Developed by **[mxl](https://github.com/emiksel)**. The integrated nicklist builds on Wouter Coekaerts’ nicklist 0.4.6. MATRIX is distributed under the [GNU General Public License, version 2](LICENSE). The site includes separate licences for [Inter](website/assets/Inter-LICENSE.txt) and [DM Mono](website/assets/DMMono-LICENSE.txt).
