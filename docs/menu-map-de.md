# MATRIX 5.5.0 FINAL · Menüübersicht

[EN](menu-map.md) · [PL](menu-map-pl.md) · [IT](menu-map-it.md) · **DE**

[Benutzerhandbuch](user-guide-de.md) · [Befehle](commands-de.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Entwicklungsplan](roadmap-de.md) · [Skriptübersicht](source-map-de.md)

Der Pfeil markiert das aktive Fenster. [i] gehört zum Kanal, Menu enthält die allgemeinen Einstellungen. Unten in der Leiste steht REMINDER links, Privacy rechts. Nutze Prev und Next bei wenig Platz. Verbreitere das Terminal, wenn die Leiste verschwindet.

Überschriften gruppieren die Optionen. Klicke die Einträge darunter an. Verfügbarkeit hängt von Netz, Rechten und Terminalgröße ab.

Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

Appearance enthält Stil, Farbmodus und Cursor. In Sidebar lassen sich Network brackets, Status brackets, Channel separator und Selection lines getrennt einstellen. Dividers steuert die senkrechte Linie. Bei wenig Platz heißen die Einträge Network [], Status [], Channel / und Selection. Back kehrt zur vorherigen Menüseite zurück.

Nicklist bündelt Anzeige, Sortierung, Breite und Rangfarben. Wähle Activity unter Nick order, um Activity limit und Activity timeout zu sehen. Needs Screen weist auf das erforderliche GNU Screen hin. FIFO wird getrennt gesteuert. Unter Nicknames findest du My nick colour, Ausrichtung und WHOIS-Ziel.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide-de.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
        - **CURSOR**
            - Shape · Block / Underscore
            - Colour
    - [Sidebar](user-guide-de.md#menu-sidebar)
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
    - [Nicklist](user-guide-de.md#menu-list-options)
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
    - [Nicknames](user-guide-de.md#menu-nicknames)
        - Nick colours
        - My nick colour
        - Nick align · Left / Right
        - WHOIS · Status / Active
    - [Effects](user-guide-de.md#menu-effects)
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
    - [Colour settings](user-guide-de.md#menu-colour-settings)
        - **CLOCK**
            - Format · HH:MM:SS / HH:MM
            - Colour
        - **INFO BAR**
            - Bar colour
            - Network / Channel / PM / Mentions / Last
        - **CHAT**
            - [Messages](user-guide-de.md#menu-chat-colours) → My messages / Messages / Mentions / Private messages / Actions
            - [Events](user-guide-de.md#menu-chat-events) → Join / Part / Quit / Nick changes / Topic / Modes / Kick / Ban / New messages
            - [Event details](user-guide-de.md#menu-chat-details) → Nickname / Ident@Host / JOIN Ident@Host / PART Ident@Host / QUIT Ident@Host / Brackets / Reason
        - **INPUT**
            - Prompt
            - Input text
- **MESSAGES**
    - Inbox · [Inbox und Benachrichtigungen](user-guide-de.md#ch-16)
        - PM
        - Mentions
        - Prev
        - Next
        - Close
    - Notes · [Notizen und Erinnerungen](user-guide-de.md#ch-22)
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
    - Event Visibility · [Sichtbarkeit von Ereignissen](user-guide-de.md#ch-20)
        - Show JOIN
        - Show PART
        - Show QUIT
        - Show Netsplit
        - Reset to global
    - Msg Guard · [Nachrichtenschutz](user-guide-de.md#ch-25)
        - Protection
        - CTCP mode
        - Status
        - Unlock
        - Purge PMs
    - Close read PMs · cancel / close
    - Close all PMs · cancel / close
- **AUTOMATION**
    - [Privacy](user-guide-de.md#menu-privacy-options) · [Automatisierung](user-guide-de.md#ch-24)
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
    - Away · [Automatisierung](user-guide-de.md#ch-24)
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
    - Auto cycle · [Automatisierung](user-guide-de.md#ch-24)
        - Rejoin on kick · on / off
        - Alone, no op · on / off
        - Delay · 2 / 3 / 5 / 10 / 15 / 30 / 60
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide-de.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Protokollierung](user-guide-de.md#ch-26)
        - Logging
        - Channels
        - Private messages
        - Channel events
        - Network status
        - Hidden channels
        - Rotation
        - Retention
        - Log details
    - Help · [Befehlsreferenz](user-guide-de.md#ch-29)
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profile und Einstellungen](user-guide-de.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours
        - Factory reset

## [i] · Channel

Wähle einen beigetretenen Kanal und oben links [i]. Hier findest du lokale Schalter, Modi, Einstellungen, Zugriffslisten, Übersicht und Ereignisfilter. Scrolle für die unteren Abschnitte. Prüfe vor dem Bestätigen Netz und Kanal.

- **MATRIX CONTROLS** · [Hide, Park, Mute](user-guide-de.md#ch-17)
    - Hide channel / Park channel / Mute channel
- **CHANNEL MODES** · [Kanalmodi und Einstellungen](user-guide-de.md#ch-11)
    - Current / Changes
    - +i Invite only / +m Moderated / +n No external
    - +p Private / +s Secret / +t Topic lock
    - Pending / Confirm / Reset
- **CHANNEL SETTINGS**
    - Edit topic / Channel key / User limit
- **ACCESS LISTS** · [Zugriffslisten](user-guide-de.md#ch-12)
    - Bans +b / Exceptions +e / Invites +I
    - Refresh / Add / Remove → Review
- **CHANNEL OVERVIEW** · [People und Statistics](user-guide-de.md#ch-13)
    - Information / People / Statistics
- **EVENT VISIBILITY** · [Sichtbarkeit von Ereignissen](user-guide-de.md#ch-20)
    - Show JOIN / Show PART / Show QUIT / Show Netsplit / Show all events

## Nickname · Inbox · REMINDER · Privacy

Nicklist → Nick order → Activity zeigt die letzten Sprecher. Passe Activity limit und Activity timeout an. Wiederhole `/findnick ali` für weitere Treffer. Doppelklick auf einen Autor oder Screen-Nick öffnet eine PM, Rechtsklick die Aktionen.

Wähle Menu → Messages → Inbox oder `/inbox`. Klicke eine Vorschau für den passenden Chat an. `/matrix next` wechselt zur nächsten Meldung. `/matrix unread` berücksichtigt gewöhnliche ungelesene Kanäle.

Öffne Menu → Messages → Notes → + Add note. Schreibe unten bei Note >. Lasse Reminder OFF für reinen Text oder aktiviere ON, prüfe Zone und fülle Date (TT/MM/JJJJ) und Time (HH:MM) aus. Wähle Save note. Ein Klick auf eine gespeicherte Zeile zeigt Edit und Delete. Delete note bestätigt das Löschen. Alert colour bestimmt die Farbe links unten. Klicke REMINDER und OK, um die Notiz zu behalten und die Meldung zu quittieren. Die Notizen gelten lokal für alle Netze im selben Irssi-Verzeichnis. Verpasste Erinnerungen erscheinen beim nächsten Laden.

Klicke Privacy OFF zum Abdecken und Privacy ON zur Rückkehr. Senden ist blockiert. Eingabe, Uhr und Netzsummen können sichtbar bleiben. Aktive Protokollierung läuft weiter. Hinweise warten bis zur Rückkehr. Sperre beim Verlassen des Geräts auch die Sitzung.

[Optionsverzeichnis](user-guide-de.md#menu-home)
