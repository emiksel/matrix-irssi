# MATRIX 5.3.2 command reference

[Overview](../README.md) · [Setup](setup.md) · [Walkthrough](demo.md)

Run these in Irssi. Replace example numbers, network tags, channel names and nicknames with your own. For the built-in guide use `/matrixhelp`. Open the sidebar menu with `/matrix menu`, right-click to go back, or enter `/matrix menu off`.

## Networks and windows

| Command | Action |
| --- | --- |
| `/matrixfind linux` · `/matrixfind IRCnet/#linux` · `/matrixfind 24` | Find a channel or query by fragment, network and name, or window number. |
| `/matrixnetnext` | Cycle to the next network. |
| `/matrixnavup` · `/matrixnavdown` · `/matrixnavleft` · `/matrixnavright` | Navigate from the keyboard. |
| `/collapse IRCnet2` · `/expand IRCnet2` | Fold or expand a network. A blinking **+** flags an unread mention or PM. |
| `/matrix controls full` · `/matrix controls off` | Show or hide the **P**, **M** and **H** shortcuts. |
| `/pin 24` · `/unpin 24` | Keep a channel at the top of its network or release it. |
| `/mute 24 30m` · `/mute #linux` · `/unmute 24` | Mute temporarily or until restored. Durations accept s, m, h and d. |
| `/hide 24 26` · `/unhide 24` · `/unhide all` | Mask channel names and topics. Messages and nicknames stay visible. |
| `/matrixundo` | Reverse the last same-network channel swap made by dragging. |
| `/netbars refresh` · `/netbars rebuild` | Refresh or rebuild the sidebar. |
| `/clientsmap` · `/clientsmap all` | Request MAP statistics for the active network or all supported connections. |
| `/clientsreset` · `/clientsreset all` | Reset activity counters for the active network or all networks. |

If you disabled the mouse as a workaround, run `/matrixmouse on` once in Irssi. Use `/matrixmouse status` to check the setting or `/matrixmouse off` to disable it.

Click a channel to open it. Right-clicking a channel can **close the window**. To select text instead, hold Left Shift or disable mouse handling with `/matrixmouse off`.

## Channel Management

Open a channel and select **[i]** beside **Menu**. The button is available in channel windows. To change the right-click action on channel rows, choose **Menu → Sidebar → Right click → Manage**. **Confirm close** controls the close action.

| Panel | Use |
| --- | --- |
| Information, Operators, Statistics | Check the network, channel, topic, member list and operator status. |
| Edit topic | Type the proposed topic and select Review. Check the current and new text before confirming. |
| Modes | Stage changes such as +m. An asterisk marks a pending change. Use Reset to discard, or Review to check the target and changes. |
| Ban list, Exceptions, Invite exceptions | Inspect +b, +e and +I lists where supported. Select the intended mask and review any removal. |

Check **Confirm changes** before staging mode changes. If the saved choice cannot be verified, confirmation returns to **On**.

Network permissions and supported channel modes vary. In Irssi, confirming an action can change the real channel. The [browser preview](https://matrix.ipv4.pl/#demo) is local.

## Inbox and private messages

| Command | Action |
| --- | --- |
| `/inbox` · `/inbox off` | Show PMs and mentions or close the panel. |
| `/inbox more` · `/inbox prev` | Page through the list. |
| `/inbox 24` · `/matrix next` | Open a numbered entry or jump to the next alert. |
| `/matrix unread` | Include ordinary unread channels. |
| `/pmunread` · `/pmclear orbit` · `/pmclear all` | Inspect or clear unread PM alerts without closing chats. |
| `/pmtest orbit` | Create a test alert on the selected network. |
| `/prvguard status` · `/prvguard on` · `/prvguard off` | Check Msg Guard thresholds or toggle protection. |
| `/prvguard unlock` | Reset temporary blocks. |
| `/prvguard ctcp limit` | Choose a CTCP policy from `off`, `limit`, `strict` and `block`. |

**Close read PMs** under **Menu → Messages** preserves unread conversations. **Close all PMs** and `/prvguard purge` close private windows across **all** networks, including unread ones.

## Nicknames and actions

Double-click an author or GNU Screen nick to open a query. Right-click for actions including WHOIS, Ping, Ignore and colour preferences. Channel moderation actions require the appropriate privileges and confirmation.

| Command | Action |
| --- | --- |
| `/nickmenu orbit` | Open the nickname menu. |
| `/matrix whois active` · `/matrix whois status` | Send local WHOIS replies to the requesting window or to Status (default). |
| `/nicklist screen` · `/nicklist fifo` · `/nicklist off` | Use the integrated GNU Screen list, a separate FIFO display or neither. |
| `/nicklist sort rank` · `/nicklist sort activity` | Choose rank order or a separate recent-speaker group above the complete list. |
| `/findnick orb` · `/findnick` | Find a partial name, repeat to cycle, or clear the search. |
| `/nicklist scroll 10` | Scroll ten entries. In Screen, click the top or bottom arrow for ten-entry steps. |
| `/nicklist screensize` · `/nicklist update` · `/nicklist help` | Recalculate width, refresh or show the built-in guide. |
| `/nickalign left` · `/nickalign right` | Align authors in public messages. |
| `/matrix nickcolors mixed` | Use varied colours. Choose `style` or a named shade such as `pink` for uniform nicks, or `off` to disable. |
| `/matrixformats` | Reapply MATRIX timestamps, prompt and event formats. |

In **Menu → Nicklist**, set **Activity limit** to 5, 10, 15 or 20 and **Activity timeout** (also shown as **Active for**) to 5, 10, 15, 30 or 60 minutes. Each new message restarts its author's timer.

## Appearance and motion

Start with **Style**. In **Menu → Colour settings**, adjust chat messages, events, timestamps, the sidebar, the nicklist, the info bar, cursor and input, or individual effects. Supported pickers include **256 colours**. Click different shades to compare them and choose **Back** when finished. A new style resets individual colour choices.

| Command | Action |
| --- | --- |
| `/matrix style ice` | Select `classic`, `neon`, `ice`, `amber`, `pink`, `violet`, `white`, `dark` or `minimal`. Minimal stops motion. |
| `/matrix colours auto` | Detect the terminal palette or request `16` or `256`. |
| `/matrix cursor block` · `/matrix cursor underscore` | Choose a cursor shape. |
| `/matrix motion off` · `/matrix motion on` | Pause or resume all MATRIX effects. |
| `/matrix window` · `/matrix join` | Animate sidebar channel selection or joining a channel. |
| `/matrix off` · `/matrix on` · `/matrix status` | Pause, resume or inspect transitions. Typing and channel effects are separate. |
| `/matrix duration 400` | Set transition duration in milliseconds, from 180 to 900. |
| `/matrix screen on` · `/matrix screen off` | Allow or suppress transitions inside GNU Screen. |
| `/matrix input on` · `/matrix input off` · `/matrix input test` | Control or preview the input glyph effect. |
| `/matrix input duration 60` · `/matrix screen input on` | Set a 20–120 ms flash or allow the input effect in Screen. |
| `/matrix effect rain` · `/matrix effect stars` | Choose the live channel effect. Use `off` to pause and `on` to resume. |

For **Rain**, try `/rain speed slow`, `/rain light` and `/rain colour ice`. For **Stars**, try `/matrix stars speed slow`, `/matrix stars density light`, `/matrix stars brightness soft` and `/matrix stars frequency rare`. Check each with `/rain status` or `/matrix stars status`.

Both support speeds `slow`, `normal` and `fast`, densities `light`, `normal` and `heavy`, and colours such as `style`, `ice`, `amber`, `pink`, `violet`, `dark` and `white`. Stars also accepts brightness `soft`, `normal` or `bright` and frequency `rare`, `normal` or `often`.

## Away, privacy and logging

- `/gaway Back in 10 minutes` requests Away on every connected network. `/gaway off` clears it.
- `/autoaway duration 30min` sets the idle threshold. Use `/autoaway on`, `/autoaway off` and `/autoaway status`. Set a reason with `/autoaway reason At lunch` and a reply with `/autoaway notice Back soon`. Replace the text with `default` to reset it. A public message or `/me` ends automatic Away.
- Review automatic replies in **Menu → Away**. Private replies to PMs are opt-in. The Away report can include unread PMs in Status.
- `/matrix privacy on` masks the view and blocks submissions. Typed input and network totals remain visible. Choose `/matrix privacy effect stars`, `rain` or `off`. Use `/matrix privacy off` to return.
- `/matrix logs status` checks global logging. `/matrix logs on` enables it. To stop, use **Menu → System → Logs → Logging**. Logs are text files under `matrix/logs` in your Irssi directory. Privacy Mode does not stop logging or lock your computer.

## Profiles and diagnostics

Choose **Save Matrix** in the main menu to save the complete profile, including colour preferences. **Save As** creates a named profile. **Load Matrix** restores it.

Use 1–16 characters for a profile name. Start with a letter or digit and use letters, digits, hyphens or underscores. Names are normalised to lowercase.

| Command | Action |
| --- | --- |
| `/matrix profile save night` · `/matrix profile load night` | Save or recall preferences. Saving to an existing name can replace that profile. The last selection loads at startup. |
| `/matrix profile list` | Show the active and saved profiles. |
| `/matrix profile autosave on` · `/matrix profile autosave off` | Auto-save changes to the active profile. |
| `/matrix profile rename night dusk` | Rename a profile. The default profile is protected. |
| `/matrix profile import` | Preview settings from Irssi. |
| `/matrix profile reset` | Replace the default profile with factory settings and turn Auto Save off. Save a named copy first. |
| `/matrix doctor` | Inspect the local terminal, mouse, layout, profile and possible script conflicts. |

To delete a named profile use **Menu → Manage profiles**. Removing the active profile loads the default.
