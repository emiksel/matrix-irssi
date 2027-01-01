# MATRIX 5.9.0 FINAL · Menüübersicht

[EN](menu-map.md) · [PL](menu-map-pl.md) · [IT](menu-map-it.md) · **DE**

[Benutzerhandbuch](user-guide-de.md) · [Befehle](commands-de.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Entwicklungsplan](roadmap-de.md) · [Skriptübersicht](source-map-de.md)

## [5.9.0 FINAL](release-5.9.0-de.md) · Split View

Klicke mit der rechten Maustaste auf einen Kanal in der Seitenleiste. **Sticky Vertical** fixiert ihn links, **Sticky Horizontal** oben. Weitere Kanäle öffnen sich im freien Bereich.

Mit **Alt+S** oder einem Klick in den Chat wechselst du das Eingabefeld. Jeder Chat behält Entwurf und Cursorposition. Prüfe vor dem Senden Netzwerk und Kanal. **Tab** vervollständigt Nicknamen. Eigene Meta+S-Belegungen haben Vorrang.

**Unstick** erhält beide Bereiche. **Remove Split** kehrt zur Einzelansicht zurück, ohne Kanäle zu verlassen. **Remember Sticky** merkt sich die Fixierung. **Stick Here** und **Replace Sticky** wechseln den fixierten Kanal.

**[x]** neben **[i]** bezieht sich auf den aktiven Chat. **Leave channel** sendet nach der standardmäßigen Bestätigung PART. **Close PM** schließt das Privatgespräch. Im Menü schließt **[x]** das Menü.

Unter **Effects** lassen sich Kanal und Seitenleiste getrennt einstellen. Zur Auswahl stehen Fireflies, Cyber Dust, Embers, Meteors, DNA, Glitch, Rain, Stars und Random.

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

**Desktop** · Der Pfeil markiert das aktive Fenster. [i] gehört zum Kanal, Menu enthält die allgemeinen Einstellungen. Unten in der Leiste steht REMINDER links, Privacy rechts. Nutze Prev und Next bei wenig Platz. Verbreitere das Terminal, wenn die Leiste verschwindet.

[Mobile · SSH](user-guide-de.md#mobile) · [Typing Effects](user-guide-de.md#menu-typing-options) · [Divider](user-guide-de.md#menu-nicklist-divider)

**Umstieg von 5.7.0** · Prüfe `/matrix logs status`. MATRIX verwendet jetzt die globale Irssi-Einstellung `autolog`. Falls bisher nur MATRIX deine Gespräche protokolliert hat, prüfe die Auswahl der Gespräche und aktiviere die Aufzeichnung mit `/matrix logs on`. Mit `/save` speicherst du deine Irssi-Einstellungen.

| Option | 256 Colours | ANSI 16 |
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

Überschriften gruppieren die Optionen. Klicke die Einträge darunter an. Verfügbarkeit hängt von Netz, Rechten und Terminalgröße ab.

Beim ersten Start prüft Auto den Wert von `TERM` in Irssi. Enthält er `256`, `direct` oder `truecolor`, wird die 256-Farben-Vorgabe geladen, sonst ANSI 16. Der Name des Programms, etwa PuTTY, ist nicht entscheidend. Prüfe `/matrix colours`. Mit `/matrix colours 16`, `/matrix colours 256` oder `/matrix colours auto` wechselst du sofort. Gespeicherte Einstellungen haben Vorrang. Save As erstellt ein benanntes Profil. `/save` in Irssi allein speichert es nicht.

**Menu → Sidebar → Channels** · Selection lines ist von Panel zu Channels gewandert und gilt weiterhin für private Nachrichten. Die senkrechte Trennlinie, der Schrägstrich am Kanal und die Netzwerkklammern bleiben getrennt einstellbar. Bei wenig Platz erscheinen Indicator, Selection und Typing FX.

**Menu → Effects → Typing Effects** · **Typing Effects** enthält Enabled, Colour und Flash time sowie **Cursor** (Shape, Colour) und **Input** (Prompt, Input text). Cursor und Text bleiben bei deaktiviertem Blitzeffekt einstellbar. Die Einträge aus Appearance und Colour settings behalten ihre gespeicherten Werte.

Mit **Active indicator** stellst du **Active arrow** und **Selection lines** gemeinsam ein. Beide lassen sich weiterhin einzeln ändern. **Mixed** zeigt abweichende Werte an und ist keine wählbare Farbe. **Default** setzt beide zurück, **Style** übernimmt den Akzent des Stils. Active channel hat eine eigene Farbe.

**Follow Sidebar** verwendet die Farbe von Panel → Dividers auch bei ausgeblendeter Seitenleiste. **Default** stellt das bisherige Präfix wieder her, **Style** folgt der Akzentfarbe und **Off** blendet die zusätzliche Linie aus. Eine gewählte Palettenfarbe bleibt unabhängig. Die Linie nutzt die vorhandene Präfixspalte bis zur letzten verfügbaren Zeile. Eigener Präfixtext hat Vorrang.

Nicklist bündelt Anzeige, Sortierung, Breite und Rangfarben. Wähle Activity unter Nick order, um Activity limit und Activity timeout zu sehen. Needs Screen weist auf das erforderliche GNU Screen hin. FIFO wird getrennt gesteuert. Unter Nicknames findest du My nick colour, Ausrichtung und WHOIS-Ziel.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide-de.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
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
            - [Active indicator](user-guide-de.md#ch-18) · Default / Style / ANSI 16 / 256 Colours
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
    - [Nicklist](user-guide-de.md#menu-list-options)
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
            - [Divider](user-guide-de.md#menu-nicklist-divider) · Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours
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
        - [Typing Effects](user-guide-de.md#menu-typing-options)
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
    - [Privacy](user-guide-de.md#menu-privacy-options) · [Automatisierung](user-guide-de.md#ch-23)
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
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profile und Einstellungen](user-guide-de.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours · nur bei Altdaten
        - Factory reset
            - Auto Save off · Keep Irssi autolog · Privacy timers off
            - Reset note options · Keep other profiles · Keep notes
            - Cancel / Reset default
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide-de.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Protokollierung](user-guide-de.md#ch-26)
        - Logging · On / Off · Irssi autolog
    - Help · [Befehlsreferenz](user-guide-de.md#ch-29)
    - [Take the Red Pill](user-guide-de.md#red-pill) · **Ctrl+R**

Sichere das aktive Profil mit **Save As**. **Menu → Manage profiles → Factory reset → Reset default** ersetzt `default` in beiden Paletten, deaktiviert Auto Save sowie beide Privacy-Timer und setzt die Notizoptionen zurück. Andere Profile, Notizen, Erinnerungszeiten und Irssi-Autolog bleiben erhalten. `/matrix profile reset` wirkt sofort.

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

Der Hinweis zum Entsperren und zu Ctrl+U entfällt in der Privacy-Ansicht. Gib `/matrix privacy off` ein und drücke die Eingabetaste, um zum Chat zurückzukehren. Bei einem Tippfehler löscht Ctrl+U den angefangenen Befehl. Gespeicherte Einstellungen bleiben erhalten.

Klicke Privacy OFF zum Abdecken und Privacy ON zur Rückkehr. Senden ist blockiert. Uhr und Netzsummen können sichtbar bleiben. Aktive Protokollierung läuft weiter. Hinweise warten bis zur Rückkehr. Sperre beim Verlassen des Geräts auch die Sitzung.

[Optionsverzeichnis](user-guide-de.md#menu-home)

## Mobile Ansicht und SSH

**Mobile Auto · Touch On** · MATRIX passt sich an schmale Terminals an, auch bei SSH auf dem Smartphone. Mit `/matrix mobile status` prüfst du Größe und Ansicht. Desktop bietet das vollständige Menü. Mobile schafft mehr Platz für den Chat, blendet die Seitenleiste aus und pausiert die Screen-Nickliste und die Animationen.

Tippe auf **[#]**, um die nach Netzwerk gruppierten Gespräche zu öffnen. **PM** und **@** zeigen Hinweise an, **R** fällige Erinnerungen. Das Terminal muss Mausereignisse übertragen. Zur Textauswahl schließe die Ansicht und probiere `/matrix mobile touch off`. Die Desktop-Maus bleibt separat einstellbar.

Das Kürzel `/mm` gilt nur in Mobile und nur, wenn es frei ist. Ist es belegt, nutze `/matrix mobile menu` oder ersetze `/mm` in den Beispielen durch `/matrix mobile`. Die Ansicht gilt für die laufende Skriptsitzung. Nach erneutem Laden startet Auto.

| Befehl | Funktion |
| --- | --- |
| `/matrix mobile status` | Größe, Ansicht und Touch-Status prüfen |
| `/matrix mobile auto` · `/matrix mobile on` · `/matrix mobile off` | Automatisch wechseln, Mobile erzwingen oder auf Desktop bleiben |
| `/matrix mobile touch on` · `/matrix mobile touch off` · `/matrix mobile touch status` | Touch einschalten, ausschalten oder prüfen |
| `/mm` · `/mm menu` · `/mm x` | Mobile Ansicht öffnen oder schließen |
| `/mm c` · `/mm n` · `/mm a` | Gespräche, Namen oder Hinweise anzeigen |
| `/mm +` · `/mm -` | Nächste oder vorherige Seite |
| `/mm go 2` · `/mm go 2.1` | Fenster oder Eintrag in einem gemeinsam genutzten Fenster auswählen |
| `/mm net` · `/mm next` | Nächstes Netzwerk oder nächstes ungelesenes Gespräch |
| `/mm up` · `/mm down` · `/mm live` | Zehn Zeilen zurück, zehn vor oder zum aktuellen Chat |
| `/mm notes` · `/mm read 1` | Notizen anzeigen oder nach ID lesen |
| `/mm new` · `/mm remind 30` | Notiz schreiben oder Erinnerung in Minuten einstellen |
| `/mm r` · `/mm ack 1` | Fällige Erinnerungen anzeigen oder angegebene ID bestätigen |
| `/matrix cursor status` · `/matrix cursor block` · `/matrix cursor underscore` | Cursorform prüfen oder ändern |
