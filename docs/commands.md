# MATRIX 5.9.0 FINAL · Commands

**EN** · [PL](commands-pl.md) · [IT](commands-it.md) · [DE](commands-de.md)

[User guide](user-guide.md) · [Menu map](menu-map.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Roadmap](roadmap.md) · [Source map](source-map.md) · [Release notes](release-5.9.0.md)

## [5.9.0 FINAL](release-5.9.0.md) · Split View

Keep one channel in view while you browse another network. Right-click a joined channel in the desktop sidebar and choose **Sticky Vertical** to pin it on the left or **Sticky Horizontal** to pin it above the other conversation. Select another channel to change the free pane.

```text
/matrix split vertical
/matrix split horizontal
/matrix split sticky vertical 3
/matrix split sticky horizontal 3
/matrix split next
/matrix split unstick
/matrix split remember on
/matrix split remember off
/matrix split off
```

---

**Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings.

**Alt+← / Alt+→** cycles through private conversations in MATRIX. In Red Pill it wraps through joined channels in window-number order, skipping Status and PMs. Use `/matrixnavleft` and `/matrixnavright` if your terminal intercepts the keys. Drafts and cursor positions stay with their conversations, even on identically named channels on different networks.

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

Back up the active profile with **Save As**. **Menu → Manage profiles → Factory reset → Reset default** replaces `default` in both palettes, turns off Auto Save and both Privacy timers, and resets note options. Other named profiles, notes, reminder times and Irssi autolog stay intact. `/matrix profile reset` applies immediately.

Run commands in Irssi. Replace example targets. `/matrixhelp`, `/matrix help` and Menu → System → Help print six project links in the client. Check Status if the links are not in the active window.

| Command | Action |
| --- | --- |
| `Ctrl+R` · `Ctrl+B` | Full-width Irssi ↔ MATRIX (Desktop) |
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
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect random` · `/matrix effect off` · `/matrix effect on` | Channel background |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Rain settings |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Stars settings |
| `/gaway Back in 10 minutes` · `/gaway off` | Set or clear Away on all networks |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Idle threshold, reason and notice |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Mask, unlock or select effect |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | One-shot and inactivity timers in minutes |
| `/matrix logs on` · `/matrix logs off` · `/matrix logs status` | Check, enable or disable Irssi autolog. [Menu → System → Logs → Logging](user-guide.md#ch-26) |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | List, save and load profiles |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Rename and control Auto Save |
| `/matrix profile import` · `/matrix profile reset` | Import colours or reset immediately. Back up with Save As first |

## Mobile layout and SSH

**Mobile Auto · Touch On** · MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion.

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

[Mobile · SSH](user-guide.md#mobile) · [Typing Effects](user-guide.md#menu-typing-options) · [Divider](user-guide.md#menu-nicklist-divider)
