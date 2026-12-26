<h1 align="center"><img src="website/assets/mark.svg" width="38" alt=""> MATRIX for Irssi</h1>

<p align="center"><strong>5.3.2 FINAL</strong> &nbsp;·&nbsp; Perl &nbsp;·&nbsp; GNU GPL v2 &nbsp;·&nbsp; by <a href="https://github.com/emiksel">mxl</a></p>

<p align="center">
  <a href="https://github.com/emiksel/matrix-irssi/releases/download/v5.3.2/matrix-5.3.2.pl"><strong>Download the script</strong></a> &nbsp;·&nbsp;
  <a href="https://matrix.ipv4.pl/#demo">Try the interactive demo</a> &nbsp;·&nbsp;
  <a href="https://matrix.ipv4.pl/#video">Watch the film</a> &nbsp;·&nbsp;
  <a href="docs/commands.md">Commands</a> &nbsp;·&nbsp;
  <a href="docs/menu-map.md">Menu map</a> &nbsp;·&nbsp;
  <a href="ROADMAP.md">Development roadmap</a> &nbsp;·&nbsp;
  <a href="docs/user-guide.md">Guide (EN)</a> &nbsp;·&nbsp;
  <a href="docs/user-guide-pl.md" lang="pl">Guide (PL)</a> &nbsp;·&nbsp;
  <a href="docs/user-guide-it.md" lang="it">Guide (IT)</a> &nbsp;·&nbsp;
  <a href="docs/user-guide-de.md" lang="de">Guide (DE)</a>
</p>

MATRIX gives [Irssi](https://irssi.org/) a clickable sidebar and a shared inbox for all your IRC networks. Fold a busy network down to one line. If someone mentions you or sends a private message, the **+** blinks. Open `/inbox` to see who needs a reply.

[![MATRIX 5.3.0 shows the current channel, its management panel and the GNU Screen nicklist. Select the preview to watch the walkthrough.](docs/media/channel.jpg)](https://matrix.ipv4.pl/#video)

**[Watch the 9:44 walkthrough](https://matrix.ipv4.pl/#video)** · [Chapter index and full-size screenshots](docs/demo.md) · [Download MP4](https://github.com/emiksel/matrix-irssi/releases/download/v5.3.0/MATRIX-5.3.0-FINAL-Official-Demo.mp4)

## New in 5.3.2

MATRIX now lets GNU Screen manage mouse reporting. After **Ctrl+A, D**, right-click paste works again at the shell prompt. Run `screen -r` to return to Irssi. MATRIX respects your existing mouse setting.

If you disabled the mouse as a workaround, run `/matrixmouse on` once in Irssi. Use `/matrixmouse status` to check the setting or `/matrixmouse off` to disable it.

[Release notes](docs/release-5.3.2.md)

## Changes in 5.3.1

MATRIX 5.3.1 improves profile recovery, nickname colours and Channel Management.

- Choose individual nickname colours from the expanded picker and restore them with your profile.
- Keep Part and Quit colours when migrating older profiles. MATRIX checks for missing colour records and conflicting saves before replacing profile data.
- Review **Confirm changes** before editing channel modes. MATRIX restores confirmation when it cannot verify a saved decision to disable it.
- Cancelling a local edit now keeps pending text out of channel chat.

[Release notes and upgrade advice](docs/release-5.3.1.md)

## Features introduced in 5.3.0

- **Channel Management** opens from **[i]** beside Menu. Check the channel, operators and statistics. Edit the topic, stage mode changes and inspect bans, exceptions and invite exceptions. Review the target and proposed change before confirming. Server permissions still apply.
- **Colour settings** brings together the theme, chat, panels and effects. Pink, Violet, White and Dark join the five existing styles. Select a style first, then adjust individual colours. The picker stays open for live comparisons, including indexed terminal colours.
- **Nicklist Activity** shows 5, 10, 15 or 20 recent speakers above the complete list. Each speaker expires independently after 5, 10, 15, 30 or 60 minutes. The default is 15 minutes.
- **Save Matrix** stores colours, layout and effects in the active profile. Use **Save As** for a separate setup.

## Install

You need Perl-enabled Irssi on Linux. For the right-hand nicklist, start Irssi in GNU Screen. The script runs in your existing IRC client and uses its connections.

In a fresh directory, download the script and verify it before installing. If you have an older copy, [check the upgrade steps](docs/setup.md#upgrading) first.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.3.2/matrix-5.3.2.pl &&
printf '%s\n' 'd6e21e43bf9d0a281f5295a0b98d505223e677068eef60372812d85e8dd924ef  matrix-5.3.2.pl' | sha256sum -c - &&
install -Dm644 matrix-5.3.2.pl "$HOME/.irssi/scripts/matrix-5.3.2.pl"
```

Start `screen -S matrix irssi` or use your current Irssi session. Then enter these commands **inside Irssi**.

```text
/script load matrix-5.3.2.pl
/matrix doctor
/matrixhelp
```

[Setup, autoload and troubleshooting →](docs/setup.md)

## A first session

| Try this | What happens |
| --- | --- |
| Drag a channel onto another in the same network | They swap places. Use `/matrixundo` to reverse the last swap. |
| Double-click a message author | A private chat opens. Right-click for WHOIS, Ping and more actions. |
| Run `/matrix next` | Jump to the next alert without opening each network. |
| Choose **Menu → Messages → Close read PMs** | Clear conversations you have finished while keeping unread ones open. |
| Enter `/matrix motion off` | Pause all MATRIX effects and keep the interface. |
| Run `/matrix profile save night` | Save your layout and preferences for the next session. |

**Before sharing your screen** · `/matrix privacy on` masks chat and blocks submissions. Local input and network totals remain visible. Enabled logging continues. Return with `/matrix privacy off`.

## Documentation

The complete, version-specific documentation is available in four languages. Menu labels, commands and setting values match MATRIX in Irssi.

| Language | Menu map | User guide | Interactive web guide |
| --- | --- | --- | --- |
| English (EN) | [Menu map](docs/menu-map.md) | [User guide](docs/user-guide.md) | [Web guide](https://matrix.ipv4.pl/user-guide.html) |
| Polski (PL) | [Mapa menu](docs/menu-map-pl.md) | [Instrukcja obsługi](docs/user-guide-pl.md) | [Instrukcja WWW](https://matrix.ipv4.pl/user-guide-pl.html) |
| Italiano (IT) | [Mappa dei menu](docs/menu-map-it.md) | [Guida utente](docs/user-guide-it.md) | [Guida web](https://matrix.ipv4.pl/user-guide-it.html) |
| Deutsch (DE) | [Menüübersicht](docs/menu-map-de.md) | [Benutzerhandbuch](docs/user-guide-de.md) | [Online-Handbuch](https://matrix.ipv4.pl/user-guide-de.html) |

The Italian and German web guides are included in the website source and become available on the official site once the corresponding website patch is deployed.

## Explore

- [Development roadmap](ROADMAP.md) lists planned improvements for MATRIX 5.4.0 and their validation status.
- [Command reference](docs/commands.md) covers Channel Management, colour settings, navigation, alerts, Msg Guard, effects, profiles and logging.
- [Official project site](https://matrix.ipv4.pl/) includes a browser simulation with fictional traffic. [Website source](website/README.md) is included here.
- [Release notes](CHANGELOG.md) · [GitHub Releases](https://github.com/emiksel/matrix-irssi/releases) · [Report a bug](https://github.com/emiksel/matrix-irssi/issues/new/choose)

## Credits

Developed by **[mxl](https://github.com/emiksel)**. The integrated nicklist builds on Wouter Coekaerts’ nicklist 0.4.6. MATRIX is distributed under the [GNU General Public License, version 2](LICENSE). The website includes separate licences for [Inter](website/assets/Inter-LICENSE.txt) and [DM Mono](website/assets/DMMono-LICENSE.txt).
