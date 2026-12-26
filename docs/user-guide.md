# MATRIX 5.3.2 FINAL — User guide

[Quick menu map](menu-map.md) · [Project on GitHub](https://github.com/emiksel/matrix-irssi)

**EN** · [PL](user-guide-pl.md) · [IT](user-guide-it.md) · [DE](user-guide-de.md)

MATRIX is an interface for Irssi. It adds a left sidebar for networks and conversations, an optional right-hand nicklist, colours, mouse controls, channel management and more. This guide explains what each option does and how to find it.

## Getting started

1. Load MATRIX in Irssi. If you use GNU Screen, the right-hand nicklist can be enabled with `/nicklist screen`.
2. Click **Menu** at the top of the left sidebar (or type `/matrix menu`).
3. Click the option you want. Use **Back** or right-click to return. Use **Prev / Next** or the wheel to see further pages.
4. Choose a main Style before tuning individual colours. Then save the result using **Save Matrix** or **Save As**.

Narrow panels can shorten labels: Nick sort = Nick order; Nick hues = Nick colours; Blink = Blink numbers; Switch = Transitions; Active for = Activity timeout; Twinkle = Twinkle speed; Star count = Star density; Keep = Retention.

The settings shown in this guide are factory defaults, not an assertion about your current configuration. Some features are available only in GNU Screen or when a server supports them. You do not need to type IRC commands to use ordinary menu settings.

**Important.** Most menu settings apply immediately. Colour pickers stay open so you can preview changes. Back simply navigates. Destructive actions and channel changes have their own confirmation steps. Use a named profile to keep a known-good setup.

## Main menu reference

Jump to [Main menu](#menu-home), [Channel Management](#menu-channel-manage), [Nickname context menu](#menu-nick-menu), [Inbox](#menu-inbox-panel), [Privacy](#menu-privacy-panel) or [Away text editor](#menu-away-edit).

The first-level table lists the main menu in the same order as the live interface. Section headings do not need to be clicked. Each submenu is linked to its own reference. Shared settings are described in both their accessible locations and their common submenu.

<a name="menu-home"></a>

### MATRIX MENU

- **Path:** Menu

#### PERSONALISATION

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Opens submenu | Choose the overall look, clocks and cursor. |
| [Colour settings](#menu-colour-settings) | Opens submenu | Find all colour controls in one place. |
| [Sidebar](#menu-sidebar) | Opens submenu | Set up the conversation list on the left. |
| [Nicknames](#menu-nicknames) | Opens submenu | Change chat nickname colours, alignment and WHOIS location. |
| [Nicklist](#menu-list-options) | Opens submenu | Set up the list of channel members on the right. |
| [Effects](#menu-effects) | Opens submenu | Control animation in channels, Privacy and typing. |

#### MESSAGES

| Option | Choices / default | What it does |
| --- | --- | --- |
| Inbox | Action | Open a list of unread private messages and mentions. |
| [Close read PMs](#menu-close-read) | Opens submenu | Close read private conversations on every network. |
| [Close all PMs](#menu-close-all) | Opens submenu | Close every private conversation, including unread ones. |
| [Msg Guard](#menu-guard) | Opens submenu | Control protection against private-message and CTCP floods. |

#### AUTOMATION

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Away](#menu-away-options) | Opens submenu | Automatically mark yourself away and manage away replies. |
| [Auto cycle](#menu-cycle-options) | Opens submenu | Automatically rejoin or cycle channels in certain situations. |

#### SYSTEM

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Logs](#menu-logs) | Opens submenu | Record chats and manage log storage. |
| [GNU Screen](#menu-screen-settings) | Opens submenu | Configure Screen-specific features (only shown inside GNU Screen). |
| Help | Action | Print MATRIX commands and tips in Irssi. |

#### PROFILES

| Option | Choices / default | What it does |
| --- | --- | --- |
| Save Matrix | Action | Save current settings to the active profile. First save creates default; detached settings can require Save As. |
| [Save As](#menu-profile-new) | Opens submenu | Create a named profile from the current settings. |
| [Load Matrix](#menu-profile-load) | Opens submenu | Select a saved profile to restore. |
| Auto Save | On / Off; **Off** | Automatically save changes to the active profile. Turning it on on a fresh setup creates default. |
| [Manage profiles](#menu-profiles) | Opens submenu | Rename, delete, import old colours or reset the default profile. |

<a name="menu-appearance"></a>

### Appearance

- **Path:** Menu → Appearance

| Option | Choices / default | What it does |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal; **Classic** | Choose the main visual style. Selecting or reselecting a style resets manual colour roles and pauses individual nickname overrides. Minimal pauses motion. |
| Colours | Auto / 16 / 256; **Auto** | Auto detects terminal colour support from TERM. Use 16 for basic terminals or 256 for a capable terminal and Screen. |

#### CLOCK

| Option | Choices / default | What it does |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM; **HH:MM:SS** | Show the clock with or without seconds. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Set the colour of the clock and chat timestamps. Style follows the chosen theme. |

#### INFO BAR

| Option | Choices / default | What it does |
| --- | --- | --- |
| Colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow clock** | Set the overall information bar colour. Follow clock uses the clock colour. |

#### CURSOR

| Option | Choices / default | What it does |
| --- | --- | --- |
| Shape | Block / Underscore; **Underscore** | Choose a solid block or an underscore for the input cursor. Actual appearance depends on terminal support. |

<a name="menu-colour-settings"></a>

### Colour settings

- **Path:** Menu → Colour settings

#### THEME

| Option | Choices / default | What it does |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal; **Classic** | Choose the main visual style. Selecting or reselecting a style resets manual colour roles and pauses individual nickname overrides. Minimal pauses motion. |
| Colour mode | Auto / 16 / 256; **Auto** | Auto detects terminal colour support from TERM. Use 16 for basic terminals or 256 for a capable terminal and Screen. |

#### CHAT

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Opens submenu | Choose colours for types of chat text. |
| [Events](#menu-chat-events) | Opens submenu | Choose colours for chat events. |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours; **Off** | Choose the palette used for chat nicknames. Mixed assigns different colours; Style follows the theme; a named or numbered colour unifies nick colours; Off removes the general palette. Explicit individual colours can be set even in Off. Selecting Off clears its active individual exceptions. Native mention highlighting still applies. |
| Clock | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Set the colour of the clock and chat timestamps. Style follows the chosen theme. |

#### PANELS

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Sidebar](#menu-side-colours) | Opens submenu | Choose sidebar colours. |
| [Nicklist](#menu-list-tints) | Opens submenu | Set right-panel palette, rank colours, activity and own nick. |
| [Info bar](#menu-info-colours) | Opens submenu | Choose overall bar colour and individual fields. |
| [Cursor & Input](#menu-entry-colours) | Opens submenu | Choose input, prompt, cursor and typing effect colours. |

#### EFFECTS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Rain | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Choose rain animation colour. Shared between Channel FX and Privacy FX. |
| Stars | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Choose star animation colour. Shared between Channel FX and Privacy FX. |
| Windows | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colour of window-transition animation. |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colour of the typing flash. |

<a name="menu-chat-colours"></a>

### Messages

- **Path:** Menu → Colour settings → Messages

| Option | Choices / default | What it does |
| --- | --- | --- |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Your own nickname in chat. |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Text of your own channel messages. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Text of ordinary incoming channel messages. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Text of highlighted channel messages. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Private conversation message text. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Action lines such as /me waves. |

<a name="menu-chat-events"></a>

### Events

- **Path:** Menu → Colour settings → Events

| Option | Choices / default | What it does |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | When someone enters a channel. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | When someone leaves a channel. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | When someone disconnects from IRC. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | When someone changes nickname. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Topic information and changes. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Channel mode changes. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Kick and ban-related event text. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | The visual divider marking unread messages. |

<a name="menu-side-colours"></a>

### Colours

- **Path:** Menu → Colour settings → Sidebar
- **Path:** Menu → Sidebar → Colours

#### NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Network headings. |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Status window labels. |

#### CHANNELS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Currently selected channel. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Other channel names. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Window numbers next to channels. |

#### ACTIVITY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Ordinary unread activity indicators. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Indicators for messages mentioning you. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Private-message indicators. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colour used during notification blinking. |

#### PANEL

| Option | Choices / default | What it does |
| --- | --- | --- |
| Controls | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Sidebar control symbols. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Panel separator lines. |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Menu launcher. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Privacy button. |

<a name="menu-list-tints"></a>

### Nicklist

- **Path:** Menu → Colour settings → Nicklist

| Option | Choices / default | What it does |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow chat** | Choose how the right-hand nicklist is coloured. Follow chat follows chat nick colours (uses the theme if chat nick colours are off with no exceptions); Default uses built-in rank shades; Mixed assigns nick colours; By rank uses Rank colours; a named or numbered palette gives everyone the selected tone. |
| [Rank colours](#menu-list-ranks) | Opens submenu | Choose a different colour per user rank. Selecting any rank colour switches the list to By rank. |

| Option | Choices / default | What it does |
| --- | --- | --- |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colour of nicknames in the recent-speaker group. The full list keeps its normal colours; your own nick uses My nick if configured. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colour used for your own nick in the list. |

<a name="menu-list-ranks"></a>

### Rank colours

- **Path:** Menu → Colour settings → Nicklist → Rank colours
- **Path:** Menu → Nicklist → Rank colours

| Option | Choices / default | What it does |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Red** | Colour for channel operators. |
| Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Yellow** | Colour for half-operators where supported. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Green** | Colour for voiced members. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Grey** | Colour for members without these ranks. |

<a name="menu-info-colours"></a>

### Info bar

- **Path:** Menu → Colour settings → Info bar

| Option | Choices / default | What it does |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow clock** | Set the overall information bar colour. Follow clock uses the clock colour. |

#### DETAILS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Network field in the information bar. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Channel field in the information bar. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Private-message field. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Mention field. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Last-activity field. |

<a name="menu-entry-colours"></a>

### Cursor & Input

- **Path:** Menu → Colour settings → Cursor & Input

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cursor | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Set cursor colour where the terminal supports it. |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colour of the input prompt. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colour of what you type. |

| Option | Choices / default | What it does |
| --- | --- | --- |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colour of the typing flash. |

<a name="menu-sidebar"></a>

### Sidebar

- **Path:** Menu → Sidebar

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Colours](#menu-side-colours) | Opens submenu | Open individual sidebar colours. |
| Controls | Full / Off; **Off** | Full shows P, M and H controls on channel rows. Off hides these controls while keeping channels accessible. |
| Accents | On / Off; **On** | Enable decorative panel accents. |
| Blink numbers | On / Off; **On** | Allow notification numbers to blink for unread attention. Disabling blinking leaves conversation indicators available. |
| Right click | Close / Manage; **Close** | Right-click a channel to close it or open Channel Management. PM right-click still closes the PM. |
| Confirm close | On / Off; **On** | Require a second right-click within 1.5 seconds to close a selected conversation. |

<a name="menu-nicknames"></a>

### Nicknames

- **Path:** Menu → Nicknames

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours; **Off** | Choose the palette used for chat nicknames. Mixed assigns different colours; Style follows the theme; a named or numbered colour unifies nick colours; Off removes the general palette. Explicit individual colours can be set even in Off. Selecting Off clears its active individual exceptions. Native mention highlighting still applies. |
| Nick align | Left / Right; **Right** | Align nickname columns in chat to the left or right. |
| WHOIS | Status / Active window; **Status** | Send WHOIS output to Status or to the window where you requested it. Applies to nick menus and supported WHOIS commands. |

<a name="menu-list-options"></a>

### Nicklist

- **Path:** Menu → Nicklist

| Option | Choices / default | What it does |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow chat** | Choose how the right-hand nicklist is coloured. Follow chat follows chat nick colours (uses the theme if chat nick colours are off with no exceptions); Default uses built-in rank shades; Mixed assigns nick colours; By rank uses Rank colours; a named or numbered palette gives everyone the selected tone. |
| [Rank colours](#menu-list-ranks) | Opens submenu | Choose a different colour per user rank. Selecting any rank colour switches the list to By rank. |
| Nick order | Rank / Activity; **Rank** | Rank orders by rank, then nickname. Activity puts a separate group of recent speakers above the complete rank-ordered list. |
| Activity limit | 5 / 10 / 15 / 20; **5** | Maximum recent speakers in the Activity group, ordered by recent activity. Short panels show fewer so the complete list remains accessible. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min; **15 min** | Each recent speaker expires independently after this long without another message. The user remains in the full list. |

#### WIDTH

| Option | Choices / default | What it does |
| --- | --- | --- |
| Auto width | On / Off; **Off** | Automatically adjust the right panel width within the configured minimum and maximum. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32; **16 columns** | Fixed width when Auto width is off; minimum width when on. Raising it above Maximum raises Maximum too. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80; **24 columns** | Upper width limit in automatic mode. Lowering it below Minimum lowers Minimum too. |

<a name="menu-effects"></a>

### Effects

- **Path:** Menu → Effects

#### ANIMATION

| Option | Choices / default | What it does |
| --- | --- | --- |
| Motion | On / Off; **On** | Master switch for MATRIX motion. Off pauses animations; Minimal also pauses normal motion. |
| [Channel FX](#menu-channel-fx) | Opens submenu | Choose and tune the live-channel effect. |
| Privacy FX | Rain / Stars / Off; **Rain** | Choose the Privacy overlay. Off still masks chat and retains clock/date. |

#### WINDOWS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Transitions | Window / Join / Off; **Window** | Window animates mouse-driven channel changes; Join animates joining a channel; Off disables transitions. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colour of window-transition animation. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms; **360 ms** | How long a window transition lasts. A valid existing custom duration inside the range may also appear. |

#### KEYBOARD

| Option | Choices / default | What it does |
| --- | --- | --- |
| Typing FX | On / Off; **On** | Enable visual typing flashes. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colour of the typing flash. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms; **35 ms** | How long a typing flash lasts. A valid existing custom duration in range may also appear. |

<a name="menu-channel-fx"></a>

### Channel FX

- **Path:** Menu → Effects → Channel FX

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mode | Rain / Stars / Off; **Rain** | Select the decorative channel effect. It applies to live channel views; changing Rain or Stars settings alone does not change the selected effect. |
| [Rain](#menu-rain-options) | Opens submenu | Tune rain colour, speed and density. |
| [Stars](#menu-star-options) | Opens submenu | Tune star appearance and animation. |

<a name="menu-rain-options"></a>

### Rain

- **Path:** Menu → Effects → Channel FX → Rain

| Option | Choices / default | What it does |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Choose rain animation colour. Shared between Channel FX and Privacy FX. |
| Speed | Slow / Normal / Fast; **Normal** | How quickly the rain streams move. |
| Density | Light / Normal / Heavy; **Normal** | How many rain streams appear. |

<a name="menu-star-options"></a>

### Stars

- **Path:** Menu → Effects → Channel FX → Stars

| Option | Choices / default | What it does |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Choose star animation colour. Shared between Channel FX and Privacy FX. |
| Brightness | Normal / Soft / Bright; **Normal** | How strongly stars glow at their peak. |
| Frequency | Normal / Rare / Often; **Normal** | How frequently new glints appear. |
| Twinkle speed | Normal / Slow / Fast; **Normal** | How quickly stars brighten and fade. |
| Star density | Normal / Light / Heavy; **Normal** | How many stars are shown. |

<a name="menu-close-read"></a>

### Close read PMs

- **Path:** Menu → Close read PMs

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Return without closing PMs. |
| Close read PMs | Action | Keep unread PMs open and close read PMs across all networks. |

<a name="menu-close-all"></a>

### Close all PMs

- **Path:** Menu → Close all PMs

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Return without closing PMs. |
| Close all PMs | Action | Close every open PM across all networks, including unread. |

<a name="menu-guard"></a>

### Msg Guard

- **Path:** Menu → Msg Guard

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

- **Path:** Menu → Msg Guard → Protection

| Option | Choices / default | What it does |
| --- | --- | --- |
| On | Action | Enable protection (factory default). |
| [Off](#menu-guard-off) | Opens submenu | Disable protection only after confirmation; clears current blocks and counters. |

<a name="menu-guard-off"></a>

### Off

- **Path:** Menu → Msg Guard → Protection → Off

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep protection unchanged. |
| Disable guard | Action | Turn protection off and reset blocks. |

<a name="menu-guard-ctcp"></a>

### CTCP mode / CTCP paused

- **Path:** Menu → Msg Guard → CTCP mode / CTCP paused

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Opens submenu | Default. Limits technical requests and rejects untrusted requests except safe diagnostics such as PING and VERSION. |
| [Limit](#menu-ctcp-limit) | Opens submenu | Rate-limit technical CTCP requests. New untrusted DCC can still be blocked. |
| [Block](#menu-ctcp-block) | Opens submenu | Block incoming technical CTCP requests handled by the guard, subject to allowed/tracked reply paths. |
| [Off](#menu-ctcp-off) | Opens submenu | Disable technical CTCP filtering. Ordinary PM protection remains independent. |

<a name="menu-ctcp-strict"></a>

### Strict

- **Path:** Menu → Msg Guard → CTCP mode / CTCP paused → Strict

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Strict | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-ctcp-limit"></a>

### Limit

- **Path:** Menu → Msg Guard → CTCP mode / CTCP paused → Limit

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Limit | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-ctcp-block"></a>

### Block

- **Path:** Menu → Msg Guard → CTCP mode / CTCP paused → Block

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Block | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-ctcp-off"></a>

### Off

- **Path:** Menu → Msg Guard → CTCP mode / CTCP paused → Off

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep previous mode. |
| Set CTCP Off | Action | Apply mode and reset CTCP blocks. Selecting the already active mode closes the menu without clearing counters. |

<a name="menu-guard-status"></a>

### Status

- **Path:** Menu → Msg Guard → Status

| Option | Choices / default | What it does |
| --- | --- | --- |
| Protection | Read only; **On** | Current protection state. |

#### PM / NOTICE

| Option | Choices / default | What it does |
| --- | --- | --- |
| New senders | Read only; **4/1s** | Mass threshold for new senders. |
| Per sender | Read only; **8/3s** | Per-sender message threshold. |
| Mass block | Read only; **60s** | Length of mass block. |
| Max PMs | Read only; **40** | Maximum query count threshold. |
| Flood cleanup | Read only; **On** | Automatically close flood-created queries. |

#### CTCP

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mode / Paused | Read only; **Strict** | Current CTCP mode. |
| Senders | Read only; **4/1s** | CTCP new sender threshold. |
| Per sender | Read only; **3/10s** | CTCP per-sender threshold. |
| Mass block | Read only; **60s** | CTCP mass block duration. |
| PING/VER | Read only; **On** | Allow safe diagnostic requests within guard limits. |

#### NETWORK LOCKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| PM | Read only | Current PM block summary. |
| CTCP | Read only | Current CTCP block summary. |
| < Back | Action | Return to Msg Guard. |

<a name="menu-guard-unlock"></a>

### Unlock

- **Path:** Menu → Msg Guard → Unlock

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Leave blocks in place. |
| Clear all blocks | Action | Reset all guard counters and blocks. |

<a name="menu-guard-purge"></a>

### Purge PMs

- **Path:** Menu → Msg Guard → Purge PMs

#### ALL NETWORKS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep PMs open. |
| Close all PMs | Action | Close all open PM conversations. |

<a name="menu-away-options"></a>

### Away

- **Path:** Menu → Away

#### AUTOMATIC

| Option | Choices / default | What it does |
| --- | --- | --- |
| Auto Away | On / Off; **Off** | Mark you away after the idle time. Sending a channel message or /me ends automatic Away. |
| Idle time | 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480 min; **60 min** | Time without activity before Auto Away. A positive existing custom value may also be offered. |
| Away reason | Text editor (see Away text editor); **Away (empty custom text)** | Set the away reason sent to IRC. The [Away text editor](#menu-away-edit) provides Save, Use default and Cancel. Use plain, single-line text, maximum 220 UTF-8 bytes. |

#### NOTIFICATIONS

| Option | Choices / default | What it does |
| --- | --- | --- |
| Auto NOTICE | On / Off; **On** | Send a private automatic NOTICE to people mentioning you while away. Rate limits reduce spam. |
| Reply to PM | On / Off; **Off** | Also reply automatically to private messages while away, subject to Auto NOTICE and flood protection. |
| NOTICE text | Text editor (see Away text editor); **I'm currently away. (empty custom text)** | Choose the text of the automatic away reply. Use the [Away text editor](#menu-away-edit). Same one-line, 220-byte limit. |
| Include reason | On / Off; **Off** | Append the away reason to automatic notices when appropriate. This may disclose your reason to other people. |

#### REPORT

| Option | Choices / default | What it does |
| --- | --- | --- |
| Unread PMs | On / Off; **On** | Include unread private messages in the report when you come back. |
| Message text | On / Off; **On** | Keep message text for the away report rather than just summary details. |

<a name="menu-cycle-options"></a>

### Auto cycle

- **Path:** Menu → Auto cycle

| Option | Choices / default | What it does |
| --- | --- | --- |
| Rejoin on kick | On / Off; **Off** | Try to rejoin a channel after a kick, with safeguards against repeated retries. IRC bans and permissions can prevent rejoining. |
| Alone, no op | On / Off; **Off** | Try leaving and rejoining a channel when you are its only member and lack operator status. Skips protected invite-only/keyed channels. Getting op is not guaranteed. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s; **5 s** | Waiting time for automatic cycling/rejoining. Additional safety checks can delay or cancel the operation. |

<a name="menu-logs"></a>

### Logs

- **Path:** Menu → Logs

| Option | Choices / default | What it does |
| --- | --- | --- |
| Logging | On / Off; **Off** | Enable MATRIX’s own local text logs. If logging reports Error, check storage and permissions. |

#### RECORD

| Option | Choices / default | What it does |
| --- | --- | --- |
| Channels | On / Off; **On** | Record channel conversations. |
| Private messages | On / Off; **On** | Record ordinary private conversations. MATRIX skips known IRC service targets and recognised authentication command prefixes. Avoid sharing sensitive text because filtering cannot guarantee secrecy. |
| Channel events | On / Off; **On** | Record channel events. |
| Network status | On / Off; **On** | Record status messages. |

#### PRIVACY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Hidden channels | On / Off; **Off** | Include channels masked using Hide. Privacy Mode itself does not pause logging. |

#### STORAGE

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Rotation](#menu-rotation) | Opens submenu | Choose how files are split by date. |
| [Retention](#menu-retention) | Opens submenu | Choose how long MATRIX keeps logs. |
| [Log details](#menu-details) | Opens submenu | Show current logging and storage information. |

<a name="menu-rotation"></a>

### Rotation

- **Path:** Menu → Logs → Rotation

| Option | Choices / default | What it does |
| --- | --- | --- |
| Daily | Select; **Default** | Separate files by day. |
| Monthly | Action | Separate files by month. |
| Single | Action | Use a single continuing log per destination. |

<a name="menu-retention"></a>

### Retention

- **Path:** Menu → Logs → Retention

| Option | Choices / default | What it does |
| --- | --- | --- |
| Forever | Select; **Default** | Do not automatically delete old log entries. |
| [7 days](#menu-keep-7) | Opens submenu | Keep logs for this many days; shorter retention can remove older MATRIX log entries after approval. |
| [30 days](#menu-keep-30) | Opens submenu | Keep logs for this many days; shorter retention can remove older MATRIX log entries after approval. |
| [90 days](#menu-keep-90) | Opens submenu | Keep logs for this many days; shorter retention can remove older MATRIX log entries after approval. |
| [180 days](#menu-keep-180) | Opens submenu | Keep logs for this many days; shorter retention can remove older MATRIX log entries after approval. |
| [365 days](#menu-keep-365) | Opens submenu | Keep logs for this many days; shorter retention can remove older MATRIX log entries after approval. |

<a name="menu-keep-7"></a>

### 7 days

- **Path:** Menu → Logs → Retention → 7 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 7 days; older MATRIX log entries may be deleted. |

<a name="menu-keep-30"></a>

### 30 days

- **Path:** Menu → Logs → Retention → 30 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 30 days; older MATRIX log entries may be deleted. |

<a name="menu-keep-90"></a>

### 90 days

- **Path:** Menu → Logs → Retention → 90 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 90 days; older MATRIX log entries may be deleted. |

<a name="menu-keep-180"></a>

### 180 days

- **Path:** Menu → Logs → Retention → 180 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 180 days; older MATRIX log entries may be deleted. |

<a name="menu-keep-365"></a>

### 365 days

- **Path:** Menu → Logs → Retention → 365 days

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Keep existing retention. |
| Apply | Action | Apply retention of 365 days; older MATRIX log entries may be deleted. |

<a name="menu-details"></a>

### Log details

- **Path:** Menu → Logs → Log details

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

- **Path:** Menu → GNU Screen

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nicklist | Screen / Off; **Screen** | Show or hide the GNU Screen right-hand nicklist. This row is omitted if the separate FIFO nicklist is active. |
| Transitions | On / Off; **On** | Allow window transitions when inside GNU Screen, provided the general transition settings allow them. |
| Typing FX | On / Off; **On** | Allow typing effects inside GNU Screen, provided global typing effects and motion are enabled. |

<a name="menu-profile-new"></a>

### Save As

- **Path:** Menu → Save As

| Option | Choices / default | What it does |
| --- | --- | --- |
| Type profile name | 1–16 characters: a–z, 0–9, _ or -; first character alphanumeric | Enter a unique name. Input is lowercased. |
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

### Rename profile — editor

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
| Yes, delete | Action | Permanently delete selected profile. If it is active, load or create default; if it was selected for startup, start with default next time. |

<a name="menu-profile-legacy"></a>

### Import colours

- **Path:** Menu → Manage profiles → Import colours

#### OLD THEMES

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Saved theme name](#menu-profile-legacy-apply) | Opens submenu | Select an old theme. |
| No saved colours | Read only | Shown if none are available. |

<a name="menu-profile-legacy-apply"></a>

### Import colours — confirmation

- **Path:** Menu → Manage profiles → Import colours → Saved theme name

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Leave colours unchanged. |
| Apply colours | Action | Apply only the older theme’s colour settings. Save Matrix to retain them in the full profile. |

<a name="menu-profile-reset"></a>

### Factory reset

- **Path:** Menu → Manage profiles → Factory reset

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Leave current preferences unchanged. |
| Reset default | Action | Reset default to factory preferences and switch Auto Save off. Other saved profiles are retained. |

<a name="menu-channel-manage"></a>

### Channel Management ([i])

- **Path:** Channel Management ([i])

#### CHANNEL

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Information](#menu-cm-info) | Opens submenu | Show channel details and topic. |
| [Modes](#menu-cm-modes) | Opens submenu | View or change supported channel modes. |
| [Edit topic](#menu-cm-topic) | Opens submenu | Edit the channel topic if permitted. Otherwise shown as Locked. |

#### ACCESS

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Ban list](#menu-cm-b) | Opens submenu | View or manage +b masks. |
| [Exceptions +e](#menu-cm-e) | Opens submenu | View or manage ban exceptions if supported. |
| [Invite except. +I](#menu-cm-i) | Opens submenu | View or manage invite exceptions if supported. |

#### PEOPLE

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Operators](#menu-cm-ops) | Opens submenu | See operators and voiced users; click a nick for its actions. |
| [Statistics](#menu-cm-stats) | Opens submenu | See local-session channel activity. |

| Option | Choices / default | What it does |
| --- | --- | --- |
| View only | Read only | Shown when you have no permission to edit topic or modes. |

<a name="menu-cm-info"></a>

### Channel information

- **Path:** Channel Management ([i]) → Information

#### CHANNEL

| Option | Choices / default | What it does |
| --- | --- | --- |
| Network / channel | Read only | Identity of selected channel. |
| Access | Read only | Your role, Operator or Member. |
| Users | Read only | Number of users. |
| Operators | Read only | Number of operators. |
| Voiced | Read only | Number of voiced users. |
| Modes | Read only | Current channel modes. |
| Key | Read only | Masked as ****** when set, Off otherwise. |
| Limit | Read only | Current user limit or Off. |

#### TOPIC

| Option | Choices / default | What it does |
| --- | --- | --- |
| Topic text | Read only | Current topic or (empty). |
| Set by | Read only | Topic setter, if known. |
| [Edit topic](#menu-cm-topic) | Opens submenu | Open the topic editor if you are allowed to change it. |

<a name="menu-cm-topic"></a>

### Edit topic

- **Path:** Channel Management ([i]) → Information → Edit topic
- **Path:** Channel Management ([i]) → Edit topic

| Option | Choices / default | What it does |
| --- | --- | --- |
| TYPE HERE | Plain text; **Current topic** | Edit the current topic. Use Clear to intentionally remove it. Existing IRC formatting is removed if the topic changes. Server TOPICLEN and line-length limits apply. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Validate the edit and show the exact channel and proposed action. Enter also opens Review. |
| [ Clear ] | Action | Clear the editor (Ctrl+U). |
| [ Cancel ] | Action | Cancel editing (Ctrl+G). |

<a name="menu-cm-review"></a>

### Review channel changes

- **Path:** Channel Management ([i]) → Information → Edit topic → [ Review ]
- **Path:** Channel Management ([i]) → Modes → [ Review ]
- **Path:** Channel Management ([i]) → Modes → Set key → [ Review ]
- **Path:** Channel Management ([i]) → Modes → Remove key → [ Review ]
- **Path:** Channel Management ([i]) → Modes → Set limit → [ Review ]
- **Path:** Channel Management ([i]) → Modes → Remove limit → Review (opens directly)
- **Path:** Channel Management ([i]) → Edit topic → [ Review ]
- **Path:** Channel Management ([i]) → Ban list → Add ban → [ Review ]
- **Path:** Channel Management ([i]) → Ban list → Mask → Remove ban → Review
- **Path:** Channel Management ([i]) → Exceptions +e → Add exception → [ Review ]
- **Path:** Channel Management ([i]) → Exceptions +e → Mask → Remove exception → Review
- **Path:** Channel Management ([i]) → Invite except. +I → Add exception → [ Review ]
- **Path:** Channel Management ([i]) → Invite except. +I → Mask → Remove exception → Review

#### TARGET

| Option | Choices / default | What it does |
| --- | --- | --- |
| Network / channel | Read only | Check that the proposed operation is for the intended channel. |

#### CURRENT (topic edits only)

| Option | Choices / default | What it does |
| --- | --- | --- |
| Current topic | Read only | Existing topic and formatting warning when applicable. |

#### PROPOSED CHANGE

| Option | Choices / default | What it does |
| --- | --- | --- |
| Action and detail | Read only | Displays intended topic, mode string, mask, limit or hidden key. |
| [ Cancel ] | Action | Return without sending the change. |
| [ Confirm ] | Action | Send only after the last review page and preceding pages have been viewed. Unavailable if validation fails. Wait for the IRC server response. |

<a name="menu-cm-modes"></a>

### Channel modes

- **Path:** Channel Management ([i]) → Modes

#### CHANNEL MODES

| Option | Choices / default | What it does |
| --- | --- | --- |
| Confirm changes | On / Off; **On** | On stages ordinary flag changes, marked with *, for Review. Off sends supported flag toggles directly on click. Disabled while a staged edit exists. Key, limit, topic and access list edits still require review. |
| +i Invite only | On / Off | Require an invitation or qualifying invite exception to join. |
| +m Moderated | On / Off | Only users allowed to speak (usually ops and voiced users) can talk. |
| +n No external | On / Off | Prevent people outside the channel from sending messages to it. |
| +p Private | On / Off | Limit public visibility of the channel, depending on server rules. MATRIX treats +p and +s as mutually exclusive. |
| +s Secret | On / Off | Hide the channel from ordinary public listings, according to server rules. MATRIX removes +p if necessary. |
| +t Topic lock | On / Off | Restrict topic editing to channel operators. |

#### PENDING (when staged changes exist)

| Option | Choices / default | What it does |
| --- | --- | --- |
| Pending mode string | Read only | Displays what will be sent, for example +im or -p+s. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Check the proposed mode string and target before applying. |
| [ Reset ] | Action | Discard pending changes and refresh the original mode state. |

#### ACCESS (when no staged changes exist)

| Option | Choices / default | What it does |
| --- | --- | --- |
| Channel key | Read only | Shows masked key or Off. |
| [Set key](#menu-cm-key) | Opens submenu | Set a new channel key when +k is absent. |
| [Remove key](#menu-cm-remove-key) | Opens submenu | Remove existing channel key; opens Review directly if the key is known, otherwise the Current key editor. |
| User limit | Read only | Shows limit or Off. |
| [Set limit](#menu-cm-limit) | Opens submenu | Set a positive channel user limit. |
| [Remove limit](#menu-cm-unlimit) | Opens submenu | Remove +l when it is set; opens Review directly. |

<a name="menu-cm-key"></a>

### New key

- **Path:** Channel Management ([i]) → Modes → Set key

| Option | Choices / default | What it does |
| --- | --- | --- |
| TYPE HERE | Plain text; **Empty** | Type a key. Spaces, commas, colons and a lone * are invalid. Server KEYLEN and IRC length limits apply. It is masked on screen. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Validate the edit and show the exact channel and proposed action. Enter also opens Review. |
| [ Clear ] | Action | Clear the editor (Ctrl+U). |
| [ Cancel ] | Action | Cancel editing (Ctrl+G). |

<a name="menu-cm-remove-key"></a>

### Current key / Review

- **Path:** Channel Management ([i]) → Modes → Remove key

| Option | Choices / default | What it does |
| --- | --- | --- |
| TYPE HERE | Plain text; **Current key if known** | Remove the current key; if known, MATRIX may go directly to review with it already supplied. The key stays masked. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Validate the edit and show the exact channel and proposed action. Enter also opens Review. |
| [ Clear ] | Action | Clear the editor (Ctrl+U). |
| [ Cancel ] | Action | Cancel editing (Ctrl+G). |

<a name="menu-cm-limit"></a>

### User limit

- **Path:** Channel Management ([i]) → Modes → Set limit

| Option | Choices / default | What it does |
| --- | --- | --- |
| TYPE HERE | Integer 1–2147483647; **Current limit or empty** | Type the maximum number of members allowed. Server may enforce a smaller limit. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Validate the edit and show the exact channel and proposed action. Enter also opens Review. |
| [ Clear ] | Action | Clear the editor (Ctrl+U). |
| [ Cancel ] | Action | Cancel editing (Ctrl+G). |

<a name="menu-cm-unlimit"></a>

### Remove limit — Review

- **Path:** Channel Management ([i]) → Modes → Remove limit

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Review (opens directly)](#menu-cm-review) | Opens submenu | Review removing the existing user limit (-l). |

<a name="menu-cm-b"></a>

### Ban list

- **Path:** Channel Management ([i]) → Ban list

| Option | Choices / default | What it does |
| --- | --- | --- |
| Loading... | Read only | Shown while fetching the server list. |
| Refresh | Action | Fetch current list from the server. |
| [Add ban](#menu-cm-add-b) | Opens submenu | Open the mask editor (operator only, list must be ready). |

#### MASKS +b

| Option | Choices / default | What it does |
| --- | --- | --- |
| No entries | Read only | Shown when the current list is empty. |
| [Mask](#menu-cm-entry-b) | Opens submenu | Click an existing mask to show setter and time. |

<a name="menu-cm-add-b"></a>

### Add ban

- **Path:** Channel Management ([i]) → Ban list → Add ban

| Option | Choices / default | What it does |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Empty** | Enter a mask matching nick!user@host, for example SomeNick!*@*. The list must be current and duplicate masks are rejected. For broad wildcard masks take care who will be affected. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Validate the edit and show the exact channel and proposed action. Enter also opens Review. |
| [ Clear ] | Action | Clear the editor (Ctrl+U). |
| [ Cancel ] | Action | Cancel editing (Ctrl+G). |

<a name="menu-cm-entry-b"></a>

### Selected ban

- **Path:** Channel Management ([i]) → Ban list → Mask

#### MASK +b

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mask | Read only | Selected server mask. |

#### SET BY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Setter | Read only | Who added the mask, if known. |
| Date and time | Read only | When added, if provided by the server. |
| [Remove ban](#menu-cm-remove-b) | Opens submenu | Open Review directly to remove this mask; available to operators when entry is still current. |

<a name="menu-cm-remove-b"></a>

### Remove ban — Review

- **Path:** Channel Management ([i]) → Ban list → Mask → Remove ban

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Review](#menu-cm-review) | Opens submenu | Review removal of the exact selected mask. |

<a name="menu-cm-e"></a>

### Exceptions

- **Path:** Channel Management ([i]) → Exceptions +e

| Option | Choices / default | What it does |
| --- | --- | --- |
| Loading... | Read only | Shown while fetching the server list. |
| Refresh | Action | Fetch current list from the server. |
| [Add exception](#menu-cm-add-e) | Opens submenu | Open the mask editor (operator only, list must be ready). |

#### MASKS +e

| Option | Choices / default | What it does |
| --- | --- | --- |
| No entries | Read only | Shown when the current list is empty. |
| [Mask](#menu-cm-entry-e) | Opens submenu | Click an existing mask to show setter and time. |

<a name="menu-cm-add-e"></a>

### Add ban exception

- **Path:** Channel Management ([i]) → Exceptions +e → Add exception

| Option | Choices / default | What it does |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Empty** | Enter a mask matching nick!user@host, for example SomeNick!*@*. The list must be current and duplicate masks are rejected. For broad wildcard masks take care who will be affected. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Validate the edit and show the exact channel and proposed action. Enter also opens Review. |
| [ Clear ] | Action | Clear the editor (Ctrl+U). |
| [ Cancel ] | Action | Cancel editing (Ctrl+G). |

<a name="menu-cm-entry-e"></a>

### Selected ban exception

- **Path:** Channel Management ([i]) → Exceptions +e → Mask

#### MASK +e

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mask | Read only | Selected server mask. |

#### SET BY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Setter | Read only | Who added the mask, if known. |
| Date and time | Read only | When added, if provided by the server. |
| [Remove exception](#menu-cm-remove-e) | Opens submenu | Open Review directly to remove this mask; available to operators when entry is still current. |

<a name="menu-cm-remove-e"></a>

### Remove ban exception — Review

- **Path:** Channel Management ([i]) → Exceptions +e → Mask → Remove exception

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Review](#menu-cm-review) | Opens submenu | Review removal of the exact selected mask. |

<a name="menu-cm-i"></a>

### Invite exceptions

- **Path:** Channel Management ([i]) → Invite except. +I

| Option | Choices / default | What it does |
| --- | --- | --- |
| Loading... | Read only | Shown while fetching the server list. |
| Refresh | Action | Fetch current list from the server. |
| [Add exception](#menu-cm-add-i) | Opens submenu | Open the mask editor (operator only, list must be ready). |

#### MASKS +I

| Option | Choices / default | What it does |
| --- | --- | --- |
| No entries | Read only | Shown when the current list is empty. |
| [Mask](#menu-cm-entry-i) | Opens submenu | Click an existing mask to show setter and time. |

<a name="menu-cm-add-i"></a>

### Add invite exception

- **Path:** Channel Management ([i]) → Invite except. +I → Add exception

| Option | Choices / default | What it does |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Empty** | Enter a mask matching nick!user@host, for example SomeNick!*@*. The list must be current and duplicate masks are rejected. For broad wildcard masks take care who will be affected. |
| [\[ Review \]](#menu-cm-review) | Opens submenu | Validate the edit and show the exact channel and proposed action. Enter also opens Review. |
| [ Clear ] | Action | Clear the editor (Ctrl+U). |
| [ Cancel ] | Action | Cancel editing (Ctrl+G). |

<a name="menu-cm-entry-i"></a>

### Selected invite exception

- **Path:** Channel Management ([i]) → Invite except. +I → Mask

#### MASK +I

| Option | Choices / default | What it does |
| --- | --- | --- |
| Mask | Read only | Selected server mask. |

#### SET BY

| Option | Choices / default | What it does |
| --- | --- | --- |
| Setter | Read only | Who added the mask, if known. |
| Date and time | Read only | When added, if provided by the server. |
| [Remove exception](#menu-cm-remove-i) | Opens submenu | Open Review directly to remove this mask; available to operators when entry is still current. |

<a name="menu-cm-remove-i"></a>

### Remove invite exception — Review

- **Path:** Channel Management ([i]) → Invite except. +I → Mask → Remove exception

| Option | Choices / default | What it does |
| --- | --- | --- |
| [Review](#menu-cm-review) | Opens submenu | Review removal of the exact selected mask. |

<a name="menu-cm-ops"></a>

### Operators and voiced users

- **Path:** Channel Management ([i]) → Operators

#### OPERATORS

| Option | Choices / default | What it does |
| --- | --- | --- |
| [@nickname](#menu-nick-menu) | Opens submenu | Select a current operator to open their nick menu. |

#### VOICED

| Option | Choices / default | What it does |
| --- | --- | --- |
| [+nickname](#menu-nick-menu) | Opens submenu | Select a voiced member to open their nick menu. |

<a name="menu-nick-menu"></a>

### Nickname context menu

- **Path:** Channel Management ([i]) → Operators → @nickname
- **Path:** Channel Management ([i]) → Operators → +nickname
- **Path:** Nickname context menu

| Option | Choices / default | What it does |
| --- | --- | --- |
| Query | Action | Open a private chat with the selected nickname. |
| WHOIS | Action | Request user information; output follows Menu → Nicknames → WHOIS. |
| Ping | Action | Send a CTCP PING request to measure response time. |
| Version | Action | Request the user’s IRC client version. |
| [Nick colour >](#menu-nick-colour) | Opens submenu | Assign or remove a colour just for this nickname on this connection. |
| Copy nick | Action | Request copying the nickname to the terminal clipboard. The terminal may decline OSC 52 clipboard writes; Shift-select is an alternative. |
| [Ignore >](#menu-ignore) | Opens submenu | Choose message types to ignore for this nickname on this connection. |
| [Kick...](#menu-kick) | Opens submenu | Remove the nick from the channel after confirmation; requires operator privileges. |
| [Op... / Deop...](#menu-nick-op) | Opens submenu | Grant or remove operator status for the selected member. Which choice is visible depends on their current rank. |
| [Voice... / Devoice...](#menu-nick-voice) | Opens submenu | Grant or remove voice for the selected member. |
| Close | Action | Close the nick menu. The [x] in the title also closes it. |

<a name="menu-nick-colour"></a>

### Individual nick colour

- **Path:** Channel Management ([i]) → Operators → @nickname → Nick colour >
- **Path:** Channel Management ([i]) → Operators → +nickname → Nick colour >
- **Path:** Nickname context menu → Nick colour >

| Option | Choices / default | What it does |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green; **Auto** | Auto removes the override. Style follows the theme; a named or numbered colour sets this nick individually. The menu stays open while previewing. A [List] title indicates list-only colour. Selecting a colour reactivates that nick after a style change. |

<a name="menu-ignore"></a>

### Ignore >

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore >
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore >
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

### Ignore — Private messages

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore > → Private messages
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore > → Private messages
- **Path:** Nickname context menu → Ignore > → Private messages

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-public"></a>

### Ignore — Channel text

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore > → Channel text
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore > → Channel text
- **Path:** Nickname context menu → Ignore > → Channel text

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-notices"></a>

### Ignore — Notices

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore > → Notices
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore > → Notices
- **Path:** Nickname context menu → Ignore > → Notices

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-ctcps"></a>

### Ignore — CTCP

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore > → CTCP
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore > → CTCP
- **Path:** Nickname context menu → Ignore > → CTCP

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-actions"></a>

### Ignore — Actions

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore > → Actions (/me)
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore > → Actions (/me)
- **Path:** Nickname context menu → Ignore > → Actions (/me)

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-all"></a>

### Ignore — Ignore all

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore > → Ignore all...
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore > → Ignore all...
- **Path:** Nickname context menu → Ignore > → Ignore all...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-ig-clear"></a>

### Ignore — Clear filters

- **Path:** Channel Management ([i]) → Operators → @nickname → Ignore > → Clear filters...
- **Path:** Channel Management ([i]) → Operators → +nickname → Ignore > → Clear filters...
- **Path:** Nickname context menu → Ignore > → Clear filters...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Ignore | Action | Back without applying. |
| On network | Read only | Shows the affected connection. |
| Filter type | Read only | Displays which filter is being changed. |
| Confirm ignore / Confirm removal | Action | Apply the proposed filter or removal. Rechecks current rule first. |

<a name="menu-kick"></a>

### Kick...

- **Path:** Channel Management ([i]) → Operators → @nickname → Kick...
- **Path:** Channel Management ([i]) → Operators → +nickname → Kick...
- **Path:** Nickname context menu → Kick...

| Option | Choices / default | What it does |
| --- | --- | --- |
| Cancel | Action | Do nothing. |
| From channel | Read only | Confirm the selected channel. |
| Confirm kick | Action | Kick the selected current member if permission still exists. |

<a name="menu-nick-op"></a>

### Op / Deop confirmation

- **Path:** Channel Management ([i]) → Operators → @nickname → Op... / Deop...
- **Path:** Channel Management ([i]) → Operators → +nickname → Op... / Deop...
- **Path:** Nickname context menu → Op... / Deop...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Back | Action | Return without changing rank. |
| On channel | Read only | Target channel. |
| Confirm Op | Action | Send +o for this member if still permitted. |
| Confirm Deop | Action | Send -o for this member if still permitted. |

<a name="menu-nick-voice"></a>

### Voice / Devoice confirmation

- **Path:** Channel Management ([i]) → Operators → @nickname → Voice... / Devoice...
- **Path:** Channel Management ([i]) → Operators → +nickname → Voice... / Devoice...
- **Path:** Nickname context menu → Voice... / Devoice...

| Option | Choices / default | What it does |
| --- | --- | --- |
| < Back | Action | Return without changing rank. |
| On channel | Read only | Target channel. |
| Confirm Voice | Action | Send +v for this member if still permitted. |
| Confirm Devoice | Action | Send -v for this member if still permitted. |

<a name="menu-cm-stats"></a>

### Statistics

- **Path:** Channel Management ([i]) → Statistics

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
| Nickname and count | Read only | Up to three most active speakers by message count; No messages if empty. |

<a name="menu-inbox-panel"></a>

### Inbox panel

- **Path:** Inbox panel

| Option | Choices / default | What it does |
| --- | --- | --- |
| INBOX (count) | Read only | Shows unread PMs and mentions; oldest urgent items first. [x] closes panel. |
| UNREAD (count) | Read only | Alternative view from /inbox all or /matrix unread; also includes unread ordinary channels. |
| Message preview | Action | Click an entry to open the conversation and reveal the first unread PM where available. Shows time, network, type, count, window number and nickname/channel. Hidden channels have masked name and no preview; muted channels are omitted. |
| Page [>] | Action | Next page. Scroll wheel or /inbox prev and /inbox more also work. |
| All caught up | Read only | No matching unread conversations. |

<a name="menu-privacy-panel"></a>

### Privacy button / Notifications

- **Path:** Privacy button / Notifications

| Option | Choices / default | What it does |
| --- | --- | --- |
| Privacy OFF / Privacy ON | Action | Click the bottom button to mask or restore chats. While on, chat content is hidden and normal submissions are blocked; notification totals per network remain visible. Unlock resets these counters. Logging continues if enabled. |
| Notifications | Read only | New accepted private messages per network since Privacy began. No nickname or message preview is shown in this panel. |

<a name="menu-away-edit"></a>

### Away text editor (Away reason / NOTICE text)

- **Path:** Away text editor (Away reason / NOTICE text)

| Option | Choices / default | What it does |
| --- | --- | --- |
| Save | Action | Save the edited text (Enter). |
| Use default | Action | Clear the custom text and restore the built-in message. |
| Cancel | Action | Restore the previous input draft without changing the setting. |

## How to use the colour settings

- **Default** preserves the built-in colour for that specific role. **Style** uses the current theme accent. A named colour is independent of the current theme.
- **256 colours** opens 16 ranges of 16 indexed colours each. Select a range and an individual swatch. In 16-colour mode MATRIX uses approximations, and the terminal palette can change the actual appearance.
- Changing or reselecting Style resets the major custom colour settings to follow the style or built-in defaults, changes Nick colours to Style and Nicklist colours to Follow chat, and pauses existing individual nick overrides. Rank colour values are retained but rank mode is no longer selected. To preserve a customised look, save a profile before changing Style.
- Right-click a nick in the conversation author column or Screen nicklist, choose **Nick colour**, then pick a colour. **Auto** removes the override for this nick. A manual edit after changing Style re-enables that nick's override. With Nick colours Off, an explicitly chosen individual colour can still apply. Mixed and Follow chat support nick-specific colours; fixed list palettes and By rank use their own list colours instead.
- The **Colour settings** directory offers shortcuts to the same preferences under Appearance, Nicknames, Sidebar, Nicklist and Effects. Changing a shortcut changes the original setting as well. Rain and star colours affect both regular channel effects and Privacy effects.

**Example.** Select Violet under Appearance → Style. Under Colour settings → Events, make Join green and Quit red. Under Colour settings → Sidebar, change Blink colour to gold. Right-click a friend and set their individual nickname colour to cyan. Save Matrix when satisfied.

## Using the nicklist and sidebar

The right-hand nicklist requires GNU Screen for the integrated Screen view. Under GNU Screen → Nicklist choose Screen or Off. A separate FIFO mode can be configured by command; the Screen/Off row is hidden when FIFO is running. A terminal that is too narrow can temporarily prevent the list from appearing.

**Example.** Open Menu → Nicklist. Set Nick order to Activity, Activity limit to 20, and Activity timeout to 5 minutes. Up to 20 recent eligible speakers appear above the full membership list (fewer if the terminal is short). A member's own timer resets when they speak; after five minutes of silence they leave the activity group, while remaining available in the ordinary list.

| Control | What it does |
| --- | --- |
| Channel or PM row, left-click | Open that conversation. |
| Channel row, right-click | Close/part the channel or open Channel Management, depending on Sidebar → Right click. |
| PM row, right-click | Close the PM, with a second click within 1.5 seconds if Confirm close is on. |
| Drag a channel to another channel | Swap channel positions. Only channels on the same connection and within the same pinned or unpinned group can be swapped. Use /matrixundo to undo a valid recent swap. |
| P / p | Pin or unpin the channel. Enable Sidebar → Controls → Full to see P/M/H. |
| M / m | Mute or unmute channel notification activity. Messages remain in chat. For a timed mute use `/mute #channel 30m` or a window number. |
| H / h | Mask or restore the channel name and topic. The channel is still joined and chat/nicks remain visible; this is useful for screenshots. Use Privacy for hiding chat content. |
| [-] / [+] | Collapse or expand a network. A blinking + flags unread mentions or PMs. |
| Network / Status row | Select that network or open its Status. |
| Mouse wheel on left panel | Navigate conversations, scroll overflow or switch menu/inbox/PM pages according to pointer position. |
| Nicklist scrolling controls | Browse the right panel. |
| Double left-click author / nicklist user | Open a PM. |
| Right-click author / nicklist user | Open the nick action menu for a current member of the channel. |
| Shift while selecting/pasting | Use the terminal’s ordinary selection and paste if supported. |

MATRIX 5.3.2 lets GNU Screen manage mouse reporting. After detaching with Ctrl+A, D, right-click paste should be available again at the shell prompt. Reattach with `screen -r`. If you previously disabled MATRIX mouse support, use `/matrixmouse on` inside Irssi.

## Working with Channel Management

Open a joined channel first, then click **[i]** beside Menu or type `/matrix channel`. Members can read information and supported access lists. Managing modes, keys, limits and masks requires operator permissions. Members may edit the topic if +t is not set. Unsupported options are hidden or marked n/a. A hidden channel may prevent opening this panel.

**Example.** To make a channel moderated, choose Modes → +m Moderated. With Confirm changes On, the proposed mode is marked with * and listed under Pending. Click Review, check the channel and change, then Confirm. To undo an unsubmitted edit use Reset. Confirm changes Off sends supported flag toggles directly; other edits still use the review flow. A server response determines the actual result.

**Example.** To add a ban, choose Ban list, wait for the list, select Add ban, enter the mask (e.g. ExampleNick!*@*), click Review and Confirm. To remove the ban, select the exact existing mask and use Remove ban. Refresh if the list has changed. IRC server policy and permissions apply.

The statistics page reports local counts, not global or historical server analytics. Server acknowledgements can take time. If MATRIX reports State changed, Refresh list, Awaiting IRC or Verify before retry, check the current state before sending another command.

## Messages, privacy and safety

- Inbox combines PMs and mentions across networks. It omits muted channels and masks hidden-channel previews. `/inbox all` includes ordinary unread channel activity. Choosing an entry opens it. Use `/pmclear nick` or `/pmclear all` to clear PM alerts without closing chats.
- Msg Guard limits floods of PMs, notices and technical CTCP requests. Its Status page is informational; the rate limits themselves are Irssi settings, not editable from that page. Defaults include 4 new senders per second, 8 messages per sender per 3 seconds, 60-second mass blocks and 40 as the query-count threshold. CTCP has independent thresholds. Trusted/allowed traffic and valid replies can have exceptions. It helps protect your local client and does not ban users from IRC.
- The nick Ignore menu changes a simple exact-nickname filter for the current connection. It preserves unrelated global, channel-specific and complex masks. If it cannot safely match a rule it shows Check /ignore. Choose the message type, then confirm. Clear filters removes the matching simple rule's levels; it does not clear all Irssi ignore rules.
- Privacy hides the conversation view and blocks normal submissions. It does not erase chat history, disconnect you or stop logs. Notification counts are anonymous per network. Turning Privacy off restores the display.
- Logging is separate from profiles. MATRIX writes private text files in the Irssi directory’s `matrix/logs` folder, usually `~/.irssi/matrix/logs`. Turning off MATRIX logs does not disable native Irssi logging. Retention can delete old MATRIX log entries, so review the confirmation. Take care when storing private conversations.
- Away reason and NOTICE text editors are local. Save sends no chat message; actual away messages/notices are sent only as part of the relevant away behavior. Auto NOTICE can reveal your reason if enabled.

## Saving your configuration

Use Save As to make distinct profiles for different setups, e.g. `violet` or `minimal`. Profile names are 1–16 characters, start with a letter or digit and use lowercase letters, digits, underscore and hyphen. Save Matrix updates the active profile; Auto Save keeps it updated automatically. Load Matrix restores the selected profile. The built-in default cannot be renamed or deleted. Factory reset restores default and disables Auto Save; other profiles remain. Logs are global, separate from profiles. Individual nick colour overrides are included in saved profiles.

## Verification and scope

This reference is version-specific. It was prepared from the supplied MATRIX 5.3.2 FINAL source (including its embedded Perl body). The source was read without editing it. The menus were compared with the menu constructors, click handlers, colour picker, command handlers and preference definitions. Dynamic lists and permission-dependent rows are described as such. No live IRC connections or terminal interactions were executed during this documentation review; terminal-specific visuals and server-dependent outcomes may vary.

Source SHA-256: `d6e21e43bf9d0a281f5295a0b98d505223e677068eef60372812d85e8dd924ef`.
