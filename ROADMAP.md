# MATRIX development roadmap

[5.9.0 FINAL](docs/release-5.9.0.md) · [Changelog](CHANGELOG.md) · [Documentation](docs/README.md) · Updated 1 January 2027

[EN](docs/roadmap.md) · [PL](docs/roadmap-pl.md) · [IT](docs/roadmap-it.md) · [DE](docs/roadmap-de.md)

<a id="planned-for-571"></a>

## 5.9.0 FINAL · 2027-01-01

Keep one channel in view while you browse another network. Right-click a joined channel in the desktop sidebar and choose **Sticky Vertical** to pin it on the left or **Sticky Horizontal** to pin it above the other conversation. Select another channel to change the free pane.

**Alt+S** or a click in the conversation moves the input field. Check the network and channel beside it before sending. Each conversation keeps its own draft and cursor position. **Tab** stays with Irssi for nickname completion. Existing custom Meta+S bindings take priority.

**Effects** now has separate channel and sidebar settings. Choose Fireflies, Cyber Dust, Embers, Meteors, DNA, Glitch, Rain, Stars or Random.

## Released in 5.7.1 FINAL

- [x] **[Native Irssi logging](docs/user-guide.md#ch-26)** · Menu → System → Logs → Logging now controls `/set autolog ON` and `/set autolog OFF`. MATRIX no longer creates a second archive or replaces ordinary messages with `[redacted]`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)
- [x] **Reload** · With unchanged settings, `/reload` preserves Red Pill, drafts, window numbers, the last valid `/matrixundo` operation, colours and alignment. Compact menus keep the current page. The divider stayed clear in the reload tests. Changes saved on disk still apply.
- [x] **Mouse input** · Clicking after Esc no longer leaves coordinates such as `0;126;28M` in the input line in the tested cases, including missing bindings and split reports. Irssi keeps its paste confirmation.
- [x] **GNU Screen** · MATRIX checks additional installation directories and trusted absolute entries in `PATH`. Terminal sizing uses the operating system and Perl architecture. After resizing or reattaching with `screen -r`, check the right nicklist and mouse with `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

[Release notes](docs/release-5.7.1.md) · [Test report](docs/testing-5.7.1.md) · [Source map](docs/source-map.md)

## Released in 5.7.0 FINAL

- [x] Point website downloads to the latest stable release, refresh the four translations and include the missing checksums. [#3](https://github.com/emiksel/matrix-irssi/issues/3)
- [x] Keep pending logs when a path component exceeds 250 encoded bytes and handle the sender of a `/me` action separately from its content. [#1](https://github.com/emiksel/matrix-irssi/issues/1)
- [x] Full-width live Irssi view with terminal text selection and topic-bar return hint.
- [x] Network-aware window numbering, parked channels and per-conversation drafts.
- [x] Separate factory palettes, activity-based nicklist, factory reset for logs and privacy.
- [x] Handle Esc followed by an SGR click and retain Irssi’s paste confirmation.

[Release notes](docs/release-5.7.0.md) · [Test report](docs/testing-5.7.0.md) · [Source map](docs/source-map.md)

## Released in 5.6.0 HOTFIX

- [x] Give Windows Terminal time to refresh links when channel text moves.
- [x] Hide the Privacy hint and retain keyboard controls.

[Release notes](docs/release-5.6.0-hotfix.md) · [Test report](docs/testing-5.6.0-hotfix.md)

## Released in 5.6.0

- [x] **Mobile SSH.** Auto switches to Compact or Safe on narrow terminals. Tap **[#]** to find conversations by network, or use `/mm` for windows, names, alerts, history, notes and reminders.
- [x] **Sidebar → Channels.** Active indicator changes the arrow and selection lines together. Set either separately to mix colours. Mixed displays the difference. Selection lines also apply to private messages.
- [x] **Effects → Typing Effects.** Set flashes, cursor shape and colour, prompt and input text in one place. Cursor and text controls remain available with flashes off.
- [x] **Nicklist → Colours → Divider.** The line beside the GNU Screen nicklist follows Sidebar → Panel → Dividers by default. Choose Style, an independent colour, Default for the previous look or Off.
- [x] **Reload and navigation.** Fixed the extra blue border after `/reload` with the default theme. Improved conversation targeting, paste handling and restoration of the draft, cursor, scrollback and desktop panels across resizing and Privacy.

[Full release notes](docs/release-5.6.0.md) · [Test report](docs/testing-5.6.0.md) · [Source map](docs/source-map.md)

## Released in 5.5.0

- [x] **Two colour palettes.** Auto selects 256 Colours when the terminal entry advertises 256, direct or truecolor support. Otherwise it selects ANSI 16. Switch to ANSI 16 for a terminal’s basic and bright colours. Each palette keeps its own style, nickname colours and reminder colour. Saved profiles keep their mode, including Auto.
- [x] **Menu and sidebar.** Set network brackets, Status brackets, the channel separator and selection lines separately. The six Personalisation entries now group related controls. Back remembers the parent page. Activity options appear when that sort order is selected.
- [x] **Privacy.** Set Rain, Stars and the clock independently of the conversation. Restore the reading position after wrapping, resizing or `/clear`. Selecting a channel just after unlocking starts its Window transition in the same redraw.
- [x] **Notes.** New notebooks follow the Irssi process time zone. Switching between Local, UTC and Europe/London preserves reminder deadlines. Alert colours are shared across profiles within each palette.
- [x] **Message protection.** Recognised server NOTICE messages, including connection messages and server CTCP replies, no longer count towards user flood limits. User limits and Irssi ignore rules remain in effect. Log filtering also recognises sensitive commands separated by tabs.
- [x] **Navigation and display.** A channel drag or undo schedules a single save after 1.1 seconds of inactivity. The GNU Screen nicklist recovers faster after resizing. Switching palettes cancels incomplete clicks and refreshes the colours of existing Status lines.

[Menu map](docs/menu-map.md) · [Source map](docs/source-map.md) · [Regression report](docs/testing-5.5.0.md)

## Released in 5.4.0

The five phases below describe the shipped interface. During testing, reminders moved into Notes and Privacy settings moved under Automation.

### 1. Channel controls

- [x] Add an independent colour for the active-channel arrow.
- [x] Put Hide, Park, Mute, modes, topic, key, limit and access lists under `[i]`.
- [x] Review one to three pending modes. Include Information, People and Statistics in Channel Overview.

### 2. Mouse and operator status

- [x] Use `[i]` as the dedicated channel entry point. Keep left-click selection and close confirmation separate. Repeated left clicks have no extra channel action.
- [x] Show IRC operators separately where the server supplies the status. Distinguish IRC@ from channel privileges.

### 3. Events

- [x] Add global and per-channel visibility for JOIN, PART, QUIT and netsplits.
- [x] Add shared event details and individual JOIN, PART and QUIT Ident@Host colours.

### 4. Notes and reminders

- [x] Store notes locally across networks, independent of nicknames and hosts.
- [x] Create, edit and delete notes with optional local reminders. Support time zones, alert colour, acknowledgement and overdue reminders.

### 5. Privacy and stability

- [x] Add a one-shot Privacy Timer and optional Auto Privacy on local inactivity.
- [x] Handle reminders during Privacy and restore interaction after exit.
- [x] Check small views, scrolling panels, sidebar recovery, network changes and saved profiles.

## Next steps · SSH

- [ ] Physical iOS and Android clients still need checks for rotation, keyboards, touch, scroll, selection and paste over SSH. Record the client name, terminal dimensions and Mobile status.

[Share a reproducible example](https://issues.matrixirc.org) with private text and account details removed.
