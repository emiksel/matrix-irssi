# MATRIX 5.5.0 FINAL · Menu map

**EN** · [PL](menu-map-pl.md) · [IT](menu-map-it.md) · [DE](menu-map-de.md)

[User guide](user-guide.md) · [Commands](commands.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Roadmap](roadmap.md) · [Source map](source-map.md)

The arrow marks the active window. Open [i] on a channel. Menu holds global preferences. REMINDER appears at bottom left and Privacy at bottom right of the sidebar. On small terminals follow Prev and Next. Widen the terminal if a panel disappears.

Section titles group the controls. Click the entries beneath them. Access depends on the network, privileges and terminal size.

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Appearance groups the style, colour mode and cursor. Sidebar now separates Network brackets, Status brackets, Channel separator and Selection lines from Dividers. On narrow panels the labels shorten to Network [], Status [], Channel / and Selection. Back returns to the previous menu page.

Nicklist groups display, order, width and rank colours. Select Activity under Nick order to reveal Activity limit and Activity timeout. Needs Screen indicates that the embedded list needs GNU Screen. FIFO has separate controls. Nicknames holds My nick colour, alignment and the WHOIS destination.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
        - **CURSOR**
            - Shape · Block / Underscore
            - Colour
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
            - Active arrow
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
            - Selection lines
            - Menu
            - Privacy
    - [Nicklist](user-guide.md#menu-list-options)
        - Display · Screen / Off / Needs Screen / FIFO
        - Nick order · Rank / Activity
        - **ACTIVITY**
            - Activity limit · 5 / 10 / 15 / 20
            - Activity timeout · 5 / 10 / 15 / 30 / 60 min
        - **WIDTH**
            - Auto width · On / Off
            - Minimum / Fixed width · 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32
            - Maximum · 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80
        - **COLOURS**
            - Nick colours
            - Activity
            - My nick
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
            - Mode · Rain / Stars / Off
            - Rain → Colour / Speed / Density
            - Stars → Colour / Brightness / Frequency / Twinkle speed / Star density
        - **WINDOW TRANSITIONS**
            - Mode · Window / Join / Off
            - Colour
            - Duration · 180 / 250 / 360 / 500 / 700 / 900 ms
        - **TYPING EFFECTS**
            - Enabled · On / Off
            - Colour
            - Flash time · 20 / 35 / 50 / 80 / 100 / 120 ms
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
        - **INPUT**
            - Prompt
            - Input text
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
    - [Privacy](user-guide.md#menu-privacy-options) · [Automation](user-guide.md#ch-24)
        - **PRIVACY**
            - Privacy
            - Effect · rain / stars / off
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
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Logging](user-guide.md#ch-26)
        - Logging
        - Channels
        - Private messages
        - Channel events
        - Network status
        - Hidden channels
        - Rotation
        - Retention
        - Log details
    - Help · [Command reference](user-guide.md#ch-29)
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profiles and settings](user-guide.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours
        - Factory reset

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

Click Privacy OFF to mask the view. Click Privacy ON to restore it. While masked, submissions are blocked. Input, the clock and network totals can remain visible. Enabled logging continues. Reminders wait until unlock. Use a session lock as well when leaving a device unattended.

[Option index](user-guide.md#menu-home)
