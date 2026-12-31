# Setting up MATRIX

[Overview](../README.md) · [Commands](commands.md) · [Demo](demo.md)

## Before you start

- **Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings. [Logging guide](user-guide.md#ch-26)
- **GNU Screen** · MATRIX checks additional installation directories and trusted absolute entries in `PATH`. Terminal sizing uses the operating system and Perl architecture. After resizing or reattaching with `screen -r`, check the right nicklist and mouse with `/matrix doctor`.
- [See the tested terminal configurations](testing-5.7.1.md) before reporting a display issue.

## First launch

1. Install Irssi with Perl support and a terminal that supports mouse reporting. GNU Screen provides the embedded right-hand nicklist. The sidebar works independently.
2. Follow the [verified installation steps](../README.md#install). If you already have this repository, you can instead install the root script directly using the commands below.
3. Start Irssi in GNU Screen, run `/script load matrix-5.7.1.pl`, then `/matrix doctor`. Check the detected terminal, colours, mouse and Screen status.
4. Connect to a network using your usual Irssi setup, then join a channel. Open `/matrix menu` or select **Menu** at the top of the sidebar.

From the repository root, for a new installation with Irssi's default configuration directory, run the following in a shell.

```sh
sha256sum -c SHA256SUMS &&
install -Dm644 matrix-5.7.1.pl "$HOME/.irssi/scripts/matrix-5.7.1.pl"
```

If you use Irssi's `--home` option, substitute your scripts directory throughout. Keep the script on disk. Its loader reopens the same file to compile the embedded Perl code.

## [5.7.1 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1) · 31 December 2026

Check `/set autolog_path` for the file names, `/set autolog_level` for message types and `/set autolog_ignore_targets` for exclusions. Review these settings before enabling logging. Hidden channels, PMs and messages received during Privacy may be recorded. MATRIX no longer masks words or credentials in message text. Review separately opened logs with `/log`. They can continue when autolog is off.

The old `matrix/logs/` archive and `matrix/logging.json` stay untouched. MATRIX no longer rotates or deletes old files. Previous category and retention settings do not transfer. Irssi and the filesystem determine file naming limits. If Irssi cannot open one log, check the path and permissions. Running `/reload` restores the saved autolog setting.

**Reload** · With unchanged settings, `/reload` preserves Red Pill, drafts, window numbers, the last valid `/matrixundo` operation, colours and alignment. Compact menus keep the current page. The divider stayed clear in the reload tests. Changes saved on disk still apply.

### Full-width copy

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

Select the conversation with the left mouse button, without Shift or Alt. Leave status bars outside the selection.

- **Windows Terminal, manual** · With the text still highlighted, right-click once in empty space. If a menu opens, select Copy. **Shift + right-click** can join rows with spaces, producing two apparent columns.
- **Windows Terminal, automatic** · Enable Settings → Interaction → Automatically copy selection to clipboard (`"copyOnSelect": true`). Release the left button to copy. Right-clicking again can paste.
- **PuTTY and KiTTY for Windows** · Drag and release. Check Window → Selection → Auto-copy selected text to system clipboard if needed. With default mouse settings, right-click pastes.
- **Check the result** · Paste three short messages into a text editor with word wrap off. The terminal and GNU Screen determine line breaks. MATRIX does not reconstruct long messages from wrapped screen rows.
- **Back in Irssi** · Check the target. Use Ctrl+Shift+V in Windows Terminal or Shift+Insert in PuTTY/KiTTY with their usual bindings. At Irssi’s multiline prompt, Ctrl+P previews, Ctrl+C cancels and Ctrl+K sends.

Back up the active profile with **Save As**. **Menu → Manage profiles → Factory reset → Reset default** replaces `default` in both palettes, turns off Auto Save and both Privacy timers, and resets note options. Other named profiles, notes, reminder times and Irssi autolog stay intact. `/matrix profile reset` applies immediately.

## Mobile layout and SSH

MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion.

Auto leaves Desktop below 90 columns or 21 rows. It returns at 100 columns **and** 24 rows. Mobile uses Compact from 40 × 14 and Safe below either limit. These different thresholds prevent rapid switching when a keyboard opens. Finish any local edit or pending channel change before switching layouts.

Tap **[#]** to open conversations grouped by network. **PM** and **@** show alerts. **R** marks due reminders. Touch needs mouse reporting from the terminal. For native selection, close the panel and try `/matrix mobile touch off`. Desktop mouse settings are independent.

The shortcut `/mm` is active only in Mobile and only when free. If another script owns it, use `/matrix mobile menu` or replace `/mm` with `/matrix mobile` in the examples. The layout choice applies to the current script session. Loading the script again starts in Auto.

With `/mm remind 30`, type the note, press Enter to review and press Enter again when prompted. The 30 minutes start when you save. Use Esc or `/cancel` to discard the edit. Acknowledging a due reminder keeps the note.

Auto Privacy pauses in Mobile. The one-shot timer and manual mask remain available. Resizing cannot unlock a masked screen. Use `/matrix privacy off` to unlock. Privacy hides the view while IRC traffic and enabled logging can continue.

[Mobile commands](commands.md#mobile-layout-and-ssh) · [Desktop menu](menu-map.md)

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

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
| Privacy Timer / Auto Privacy / Auto Save | Off | Off |

## Detaching from GNU Screen

MATRIX now lets GNU Screen manage mouse reporting. After **Ctrl+A, D**, right-click paste works again at the shell prompt. Run `screen -r` to return to Irssi. MATRIX respects your existing mouse setting.

If you disabled the mouse as a workaround, run `/matrixmouse on` once in Irssi. Use `/matrixmouse status` to check the setting or `/matrixmouse off` to disable it.

## Upgrading

Stop other sessions that share your configuration and back up the entire `~/.irssi/matrix/` directory before upgrading. Load only one copy of MATRIX. Run `/matrix doctor` and `/matrix profile list`, then check your active profile and nickname colours.

If MATRIX reports a conflict, reload the newer profile or save your changes under a new name. If a colour record is missing, stop saving and restore the matching files from the same backup. Keep `profiles.json`, `profile-colours.json`, `profile-ansi16.json`, `notes-ansi16.json`, `channel-confirm.json`, `notes.json` and `privacy.json` together when present. Keep a second private copy of any newer notes when rolling back.

Run `/script list` and unload the previous MATRIX script by its displayed name. For the standard 5.7.0 script, use `/script unload matrix_5_7_0`. Remove only the previous MATRIX autorun link. After loading the new version, check `/matrix logs status`.

Install the verified file, load it once, and check `/matrix doctor`. Test resizing the terminal, switching channels and opening a private chat before enabling autorun.

When replacing a script, exit Privacy and select a channel first. If Status stays in History after the upgrade, use `/scrollback end` in that window.

## Start automatically

Once the manual load works, run this once in your shell.

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.7.1.pl "$HOME/.irssi/scripts/autorun/matrix-5.7.1.pl"
```

To stop automatic loading, remove only that link. To unload the running copy, run `/script list`, then `/script unload NAME` using the MATRIX name shown in that list. Your saved profiles remain on disk.

## Try a profile

Run these in Irssi, one line at a time. The first line is an Irssi setting. MATRIX profiles store the script's preferences separately.

```text
/set scrollback_format ON
/matrix style ice
/matrix nickcolors mixed
/matrix whois active
/matrix controls full
/nicklist screen
/matrix profile save night
```

Use `/matrix profile list` to check the selected profile. To reduce distractions, run `/matrix motion off`. For a minimal style, try `/matrix style minimal`.

### Personalise the interface

Choose a global **Style** first. Then open **Menu → Personalisation**. Choose Sidebar, Nicklist, Nicknames, Effects or Colour settings to change individual items. Use **Back** to leave a palette. Choosing another style replaces manual colour choices. To keep the current combination, use **Save Matrix** or **Save As** before switching styles.

Set **Nicklist → Nick order → Activity**, then select the number of names and the expiry time. For channel details, join a channel and click **[i]** beside Menu. Review the network, channel and change before confirming any action.

## Five checks after upgrading

1. Run `/matrixhelp`. Six links should appear. Use the site or the [documentation index](README.md) to choose a language.
2. Open `[i]` in a test channel. Check the target. Click one mode and then Reset without sending a change.
3. Set a local JOIN preference. Check a second network. Remember that changing a global switch replaces local choices for that event.
4. Add a plain note, then a short reminder. Click REMINDER and OK. Check the note after restarting.
5. Test Privacy OFF and Privacy ON. Verify that clicks return to the correct channel and the prompt restores your draft.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| Irssi does not recognise `/script` | Check that your Irssi installation includes the Perl module. Try `/load perl` and then `/script list`. |
| Need the full desktop menu | Use `/matrix mobile off` and enlarge the terminal. Restore `/matrix mobile auto` afterwards. |
| No divider on the right | Black on black can make the line invisible. Try Style or a bright colour. In a busy GNU Screen session the extra column can increase terminal output. Choose Off to reduce it. |
| No right-hand list | Run Irssi inside GNU Screen, join a channel and enter `/nicklist screen`. Check `/matrix doctor`. MATRIX checks `/usr/bin`, `/bin`, `/usr/local/bin`, `/opt/homebrew/bin`, `/run/current-system/sw/bin` and trusted absolute directories in `PATH`. |
| Columns are displaced after resizing | Check `/matrix doctor`, then try `/nicklist screensize` and `/nicklist update` inside Screen. |
| Selection includes a panel | Use Ctrl+R, then select in the native window. See [copy and paste](user-guide.md#red-pill). |
| Right-click selects a PM without closing it | With **Confirm close** enabled, right-click the same PM twice within 1.5 seconds. Check `/alias WC` in custom setups. |
| WHOIS replies appear in Status | Check your saved profile. The factory setting is now Active window. Use `/matrix whois active`. |
| The terminal shows the wrong colours | Try `/matrix colours 16`. Use `/matrix colours auto` to return to terminal detection. |

For a reproducible problem, [open an issue](https://github.com/emiksel/matrix-irssi/issues/new/choose). Include your Irssi version, terminal, Screen usage and sanitised diagnostic output. Remove real messages, credentials, hostnames and personal details before posting.
