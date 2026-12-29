# MATRIX 5.6.0 FINAL · Release notes

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-de.md)

## Changes since 5.5.0

**Mobile Auto · Touch On** · MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion.

Auto leaves Desktop below 90 columns or 21 rows. It returns at 100 columns **and** 24 rows. Mobile uses Compact from 40 × 14 and Safe below either limit. These different thresholds prevent rapid switching when a keyboard opens. Finish any local edit or pending channel change before switching layouts.

Tap **[#]** to open conversations grouped by network. **PM** and **@** show alerts. **R** marks due reminders. Touch needs mouse reporting from the terminal. For native selection, close the panel and try `/matrix mobile touch off`. Desktop mouse settings are independent.

The shortcut `/mm` is active only in Mobile and only when free. If another script owns it, use `/matrix mobile menu` or replace `/mm` with `/matrix mobile` in the examples. The layout choice applies to the current script session. Loading the script again starts in Auto.

With `/mm remind 30`, type the note, press Enter to review and press Enter again when prompted. The 30 minutes start when you save. Use Esc or `/cancel` to discard the edit. Acknowledging a due reminder keeps the note.

Auto Privacy pauses in Mobile. The one-shot timer and manual mask remain available. Resizing cannot unlock a masked screen. Use `/matrix privacy off` to unlock. Privacy hides the view while IRC traffic and enabled logging can continue.

## Menu → Sidebar → Channels

Choose **Active indicator** to set **Active arrow** and **Selection lines** together. Each still works independently. **Mixed** appears when their stored choices differ and cannot be selected. **Default** resets both, **Style** follows the current accent. Active channel has its own colour.

Selection lines moved from Panel to Channels and still apply to private messages. The vertical divider, channel separator and network brackets retain separate controls. Narrow panels can show Indicator, Selection and Typing FX.

## Menu → Effects → Typing Effects

**Typing Effects** groups Enabled, Colour and Flash time with **Cursor** (Shape, Colour) and **Input** (Prompt, Input text). Turning off typing flashes leaves cursor and text settings available. The old entries in Appearance and Colour settings have moved here. Existing values are retained.

## Menu → Nicklist → Colours → Divider

**Follow Sidebar** uses the left Panel → Dividers colour, even when the sidebar is hidden. **Default** restores the previous prefix, **Style** follows the accent and **Off** hides the added line. A palette colour stays independent. The line uses the existing prefix column down to the last available row. A custom text prefix takes priority.

Black on black can make the line invisible. Try Style or a bright colour. In a busy GNU Screen session the extra column can increase terminal output. Choose Off to reduce it.

## Irssi · Privacy · `/reload`

Reloading Irssi with `/reload` now keeps the default window border dark. The extra blue stripe beside the sidebar no longer appears. Custom themes keep their own border. Unloading restores Irssi’s native appearance.

Rapid switches between networks now check the intended conversation more carefully. Changing size preserves the draft and cursor. Returning from Privacy restores the reading position, PageUp behaviour and desktop panels. Paste protection remains enabled.

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The first switch to ANSI 16 maps existing colours to their closest basic or bright equivalents. Each palette keeps its own style and colour choices. On a narrow sidebar look for Mode. The mark `[x]` shows the active choice. Select **Save As** for a new profile, then **Save Matrix** or **Auto Save** to keep changes. Irssi’s `/save` alone does not save a MATRIX profile.

## Tests and limitations

The final candidate ran for 60 minutes in real Irssi with two local IRC networks and received all 17,102 messages. Three separate series covered 300 script reloads and 300 configuration reloads. Physical phones and native SSH apps were outside the test environment.

After a burst of extreme resizes the sidebar may briefly disappear. Load MATRIX before creating a manual right split. If part of a long draft is scrolled out of view, Ctrl+A and Ctrl+E move to its ends. Check the destination before sending.

## Installation and upgrade

Older profiles retain their colour choices. Divider starts at Follow Sidebar when absent. Use Save As for a new profile. Test with one active MATRIX copy.

Back up the entire `~/.irssi/matrix/` directory, including `profile-ansi16.json` and `notes-ansi16.json` when present. Saved colour modes are respected. Older profiles inherit missing Privacy settings from their existing effects. Test a new profile before replacing one you use every day.

[matrix-5.6.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/matrix-5.6.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/MATRIX-5.6.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/SHA256SUMS)

`/script list` · Unload the old script by its actual name before loading 5.6.0. If Status remains in History, select it and run `/scrollback end`.

Run the shell commands below in a fresh directory. Compare the checksum before installing. In Irssi load the script and check the diagnostic output. Enable autoload only after a successful manual start.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/matrix-5.6.0.pl &&
printf '%s\n' '5ab365c10eae83ba3186a71980f36c5d15034611c18260d215af8c2810e3a5db  matrix-5.6.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.6.0.pl "$HOME/.irssi/scripts/matrix-5.6.0.pl"
```

**Irssi**

```text
/script load matrix-5.6.0.pl
/matrix doctor
/matrixhelp
```

**SHA-256** · `5ab365c10eae83ba3186a71980f36c5d15034611c18260d215af8c2810e3a5db`

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/user-guide.md#ch-03) · [Menu map](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/menu-map.md) · [Source map](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/source-map.md) · [Roadmap](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/roadmap.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/testing-5.6.0.md) · [5.5.0 → 5.6.0](https://github.com/emiksel/matrix-irssi/compare/v5.5.0...v5.6.0)
