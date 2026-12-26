# Changelog

## [5.3.2 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.3.2) · 26 December 2026

MATRIX now lets GNU Screen manage mouse reporting. After **Ctrl+A, D**, right-click paste works again at the shell prompt. Run `screen -r` to return to Irssi. MATRIX respects your existing mouse setting.

If you disabled the mouse as a workaround, run `/matrixmouse on` once in Irssi. Use `/matrixmouse status` to check the setting or `/matrixmouse off` to disable it.

## [5.3.1 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.3.1) · 26 December 2026

MATRIX 5.3.1 improves profile recovery, nickname colours and Channel Management.

- Choose individual nickname colours from the expanded picker and restore them with your profile.
- Keep Part and Quit colours when migrating older profiles. MATRIX checks for missing colour records and conflicting saves before replacing profile data.
- Review **Confirm changes** before editing channel modes. MATRIX restores confirmation when it cannot verify a saved decision to disable it.
- Cancelling a local edit now keeps pending text out of channel chat.

[Upgrade instructions](docs/release-5.3.1.md#upgrade)

## [5.3.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.3.0) · 25 December 2026

- **Channel Management** opens from **[i]** beside Menu. Check the channel, operators and statistics. Edit the topic, stage mode changes and inspect bans, exceptions and invite exceptions. Review the target and proposed change before confirming. Server permissions still apply.
- **Colour settings** brings together the theme, chat, panels and effects. Pink, Violet, White and Dark join the five existing styles. Select a style first, then adjust individual colours. The picker stays open for live comparisons, including indexed terminal colours.
- **Nicklist Activity** shows 5, 10, 15 or 20 recent speakers above the complete list. Each speaker expires independently after 5, 10, 15, 30 or 60 minutes. The default is 15 minutes.
- **Save Matrix** stores colours, layout and effects in the active profile. Use **Save As** for a separate setup.

### Visual fixes and demo

- Changing Style clears manual colour choices. Use Mixed to restore individual nick colours. Timestamp digits follow the selected clock colour while the brackets stay dim.
- Kick and ban events respect their chosen colour, including the kick reason. A block cursor keeps Typing FX visible.
- The interactive website and 9:44 walkthrough demonstrate the release with simulated IRCnet and IRCnet2 sessions.

## [5.2.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.2.0) · 24 December 2026

This release promotes RC77 to 5.2.0 FINAL with the version updated and no further functional changes.

### Interface

- A network sidebar groups channels and queries. Fold networks, drag to swap channels, undo a swap, and pin, mute or mask individual channels.
- The inbox collects mentions and private messages. A folded network signals pending alerts with a blinking plus.
- Double-click an author for a query or right-click for nickname actions. The integrated nicklist supports GNU Screen and FIFO displays.

### Session controls

- Profiles save appearance and behaviour. Five styles, independent channel and privacy effects, and a global motion switch control animation.
- Msg Guard provides private-message flood controls and configurable CTCP handling. Away settings support idle thresholds and custom replies.
- Logging is global and separate from profiles. Privacy Mode masks conversations and blocks submissions while leaving input visible and logging unchanged.

### Distribution

The single-file Perl script ships with a SHA-256 manifest and a chaptered 1440p60 walkthrough. See the [setup guide](docs/setup.md) for upgrade and unload instructions.
