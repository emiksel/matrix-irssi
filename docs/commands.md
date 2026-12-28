# MATRIX 5.5.0 FINAL · Commands

**EN** · [PL](commands-pl.md) · [IT](commands-it.md) · [DE](commands-de.md)

[User guide](user-guide.md) · [Menu map](menu-map.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Roadmap](roadmap.md) · [Source map](source-map.md) · [Release notes](release-5.5.0.md)


MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The first switch to ANSI 16 maps existing colours to their closest basic or bright equivalents. Each palette keeps its own style and colour choices. On a narrow sidebar look for Mode. The mark `[x]` shows the active choice. Select **Save As** for a new profile, then **Save Matrix** or **Auto Save** to keep changes. Irssi’s `/save` alone does not save a MATRIX profile.

Run commands in Irssi. Replace example targets. `/matrixhelp`, `/matrix help` and Menu → System → Help print six project links in the client. Check Status if the links are not in the active window.

| Command | Action |
| --- | --- |
| `/matrixhelp` · `/matrix help` | Project links only |
| `/matrix` · `/matrix doctor` | Status and diagnostics |
| `/matrix menu` · `/matrix menu off` | Open or close Menu |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Find by network, number or fragment |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Next network and channel navigation |
| `/matrixnavleft` · `/matrixnavright` | Cycle through private windows |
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
| `/matrix profile import` · `/matrix profile reset` | Preview import or reset the default profile. Save a copy first |
