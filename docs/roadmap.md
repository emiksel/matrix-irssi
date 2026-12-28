# MATRIX · Roadmap

**EN** · [PL](roadmap-pl.md) · [IT](roadmap-it.md) · [DE](roadmap-de.md)

[Release notes](release-5.5.0.md) · [Menu map](menu-map.md) · [Source map](source-map.md) · [CHANGELOG](../CHANGELOG.md)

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

Proposals for mobile SSH clients remain open. Test narrow screens, rotation, touch input, the on-screen keyboard, selection and paste on iOS and Android before choosing a compact layout. No release date has been set.

- [ ] Keep the desktop layout and existing profiles intact.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Share a reproducible example with the terminal, OS, dimensions and steps. Remove private data first.
