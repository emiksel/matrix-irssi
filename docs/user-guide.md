# MATRIX 5.7.0 FINAL · User guide

**EN** · [PL](user-guide-pl.md) · [IT](user-guide-it.md) · [DE](user-guide-de.md)

[Menu map](menu-map.md) · [Commands](commands.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Roadmap](roadmap.md) · [Source map](source-map.md) · [Release notes](release-5.7.0.md)

**[5.7.0 FINAL](release-5.7.0.md)** · Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

[Copy and paste in Red Pill](#red-pill) · [Factory settings](#factory57)

Contents

1. [Introduction](#ch-01)
2. [Requirements](#ch-02)
3. [Installation](#ch-03)
4. [Updating MATRIX](#ch-04)
5. [First session](#ch-05)
6. [Interface](#ch-06)
7. [Mouse controls](#ch-07)
8. [Keyboard shortcuts](#ch-08)
9. [Networks and channels](#ch-09)
10. [Channel Information [i]](#ch-10)
11. [Channel modes and settings](#ch-11)
12. [Access lists](#ch-12)
13. [People and Statistics](#ch-13)
14. [Nicklist](#ch-14)
15. [Private messages](#ch-15)
16. [Inbox and notifications](#ch-16)
17. [Hide, Park, Mute](#ch-17)
18. [Colour settings](#ch-18)
19. [Chat events](#ch-19)
20. [Event Visibility](#ch-20)
21. [Styles and effects](#ch-21)
22. [Notes and reminders](#ch-22)
23. [Privacy](#ch-23)
24. [Automation](#ch-24)
25. [Message Guard](#ch-25)
26. [Logging](#ch-26)
27. [Profiles and settings](#ch-27)
28. [GNU Screen](#ch-28)
29. [Command reference](#ch-29)
30. [Troubleshooting](#ch-30)
31. [FAQ](#ch-31)
32. [Changelog](#ch-32)

[Option index](#menu-home) · [Mobile layout and SSH](#mobile) · [Typing Effects](#menu-typing-options) · [Divider](#menu-nicklist-divider)

<a name="ch-01"></a>

## 1. Introduction

MATRIX puts all your Irssi networks on the left. Read the selected chat in the centre and keep the optional nicklist on the right. To answer a mention, open Inbox, choose a row and check the target by the prompt.

<a name="ch-02"></a>

## 2. Requirements

Use Irssi with Perl support and a UTF-8 terminal that reports mouse events. GNU Screen provides the embedded right nicklist. The left panel works independently. Test environment: Debian 13, Irssi 1.4.5, Perl 5.40.

<a name="ch-03"></a>

## 3. Installation

Run the shell commands below in a fresh directory. Compare the checksum before installing. In Irssi load the script and check the diagnostic output. Enable autoload only after a successful manual start.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl &&
printf '%s\n' '29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.7.0.pl "$HOME/.irssi/scripts/matrix-5.7.0.pl"
```

**Irssi**

```text
/script load matrix-5.7.0.pl
/matrix doctor
/matrixhelp
```

**Autorun**

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.7.0.pl "$HOME/.irssi/scripts/autorun/matrix-5.7.0.pl"
```

<a name="ch-04"></a>

## 4. Updating MATRIX

Back up your Irssi configuration, scripts and `~/.irssi/matrix/` privately. Use `/script list` to identify the old script. Unload only that script with `/script unload NAME` and remove its old autorun link. Keep a single active copy. Follow the installation steps, load your profile, check the arrow and test an alert. When rolling back, avoid overwriting the new profile with an older release.

Back up the entire `~/.irssi/matrix/` directory, including `profile-ansi16.json` and `notes-ansi16.json` when present. Saved colour modes are respected. Older profiles inherit missing Privacy settings from their existing effects. Test a new profile before replacing one you use every day.

Older profiles retain their colour choices. Divider starts at Follow Sidebar when absent. Use Save As for a new profile. Test with one active MATRIX copy.

<a name="ch-05"></a>

## 5. First session

**Mobile Auto · Touch On** · MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion. [Mobile](#mobile)

**Desktop** · Connect as usual, join a test channel, then select Menu or type `/matrix menu`. Choose Appearance → Style and save a named profile with Save As. Close the menu with [x] or `/matrix menu off`.

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

<a name="ch-06"></a>

## 6. Interface

The arrow marks the active window. Open [i] on a channel. Menu holds global preferences. REMINDER appears at bottom left and Privacy at bottom right of the sidebar. On small terminals follow Prev and Next. Widen the terminal if a panel disappears.

<a name="ch-07"></a>

## 7. Mouse controls

One left click selects a channel. Double and triple clicks have no extra channel action. Right click can close a channel or query. Check Sidebar → Confirm close. With an old Manage profile the channel right click gives a hint. Drag channels within one network and pin group. Hold Shift to select text or run `/matrixmouse off`.

<a name="ch-08"></a>

## 8. Keyboard shortcuts

Alt+↑ and Alt+↓ navigate channels, **MATRIX** · Alt+← and Alt+→ cycle through queries. If the terminal captures those keys, use the four matrixnav commands. Ctrl+G cancels the local Notes editor and restores the chat draft.

<a name="red-pill"></a>

## Copy and paste in Red Pill

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

On Desktop, **Profiles** now precedes **System**. The last item is **Menu → System → Take the Red Pill** (Ctrl+R), just below Help. A narrow sidebar may show **Red Pill**. GNU Screen appears only inside Screen. Mobile keeps its previous order and has no Red Pill entry.

Red Pill hides both sidebars and restores the native Irssi theme, clock, status bars and mouse selection. The right end of the topic bar shows **Take the Blue Pill [Ctrl+B]**. At 20–39 columns only the shortcut fits. Below 20 columns or with the topic bar disabled the hint disappears. The server topic is untouched. Both shortcuts toggle the view in Desktop chat. Close editors and pending dialogs first.

**Alt+← / Alt+→** cycles through private conversations in MATRIX. In Red Pill it wraps through joined channels in window-number order, skipping Status and PMs. Use `/matrixnavleft` and `/matrixnavright` if your terminal intercepts the keys. Drafts and cursor positions stay with their conversations, even on identically named channels on different networks.

Select the conversation with the left mouse button, without Shift or Alt. Leave status bars outside the selection.

- **Windows Terminal, manual** · With the text still highlighted, right-click once in empty space. If a menu opens, select Copy. **Shift + right-click** can join rows with spaces, producing two apparent columns.
- **Windows Terminal, automatic** · Enable Settings → Interaction → Automatically copy selection to clipboard (`"copyOnSelect": true`). Release the left button to copy. Right-clicking again can paste.
- **PuTTY and KiTTY for Windows** · Drag and release. Check Window → Selection → Auto-copy selected text to system clipboard if needed. With default mouse settings, right-click pastes.
- **Check the result** · Paste three short messages into a text editor with word wrap off. The terminal and GNU Screen determine line breaks. MATRIX does not reconstruct long messages from wrapped screen rows.
- **Back in Irssi** · Check the target. Use Ctrl+Shift+V in Windows Terminal or Shift+Insert in PuTTY/KiTTY with their usual bindings. At Irssi’s multiline prompt, Ctrl+P previews, Ctrl+C cancels and Ctrl+K sends.

<a name="ch-09"></a>

## 9. Networks and channels

Use [−] to fold a network. [+] signals pending mentions or PMs. Expanding alone leaves them unread. Use `/matrixfind IRCnet/#linux` to distinguish channels with identical names.

With `matrix_order_autosave` enabled, a drag or undo schedules a save 1.1 seconds after the last change. Privacy and open channel or note editors defer it. A normal unload or exit attempts to flush pending changes. A forced exit can lose the last change.

On Desktop, MATRIX groups ordinary channel windows by network and moves private windows after them. Joining or leaving a channel can renumber later networks. Empty buffers are reused or moved without losing history. Park (`/pin`) moves a channel into the pinned group at the top of its network. `/unpin` restores its previous position where possible. Fixed, named, sticky or special windows may still reserve numbers. Use `/window list` to check.

<a name="ch-10"></a>

## 10. Channel Information [i]

Select a joined channel, then [i] at top left. The first page contains the local switches, modes, settings, access lists, overview and event filters. Scroll for lower sections. Check the network and channel before confirming.

Start on a test channel. Read the network and channel in the header. Scroll the panel to reach Channel Overview and Event Visibility. Use Back to return and click the channel name to switch conversations. On another network the same channel name can represent a different room.

[Menu map](menu-map.md)

<a name="ch-11"></a>

## 11. Channel modes and settings

Read Current, select one to three changes and check Pending. The server may allow fewer. Switching between +p and +s can consume two slots. Click a selection again to undo it or Reset to clear. Confirm sends MODE immediately for the changes shown in Pending. Edit topic, Channel key and User limit have separate reviews. Disabled controls reflect permissions or limits.

Try this without sending a command. Starting from `+nt`, select `+i`, then `+m`. Check that Pending shows both changes. Select `+m` again to leave only `+i`, then click Reset. For a real change, click Confirm and verify the modes reported by the server under Current.

<a name="ch-12"></a>

## 12. Access lists

Bans +b lists bans, Exceptions +e lists ban exceptions, Invites +I lists invite exceptions. Open a row to inspect the mask before removal. Review the exact mask before adding. If the server does not finish responding, wait 12 seconds and use Refresh. Unsupported lists show n/a.

<a name="ch-13"></a>

## 13. People and Statistics

Open Channel Overview → Information for the topic and counts. People separates channel operators, voiced users and server-confirmed IRC operators. Roles can overlap. A missing IRC@ result may reflect the network’s WHO policy. Statistics covers observed activity.

<a name="ch-14"></a>

## 14. Nicklist

Use Nicklist → Nick order → Activity to rank recent speakers. Adjust Activity limit and Activity timeout. Repeat `/findnick ali` to cycle through matches. On a chat author or a Screen nickname, double click for a PM or right click for actions.

Nicklist groups display, order, width and rank colours. Select Activity under Nick order to reveal Activity limit and Activity timeout. Needs Screen indicates that the embedded list needs GNU Screen. FIFO has separate controls. Nicknames holds My nick colour, alignment and the WHOIS destination.

<a name="ch-15"></a>

## 15. Private messages

Open a PM from its row. Close read PMs keeps unread conversations. Close all PMs includes unread ones across networks. Check the selection before confirming.

<a name="ch-16"></a>

## 16. Inbox and notifications

Select Menu → Messages → Inbox or `/inbox`. Click a preview to go to the right conversation. `/matrix next` goes to the next alert. `/matrix unread` includes ordinary unread channels.

<a name="ch-17"></a>

## 17. Hide, Park, Mute

Open [i] on the channel. Hide masks the channel name and topic, Park pins its position, Mute suppresses alerts. Messages still arrive. Restore a hidden row with `/unhide 24`, using its number. `/mute 24 30m` sets a temporary mute.

<a name="ch-18"></a>

## 18. Colour settings

**Menu → Sidebar → Channels** · Choose **Active indicator** to set **Active arrow** and **Selection lines** together. Each still works independently. **Mixed** appears when their stored choices differ and cannot be selected. **Default** resets both, **Style** follows the current accent. Active channel has its own colour.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

On first use, Auto reads `TERM` inside Irssi. `256`, `direct` or `truecolor` selects the 256-colour preset. Otherwise MATRIX uses ANSI 16. A terminal name such as PuTTY does not determine the preset. Check `/matrix colours`. Use `/matrix colours 16`, `/matrix colours 256` or `/matrix colours auto` to switch immediately. Saved preferences take priority. Save As creates a named profile. Irssi’s `/save` alone does not save it.

Selection lines moved from Panel to Channels and still apply to private messages. The vertical divider, channel separator and network brackets retain separate controls. Narrow panels can show Indicator, Selection and Typing FX.

The index shows 256 Colours choices. ANSI 16 uses the terminal palette and the available inherited settings. CLOCK → Colour affects chat timestamps. Clock, info bar, messages and events. Prompt and Input text are under Effects → Typing Effects.

<a name="ch-19"></a>

## 19. Chat events

In Colour settings → Events, Join, Part and Quit control the main event colours. Under Event details set Nickname, Ident@Host, Brackets and Reason. For example, choose Ice for Ident@Host and Amber for PART Ident@Host. JOIN and QUIT keep Ice unless overridden. Default on a specific event returns to the shared choice.

<a name="ch-20"></a>

## 20. Event Visibility

Menu → Messages → Event Visibility controls JOIN, PART, QUIT and Netsplit across networks. Changing a global switch also replaces local choices for that event. [i] → Event Visibility affects this channel only. Show all events enables all four here. Reset to global in Menu asks before clearing all channel exceptions and keeps global switches.

To hide JOIN everywhere except in one room, first turn Show JOIN off globally. In the chosen channel, open `[i]` and turn Show JOIN on. To clear that exception as well as all other local exceptions, select Reset to global in Menu. Global JOIN remains off.

<a name="ch-21"></a>

## 21. Styles and effects

Classic, Neon, Ice, Amber, Pink, Violet, White, Dark and Minimal are available. Choosing a Style again resets individual palette choices. Effects → CHANNEL EFFECTS → Mode selects Rain, Stars or Off. Minimal pauses animation. `/matrix motion off` stops motion while keeping the interface.

[Effects → Typing Effects](#menu-typing-options) · **Typing Effects** groups Enabled, Colour and Flash time with **Cursor** (Shape, Colour) and **Input** (Prompt, Input text). Turning off typing flashes leaves cursor and text settings available. The old entries in Appearance and Colour settings have moved here. Existing values are retained.

<a name="ch-22"></a>

## 22. Notes and reminders

Open Menu → Messages → Notes → + Add note. Type at Note > on the bottom line. Leave Reminder OFF for plain text or turn it ON, check Zone and fill Date (DD/MM/YYYY) and Time (HH:MM). Choose Save note. Select a saved row to reveal Edit and Delete. Delete note confirms removal. Alert colour changes the bottom-left reminder. Click REMINDER and OK to keep the note and stop the alert. Notes are local and shared across networks in this Irssi directory. A deadline missed while offline appears on the next load.

Use one line of plain text, up to 510 UTF-8 bytes. Ctrl+G cancels the editor. If a date or time field is invalid, clear it with Ctrl+U. Enter a future time. A local time that occurs twice or is skipped when clocks change is rejected. Choose a different time or use UTC.

New notebooks start in **Local**, the time zone of the Irssi process. Zone cycles through Local → UTC → Europe/London. Existing zones and reminder deadlines stay intact. The alert colour is saved immediately for each palette and shared by all profiles.

`Menu → Messages → Notes → + Add note → Note > → Reminder ON → Date → Time → Save note`

<a name="ch-23"></a>

## 23. Privacy

The Privacy screen no longer shows the unlock command or the Ctrl+U hint. Type `/matrix privacy off` and press Enter to return. If you mistype, press Ctrl+U to clear the pending command and start again. Your saved settings stay intact.

**Desktop** · Click Privacy OFF to mask the view. Click Privacy ON to restore it. While masked, submissions are blocked. The clock and network totals can remain visible. Enabled logging continues. Reminders wait until unlock. Use a session lock as well when leaving a device unattended.

**Mobile** · Auto Privacy pauses in Mobile. The one-shot timer and manual mask remain available. Resizing cannot unlock a masked screen. Use `/matrix privacy off` to unlock. Privacy hides the view while IRC traffic and enabled logging can continue.

**Menu → Automation → Privacy** has its own Rain, Stars and Clock settings. Change speed, density, brightness or frequency independently of channel effects. Set the time format and separate colours for time and date. Effect Off still masks the conversation.

Leaving Privacy restores the live view or reading position, including wrapped lines and windows cleared with `/clear`. Selecting a channel within two seconds combines the switch and the start of the Window effect in one redraw. An unread mention takes priority. The configured transition duration still applies.

<a name="ch-24"></a>

## 24. Automation

Menu → Automation → Privacy offers 5, 10, 15, 30 or 60 minutes. Privacy Timer runs once and must be armed again. Auto Privacy reacts to local keyboard and mouse inactivity, survives restart and rearms after unlock. Traffic alone does not reset it. Away controls absence notices. Auto cycle controls rejoining. Check the target network before enabling automatic messages.

For a single break use `/matrix privacy timer 10`. Cancel the countdown with `/matrix privacy timer off`. For recurring protection use `/matrix privacy auto 15`. Disable it with `/matrix privacy auto off`. Test these separately so you can see which rule fired.

<a name="ch-25"></a>

## 25. Message Guard

Open Messages → Msg Guard → Status before changing protection. Unlock clears temporary blocks. CTCP policies are Off, Limit, Strict and Block. Purge PMs closes private conversations on all networks, including unread ones.

Recognised server NOTICE messages pass to Irssi before PRV-GUARD updates flood counters. User PM, NOTICE and CTCP limits still apply. Irssi ignore rules still apply. A network’s Status selects its server in shared window 1.

<a name="ch-26"></a>

## 26. Logging

**Menu → System → Logs → Log details** shows the current state, counters and storage use. Logs are in `matrix/logs/` under the Irssi configuration directory, normally `~/.irssi/matrix/logs/`. Logging starts disabled. Check private messages and hidden channels separately before enabling it. Choose Rotation and Retention deliberately. Shortening retention can remove old logs.

An unusually long network or conversation name no longer stops MATRIX logging or clears pending messages from other conversations. Actions such as `* oper waves` keep the sender’s name. MATRIX still masks sensitive message content and ambiguous phrases such as `secret recipe`.

The 250-byte limit applies after encoding each directory name. Longer names use `long.` followed by a SHA-256 digest. If Digest::SHA is unavailable, MATRIX warns once per script load and skips only entries requiring a shortened name. Existing paths stay unchanged.

Check `/matrix logs status`. After resolving an error, use `/matrix logs on` to resume. Previously discarded entries cannot be recovered.

<a name="ch-27"></a>

## 27. Profiles and settings

Save As creates a named setup. Save Matrix saves to the active profile. Compare with Load Matrix before replacing it. Auto Save applies to the active profile. Notes and Auto Privacy have independent storage in matrix/notes.json and matrix/privacy.json. A one-shot timer does not survive restart.

<a name="factory57"></a>

### Factory settings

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

<a name="ch-28"></a>

## 28. GNU Screen

Start Irssi inside GNU Screen, then run `/nicklist screen`. Try `/nicklist screensize` after resizing. Screen settings are conditional. With a separate FIFO reader select `/nicklist fifo`. Stop the right nicklist with `/nicklist off`.

The GNU Screen nicklist recovers more quickly from terminal size changes. Wide channel lists keep hit targets aligned. Switching palettes cancels an unfinished mouse gesture. Log filtering recognises sensitive commands separated by tabs.

<a name="ch-29"></a>

## 29. Command reference

Run commands in Irssi. Replace example targets. `/matrixhelp`, `/matrix help` and Menu → System → Help print six project links in the client. Check Status if the links are not in the active window.

| Command | Action |
| --- | --- |
| `/matrixhelp` · `/matrix help` | Project links only |
| `/matrix` · `/matrix doctor` | Status and diagnostics |
| `/matrix menu` · `/matrix menu off` | Open or close Menu |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Find by network, number or fragment |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Next network and channel navigation |
| `/matrixnavleft` · `/matrixnavright` | PMs in MATRIX, channels in Red Pill |
| `/collapse IRCnet` · `/expand IRCnet` | Fold or expand a network |
| `/matrix controls full` · `/matrix controls off` | Show or hide P/M/H |
| `/pin 24` · `/unpin 24` | Park or unpin a channel |
| `/mute 24 30m` · `/mute #linux` · `/unmute 24` | Silence alerts. Units s, m, h and d |
| `/hide 24 26` · `/unhide 24` · `/unhide all` | Mask or restore names and topics |
| `/matrixundo` | Undo the last channel swap |
| `/netbars refresh` · `/netbars rebuild` | Refresh or rebuild the sidebar |
| `/clientsmap` · `/clientsmap all` | Request network statistics |
| `/clientsreset` · `/clientsreset all` | Reset activity counters here or everywhere |
| `/inbox` · `/inbox more` · `/inbox prev` · `/inbox off` | Inbox and paging |
| `/inbox 24` · `/matrix next` · `/matrix unread` | Open entry, next alert, unread list |
| `/pmunread` · `/pmclear alice` · `/pmclear all` | List or clear PM markers without closing chats |
| `/pmtest alice` | Generate a test notification |
| `/prvguard status` · `/prvguard on` · `/prvguard off` · `/prvguard unlock` | Private message protection and temporary blocks |
| `/prvguard ctcp limit` · `/prvguard ctcp strict` · `/prvguard ctcp block` · `/prvguard ctcp off` | Select CTCP policy |
| `/prvguard purge` | Closes all PMs, including unread |
| `/nickmenu alice` · `/matrix whois active` · `/matrix whois status` | Nick menu and WHOIS destination |
| `/nicklist` · `/nicklist help` · `/nicklist screen` · `/nicklist fifo` · `/nicklist off` | Nicklist commands, output mode and help |
| `/nicklist sort rank` · `/nicklist sort activity` · `/findnick ali` · `/findnick` | Sort, find next, clear search |
| `/nicklist scroll 10` · `/nicklist screensize` · `/nicklist update` | Scroll, measure, refresh |
| `/nickalign left` · `/nickalign right` · `/matrix nickcolors mixed` · `/matrix nickcolors style` | Nickname alignment and palette |
| `/matrixmouse status` · `/matrixmouse on` · `/matrixmouse off` · `/matrixmouse precise` · `/matrixmouse offset 0` | Mouse reporting and alignment |
| `/matrixmousexterm` · `/matrixmousesgr` | Internal mouse handlers. Do not bind manually |
| `/matrixformats` | Reapply the clock, prompt and event formats |
| `/matrix style dark` · `/matrix colours` · `/matrix colours auto` · `/matrix colours 16` · `/matrix colours 256` | Style and terminal palette |
| `/matrix on` · `/matrix off` · `/matrix join` · `/matrix window` · `/matrix duration 400` | Transitions and duration in ms (180–900) |
| `/matrix screen on` · `/matrix screen off` · `/matrix screen input on` | Screen effects and typing |
| `/matrix motion on` · `/matrix motion off` · `/matrix input on` · `/matrix input off` · `/matrix input test` · `/matrix input duration 60` | Global motion and typing flash in ms (20–120) |
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect off` · `/matrix effect on` | Channel background |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Rain settings |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Stars settings |
| `/gaway Back in 10 minutes` · `/gaway off` | Set or clear Away on all networks |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Idle threshold, reason and notice |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Mask, unlock or select effect |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | One-shot and inactivity timers in minutes |
| `/matrix logs status` · `/matrix logs on` | Check or enable logs. Disable via Menu → System → Logs → Logging |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | List, save and load profiles |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Rename and control Auto Save |
| `/matrix profile import` · `/matrix profile reset` | Import colours or reset immediately. Back up with Save As first |

<a name="mobile"></a>

### Mobile layout and SSH

**Mobile Auto · Touch On** · MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion.

Auto leaves Desktop below 90 columns or 21 rows. It returns at 100 columns **and** 24 rows. Mobile uses Compact from 40 × 14 and Safe below either limit. These different thresholds prevent rapid switching when a keyboard opens. Finish any local edit or pending channel change before switching layouts.

Tap **[#]** to open conversations grouped by network. **PM** and **@** show alerts. **R** marks due reminders. Touch needs mouse reporting from the terminal. For native selection, close the panel and try `/matrix mobile touch off`. Desktop mouse settings are independent.

The shortcut `/mm` is active only in Mobile and only when free. If another script owns it, use `/matrix mobile menu` or replace `/mm` with `/matrix mobile` in the examples. The layout choice applies to the current script session. Loading the script again starts in Auto.

| Command | Action |
| --- | --- |
| `/matrix mobile status` | Check size, layout and touch state |
| `/matrix mobile auto` · `/matrix mobile on` · `/matrix mobile off` | Adapt automatically, force mobile or stay on desktop |
| `/matrix mobile touch on` · `/matrix mobile touch off` · `/matrix mobile touch status` | Enable, disable or check touch |
| `/mm` · `/mm menu` · `/mm x` | Open or close the mobile panel |
| `/mm c` · `/mm n` · `/mm a` | List conversations, names or alerts |
| `/mm +` · `/mm -` | Next or previous page |
| `/mm go 2` · `/mm go 2.1` | Select the displayed window or item in a shared window |
| `/mm net` · `/mm next` | Next network or next unread conversation |
| `/mm up` · `/mm down` · `/mm live` | Move ten lines back, ten forward or return to live chat |
| `/mm notes` · `/mm read 1` | List notes or read a note by ID |
| `/mm new` · `/mm remind 30` | Write a note or set a reminder in minutes |
| `/mm r` · `/mm ack 1` | Show due reminders or acknowledge the displayed ID |
| `/matrix cursor status` · `/matrix cursor block` · `/matrix cursor underscore` | Check or change the cursor shape |

With `/mm remind 30`, type the note, press Enter to review and press Enter again when prompted. The 30 minutes start when you save. Use Esc or `/cancel` to discard the edit. Acknowledging a due reminder keeps the note.

Auto Privacy pauses in Mobile. The one-shot timer and manual mask remain available. Resizing cannot unlock a masked screen. Use `/matrix privacy off` to unlock. Privacy hides the view while IRC traffic and enabled logging can continue.

<a name="ch-30"></a>

## 30. Troubleshooting

After a burst of extreme resizes the sidebar may briefly disappear. Load MATRIX before creating a manual right split. If part of a long draft is scrolled out of view, Ctrl+A and Ctrl+E move to its ends. Check the destination before sending.

Missing panel? Widen the terminal and run `/matrix doctor`, then `/netbars refresh`. Check for duplicate scripts before `/netbars rebuild`. If a click misses, test `/matrixmouse status`. For a report include versions, dimensions and steps. Remove messages, addresses and keys.

If the sidebar is replaced by another conversation, record the affected network, channel, window numbers and terminal size before and after the change. Note any WHOIS, PART, disconnect or resize. Capture only synthetic or redacted data. Avoid closing unidentified windows.

<a name="ch-31"></a>

## 31. FAQ

**Does Hide stop chat?** Messages still arrive.

**Can I save without a reminder?** Leave Reminder OFF.

**Why are modes grey?** Check operator status, server support and the change counter.

**[Copy and paste in Red Pill](#red-pill)** · Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

<a name="ch-32"></a>

## 32. Changelog

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

On Desktop, **Profiles** now precedes **System**. The last item is **Menu → System → Take the Red Pill** (Ctrl+R), just below Help. A narrow sidebar may show **Red Pill**. GNU Screen appears only inside Screen. Mobile keeps its previous order and has no Red Pill entry.

Red Pill hides both sidebars and restores the native Irssi theme, clock, status bars and mouse selection. The right end of the topic bar shows **Take the Blue Pill [Ctrl+B]**. At 20–39 columns only the shortcut fits. Below 20 columns or with the topic bar disabled the hint disappears. The server topic is untouched. Both shortcuts toggle the view in Desktop chat. Close editors and pending dialogs first.

**Alt+← / Alt+→** cycles through private conversations in MATRIX. In Red Pill it wraps through joined channels in window-number order, skipping Status and PMs. Use `/matrixnavleft` and `/matrixnavright` if your terminal intercepts the keys. Drafts and cursor positions stay with their conversations, even on identically named channels on different networks.

On Desktop, MATRIX groups ordinary channel windows by network and moves private windows after them. Joining or leaving a channel can renumber later networks. Empty buffers are reused or moved without losing history. Park (`/pin`) moves a channel into the pinned group at the top of its network. `/unpin` restores its previous position where possible. Fixed, named, sticky or special windows may still reserve numbers. Use `/window list` to check.

Pressing **Esc** just before a mouse click could insert a raw SGR mouse report into the input line. MATRIX now handles this sequence, including split reports. Bracketed Paste keeps pasted control characters from switching views. Irssi still handles multiline confirmation. Save As and Rename check the whole pasted name and require a separate confirmation. Unloading restores native bars, clock and theme.
[CHANGELOG](../CHANGELOG.md) · [5.7.0 FINAL](release-5.7.0.md)

## Option index

<a name="menu-home"></a>

### MATRIX MENU

- **Path:** Menu

#### PERSONALISATION

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Opens submenu | Style and colour mode. |
| [Sidebar](#menu-sidebar) | Opens submenu | Set up the conversation list on the left. |
| [Nicklist](#menu-list-options) | Opens submenu | Set up the list of channel members on the right. |
| [Nicknames](#menu-nicknames) | Opens submenu | Change chat nickname colours, alignment and WHOIS location. |
| [Effects](#menu-effects) | Opens submenu | Motion · Channel Effects · Window Transitions · [Typing Effects](#menu-typing-options) · GNU Screen |
| [Colour settings](#menu-colour-settings) | Opens submenu | Clock, info bar, messages and events. Prompt and Input text are under Effects → Typing Effects. |

#### MESSAGES

| Option | Choices / default | What it does |
| --- | --- | --- |
| Inbox | Action | Open a list of unread private messages and mentions. |
| [Notes](#ch-22) | User guide | Open Menu → Messages → Notes → + Add note |
| [Event Visibility](#ch-20) | User guide | Menu → Messages → Event Visibility controls JOIN, PART, QUIT and Netsplit across networks |
| [Msg Guard](#menu-guard) | Opens submenu | Control protection against private-message and CTCP floods. |
| [Close read PMs](#menu-close-read) | Opens submenu | Close read private conversations on every network. |
| [Close all PMs](#menu-close-all) | Opens submenu | Close every private conversation, including unread ones. |

#### AUTOMATION

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Privacy](#ch-23) | User guide | Menu → Automation → Privacy offers 5, 10, 15, 30 or 60 minutes |
| [Away](#menu-away-options) | Opens submenu | Automatically mark yourself away and manage away replies. |
| [Auto cycle](#menu-cycle-options) | Opens submenu | Automatically rejoin or cycle channels in certain situations. |

#### PROFILES

| Option | Choices / default | What it does |
| --- | --- | --- |
| Save Matrix | Action | Save current settings to the active profile. First save creates default. detached settings can require Save As. |
| [Save As](#menu-profile-new) | Opens submenu | Create a named profile from the current settings. |
| [Load Matrix](#menu-profile-load) | Opens submenu | Select a saved profile to restore. |
| Auto Save | On / Off · **Off** | Automatically save changes to the active profile. Turning it on on a fresh setup creates default. |
| [Manage profiles](#menu-profiles) | Opens submenu | Rename, delete, import old colours or reset the default profile. |

#### SYSTEM

| Option | Choices / default | What it does |
| --- | --- | --- |
| [GNU Screen](#menu-screen-settings) | Opens submenu | Configure Screen-specific features (only shown inside GNU Screen). |
| [Logs](#menu-logs) | Opens submenu | Record chats and manage log storage. |
| Help | Action | Six project links |
| [Take the Red Pill](#red-pill) | Ctrl+R | Full-width Irssi |

<a name="menu-appearance"></a>

### Appearance

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

| Option | Choices / default | What it does |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal · **Classic** | Choose the main visual style. Selecting or reselecting a style resets manual colour roles and pauses individual nickname overrides. Minimal pauses motion. |
| Colour mode | **Auto** / ANSI 16 / 256 Colours | `/matrix colours` · `/matrix colours 16` · `/matrix colours 256` · `/matrix colours auto` |

<a name="menu-sidebar"></a>
<a name="menu-side-colours"></a>

### Sidebar

Selection lines moved from Panel to Channels and still apply to private messages. The vertical divider, channel separator and network brackets retain separate controls. Narrow panels can show Indicator, Selection and Typing FX.

| Option | Choices / default | What it does |
| --- | --- | --- |
| Controls | Full / Off · **Off** | Full shows P, M and H controls on channel rows. Off hides these controls while keeping channels accessible. |
| Accents | On / Off · **On** | Enable decorative panel accents. |
| Blink numbers | On / Off · **On** | Allow notification numbers to blink for unread attention. Disabling blinking leaves conversation indicators available. |
| Confirm close | On / Off · **On** | Require a second right-click within 1.5 seconds to close a selected conversation. |

#### NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Network headings. |
| Network brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `[network]` → `[ ]` |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Status window labels. |
| Status brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `[nick]` → `[ ]` |
| Channel separator | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `2/#channel` → `/` |

#### CHANNELS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Currently selected channel. |
| [Active indicator](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Mixed** | Set both markers. Mixed reports different choices. |
| [Active arrow](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Arrow only |
| Selection lines | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Selection marks for channels and private messages. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Other channel names. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Window numbers next to channels. |

#### ACTIVITY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Ordinary unread activity indicators. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Indicators for messages mentioning you. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Private-message indicators. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colour used during notification blinking. |

#### PANEL

| Option | Choices / default | What it does |
| --- | --- | --- |
| Controls colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Sidebar control symbols. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `│` |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Menu launcher. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Privacy button. |

<a name="menu-list-options"></a>
<a name="menu-list-tints"></a>
<a name="menu-list-ranks"></a>

### Nicklist

Nicklist groups display, order, width and rank colours. Select Activity under Nick order to reveal Activity limit and Activity timeout. Needs Screen indicates that the embedded list needs GNU Screen. FIFO has separate controls. Nicknames holds My nick colour, alignment and the WHOIS destination.

| Option | Choices / default | What it does |
| --- | --- | --- |
| Display | Screen / Off · Needs Screen / FIFO | `/nicklist screen` · `/nicklist off` · `/nicklist fifo` |
| Nick order | Rank / Activity · **Activity** | Rank orders by rank, then nickname. Activity puts a separate group of recent speakers above the complete rank-ordered list. |

#### ACTIVITY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Activity limit | 5 / 10 / 15 / 20 · **20** | Maximum recent speakers in the Activity group, ordered by recent activity. Short panels show fewer so the complete list remains accessible. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min · **10 min** | Each recent speaker expires independently after this long without another message. The user remains in the full list. |

#### WIDTH

| Option | Choices / default | What it does |
| --- | --- | --- |
| Auto width | On / Off · **Off** | Automatically adjust the right panel width within the configured minimum and maximum. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32 · **16 columns** | Fixed width when Auto width is off. minimum width when on. Raising it above Maximum raises Maximum too. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80 · **24 columns** | Upper width limit in automatic mode. Lowering it below Minimum lowers Minimum too. |

#### COLOURS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nick colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Choose how the right-hand nicklist is coloured. Follow chat follows chat nick colours (uses the theme if chat nick colours are off with no exceptions). Default uses built-in rank shades. Mixed assigns nick colours. By rank uses Rank colours. a named or numbered palette gives everyone the selected tone. |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Lime / ANSI 16 → Bright Cyan** | Colour of nicknames in the recent-speaker group. The full list keeps its normal colours. your own nick uses My nick if configured. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colour used for your own nick in the list. |
| [Divider](#menu-nicklist-divider) | Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours | Right-hand separator in GNU Screen. |

<a name="menu-nicklist-divider"></a>

##### Nicklist → Colours → Divider

**Follow Sidebar** uses the left Panel → Dividers colour, even when the sidebar is hidden. **Default** restores the previous prefix, **Style** follows the accent and **Off** hides the added line. A palette colour stays independent. The line uses the existing prefix column down to the last available row. A custom text prefix takes priority.

Black on black can make the line invisible. Try Style or a bright colour. In a busy GNU Screen session the extra column can increase terminal output. Choose Off to reduce it.

#### RANK COLOURS

| Option | Choices / default | What it does |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Red / ANSI 16 → Bright Red** | Colour for channel operators. |
| % Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Yellow / ANSI 16 → Bright Yellow** | Colour for half-operators where supported. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Green / ANSI 16 → Bright Green** | Colour for voiced members. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Grey / ANSI 16 → White** | Colour for members without these ranks. |

<a name="menu-nicknames"></a>

### Nicknames

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours · **256 → White / ANSI 16 → Bright White** | Choose the palette used for chat nicknames. Mixed assigns different colours. Style follows the theme. a named or numbered colour unifies nick colours. Off removes the general palette. Explicit individual colours can be set even in Off. Selecting Off clears its active individual exceptions. Native mention highlighting still applies. |
| My nick colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Your own nickname in chat. |
| Nick align | Left / Right · **Right** | Align nickname columns in chat to the left or right. |
| WHOIS | Status / Active window · **Active window** | Send WHOIS output to Status or to the window where you requested it. Applies to nick menus and supported WHOIS commands. |

<a name="menu-effects"></a>
<a name="menu-channel-fx"></a>

### Effects

| Option | Choices / default | What it does |
| --- | --- | --- |
| Motion | On / Off · **On** | Master switch for MATRIX motion. Off pauses animations. Minimal also pauses normal motion. |

#### CHANNEL EFFECTS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mode | Rain / Stars / Off · **Rain** | Select the decorative channel effect. It applies to live channel views. changing Rain or Stars settings alone does not change the selected effect. |
| [Rain](#menu-rain-options) | Opens submenu | Tune rain colour, speed and density. |
| [Stars](#menu-star-options) | Opens submenu | Tune star appearance and animation. |

#### WINDOW TRANSITIONS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mode | Window / Join / Off · **Window** | Window animates mouse-driven channel changes. Join animates joining a channel. Off disables transitions. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Colour of window-transition animation. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms · **360 ms** | How long a window transition lasts. A valid existing custom duration inside the range may also appear. |

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Typing Effects](#menu-typing-options) | Opens submenu | Enabled · Colour · Flash time · Cursor · Input |
| [GNU Screen](#menu-screen-settings) | Opens submenu | Configure Screen-specific features (only shown inside GNU Screen). |

<a name="menu-typing-options"></a>

### Effects → Typing Effects

**Typing Effects** groups Enabled, Colour and Flash time with **Cursor** (Shape, Colour) and **Input** (Prompt, Input text). Turning off typing flashes leaves cursor and text settings available. The old entries in Appearance and Colour settings have moved here. Existing values are retained.

#### TYPING EFFECTS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Enabled | On / Off · **On** | Enable visual typing flashes. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Colour of the typing flash. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms · **256 → 35 ms / ANSI 16 → 80 ms** | How long a typing flash lasts. A valid existing custom duration in range may also appear. |

#### CURSOR

| Option | Choices / default | What it does |
| --- | --- | --- |
| Shape | Block / Underscore · **Underscore** | Choose a solid block or an underscore for the input cursor. Actual appearance depends on terminal support. |
| Colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Set cursor colour where the terminal supports it. |

#### INPUT

| Option | Choices / default | What it does |
| --- | --- | --- |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colour of the input prompt. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colour of what you type. |

<a name="menu-rain-options"></a>

### Effects → Rain

| Option | Choices / default | What it does |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Rain · CHANNEL EFFECTS |
| Speed | Slow / Normal / Fast · **Normal** | How quickly the rain streams move. |
| Density | Light / Normal / Heavy · **Normal** | How many rain streams appear. |

<a name="menu-star-options"></a>

### Effects → Stars

| Option | Choices / default | What it does |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Stars · CHANNEL EFFECTS |
| Brightness | Normal / Soft / Bright · **Normal** | How strongly stars glow at their peak. |
| Frequency | Normal / Rare / Often · **Normal** | How frequently new glints appear. |
| Twinkle speed | Normal / Slow / Fast · **Normal** | How quickly stars brighten and fade. |
| Star density | Normal / Light / Heavy · **Normal** | How many stars are shown. |

<a name="menu-colour-settings"></a>
<a name="menu-info-colours"></a>
<a name="menu-entry-colours"></a>

### Colour settings

The index shows 256 Colours choices. ANSI 16 uses the terminal palette and the available inherited settings. CLOCK → Colour affects chat timestamps. Clock, info bar, messages and events. Prompt and Input text are under Effects → Typing Effects.

#### CLOCK

| Option | Choices / default | What it does |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM · **HH:MM:SS** | Show the clock with or without seconds. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Set the colour of the clock and chat timestamps. Style follows the chosen theme. |

#### INFO BAR

| Option | Choices / default | What it does |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Silver / ANSI 16 → White** | Set the overall information bar colour. Follow clock uses the clock colour. |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Network field in the information bar. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Channel field in the information bar. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Private-message field. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Mention field. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Last-activity field. |

#### CHAT

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Opens submenu | Choose colours for types of chat text. |
| [Events](#menu-chat-events) | Opens submenu | Choose colours for chat events. |
| [Event details](#menu-chat-details) | Opens submenu | Nickname · Ident@Host · Brackets · Reason |

<a name="menu-chat-colours"></a>

### Colour settings → Messages

| Option | Choices / default | What it does |
| --- | --- | --- |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Text of your own channel messages. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Text of ordinary incoming channel messages. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Text of highlighted channel messages. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Private conversation message text. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Action lines such as /me waves. |

<a name="menu-chat-events"></a>

### Colour settings → Events

| Option | Choices / default | What it does |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | When someone enters a channel. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | When someone leaves a channel. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | When someone disconnects from IRC. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | When someone changes nickname. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Topic information and changes. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Channel mode changes. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Kick and ban-related event text. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | The visual divider marking unread messages. |

<a name="menu-chat-details"></a>

### Colour settings → Event details

In Colour settings → Events, Join, Part and Quit control the main event colours. Under Event details set Nickname, Ident@Host, Brackets and Reason. For example, choose Ice for Ident@Host and Amber for PART Ident@Host. JOIN and QUIT keep Ice unless overridden. Default on a specific event returns to the shared choice.

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nickname | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Nickname |
| Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Ident@Host |
| JOIN Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → White / ANSI 16 → Bright White** | Ident@Host |
| PART Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Minimal / ANSI 16 → White** | Ident@Host |
| QUIT Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Dark / ANSI 16 → White** | Ident@Host |
| Brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Brackets |
| Reason | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → #40 / ANSI 16 → Bright Green** | Reason |

<a name="menu-privacy-options"></a>

### Automation → Privacy

**Menu → Automation → Privacy** has its own Rain, Stars and Clock settings. Change speed, density, brightness or frequency independently of channel effects. Set the time format and separate colours for time and date. Effect Off still masks the conversation.

| Option | Choices / default | What it does |
| --- | --- | --- |
| Effect | Rain / Stars / Off · **Rain** | `/matrix privacy effect stars` |
| Rain | Privacy | Colour / Speed / Density |
| Stars | Privacy | Colour / Brightness / Frequency / Twinkle speed / Star density |
| Clock | **HH:MM:SS** / HH:MM | Time and date on the masked screen · Colour / Date colour |

<a name="menu-close-read"></a>

### Close read PMs

- **Path:** Menu → Messages → Close read PMs

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Return without closing PMs. |
| Close read PMs | Action | Keep unread PMs open and close read PMs across all networks. |

<a name="menu-close-all"></a>

### Close all PMs

- **Path:** Menu → Messages → Close all PMs

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Return without closing PMs. |
| Close all PMs | Action | Close every open PM across all networks, including unread. |

<a name="menu-guard"></a>

### Msg Guard

- **Path:** Menu → Messages → Msg Guard

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Protection](#menu-guard-power) | Opens submenu | Choose whether Msg Guard is enabled. |
| [CTCP mode / CTCP paused](#menu-guard-ctcp) | Opens submenu | Choose filtering for client-to-client requests. The saved CTCP mode is paused while Protection is off. |
| [Status](#menu-guard-status) | Opens submenu | Read current thresholds and active blocks. |

#### ACTIONS

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Unlock](#menu-guard-unlock) | Opens submenu | Clear guard blocks and counters across all networks. |
| [Purge PMs](#menu-guard-purge) | Opens submenu | Close all private chats across all networks. |

<a name="menu-guard-power"></a>

### Protection

- **Path:** Menu → Messages → Msg Guard → Protection

| Option | Choices / default | What it does |
| --- | --- | --- |
| On | Action | Enable protection (factory default). |
| [Off](#menu-guard-off) | Opens submenu | Disable protection only after confirmation. clears current blocks and counters. |

<a name="menu-guard-off"></a>

### Off

- **Path:** Menu → Messages → Msg Guard → Protection → Off

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep protection unchanged. |
| Disable guard | Action | Turn protection off and reset blocks. |

<a name="menu-guard-ctcp"></a>

### CTCP mode / CTCP paused

- **Path:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Opens submenu | Default. Limits technical requests and rejects untrusted requests except safe diagnostics such as PING and VERSION. |
| [Limit](#menu-ctcp-limit) | Opens submenu | Rate-limit technical CTCP requests. New untrusted DCC can still be blocked. |
| [Block](#menu-ctcp-block) | Opens submenu | Block incoming technical CTCP requests handled by the guard, subject to allowed/tracked reply paths. |
| [Off](#menu-ctcp-off) | Opens submenu | Disable technical CTCP filtering. Ordinary PM protection remains independent. |

<a name="menu-ctcp-strict"></a>

### Strict

- **Path:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Strict

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Strict | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-ctcp-limit"></a>

### Limit

- **Path:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Limit

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Limit | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-ctcp-block"></a>

### Block

- **Path:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Block

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Block | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-ctcp-off"></a>

### Off

- **Path:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Off

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Off | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-guard-status"></a>

### Status

- **Path:** Menu → Messages → Msg Guard → Status

| Option | Choices / default | What it does |
| --- | --- | --- |
| Protection | Read only · **On** | Current protection state. |

#### PM / NOTICE

| Option | Choices / default | What it does |
| --- | --- | --- |
| New senders | Read only · **4/1s** | Mass threshold for new senders. |
| Per sender | Read only · **8/3s** | Per-sender message threshold. |
| Mass block | Read only · **60s** | Length of mass block. |
| Max PMs | Read only · **40** | Maximum query count threshold. |
| Flood cleanup | Read only · **On** | Automatically close flood-created queries. |

#### CTCP

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mode / Paused | Read only · **Strict** | Current CTCP mode. |
| Senders | Read only · **4/1s** | CTCP new sender threshold. |
| Per sender | Read only · **3/10s** | CTCP per-sender threshold. |
| Mass block | Read only · **60s** | CTCP mass block duration. |
| PING/VER | Read only · **On** | Allow safe diagnostic requests within guard limits. |

#### NETWORK LOCKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| PM | Read only | Current PM block summary. |
| CTCP | Read only | Current CTCP block summary. |
| < Back | Action | Return to Msg Guard. |

<a name="menu-guard-unlock"></a>

### Unlock

- **Path:** Menu → Messages → Msg Guard → Unlock

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Leave blocks in place. |
| Clear all blocks | Action | Reset all guard counters and blocks. |

<a name="menu-guard-purge"></a>

### Purge PMs

- **Path:** Menu → Messages → Msg Guard → Purge PMs

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep PMs open. |
| Close all PMs | Action | Close all open PM conversations. |

<a name="menu-away-options"></a>

### Away

- **Path:** Menu → Automation → Away

#### AUTOMATIC

| Option | Choices / default | What it does |
| --- | --- | --- |
| Auto Away | On / Off · **Off** | Mark you away after the idle time. Sending a channel message or /me ends automatic Away. |
| Idle time | 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480 min · **60 min** | Time without activity before Auto Away. A positive existing custom value may also be offered. |
| Away reason | Text editor (see Away text editor) · **Away (empty custom text)** | Set the away reason sent to IRC. The [Away text editor](#menu-away-edit) provides Save, Use default and Cancel. Use plain, single-line text, maximum 220 UTF-8 bytes. |

#### NOTIFICATIONS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Auto NOTICE | On / Off · **On** | Send a private automatic NOTICE to people mentioning you while away. Rate limits reduce spam. |
| Reply to PM | On / Off · **Off** | Also reply automatically to private messages while away, subject to Auto NOTICE and flood protection. |
| NOTICE text | Text editor (see Away text editor) · **I'm currently away. (empty custom text)** | Choose the text of the automatic away reply. Use the [Away text editor](#menu-away-edit). Same one-line, 220-byte limit. |
| Include reason | On / Off · **Off** | Append the away reason to automatic notices when appropriate. This may disclose your reason to other people. |

#### REPORT

| Option | Choices / default | What it does |
| --- | --- | --- |
| Unread PMs | On / Off · **On** | Include unread private messages in the report when you come back. |
| Message text | On / Off · **On** | Keep message text for the away report rather than just summary details. |

<a name="menu-cycle-options"></a>

### Auto cycle

- **Path:** Menu → Automation → Auto cycle

| Option | Choices / default | What it does |
| --- | --- | --- |
| Rejoin on kick | On / Off · **Off** | Try to rejoin a channel after a kick, with safeguards against repeated retries. IRC bans and permissions can prevent rejoining. |
| Alone, no op | On / Off · **Off** | Try leaving and rejoining a channel when you are its only member and lack operator status. Skips protected invite-only/keyed channels. Getting op is not guaranteed. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s · **5 s** | Waiting time for automatic cycling/rejoining. Additional safety checks can delay or cancel the operation. |

<a name="menu-logs"></a>

### Logs

- **Path:** Menu → System → Logs

| Option | Choices / default | What it does |
| --- | --- | --- |
| Logging | On / Off · **Off** | Enable MATRIX’s own local text logs. If logging reports Error, check storage and permissions. |

#### RECORD

| Option | Choices / default | What it does |
| --- | --- | --- |
| Channels | On / Off · **On** | Record channel conversations. |
| Private messages | On / Off · **On** | Record ordinary private conversations. MATRIX skips known IRC service targets and recognised authentication command prefixes. Avoid sharing sensitive text because filtering cannot guarantee secrecy. |
| Channel events | On / Off · **On** | Record channel events. |
| Network status | On / Off · **On** | Record status messages. |

#### PRIVACY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Hidden channels | On / Off · **Off** | Include channels masked using Hide. Privacy Mode itself does not pause logging. |

#### STORAGE

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Rotation](#menu-rotation) | Opens submenu | Choose how files are split by date. |
| [Retention](#menu-retention) | Opens submenu | Choose how long MATRIX keeps logs. |
| [Log details](#menu-details) | Opens submenu | Show current logging and storage information. |

<a name="menu-rotation"></a>

### Rotation

- **Path:** Menu → System → Logs → Rotation

| Option | Choices / default | What it does |
| --- | --- | --- |
| Daily | Select · **Default** | Separate files by day. |
| Monthly | Action | Separate files by month. |
| Single | Action | Use a single continuing log per destination. |

<a name="menu-retention"></a>

### Retention

- **Path:** Menu → System → Logs → Retention

| Option | Choices / default | What it does |
| --- | --- | --- |
| Forever | Select · **Default** | Do not automatically delete old log entries. |
| [7 days](#menu-keep-7) | Opens submenu | Keep logs for this many days. shorter retention can remove older MATRIX log entries after approval. |
| [30 days](#menu-keep-30) | Opens submenu | Keep logs for this many days. shorter retention can remove older MATRIX log entries after approval. |
| [90 days](#menu-keep-90) | Opens submenu | Keep logs for this many days. shorter retention can remove older MATRIX log entries after approval. |
| [180 days](#menu-keep-180) | Opens submenu | Keep logs for this many days. shorter retention can remove older MATRIX log entries after approval. |
| [365 days](#menu-keep-365) | Opens submenu | Keep logs for this many days. shorter retention can remove older MATRIX log entries after approval. |

<a name="menu-keep-7"></a>

### 7 days

- **Path:** Menu → System → Logs → Retention → 7 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 7 days. older MATRIX log entries may be deleted. |

<a name="menu-keep-30"></a>

### 30 days

- **Path:** Menu → System → Logs → Retention → 30 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 30 days. older MATRIX log entries may be deleted. |

<a name="menu-keep-90"></a>

### 90 days

- **Path:** Menu → System → Logs → Retention → 90 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 90 days. older MATRIX log entries may be deleted. |

<a name="menu-keep-180"></a>

### 180 days

- **Path:** Menu → System → Logs → Retention → 180 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 180 days. older MATRIX log entries may be deleted. |

<a name="menu-keep-365"></a>

### 365 days

- **Path:** Menu → System → Logs → Retention → 365 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 365 days. older MATRIX log entries may be deleted. |

<a name="menu-details"></a>

### Log details

- **Path:** Menu → System → Logs → Log details

| Option | Choices / default | What it does |
| --- | --- | --- |
| Logging | Read only | Current state: On, Off or Error. |
| Networks | Read only | Number of logged networks. |
| Channels | Read only | Number of logged channels. |
| PM | Read only | Number of logged private conversations. |
| Today (session) | Read only | Bytes written today in this session. |
| Total | Read only | Total counted log storage. |
| Rotation | Read only | Current file rotation. |
| Keep | Read only | Current retention. |
| Errors | Read only | Logging error count. |
| Skipped | Read only | Skipped entries/files during scan. |
| Refresh | Action | Flush pending log writes and rescan storage. Large directories can take time. |

<a name="menu-screen-settings"></a>

### GNU Screen

- **Path:** Menu → System → GNU Screen · Menu → Effects → GNU Screen

| Option | Choices / default | What it does |
| --- | --- | --- |
| Transitions | On / Off · **On** | Allow window transitions when inside GNU Screen, provided the general transition settings allow them. |
| Typing FX | On / Off · **On** | Allow typing effects inside GNU Screen, provided global typing effects and motion are enabled. |

<a name="menu-profile-new"></a>

### Save As

- **Path:** Menu → Save As

| Option | Choices / default | What it does |
| --- | --- | --- |
| Type profile name | 1–16 characters: a–z, 0–9, _ or -. first character alphanumeric | Enter a unique name. Input is lowercased. |
| Save | Action | Save the current settings under this name. |
| Cancel | Action | Leave editor without saving. |

<a name="menu-profile-load"></a>

### Load Matrix

- **Path:** Menu → Load Matrix

| Option | Choices / default | What it does |
| --- | --- | --- |
| Saved profile name | Action | Restore selected saved profile. The active profile is marked *. Last selected profile is loaded at startup. |
| No profiles yet | Read only | Shown when the list is empty. |

<a name="menu-profiles"></a>

### Manage profiles

- **Path:** Menu → Manage profiles

#### ACTIVE PROFILE

| Option | Choices / default | What it does |
| --- | --- | --- |
| Active profile name | Read only | Shows the active profile or factory/detached state. |
| [Rename profile](#menu-profile-rename) | Opens submenu | Select a named profile to rename. |
| [Delete profile](#menu-profile-delete) | Opens submenu | Select a named profile to delete. |
| [Import colours](#menu-profile-legacy) | Opens submenu | Appears only if older saved themes are available. Import colours without replacing other preferences. |
| [Factory reset](#menu-profile-reset) | Opens submenu | Reset default to initial MATRIX settings. Other profiles stay saved. |

<a name="menu-profile-rename"></a>

### Rename profile

- **Path:** Menu → Manage profiles → Rename profile

| Option | Choices / default | What it does |
| --- | --- | --- |
| default (locked) | Read only | Cannot rename default. |
| [Saved profile name](#menu-profile-rename-edit) | Opens submenu | Choose a non-default profile. |

<a name="menu-profile-rename-edit"></a>

### Rename profile · editor

- **Path:** Menu → Manage profiles → Rename profile → Saved profile name

| Option | Choices / default | What it does |
| --- | --- | --- |
| Profile name | Same naming rules as Save As | Enter the new name. |
| Rename | Action | Rename the selected profile. |
| Cancel | Action | Keep original name. |

<a name="menu-profile-delete"></a>

### Delete profile

- **Path:** Menu → Manage profiles → Delete profile

| Option | Choices / default | What it does |
| --- | --- | --- |
| default (locked) | Read only | Cannot delete default. |
| [Saved profile name](#menu-profile-delete-confirm) | Opens submenu | Select the profile to delete. |

<a name="menu-profile-delete-confirm"></a>

### Delete profile?

- **Path:** Menu → Manage profiles → Delete profile → Saved profile name

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep profile. |
| Yes, delete | Action | Permanently delete selected profile. If it is active, load or create default. if it was selected for startup, start with default next time. |

<a name="menu-profile-legacy"></a>

### Import colours

- **Path:** Menu → Manage profiles → Import colours

#### OLD THEMES

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Saved theme name](#menu-profile-legacy-apply) | Opens submenu | Select an old theme. |
| No saved colours | Read only | Shown if none are available. |

<a name="menu-profile-legacy-apply"></a>

### Import colours · confirmation

- **Path:** Menu → Manage profiles → Import colours → Saved theme name

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Leave colours unchanged. |
| Apply colours | Action | Apply only the older theme’s colour settings. Save Matrix to retain them in the full profile. |

<a name="menu-profile-reset"></a>

### Factory reset

- **Path:** Menu → Manage profiles → Factory reset

Use **Save As** to back up your setup first. **Menu → Manage profiles → Factory reset → Reset default** replaces `default` for both palettes. Auto Save, MATRIX logging, Privacy Timer and Auto Privacy switch off. Log filters and note options return to factory values. Other named profiles, existing logs, notes and reminder times are preserved. Irssi’s own logging is independent. **`/matrix profile reset` applies immediately.**

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Leave current preferences unchanged. |
| Reset default | Action | [Factory settings](#factory57) · Auto Save, Logging, Privacy Timer, Auto Privacy → Off |

<a name="menu-nick-menu"></a>

### Nickname context menu

- **Path:** [i] → Channel Overview → People → @nickname
- **Path:** [i] → Channel Overview → People → +nickname
- **Path:** Nickname context menu

| Option | Choices / default | What it does |
| --- | --- | --- |
| Query | Action | Open a private chat with the selected nickname. |
| WHOIS | Action | Request user information. output follows Menu → Nicknames → WHOIS. |
| Ping | Action | Send a CTCP PING request to measure response time. |
| Version | Action | Request the user’s IRC client version. |
| [Nick colour >](#menu-nick-colour) | Opens submenu | Assign or remove a colour just for this nickname on this connection. |
| Copy nick | Action | Request copying the nickname to the terminal clipboard. The terminal may decline OSC 52 clipboard writes. Shift-select is an alternative. |
| [Ignore >](#menu-ignore) | Opens submenu | Choose message types to ignore for this nickname on this connection. |
| [Kick...](#menu-kick) | Opens submenu | Remove the nick from the channel after confirmation. requires operator privileges. |
| [Op... / Deop...](#menu-nick-op) | Opens submenu | Grant or remove operator status for the selected member. Which choice is visible depends on their current rank. |
| [Voice... / Devoice...](#menu-nick-voice) | Opens submenu | Grant or remove voice for the selected member. |
| Close | Action | Close the nick menu. The [x] in the title also closes it. |

<a name="menu-nick-colour"></a>

### Individual nick colour

- **Path:** [i] → Channel Overview → People → @nickname → Nick colour >
- **Path:** [i] → Channel Overview → People → +nickname → Nick colour >
- **Path:** Nickname context menu → Nick colour >

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green · **Auto** | Auto removes the override. Style follows the theme. a named or numbered colour sets this nick individually. The menu stays open while previewing. A [List] title indicates list-only colour. Selecting a colour reactivates that nick after a style change. |

<a name="menu-ignore"></a>

### Ignore >

- **Path:** [i] → Channel Overview → People → @nickname → Ignore >
- **Path:** [i] → Channel Overview → People → +nickname → Ignore >
- **Path:** Nickname context menu → Ignore >

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Back | Action | Go back to nickname menu. |
| On network | Read only | The exact connection on which this filter applies. |
| [Private messages](#menu-ig-msgs) | Opens submenu | Toggle ignoring this type of message. [x] means currently ignored. |
| [Channel text](#menu-ig-public) | Opens submenu | Toggle ignoring this type of message. [x] means currently ignored. |
| [Notices](#menu-ig-notices) | Opens submenu | Toggle ignoring this type of message. [x] means currently ignored. |
| [CTCP](#menu-ig-ctcps) | Opens submenu | Toggle ignoring this type of message. [x] means currently ignored. |
| [Actions (/me)](#menu-ig-actions) | Opens submenu | Toggle ignoring this type of message. [x] means currently ignored. |
| [Ignore all...](#menu-ig-all) | Opens submenu | Ignore all message levels for this nick where available. |
| [Clear filters...](#menu-ig-clear) | Opens submenu | Remove all filters from the simple matching rule when one exists. |

<a name="menu-ig-msgs"></a>

### Ignore · Private messages

- **Path:** [i] → Channel Overview → People → @nickname → Ignore > → Private messages
- **Path:** [i] → Channel Overview → People → +nickname → Ignore > → Private messages
- **Path:** Nickname context menu → Ignore > → Private messages

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-public"></a>

### Ignore · Channel text

- **Path:** [i] → Channel Overview → People → @nickname → Ignore > → Channel text
- **Path:** [i] → Channel Overview → People → +nickname → Ignore > → Channel text
- **Path:** Nickname context menu → Ignore > → Channel text

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-notices"></a>

### Ignore · Notices

- **Path:** [i] → Channel Overview → People → @nickname → Ignore > → Notices
- **Path:** [i] → Channel Overview → People → +nickname → Ignore > → Notices
- **Path:** Nickname context menu → Ignore > → Notices

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-ctcps"></a>

### Ignore · CTCP

- **Path:** [i] → Channel Overview → People → @nickname → Ignore > → CTCP
- **Path:** [i] → Channel Overview → People → +nickname → Ignore > → CTCP
- **Path:** Nickname context menu → Ignore > → CTCP

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-actions"></a>

### Ignore · Actions

- **Path:** [i] → Channel Overview → People → @nickname → Ignore > → Actions (/me)
- **Path:** [i] → Channel Overview → People → +nickname → Ignore > → Actions (/me)
- **Path:** Nickname context menu → Ignore > → Actions (/me)

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-all"></a>

### Ignore · Ignore all

- **Path:** [i] → Channel Overview → People → @nickname → Ignore > → Ignore all...
- **Path:** [i] → Channel Overview → People → +nickname → Ignore > → Ignore all...
- **Path:** Nickname context menu → Ignore > → Ignore all...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-clear"></a>

### Ignore · Clear filters

- **Path:** [i] → Channel Overview → People → @nickname → Ignore > → Clear filters...
- **Path:** [i] → Channel Overview → People → +nickname → Ignore > → Clear filters...
- **Path:** Nickname context menu → Ignore > → Clear filters...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-kick"></a>

### Kick...

- **Path:** [i] → Channel Overview → People → @nickname → Kick...
- **Path:** [i] → Channel Overview → People → +nickname → Kick...
- **Path:** Nickname context menu → Kick...

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Do nothing. |
| From channel | Read only | Confirm the selected channel. |
| Confirm kick | Action | Kick the selected current member if permission still exists. |

<a name="menu-nick-op"></a>

### Op / Deop confirmation

- **Path:** [i] → Channel Overview → People → @nickname → Op... / Deop...
- **Path:** [i] → Channel Overview → People → +nickname → Op... / Deop...
- **Path:** Nickname context menu → Op... / Deop...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Back | Action | Return without changing rank. |
| On channel | Read only | Target channel. |
| Confirm Op | Action | Send +o for this member if still permitted. |
| Confirm Deop | Action | Send -o for this member if still permitted. |

<a name="menu-nick-voice"></a>

### Voice / Devoice confirmation

- **Path:** [i] → Channel Overview → People → @nickname → Voice... / Devoice...
- **Path:** [i] → Channel Overview → People → +nickname → Voice... / Devoice...
- **Path:** Nickname context menu → Voice... / Devoice...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Back | Action | Return without changing rank. |
| On channel | Read only | Target channel. |
| Confirm Voice | Action | Send +v for this member if still permitted. |
| Confirm Devoice | Action | Send -v for this member if still permitted. |

<a name="menu-cm-stats"></a>

### Statistics

- **Path:** [i] → Channel Overview → Statistics

#### LOCAL SESSION

| Option | Choices / default | What it does |
| --- | --- | --- |
| Since | Read only | Time local statistics began. |
| Messages | Read only | Messages counted in the local session. |
| Joins | Read only | Joins counted locally. |
| Departures | Read only | Leaves counted locally. |
| Peak users | Read only | Highest local user count. |

#### MOST ACTIVE

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nickname and count | Read only | Up to three most active speakers by message count. No messages if empty. |

<a name="menu-inbox-panel"></a>

### Inbox panel

- **Path:** Inbox panel

| Option | Choices / default | What it does |
| --- | --- | --- |
| INBOX (count) | Read only | Shows unread PMs and mentions. oldest urgent items first. [x] closes panel. |
| UNREAD (count) | Read only | Alternative view from /inbox all or /matrix unread. also includes unread ordinary channels. |
| Message preview | Action | Click an entry to open the conversation and reveal the first unread PM where available. Shows time, network, type, count, window number and nickname/channel. Hidden channels have masked name and no preview. muted channels are omitted. |
| Page [>] | Action | Next page. Scroll wheel or /inbox prev and /inbox more also work. |
| All caught up | Read only | No matching unread conversations. |

<a name="menu-privacy-panel"></a>

### Privacy button / Notifications

- **Path:** Privacy button / Notifications

| Option | Choices / default | What it does |
| --- | --- | --- |
| Privacy OFF / Privacy ON | Action | Click the bottom button to mask or restore chats. While on, chat content is hidden and normal submissions are blocked. notification totals per network remain visible. Unlock resets these counters. Logging continues if enabled. |
| Notifications | Read only | New accepted private messages per network since Privacy began. No nickname or message preview is shown in this panel. |

<a name="menu-away-edit"></a>

### Away text editor (Away reason / NOTICE text)

- **Path:** Away text editor (Away reason / NOTICE text)

| Option | Choices / default | What it does |
| --- | --- | --- |
| Save | Action | Save the edited text (Enter). |
| Use default | Action | Clear the custom text and restore the built-in message. |
| Cancel | Action | Restore the previous input draft without changing the setting. |
