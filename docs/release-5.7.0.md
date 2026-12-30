# MATRIX 5.7.0 FINAL · Release notes

**EN** · [PL](release-5.7.0-pl.md) · [DE](release-5.7.0-de.md) · [IT](release-5.7.0-it.md)

[Guide](user-guide.md) · [Menu map](menu-map.md) · [Commands](commands.md) · [Tests](testing-5.7.0.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.0)

[matrix-5.7.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl) · [MATRIX-5.7.0-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-FINAL.zip) · [MATRIX-5.7.0-Website.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-Website.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/SHA256SUMS)

## What changed since 5.6.0 HOTFIX

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

On Desktop, **Profiles** now precedes **System**. The last item is **Menu → System → Take the Red Pill** (Ctrl+R), just below Help. A narrow sidebar may show **Red Pill**. GNU Screen appears only inside Screen. Mobile keeps its previous order and has no Red Pill entry.

Red Pill hides both sidebars and restores the native Irssi theme, clock, status bars and mouse selection. The right end of the topic bar shows **Take the Blue Pill [Ctrl+B]**. At 20–39 columns only the shortcut fits. Below 20 columns or with the topic bar disabled the hint disappears. The server topic is untouched. Both shortcuts toggle the view in Desktop chat. Close editors and pending dialogs first.

**Alt+← / Alt+→** cycles through private conversations in MATRIX. In Red Pill it wraps through joined channels in window-number order, skipping Status and PMs. Use `/matrixnavleft` and `/matrixnavright` if your terminal intercepts the keys. Drafts and cursor positions stay with their conversations, even on identically named channels on different networks.

## Copy and paste in Red Pill

Select the conversation with the left mouse button, without Shift or Alt. Leave status bars outside the selection.

- **Windows Terminal, manual** · With the text still highlighted, right-click once in empty space. If a menu opens, select Copy. **Shift + right-click** can join rows with spaces, producing two apparent columns.
- **Windows Terminal, automatic** · Enable Settings → Interaction → Automatically copy selection to clipboard (`"copyOnSelect": true`). Release the left button to copy. Right-clicking again can paste.
- **PuTTY and KiTTY for Windows** · Drag and release. Check Window → Selection → Auto-copy selected text to system clipboard if needed. With default mouse settings, right-click pastes.
- **Check the result** · Paste three short messages into a text editor with word wrap off. The terminal and GNU Screen determine line breaks. MATRIX does not reconstruct long messages from wrapped screen rows.
- **Back in Irssi** · Check the target. Use Ctrl+Shift+V in Windows Terminal or Shift+Insert in PuTTY/KiTTY with their usual bindings. At Irssi’s multiline prompt, Ctrl+P previews, Ctrl+C cancels and Ctrl+K sends.

## Conversations and numbering

On Desktop, MATRIX groups ordinary channel windows by network and moves private windows after them. Joining or leaving a channel can renumber later networks. Empty buffers are reused or moved without losing history. Park (`/pin`) moves a channel into the pinned group at the top of its network. `/unpin` restores its previous position where possible. Fixed, named, sticky or special windows may still reserve numbers. Use `/window list` to check.

## Fixes

**Local logs** · An unusually long network or conversation name no longer stops MATRIX logging or clears pending messages from other conversations. Actions such as `* oper waves` keep the sender’s name. MATRIX still masks sensitive message content and ambiguous phrases such as `secret recipe`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

Pressing **Esc** just before a mouse click could insert a raw SGR mouse report into the input line. MATRIX now handles this sequence, including split reports. Bracketed Paste keeps pasted control characters from switching views. Irssi still handles multiline confirmation. Save As and Rename check the whole pasted name and require a separate confirmation. Unloading restores native bars, clock and theme.

## Factory settings

On first use, Auto reads `TERM` inside Irssi. `256`, `direct` or `truecolor` selects the 256-colour preset. Otherwise MATRIX uses ANSI 16. A terminal name such as PuTTY does not determine the preset. Check `/matrix colours`. Use `/matrix colours 16`, `/matrix colours 256` or `/matrix colours auto` to switch immediately. Saved preferences take priority. Save As creates a named profile. Irssi’s `/save` alone does not save it.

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

## [Test coverage](testing-5.7.0.md)

Tested on Debian with Irssi, directly and in GNU Screen. The previous build also ran in PuTTY GTK on Linux. Native Windows builds of PuTTY, KiTTY and Windows Terminal, macOS and BSD were outside this test run.

### SHA-256

```text
29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl
```
