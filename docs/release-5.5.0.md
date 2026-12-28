# MATRIX 5.5.0 FINAL · Release notes

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-de.md)

Channel and Privacy effects now have separate settings. MATRIX remembers distinct palettes, restores scrollback after Privacy and excludes recognised server notices from private flood counters.

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The first switch to ANSI 16 maps existing colours to their closest basic or bright equivalents. Each palette keeps its own style and colour choices. On a narrow sidebar look for Mode. The mark `[x]` shows the active choice. Select **Save As** for a new profile, then **Save Matrix** or **Auto Save** to keep changes. Irssi’s `/save` alone does not save a MATRIX profile.

## Menu · Sidebar · Nicklist

Appearance groups the style, colour mode and cursor. Sidebar now separates Network brackets, Status brackets, Channel separator and Selection lines from Dividers. On narrow panels the labels shorten to Network [], Status [], Channel / and Selection. Back returns to the previous menu page.

Nicklist groups display, order, width and rank colours. Select Activity under Nick order to reveal Activity limit and Activity timeout. Needs Screen indicates that the embedded list needs GNU Screen. FIFO has separate controls. Nicknames holds My nick colour, alignment and the WHOIS destination.

Under Colour settings, CLOCK → Colour affects chat timestamps in channels and private windows. INFO BAR, Messages, Events, Event details and INPUT have their own controls. The index lists 256-mode choices. ANSI 16 offers `c0` through `c15` and the applicable automatic or inherited choices.

## Privacy

**Menu → Automation → Privacy** has its own Rain, Stars and Clock settings. Change speed, density, brightness or frequency independently of channel effects. Set the time format and separate colours for time and date. Effect Off still masks the conversation.

Leaving Privacy restores the live view or reading position, including wrapped lines and windows cleared with `/clear`. Selecting a channel within two seconds combines the switch and the start of the Window effect in one redraw. An unread mention takes priority. The configured transition duration still applies.

## Notes · REMINDER

New notebooks start in **Local**, the time zone of the Irssi process. Zone cycles through Local → UTC → Europe/London. Existing zones and reminder deadlines stay intact. The alert colour is saved immediately for each palette and shared by all profiles.

## PRV-GUARD · Server notices

Recognised server NOTICE messages pass to Irssi before PRV-GUARD updates flood counters. User PM, NOTICE and CTCP limits still apply. Irssi ignore rules still apply. A network’s Status selects its server in shared window 1.

## Drag and undo · GNU Screen · Logs

With `matrix_order_autosave` enabled, a drag or undo schedules a save 1.1 seconds after the last change. Privacy and open channel or note editors defer it. A normal unload or exit attempts to flush pending changes. A forced exit can lose the last change.

The GNU Screen nicklist recovers more quickly from terminal size changes. Wide channel lists keep hit targets aligned. Switching palettes cancels an unfinished mouse gesture. Log filtering recognises sensitive commands separated by tabs.

## Installation

Back up the entire `~/.irssi/matrix/` directory, including `profile-ansi16.json` and `notes-ansi16.json` when present. Saved colour modes are respected. Older profiles inherit missing Privacy settings from their existing effects. Test a new profile before replacing one you use every day.

[matrix-5.5.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/matrix-5.5.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/MATRIX-5.5.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/SHA256SUMS)

```sh
sha256sum -c SHA256SUMS
```

```text
/script list
```

Unload the old script by its actual name before loading 5.5.0. If Status remains in History, select it and run `/scrollback end`.

```text
/script load matrix-5.5.0.pl
/matrix doctor
/matrix colours
```

**SHA-256** · `371ac395b3483f121de9f19b8ee3f536d85c5d3b44352d5980da12a22051e10d`

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/user-guide.md#ch-03) · [Menu map](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/menu-map.md) · [Source map](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/source-map.md) · [Roadmap](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/roadmap.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/testing-5.5.0.md) · [5.4.0 → 5.5.0](https://github.com/emiksel/matrix-irssi/compare/v5.4.0...v5.5.0)
