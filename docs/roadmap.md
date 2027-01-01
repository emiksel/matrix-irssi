# MATRIX · Roadmap

**EN** · [PL](roadmap-pl.md) · [IT](roadmap-it.md) · [DE](roadmap-de.md)

[Release notes](release-5.9.0.md) · [Menu map](menu-map.md) · [Source map](source-map.md) · [CHANGELOG](../CHANGELOG.md)

## [5.9.0 FINAL](release-5.9.0.md) · 2027-01-01

Keep one channel in view while you browse another network. Right-click a joined channel in the desktop sidebar and choose **Sticky Vertical** to pin it on the left or **Sticky Horizontal** to pin it above the other conversation. Select another channel to change the free pane.

<a id="planned-for-571"></a>

## 5.7.1 FINAL · 2026-12-31

**Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Reload** · With unchanged settings, `/reload` preserves Red Pill, drafts, window numbers, the last valid `/matrixundo` operation, colours and alignment. Compact menus keep the current page. The divider stayed clear in the reload tests. Changes saved on disk still apply.

**Mouse input** · Clicking after Esc no longer leaves coordinates such as `0;126;28M` in the input line in the tested cases, including missing bindings and split reports. Irssi keeps its paste confirmation.

**GNU Screen** · MATRIX checks additional installation directories and trusted absolute entries in `PATH`. Terminal sizing uses the operating system and Perl architecture. After resizing or reattaching with `screen -r`, check the right nicklist and mouse with `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

[Release notes](release-5.7.1.md) · [Tests](testing-5.7.1.md)

## 5.7.0 FINAL · 2026-12-30

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

On Desktop, **Profiles** now precedes **System**. The last item is **Menu → System → Take the Red Pill** (Ctrl+R), just below Help. A narrow sidebar may show **Red Pill**. GNU Screen appears only inside Screen. Mobile keeps its previous order and has no Red Pill entry.

Pressing **Esc** just before a mouse click could insert a raw SGR mouse report into the input line. MATRIX now handles this sequence, including split reports. Bracketed Paste keeps pasted control characters from switching views. Irssi still handles multiline confirmation. Save As and Rename check the whole pasted name and require a separate confirmation. Unloading restores native bars, clock and theme.

[Release notes](release-5.7.0.md) · [Tests](testing-5.7.0.md)

An unusually long network or conversation name no longer stops MATRIX logging or clears pending messages from other conversations. Actions such as `* oper waves` keep the sender’s name. MATRIX still masks sensitive message content and ambiguous phrases such as `secret recipe`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

## 5.6.0 HOTFIX · 2026-12-29

**Windows Terminal** · Windows Terminal could underline empty space after a URL or report “Invalid URI” when a shorter link replaced a longer one. When a visible link appears, moves or disappears, MATRIX briefly pauses Rain and Stars for 200 ms so the terminal can refresh its links. Normal and Fast keep their original speeds. Chat and typing continue during the pause.

**Privacy** · The Privacy screen no longer shows the unlock command or the Ctrl+U hint. Type `/matrix privacy off` and press Enter to return. If you mistype, press Ctrl+U to clear the pending command and start again. Your saved settings stay intact.

## Shipped in 5.6.0 FINAL · 2026-12-29

- [x] **Mobile · SSH** MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion.
- [x] **Touch · `/mm`** Tap **[#]** to open conversations grouped by network. **PM** and **@** show alerts. **R** marks due reminders. Touch needs mouse reporting from the terminal. For native selection, close the panel and try `/matrix mobile touch off`. Desktop mouse settings are independent.
- [x] **Notes · Reminder** With `/mm remind 30`, type the note, press Enter to review and press Enter again when prompted. The 30 minutes start when you save. Use Esc or `/cancel` to discard the edit. Acknowledging a due reminder keeps the note.
- [x] **Privacy** Auto Privacy pauses in Mobile. The one-shot timer and manual mask remain available. Resizing cannot unlock a masked screen. Use `/matrix privacy off` to unlock. Privacy hides the view while IRC traffic and enabled logging can continue.
- [x] **Sidebar → Channels** Choose **Active indicator** to set **Active arrow** and **Selection lines** together. Each still works independently. **Mixed** appears when their stored choices differ and cannot be selected. **Default** resets both, **Style** follows the current accent. Active channel has its own colour. Selection lines moved from Panel to Channels and still apply to private messages. The vertical divider, channel separator and network brackets retain separate controls. Narrow panels can show Indicator, Selection and Typing FX.
- [x] **Effects → Typing Effects** **Typing Effects** groups Enabled, Colour and Flash time with **Cursor** (Shape, Colour) and **Input** (Prompt, Input text). Turning off typing flashes leaves cursor and text settings available. The old entries in Appearance and Colour settings have moved here. Existing values are retained.
- [x] **Nicklist → Colours → Divider** **Follow Sidebar** uses the left Panel → Dividers colour, even when the sidebar is hidden. **Default** restores the previous prefix, **Style** follows the accent and **Off** hides the added line. A palette colour stays independent. The line uses the existing prefix column down to the last available row. A custom text prefix takes priority.
- [x] **Irssi · `/reload`** Reloading Irssi with `/reload` now keeps the default window border dark. The extra blue stripe beside the sidebar no longer appears. Custom themes keep their own border. Unloading restores Irssi’s native appearance.
- [x] **IRC · PageUp** Rapid switches between networks now check the intended conversation more carefully. Changing size preserves the draft and cursor. Returning from Privacy restores the reading position, PageUp behaviour and desktop panels. Paste protection remains enabled.

## Shipped in 5.5.0 FINAL · 2026-12-28

- [x] **Terminal colours** · MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

- [x] **Menu · Sidebar · Nicklist** · Appearance groups the style, colour mode and cursor. Sidebar now separates Network brackets, Status brackets, Channel separator and Selection lines from Dividers. On narrow panels the labels shorten to Network [], Status [], Channel / and Selection. Back returns to the previous menu page.

- [x] **Privacy** · **Menu → Automation → Privacy** has its own Rain, Stars and Clock settings. Change speed, density, brightness or frequency independently of channel effects. Set the time format and separate colours for time and date. Effect Off still masks the conversation.

- [x] **Notes · REMINDER** · New notebooks start in **Local**, the time zone of the Irssi process. Zone cycles through Local → UTC → Europe/London. Existing zones and reminder deadlines stay intact. The alert colour is saved immediately for each palette and shared by all profiles.

- [x] **PRV-GUARD** · Recognised server NOTICE messages pass to Irssi before PRV-GUARD updates flood counters. User PM, NOTICE and CTCP limits still apply. Irssi ignore rules still apply. A network’s Status selects its server in shared window 1.

- [x] **Drag and undo** · With `matrix_order_autosave` enabled, a drag or undo schedules a save 1.1 seconds after the last change. Privacy and open channel or note editors defer it. A normal unload or exit attempts to flush pending changes. A forced exit can lose the last change.

- [x] **GNU Screen · Logs** · The GNU Screen nicklist recovers more quickly from terminal size changes. Wide channel lists keep hit targets aligned. Switching palettes cancels an unfinished mouse gesture. Log filtering recognises sensitive commands separated by tabs.

## Shipped in 5.4.0 FINAL · 2026-12-27

- [x] **Channel controls** · The active arrow has its own colour. Open `[i]` to hide, park or mute a channel, edit the topic, key or limit, and manage access lists. Review one to three pending modes before confirming. Channel Overview includes Information, People and Statistics.

- [x] **Mouse and operator status** · A single click selects a channel. Repeated left clicks no longer hide or mute it. Close confirmation is separate. People distinguishes IRC operators reported by the network from channel privileges.

- [x] **Event visibility** · Set JOIN, PART, QUIT and netsplit visibility globally or per channel. Configure shared event details and separate Ident@Host colours for JOIN, PART and QUIT.

- [x] **Notes and reminders** · Notes are local and shared across networks. Create, edit or delete notes, choose a time zone and alert colour, acknowledge reminders and review missed deadlines.

- [x] **Privacy and recovery** · A one-shot timer and local inactivity can activate Privacy. Pending reminders wait for unlock. The interface handles small windows, scrolling panels, network changes, sidebar recovery and saved profiles.

## Next steps · SSH

- [ ] Physical iOS and Android clients still need checks for rotation, keyboards, touch, scroll, selection and paste over SSH. Record the client name, terminal dimensions and Mobile status.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Share a reproducible example with the terminal, OS, dimensions and steps. Remove private data first.
