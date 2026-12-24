<h1 align="center"><img src="website/assets/mark.svg" width="38" alt=""> MATRIX for Irssi</h1>

<p align="center"><strong>5.2.0 FINAL</strong> &nbsp;·&nbsp; Perl &nbsp;·&nbsp; GNU GPL v2 &nbsp;·&nbsp; by <a href="https://github.com/emiksel">mxl</a></p>

<p align="center">
  <a href="https://github.com/emiksel/matrix-irssi/releases/download/v5.2.0/matrix-5.2.0.pl"><strong>Download the script</strong></a> &nbsp;·&nbsp;
  <a href="https://matrix.ipv4.pl/#demo">Try the interactive demo</a> &nbsp;·&nbsp;
  <a href="https://matrix.ipv4.pl/#video">Watch the film</a> &nbsp;·&nbsp;
  <a href="docs/commands.md">Commands</a>
</p>

MATRIX gives [Irssi](https://irssi.org/) a clickable sidebar and a shared inbox for all your IRC networks. Fold a busy network down to one line. If someone mentions you or sends a private message, the **+** blinks. Open `/inbox` to see who needs a reply.

[![MATRIX opens the inbox alongside IRC conversations and the GNU Screen nicklist. Select the preview to watch the walkthrough.](docs/media/inbox.gif)](https://matrix.ipv4.pl/#video)

**[Watch the 7-minute walkthrough](https://matrix.ipv4.pl/#video)** · [Chapter index and full-size screenshots](docs/demo.md) · [Download MP4](https://github.com/emiksel/matrix-irssi/releases/download/v5.2.0/MATRIX-5.2.0-FINAL-Official-Demo.mp4)

## Install

You need Perl-enabled Irssi on Linux. For the right-hand nicklist, start Irssi in GNU Screen. The script runs in your existing IRC client and uses its connections.

In a fresh directory, download the script and verify it before installing. If you have an older copy, [check the upgrade steps](docs/setup.md#upgrading) first.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.2.0/matrix-5.2.0.pl &&
printf '%s\n' 'b4a76215949c90e23f09e450cf757a9c6579e36c259405f4aafaf026f905c0e7  matrix-5.2.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.2.0.pl "$HOME/.irssi/scripts/matrix-5.2.0.pl"
```

Start `screen -S matrix irssi` or use your current Irssi session. Then enter these commands **inside Irssi**.

```text
/script load matrix-5.2.0.pl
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

## Explore

- [Command reference](docs/commands.md) covers navigation, alerts, Msg Guard, effects, profiles and logging.
- [Official project site](https://matrix.ipv4.pl/) includes a browser simulation with fictional traffic. [Website source](website/README.md) is included here.
- [Release notes](CHANGELOG.md) · [GitHub Releases](https://github.com/emiksel/matrix-irssi/releases) · [Report a bug](https://github.com/emiksel/matrix-irssi/issues/new/choose)

## Credits

Developed by **[mxl](https://github.com/emiksel)**. The integrated nicklist builds on Wouter Coekaerts’ nicklist 0.4.6. MATRIX is distributed under the [GNU General Public License, version 2](LICENSE). The website includes separate licences for [Inter](website/assets/Inter-LICENSE.txt) and [DM Mono](website/assets/DMMono-LICENSE.txt).
