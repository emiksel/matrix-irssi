# MATRIX 5.9.0 FINAL · Menu map

**EN** · [PL](menu-map-pl.md) · [IT](menu-map-it.md) · [DE](menu-map-de.md)

[User guide](user-guide.md) · [Commands](commands.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Roadmap](roadmap.md) · [Source map](source-map.md)

## [5.9.0 FINAL](release-5.9.0.md) · Split View

Keep one channel in view while you browse another network. Right-click a joined channel in the desktop sidebar and choose **Sticky Vertical** to pin it on the left or **Sticky Horizontal** to pin it above the other conversation. Select another channel to change the free pane.

**Alt+S** or a click in the conversation moves the input field. Check the network and channel beside it before sending. Each conversation keeps its own draft and cursor position. **Tab** stays with Irssi for nickname completion. Existing custom Meta+S bindings take priority.

**Unstick** leaves two independent panes open. **Remove Split** returns to a single view without leaving either channel. **Remember Sticky** saves the pin preference. Use **Stick Here** or **Replace Sticky** to choose a different anchor.

The **[x]** beside **[i]** acts on the active conversation. **Leave channel** sends PART after confirmation with default settings. **Close PM** closes the query. Inside a menu, **[x]** closes the menu.

**Effects** now has separate channel and sidebar settings. Choose Fireflies, Cyber Dust, Embers, Meteors, DNA, Glitch, Rain, Stars or Random.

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

**Desktop** · The arrow marks the active window. Open [i] on a channel. Menu holds global preferences. REMINDER appears at bottom left and Privacy at bottom right of the sidebar. On small terminals follow Prev and Next. Widen the terminal if a panel disappears.

[Mobile · SSH](user-guide.md#mobile) · [Typing Effects](user-guide.md#menu-typing-options) · [Divider](user-guide.md#menu-nicklist-divider)

**Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings.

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

Section titles group the controls. Click the entries beneath them. Access depends on the network, privileges and terminal size.

On first use, Auto reads `TERM` inside Irssi. `256`, `direct` or `truecolor` selects the 256-colour preset. Otherwise MATRIX uses ANSI 16. A terminal name such as PuTTY does not determine the preset. Check `/matrix colours`. Use `/matrix colours 16`, `/matrix colours 256` or `/matrix colours auto` to switch immediately. Saved preferences take priority. Save As creates a named profile. Irssi’s `/save` alone does not save it.

**Menu → Sidebar → Channels** · Selection lines moved from Panel to Channels and still apply to private messages. The vertical divider, channel separator and network brackets retain separate controls. Narrow panels can show Indicator, Selection and Typing FX.

**Menu → Effects → Typing Effects** · **Typing Effects** groups Enabled, Colour and Flash time with **Cursor** (Shape, Colour) and **Input** (Prompt, Input text). Turning off typing flashes leaves cursor and text settings available. The old entries in Appearance and Colour settings have moved here. Existing values are retained.

Choose **Active indicator** to set **Active arrow** and **Selection lines** together. Each still works independently. **Mixed** appears when their stored choices differ and cannot be selected. **Default** resets both, **Style** follows the current accent. Active channel has its own colour.

**Follow Sidebar** uses the left Panel → Dividers colour, even when the sidebar is hidden. **Default** restores the previous prefix, **Style** follows the accent and **Off** hides the added line. A palette colour stays independent. The line uses the existing prefix column down to the last available row. A custom text prefix takes priority.

Nicklist groups display, order, width and rank colours. Select Activity under Nick order to reveal Activity limit and Activity timeout. Needs Screen indicates that the embedded list needs GNU Screen. FIFO has separate controls. Nicknames holds My nick colour, alignment and the WHOIS destination.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
    - [Sidebar](user-guide.md#menu-sidebar)
        - Controls · Full / Off
        - Accents · On / Off
        - Blink numbers · On / Off
        - Confirm close · On / Off
        - **NETWORKS**
            - Network
            - Network brackets
            - Status
            - Status brackets
            - Channel separator
        - **CHANNELS**
            - Active channel
            - [Active indicator](user-guide.md#ch-18) · Default / Style / ANSI 16 / 256 Colours
            - Active arrow
            - Selection lines
            - Channel names
            - Channel numbers
        - **ACTIVITY**
            - Unread
            - Mentions
            - Private messages
            - Blink colour
        - **PANEL**
            - Controls colour
            - Dividers
            - Menu
            - Privacy
    - [Nicklist](user-guide.md#menu-list-options)
        - Display · Screen / Off / Needs Screen / FIFO
        - Nick order · Rank / **Activity**
        - **ACTIVITY**
            - Activity limit · 5 / 10 / 15 / **20**
            - Activity timeout · 5 / **10** / 15 / 30 / 60 min
        - **WIDTH**
            - Auto width · On / Off
            - Minimum / Fixed width · 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32
            - Maximum · 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80
        - **COLOURS**
            - Nick colours
            - Activity
            - My nick
            - [Divider](user-guide.md#menu-nicklist-divider) · Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours
        - **RANK COLOURS**
            - @ Operator
            - % Halfop
            - + Voice
            - Normal
    - [Nicknames](user-guide.md#menu-nicknames)
        - Nick colours
        - My nick colour
        - Nick align · Left / Right
        - WHOIS · Status / Active
    - [Effects](user-guide.md#menu-effects)
        - Motion · On / Off
        - **CHANNEL EFFECTS**
            - Mode · Rain / Stars / Fireflies / Cyber Dust / Embers / Meteors / DNA / Glitch / Random / Off
            - Rain → Colour / Speed / Density
            - Stars → Colour / Brightness / Frequency / Twinkle speed / Star density
            - More effects / Random settings
        - **SIDEBAR EFFECTS**
            - Mode · Rain / Stars / Fireflies / Cyber Dust / Embers / Meteors / DNA / Glitch / Random / Off
            - Rain / Stars / More effects / Random settings
        - **WINDOW TRANSITIONS**
            - Mode · Window / Join / Off
            - Colour
            - Duration · 180 / 250 / 360 / 500 / 700 / 900 ms
        - [Typing Effects](user-guide.md#menu-typing-options)
            - **TYPING EFFECTS**
                - Enabled · On / Off
                - Colour
                - Flash time · 20 / 35 / 50 / 80 / 100 / 120 ms
            - **CURSOR**
                - Shape · Block / Underscore
                - Colour
            - **INPUT**
                - Prompt
                - Input text
        - GNU Screen → Transitions / Typing FX
    - [Colour settings](user-guide.md#menu-colour-settings)
        - **CLOCK**
            - Format · HH:MM:SS / HH:MM
            - Colour
        - **INFO BAR**
            - Bar colour
            - Network / Channel / PM / Mentions / Last
        - **CHAT**
            - [Messages](user-guide.md#menu-chat-colours) → My messages / Messages / Mentions / Private messages / Actions
            - [Events](user-guide.md#menu-chat-events) → Join / Part / Quit / Nick changes / Topic / Modes / Kick / Ban / New messages
            - [Event details](user-guide.md#menu-chat-details) → Nickname / Ident@Host / JOIN Ident@Host / PART Ident@Host / QUIT Ident@Host / Brackets / Reason
- **MESSAGES**
    - Inbox · [Inbox and notifications](user-guide.md#ch-16)
        - PM
        - Mentions
        - Prev
        - Next
        - Close
    - Notes · [Notes and reminders](user-guide.md#ch-22)
        - + Add note
        - Edit
        - Delete
        - Reminder
        - Date
        - Time
        - Save note
        - Cancel
        - Zone · Local / UTC / Europe/London
        - Alert colour
        - Close
    - Event Visibility · [Event Visibility](user-guide.md#ch-20)
        - Show JOIN
        - Show PART
        - Show QUIT
        - Show Netsplit
        - Reset to global
    - Msg Guard · [Message Guard](user-guide.md#ch-25)
        - Protection
        - CTCP mode
        - Status
        - Unlock
        - Purge PMs
    - Close read PMs · cancel / close
    - Close all PMs · cancel / close
- **AUTOMATION**
    - [Privacy](user-guide.md#menu-privacy-options) · [Automation](user-guide.md#ch-23)
        - **PRIVACY**
            - Privacy
            - Effect · Rain / Stars / Fireflies / Cyber Dust / Embers / Meteors / DNA / Glitch / Random / Off
        - **AUTOMATION**
            - Privacy Timer · off / 5 / 10 / 15 / 30 / 60
            - Auto Privacy · off / 5 / 10 / 15 / 30 / 60
        - **APPEARANCE**
            - Rain → Colour / Speed / Density
            - Stars → Colour / Brightness / Frequency / Twinkle speed / Star density
            - Clock → Format / Colour / Date colour
        - **STATUS**
            - Timer left
            - Idle time
        - Close
    - Away · [Automation](user-guide.md#ch-24)
        - **AUTOMATIC**
            - Auto Away · on / off
            - Idle time · 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480
            - Away reason
        - **NOTIFICATIONS**
            - Auto NOTICE · on / off
            - Reply to PM · on / off
            - NOTICE text
            - Include reason · on / off
        - **REPORT**
            - Unread PMs · on / off
            - Message text · on / off
    - Auto cycle · [Automation](user-guide.md#ch-24)
        - Rejoin on kick · on / off
        - Alone, no op · on / off
        - Delay · 2 / 3 / 5 / 10 / 15 / 30 / 60
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profiles and settings](user-guide.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours · legacy data only
        - Factory reset
            - Auto Save off · Keep Irssi autolog · Privacy timers off
            - Reset note options · Keep other profiles · Keep notes
            - Cancel / Reset default
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Logging](user-guide.md#ch-26)
        - Logging · On / Off · Irssi autolog
    - Help · [Command reference](user-guide.md#ch-29)
    - [Take the Red Pill](user-guide.md#red-pill) · **Ctrl+R**

Back up the active profile with **Save As**. **Menu → Manage profiles → Factory reset → Reset default** replaces `default` in both palettes, turns off Auto Save and both Privacy timers, and resets note options. Other named profiles, notes, reminder times and Irssi autolog stay intact. `/matrix profile reset` applies immediately.

## [i] · Channel

Select a joined channel, then [i] at top left. The first page contains the local switches, modes, settings, access lists, overview and event filters. Scroll for lower sections. Check the network and channel before confirming.

- **MATRIX CONTROLS** · [Hide, Park, Mute](user-guide.md#ch-17)
    - Hide channel / Park channel / Mute channel
- **CHANNEL MODES** · [Channel modes and settings](user-guide.md#ch-11)
    - Current / Changes
    - +i Invite only / +m Moderated / +n No external
    - +p Private / +s Secret / +t Topic lock
    - Pending / Confirm / Reset
- **CHANNEL SETTINGS**
    - Edit topic / Channel key / User limit
- **ACCESS LISTS** · [Access lists](user-guide.md#ch-12)
    - Bans +b / Exceptions +e / Invites +I
    - Refresh / Add / Remove → Review
- **CHANNEL OVERVIEW** · [People and Statistics](user-guide.md#ch-13)
    - Information / People / Statistics
- **EVENT VISIBILITY** · [Event Visibility](user-guide.md#ch-20)
    - Show JOIN / Show PART / Show QUIT / Show Netsplit / Show all events

## Nickname · Inbox · REMINDER · Privacy

Use Nicklist → Nick order → Activity to rank recent speakers. Adjust Activity limit and Activity timeout. Repeat `/findnick ali` to cycle through matches. On a chat author or a Screen nickname, double click for a PM or right click for actions.

Select Menu → Messages → Inbox or `/inbox`. Click a preview to go to the right conversation. `/matrix next` goes to the next alert. `/matrix unread` includes ordinary unread channels.

Open Menu → Messages → Notes → + Add note. Type at Note > on the bottom line. Leave Reminder OFF for plain text or turn it ON, check Zone and fill Date (DD/MM/YYYY) and Time (HH:MM). Choose Save note. Select a saved row to reveal Edit and Delete. Delete note confirms removal. Alert colour changes the bottom-left reminder. Click REMINDER and OK to keep the note and stop the alert. Notes are local and shared across networks in this Irssi directory. A deadline missed while offline appears on the next load.

The Privacy screen no longer shows the unlock command or the Ctrl+U hint. Type `/matrix privacy off` and press Enter to return. If you mistype, press Ctrl+U to clear the pending command and start again. Your saved settings stay intact.

Click Privacy OFF to mask the view. Click Privacy ON to restore it. While masked, submissions are blocked. The clock and network totals can remain visible. Enabled logging continues. Reminders wait until unlock. Use a session lock as well when leaving a device unattended.

[Option index](user-guide.md#menu-home)

## Mobile layout and SSH

**Mobile Auto · Touch On** · MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion.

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
