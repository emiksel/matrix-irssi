# Changelog

## [5.9.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.9.0) · 1 January 2027

Keep one channel in view while you browse another network. Right-click a joined channel in the desktop sidebar and choose **Sticky Vertical** to pin it on the left or **Sticky Horizontal** to pin it above the other conversation. Select another channel to change the free pane.

**Alt+S** or a click in the conversation moves the input field. Check the network and channel beside it before sending. Each conversation keeps its own draft and cursor position. **Tab** stays with Irssi for nickname completion. Existing custom Meta+S bindings take priority.

**Effects** now has separate channel and sidebar settings. Choose Fireflies, Cyber Dust, Embers, Meteors, DNA, Glitch, Rain, Stars or Random.

[Split controls and fixes](docs/release-5.9.0.md) · [Test report](docs/testing-5.9.0.md)

## [5.7.1 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1) · 31 December 2026

**[Native Irssi logging](docs/user-guide.md#ch-26)** · Menu → System → Logs → Logging now controls `/set autolog ON` and `/set autolog OFF`. MATRIX no longer creates a second archive or replaces ordinary messages with `[redacted]`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings.

The old `matrix/logs/` archive and `matrix/logging.json` stay untouched. MATRIX no longer rotates or deletes old files. Previous category and retention settings do not transfer. Irssi and the filesystem determine file naming limits. If Irssi cannot open one log, check the path and permissions. Running `/reload` restores the saved autolog setting.

**Reload** · With unchanged settings, `/reload` preserves Red Pill, drafts, window numbers, the last valid `/matrixundo` operation, colours and alignment. Compact menus keep the current page. The divider stayed clear in the reload tests. Changes saved on disk still apply.

**Mouse input** · Clicking after Esc no longer leaves coordinates such as `0;126;28M` in the input line in the tested cases, including missing bindings and split reports. Irssi keeps its paste confirmation.

**GNU Screen** · MATRIX checks additional installation directories and trusted absolute entries in `PATH`. Terminal sizing uses the operating system and Perl architecture. After resizing or reattaching with `screen -r`, check the right nicklist and mouse with `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

[Release notes](docs/release-5.7.1.md) · [Test report](docs/testing-5.7.1.md)

## [5.7.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.0) · 30 December 2026

**Local logs** · An unusually long network or conversation name no longer stops MATRIX logging or clears pending messages from other conversations. Actions such as `* oper waves` keep the sender’s name. MATRIX still masks sensitive message content and ambiguous phrases such as `secret recipe`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

On Desktop, **Profiles** now precedes **System**. The last item is **Menu → System → Take the Red Pill** (Ctrl+R), just below Help. A narrow sidebar may show **Red Pill**. GNU Screen appears only inside Screen. Mobile keeps its previous order and has no Red Pill entry.

**Alt+← / Alt+→** cycles through private conversations in MATRIX. In Red Pill it wraps through joined channels in window-number order, skipping Status and PMs. Use `/matrixnavleft` and `/matrixnavright` if your terminal intercepts the keys. Drafts and cursor positions stay with their conversations, even on identically named channels on different networks.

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

The download button on [matrixirc.org](https://matrixirc.org/) opens the [latest stable release](https://github.com/emiksel/matrix-irssi/releases/latest). [#3](https://github.com/emiksel/matrix-irssi/issues/3)

[Full release notes](docs/release-5.7.0.md) · [Regression results](docs/testing-5.7.0.md) · [Menu map](docs/menu-map.md)

## [5.6.0 HOTFIX](https://github.com/emiksel/matrix-irssi/releases/tag/v5.6.0-hotfix) · 29 December 2026

Windows Terminal could underline empty space after a URL or report “Invalid URI” when a shorter link replaced a longer one. When a visible link appears, moves or disappears, MATRIX briefly pauses Rain and Stars for 200 ms so the terminal can refresh its links. Normal and Fast keep their original speeds. Chat and typing continue during the pause.

The Privacy screen no longer shows the unlock command or the Ctrl+U hint. Type `/matrix privacy off` and press Enter to return. If you mistype, press Ctrl+U to clear the pending command and start again. Your saved settings stay intact.

If you switched to Slow as a workaround, run `/rain speed normal` or `/rain speed fast`. No colour, profile or menu defaults have changed.

[Release notes](docs/release-5.6.0-hotfix.md) · [Test report](docs/testing-5.6.0-hotfix.md)

## [5.6.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.6.0) · 29 December 2026

- **Mobile SSH.** Auto switches to Compact or Safe on narrow terminals. Tap **[#]** to find conversations by network, or use `/mm` for windows, names, alerts, history, notes and reminders.
- **Sidebar → Channels.** Active indicator changes the arrow and selection lines together. Set either separately to mix colours. Mixed displays the difference. Selection lines also apply to private messages.
- **Effects → Typing Effects.** Set flashes, cursor shape and colour, prompt and input text in one place. Cursor and text controls remain available with flashes off.
- **Nicklist → Colours → Divider.** The line beside the GNU Screen nicklist follows Sidebar → Panel → Dividers by default. Choose Style, an independent colour, Default for the previous look or Off.
- **Reload and navigation.** Fixed the extra blue border after `/reload` with the default theme. Improved conversation targeting, paste handling and restoration of the draft, cursor, scrollback and desktop panels across resizing and Privacy.

Auto leaves Desktop below 90 columns or 21 rows. It returns at 100 columns **and** 24 rows. Mobile uses Compact from 40 × 14 and Safe below either limit. These different thresholds prevent rapid switching when a keyboard opens. Finish any local edit or pending channel change before switching layouts.

The shortcut `/mm` is active only in Mobile and only when free. If another script owns it, use `/matrix mobile menu` or replace `/mm` with `/matrix mobile` in the examples. The layout choice applies to the current script session. Loading the script again starts in Auto.

Auto Privacy pauses in Mobile. The one-shot timer and manual mask remain available. Resizing cannot unlock a masked screen. Use `/matrix privacy off` to unlock. Privacy hides the view while IRC traffic and enabled logging can continue.

Older profiles retain their colour choices. Divider starts at Follow Sidebar when absent. Use Save As for a new profile. Test with one active MATRIX copy.

[Full release notes](docs/release-5.6.0.md) · [Test report](docs/testing-5.6.0.md) · [Source map](docs/source-map.md) · [Compare 5.5.0 and 5.6.0](https://github.com/emiksel/matrix-irssi/compare/v5.5.0...v5.6.0)

## [5.5.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.5.0) · 28 December 2026

- **Two colour palettes.** Auto selects 256 Colours when the terminal entry advertises 256, direct or truecolor support. Otherwise it selects ANSI 16. Switch to ANSI 16 for a terminal’s basic and bright colours. Each palette keeps its own style, nickname colours and reminder colour. Saved profiles keep their mode, including Auto.
- **Menu and sidebar.** Set network brackets, Status brackets, the channel separator and selection lines separately. The six Personalisation entries now group related controls. Back remembers the parent page. Activity options appear when that sort order is selected.
- **Privacy.** Set Rain, Stars and the clock independently of the conversation. Restore the reading position after wrapping, resizing or `/clear`. Selecting a channel just after unlocking starts its Window transition in the same redraw.
- **Notes.** New notebooks follow the Irssi process time zone. Switching between Local, UTC and Europe/London preserves reminder deadlines. Alert colours are shared across profiles within each palette.
- **Message protection.** Recognised server NOTICE messages, including connection messages and server CTCP replies, no longer count towards user flood limits. User limits and Irssi ignore rules remain in effect. Log filtering also recognises sensitive commands separated by tabs.
- **Navigation and display.** A channel drag or undo schedules a single save after 1.1 seconds of inactivity. The GNU Screen nicklist recovers faster after resizing. Switching palettes cancels incomplete clicks and refreshes the colours of existing Status lines.

[Release notes](docs/release-5.5.0.md) · [Test report](docs/testing-5.5.0.md) · [Compare scripts and documentation](https://github.com/emiksel/matrix-irssi/compare/v5.4.0...v5.5.0)

## [5.4.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.4.0) · 27 December 2026

- **Channel controls.** Use `[i]` beside Menu for Hide, Park, Mute, topic, key, limit and the three access lists. Check Current, select one to three changes and review Pending before confirming. Information, People and Statistics follow the access lists.
- **Networks and people.** People separates channel privileges from IRC operators identified by the network. One left click selects a channel. Repeated left clicks add no Hide or Mute action. Check Confirm close before right-clicking.
- **Event visibility and colours.** Set JOIN, PART, QUIT and netsplit visibility across networks or per channel. Pick a colour for the active arrow and separate Ident@Host colours for JOIN, PART and QUIT.
- **Notes and reminders.** Keep plain notes or add a date and time. A bottom-left REMINDER stays active until handled. Click OK to keep the note and stop the alert.
- **Privacy.** Arm a one-shot timer or enable Auto Privacy after local inactivity. Both controls live under Automation. Pending reminders wait for unlock.
- **Window recovery.** Guard the sidebar when windows disappear, change networks or are renumbered. Preserve the active conversation when recovering the panel.

The load message points to matrixirc.org and the documentation. `/matrixhelp`, `/matrix help` and Menu → Help display the same six links. The [guides, menu maps and command references](docs/README.md) cover English, Polish, Italian and German. The [demo](docs/demo.md) includes a guided tour and an interactive browser session.

[Upgrade instructions](docs/setup.md) · [Full release notes](docs/release-5.4.0.md)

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
