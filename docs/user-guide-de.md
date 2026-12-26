# MATRIX 5.3.2 FINAL — Benutzerhandbuch

[Schnelle Menüübersicht](menu-map-de.md) · [Projekt auf GitHub](https://github.com/emiksel/matrix-irssi)

[EN](user-guide.md) · [PL](user-guide-pl.md) · [IT](user-guide-it.md) · **DE**

MATRIX ist eine Oberfläche für Irssi. Sie ergänzt eine linke Seitenleiste für Netzwerke und Gespräche, eine optionale rechte Nickliste, Farben, Maussteuerung, Kanalverwaltung und mehr. Dieses Handbuch erklärt jede Option und wo sie zu finden ist. Menübezeichnungen, Werte und Befehle bleiben wie in MATRIX auf Englisch.

## Erste Schritte

1. Lade MATRIX in Irssi. Wenn du GNU Screen nutzt, kannst du die rechte Nickliste mit `/nicklist screen` aktivieren.
2. Klicke auf **Menu** oben in der linken Seitenleiste (oder gib `/matrix menu` ein).
3. Klicke auf die gewünschte Option. Verwende **Back** oder die rechte Maustaste zum Zurückgehen. Mit **Prev / Next** oder dem Mausrad gelangst du zu weiteren Seiten.
4. Wähle einen Hauptstil unter Style, bevor du einzelne Farben einstellst. Speichere das Ergebnis anschließend mit **Save Matrix** oder **Save As**.

Schmale Bereiche können Bezeichnungen kürzen: Nick sort = Nick order; Nick hues = Nick colours; Blink = Blink numbers; Switch = Transitions; Active for = Activity timeout; Twinkle = Twinkle speed; Star count = Star density; Keep = Retention.

Die gezeigten Einstellungen sind Werkseinstellungen, nicht zwingend deine aktuelle Konfiguration. Einige Funktionen sind nur in GNU Screen oder bei Serverunterstützung verfügbar. Für gewöhnliche Menüeinstellungen musst du keine IRC-Befehle eingeben.

**Wichtig.** Die meisten Einstellungen werden sofort angewendet. Farbwähler bleiben für die Vorschau geöffnet. Back dient nur der Navigation. Destruktive Aktionen und Kanaländerungen haben eigene Bestätigungsschritte. Verwende ein benanntes Profil für eine bewährte Konfiguration.

## Hauptmenü-Referenz

Springe zu [Hauptmenü](#menu-home), [Channel Management](#menu-channel-manage), [Nick-Kontextmenü](#menu-nick-menu), [Inbox](#menu-inbox-panel), [Privacy](#menu-privacy-panel) oder [Away-Texteditor](#menu-away-edit).

Die Tabelle der ersten Ebene folgt der Reihenfolge im tatsächlichen Menü. Abschnittsüberschriften müssen nicht angeklickt werden. Jedes Untermenü ist mit seiner Referenz verknüpft. Gemeinsame Einstellungen werden sowohl an ihren Zugangsstellen als auch im gemeinsamen Untermenü beschrieben.

<a name="menu-home"></a>

### MATRIX MENU

- **Pfad:** Menu

#### PERSONALISATION

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Öffnet Untermenü | Gesamterscheinungsbild, Uhren und Cursor auswählen. |
| [Colour settings](#menu-colour-settings) | Öffnet Untermenü | Alle Farbeinstellungen an einem Ort. |
| [Sidebar](#menu-sidebar) | Öffnet Untermenü | Die Gesprächsliste links konfigurieren. |
| [Nicknames](#menu-nicknames) | Öffnet Untermenü | Nickfarben im Chat, Ausrichtung und WHOIS-Ausgabe ändern. |
| [Nicklist](#menu-list-options) | Öffnet Untermenü | Die Liste der Kanalmitglieder rechts konfigurieren. |
| [Effects](#menu-effects) | Öffnet Untermenü | Animationen in Kanälen, im Privacy-Modus und beim Tippen steuern. |

#### MESSAGES

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Inbox | Aktion | Liste ungelesener Privatnachrichten und Erwähnungen öffnen. |
| [Close read PMs](#menu-close-read) | Öffnet Untermenü | Gelesene Privatgespräche in allen Netzwerken schließen. |
| [Close all PMs](#menu-close-all) | Öffnet Untermenü | Alle Privatgespräche einschließlich ungelesener schließen. |
| [Msg Guard](#menu-guard) | Öffnet Untermenü | Schutz vor Privatnachrichten- und CTCP-Floods steuern. |

#### AUTOMATION

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Away](#menu-away-options) | Öffnet Untermenü | Automatisch als abwesend markieren und Abwesenheitsantworten verwalten. |
| [Auto cycle](#menu-cycle-options) | Öffnet Untermenü | In bestimmten Situationen Kanäle automatisch erneut betreten oder verlassen und wieder betreten. |

#### SYSTEM

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Logs](#menu-logs) | Öffnet Untermenü | Chats protokollieren und Protokollspeicher verwalten. |
| [GNU Screen](#menu-screen-settings) | Öffnet Untermenü | Screen-spezifische Funktionen konfigurieren (nur in GNU Screen sichtbar). |
| Help | Aktion | MATRIX-Befehle und Tipps in Irssi ausgeben. |

#### PROFILES

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Save Matrix | Aktion | Aktuelle Einstellungen im aktiven Profil speichern. Beim ersten Speichern wird default erstellt; nicht zugeordnete Einstellungen können Save As erfordern. |
| [Save As](#menu-profile-new) | Öffnet Untermenü | Ein benanntes Profil aus den aktuellen Einstellungen erstellen. |
| [Load Matrix](#menu-profile-load) | Öffnet Untermenü | Ein gespeichertes Profil zum Wiederherstellen auswählen. |
| Auto Save | On / Off; **Off** | Änderungen automatisch im aktiven Profil speichern. Bei einer neuen Einrichtung wird durch Aktivieren default erstellt. |
| [Manage profiles](#menu-profiles) | Öffnet Untermenü | Umbenennen, löschen, alte Farben importieren oder das Profil default zurücksetzen. |

<a name="menu-appearance"></a>

### Appearance

- **Pfad:** Menu → Appearance

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal; **Classic** | Den visuellen Hauptstil auswählen. Das Auswählen oder erneute Auswählen setzt manuelle Rollenfarben zurück und pausiert individuelle Nickfarben. Minimal pausiert Animationen. |
| Colours | Auto / 16 / 256; **Auto** | Auto erkennt die Farbunterstützung anhand von TERM. 16 für einfache Terminals oder 256 für geeignete Terminals und Screen verwenden. |

#### CLOCK

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM; **HH:MM:SS** | Uhr mit oder ohne Sekunden anzeigen. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Uhr und Chat-Zeitstempel festlegen. Style folgt dem gewählten Thema. |

#### INFO BAR

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow clock** | Gesamtfarbe der Infoleiste festlegen. Follow clock verwendet die Uhrenfarbe. |

#### CURSOR

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Shape | Block / Underscore; **Underscore** | Einen ausgefüllten Block oder Unterstrich als Eingabecursor wählen. Das tatsächliche Aussehen hängt vom Terminal ab. |

<a name="menu-colour-settings"></a>

### Colour settings

- **Pfad:** Menu → Colour settings

#### THEME

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal; **Classic** | Den visuellen Hauptstil auswählen. Das Auswählen oder erneute Auswählen setzt manuelle Rollenfarben zurück und pausiert individuelle Nickfarben. Minimal pausiert Animationen. |
| Colour mode | Auto / 16 / 256; **Auto** | Auto erkennt die Farbunterstützung anhand von TERM. 16 für einfache Terminals oder 256 für geeignete Terminals und Screen verwenden. |

#### CHAT

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Öffnet Untermenü | Farben für verschiedene Chat-Textarten wählen. |
| [Events](#menu-chat-events) | Öffnet Untermenü | Farben für Chat-Ereignisse wählen. |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours; **Off** | Die Palette für Chat-Nicks auswählen. Mixed vergibt unterschiedliche Farben; Style folgt dem Thema; eine benannte oder nummerierte Farbe vereinheitlicht Nickfarben; Off entfernt die allgemeine Palette. Explizite individuelle Farben sind auch bei Off möglich. Die Auswahl von Off löscht aktive individuelle Ausnahmen. Die native Erwähnungshervorhebung bleibt aktiv. |
| Clock | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Uhr und Chat-Zeitstempel festlegen. Style folgt dem gewählten Thema. |

#### PANELS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Sidebar](#menu-side-colours) | Öffnet Untermenü | Farben der Seitenleiste wählen. |
| [Nicklist](#menu-list-tints) | Öffnet Untermenü | Palette des rechten Bereichs, Rangfarben, Aktivität und eigenen Nick einstellen. |
| [Info bar](#menu-info-colours) | Öffnet Untermenü | Gesamtfarbe der Leiste und Farben einzelner Felder wählen. |
| [Cursor & Input](#menu-entry-colours) | Öffnet Untermenü | Farben für Eingabe, Prompt, Cursor und Tippeffekt wählen. |

#### EFFECTS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Rain | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Regenanimation wählen. Gemeinsam für Channel FX und Privacy FX. |
| Stars | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Sternanimation wählen. Gemeinsam für Channel FX und Privacy FX. |
| Windows | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Fensterübergangsanimation. |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe des Tippblitzes. |

<a name="menu-chat-colours"></a>

### Messages

- **Pfad:** Menu → Colour settings → Messages

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Dein eigener Nick im Chat. |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Text deiner eigenen Kanalnachrichten. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Text gewöhnlicher eingehender Kanalnachrichten. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Text hervorgehobener Kanalnachrichten. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Nachrichtentext in Privatgesprächen. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Aktionszeilen wie /me waves. |

<a name="menu-chat-events"></a>

### Events

- **Pfad:** Menu → Colour settings → Events

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Wenn jemand einen Kanal betritt. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Wenn jemand einen Kanal verlässt. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Wenn jemand die IRC-Verbindung trennt. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Wenn jemand den Nick ändert. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Topic-Informationen und Änderungen. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Änderungen der Kanalmodi. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Text von Kick- und Ban-Ereignissen. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Visuelle Trennlinie für ungelesene Nachrichten. |

<a name="menu-side-colours"></a>

### Colours

- **Pfad:** Menu → Colour settings → Sidebar
- **Pfad:** Menu → Sidebar → Colours

#### NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Netzwerküberschriften. |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Beschriftungen der Statusfenster. |

#### CHANNELS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Aktuell ausgewählter Kanal. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Namen der anderen Kanäle. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Fensternummern neben den Kanälen. |

#### ACTIVITY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Anzeigen gewöhnlicher ungelesener Aktivität. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Anzeigen für Nachrichten, die dich erwähnen. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Privatnachrichtenanzeigen. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Farbe beim Blinken der Benachrichtigungen. |

#### PANEL

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Controls | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Steuersymbole der Seitenleiste. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Trennlinien der Bereiche. |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Schaltfläche zum Öffnen des Menüs. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Privacy-Schaltfläche. |

<a name="menu-list-tints"></a>

### Nicklist

- **Pfad:** Menu → Colour settings → Nicklist

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow chat** | Farbgebung der rechten Nickliste wählen. Follow chat folgt den Chat-Nickfarben (verwendet das Thema, wenn diese ohne Ausnahmen deaktiviert sind); Default nutzt eingebaute Rangfarben; Mixed vergibt Nickfarben; By rank nutzt Rank colours; eine benannte oder nummerierte Palette gibt allen den gewählten Farbton. |
| [Rank colours](#menu-list-ranks) | Öffnet Untermenü | Für jeden Rang eine andere Farbe wählen. Die Auswahl einer Rangfarbe schaltet die Liste auf By rank um. |

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Farbe der Nicks in der Gruppe kürzlich aktiver Sprecher. Die vollständige Liste behält normale Farben; dein eigener Nick nutzt My nick, falls eingestellt. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Farbe deines eigenen Nicks in der Liste. |

<a name="menu-list-ranks"></a>

### Rank colours

- **Pfad:** Menu → Colour settings → Nicklist → Rank colours
- **Pfad:** Menu → Nicklist → Rank colours

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Red** | Farbe der Kanaloperatoren. |
| Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Yellow** | Farbe der Half-Operatoren, sofern unterstützt. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Green** | Farbe der Mitglieder mit Voice. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Grey** | Farbe der Mitglieder ohne diese Ränge. |

<a name="menu-info-colours"></a>

### Info bar

- **Pfad:** Menu → Colour settings → Info bar

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow clock** | Gesamtfarbe der Infoleiste festlegen. Follow clock verwendet die Uhrenfarbe. |

#### DETAILS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Netzwerkfeld der Infoleiste. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Kanalfeld der Infoleiste. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Privatnachrichtenfeld. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Erwähnungsfeld. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Feld für letzte Aktivität. |

<a name="menu-entry-colours"></a>

### Cursor & Input

- **Pfad:** Menu → Colour settings → Cursor & Input

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cursor | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Cursorfarbe festlegen, sofern vom Terminal unterstützt. |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Farbe des Eingabeprompts. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Farbe des eingegebenen Textes. |

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe des Tippblitzes. |

<a name="menu-sidebar"></a>

### Sidebar

- **Pfad:** Menu → Sidebar

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Colours](#menu-side-colours) | Öffnet Untermenü | Einzelne Farben der Seitenleiste öffnen. |
| Controls | Full / Off; **Off** | Full zeigt die Steuerelemente P, M und H in Kanalzeilen. Off blendet sie aus, ohne die Kanäle unzugänglich zu machen. |
| Accents | On / Off; **On** | Dekorative Akzente der Bereiche aktivieren. |
| Blink numbers | On / Off; **On** | Benachrichtigungsnummern bei ungelesener Aufmerksamkeit blinken lassen. Beim Deaktivieren bleiben die Gesprächsanzeigen verfügbar. |
| Right click | Close / Manage; **Close** | Rechtsklick auf einen Kanal schließt ihn oder öffnet Channel Management. Rechtsklick auf einen PM schließt diesen weiterhin. |
| Confirm close | On / Off; **On** | Zum Schließen eines ausgewählten Gesprächs einen zweiten Rechtsklick innerhalb von 1,5 Sekunden verlangen. |

<a name="menu-nicknames"></a>

### Nicknames

- **Pfad:** Menu → Nicknames

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours; **Off** | Die Palette für Chat-Nicks auswählen. Mixed vergibt unterschiedliche Farben; Style folgt dem Thema; eine benannte oder nummerierte Farbe vereinheitlicht Nickfarben; Off entfernt die allgemeine Palette. Explizite individuelle Farben sind auch bei Off möglich. Die Auswahl von Off löscht aktive individuelle Ausnahmen. Die native Erwähnungshervorhebung bleibt aktiv. |
| Nick align | Left / Right; **Right** | Nickspalten im Chat links oder rechts ausrichten. |
| WHOIS | Status / Active window; **Status** | WHOIS-Ausgabe an Status oder das anfragende Fenster senden. Gilt für Nickmenüs und unterstützte WHOIS-Befehle. |

<a name="menu-list-options"></a>

### Nicklist

- **Pfad:** Menu → Nicklist

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow chat** | Farbgebung der rechten Nickliste wählen. Follow chat folgt den Chat-Nickfarben (verwendet das Thema, wenn diese ohne Ausnahmen deaktiviert sind); Default nutzt eingebaute Rangfarben; Mixed vergibt Nickfarben; By rank nutzt Rank colours; eine benannte oder nummerierte Palette gibt allen den gewählten Farbton. |
| [Rank colours](#menu-list-ranks) | Öffnet Untermenü | Für jeden Rang eine andere Farbe wählen. Die Auswahl einer Rangfarbe schaltet die Liste auf By rank um. |
| Nick order | Rank / Activity; **Rank** | Rank sortiert zuerst nach Rang, dann nach Nick. Activity stellt der vollständigen nach Rang sortierten Liste eine Gruppe kürzlich aktiver Sprecher voran. |
| Activity limit | 5 / 10 / 15 / 20; **5** | Maximale Anzahl kürzlich aktiver Sprecher in Activity, nach jüngster Aktivität sortiert. Kurze Bereiche zeigen weniger an, damit die vollständige Liste erreichbar bleibt. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min; **15 min** | Jeder kürzlich aktive Sprecher scheidet nach dieser Zeit ohne weitere Nachricht einzeln aus. Der Benutzer bleibt in der vollständigen Liste. |

#### WIDTH

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Auto width | On / Off; **Off** | Breite des rechten Bereichs automatisch zwischen eingestelltem Minimum und Maximum anpassen. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32; **16 Spalten** | Feste Breite bei deaktiviertem Auto width; Mindestbreite bei Aktivierung. Eine Erhöhung über Maximum hebt auch Maximum an. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80; **24 Spalten** | Obere Breitengrenze im automatischen Modus. Eine Verringerung unter Minimum senkt auch Minimum. |

<a name="menu-effects"></a>

### Effects

- **Pfad:** Menu → Effects

#### ANIMATION

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Motion | On / Off; **On** | Hauptschalter für MATRIX-Animationen. Off pausiert Animationen; Minimal pausiert ebenfalls normale Animationen. |
| [Channel FX](#menu-channel-fx) | Öffnet Untermenü | Effekt in aktiven Kanalansichten wählen und einstellen. |
| Privacy FX | Rain / Stars / Off; **Rain** | Privacy-Überlagerung wählen. Off verdeckt den Chat weiterhin und behält Uhr und Datum. |

#### WINDOWS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Transitions | Window / Join / Off; **Window** | Window animiert Kanalwechsel per Maus; Join animiert das Betreten eines Kanals; Off deaktiviert Übergänge. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Fensterübergangsanimation. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms; **360 ms** | Dauer eines Fensterübergangs. Eine vorhandene gültige benutzerdefinierte Dauer im Bereich kann ebenfalls erscheinen. |

#### KEYBOARD

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Typing FX | On / Off; **On** | Visuelle Tippblitze aktivieren. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe des Tippblitzes. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms; **35 ms** | Dauer eines Tippblitzes. Eine gültige vorhandene benutzerdefinierte Dauer im Bereich kann ebenfalls erscheinen. |

<a name="menu-channel-fx"></a>

### Channel FX

- **Pfad:** Menu → Effects → Channel FX

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mode | Rain / Stars / Off; **Rain** | Dekorativen Kanaleffekt auswählen. Er gilt für aktive Kanalansichten; alleinige Änderungen der Rain- oder Stars-Einstellungen ändern den gewählten Effekt nicht. |
| [Rain](#menu-rain-options) | Öffnet Untermenü | Farbe, Geschwindigkeit und Dichte des Regens einstellen. |
| [Stars](#menu-star-options) | Öffnet Untermenü | Aussehen und Animation der Sterne einstellen. |

<a name="menu-rain-options"></a>

### Rain

- **Pfad:** Menu → Effects → Channel FX → Rain

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Regenanimation wählen. Gemeinsam für Channel FX und Privacy FX. |
| Speed | Slow / Normal / Fast; **Normal** | Bewegungsgeschwindigkeit der Regenströme. |
| Density | Light / Normal / Heavy; **Normal** | Anzahl dargestellter Regenströme. |

<a name="menu-star-options"></a>

### Stars

- **Pfad:** Menu → Effects → Channel FX → Stars

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Farbe der Sternanimation wählen. Gemeinsam für Channel FX und Privacy FX. |
| Brightness | Normal / Soft / Bright; **Normal** | Maximale Leuchtstärke der Sterne. |
| Frequency | Normal / Rare / Often; **Normal** | Häufigkeit neuer Lichtpunkte. |
| Twinkle speed | Normal / Slow / Fast; **Normal** | Geschwindigkeit, mit der Sterne aufleuchten und verblassen. |
| Star density | Normal / Light / Heavy; **Normal** | Anzahl dargestellter Sterne. |

<a name="menu-close-read"></a>

### Close read PMs

- **Pfad:** Menu → Close read PMs

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Zurückkehren, ohne PMs zu schließen. |
| Close read PMs | Aktion | Ungelesene PMs offen lassen und gelesene in allen Netzwerken schließen. |

<a name="menu-close-all"></a>

### Close all PMs

- **Pfad:** Menu → Close all PMs

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Zurückkehren, ohne PMs zu schließen. |
| Close all PMs | Aktion | Alle offenen PMs in allen Netzwerken einschließlich ungelesener schließen. |

<a name="menu-guard"></a>

### Msg Guard

- **Pfad:** Menu → Msg Guard

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Protection](#menu-guard-power) | Öffnet Untermenü | Festlegen, ob Msg Guard aktiviert ist. |
| [CTCP mode / CTCP paused](#menu-guard-ctcp) | Öffnet Untermenü | Filterung von Client-zu-Client-Anfragen wählen. Der gespeicherte CTCP-Modus pausiert bei deaktiviertem Protection. |
| [Status](#menu-guard-status) | Öffnet Untermenü | Aktuelle Grenzwerte und aktive Sperren anzeigen. |

#### ACTIONS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Unlock](#menu-guard-unlock) | Öffnet Untermenü | Guard-Sperren und Zähler in allen Netzwerken zurücksetzen. |
| [Purge PMs](#menu-guard-purge) | Öffnet Untermenü | Alle Privatgespräche in allen Netzwerken schließen. |

<a name="menu-guard-power"></a>

### Protection

- **Pfad:** Menu → Msg Guard → Protection

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| On | Aktion | Schutz aktivieren (Werkseinstellung). |
| [Off](#menu-guard-off) | Öffnet Untermenü | Schutz erst nach Bestätigung deaktivieren; aktuelle Sperren und Zähler zurücksetzen. |

<a name="menu-guard-off"></a>

### Off

- **Pfad:** Menu → Msg Guard → Protection → Off

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Schutz unverändert lassen. |
| Disable guard | Aktion | Schutz deaktivieren und Sperren zurücksetzen. |

<a name="menu-guard-ctcp"></a>

### CTCP mode / CTCP paused

- **Pfad:** Menu → Msg Guard → CTCP mode / CTCP paused

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Öffnet Untermenü | Standard. Begrenzt technische Anfragen und weist nicht vertrauenswürdige Anfragen außer sicheren Diagnosen wie PING und VERSION ab. |
| [Limit](#menu-ctcp-limit) | Öffnet Untermenü | Technische CTCP-Anfragen ratenbegrenzen. Neue nicht vertrauenswürdige DCC-Anfragen können weiterhin blockiert werden. |
| [Block](#menu-ctcp-block) | Öffnet Untermenü | Eingehende technische CTCP-Anfragen, die der Guard verarbeitet, blockieren; zulässige oder verfolgte Antwortpfade bleiben berücksichtigt. |
| [Off](#menu-ctcp-off) | Öffnet Untermenü | Technische CTCP-Filterung deaktivieren. Der gewöhnliche PM-Schutz bleibt unabhängig. |

<a name="menu-ctcp-strict"></a>

### Strict

- **Pfad:** Menu → Msg Guard → CTCP mode / CTCP paused → Strict

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Strict | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-ctcp-limit"></a>

### Limit

- **Pfad:** Menu → Msg Guard → CTCP mode / CTCP paused → Limit

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Limit | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-ctcp-block"></a>

### Block

- **Pfad:** Menu → Msg Guard → CTCP mode / CTCP paused → Block

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Block | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-ctcp-off"></a>

### Off

- **Pfad:** Menu → Msg Guard → CTCP mode / CTCP paused → Off

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Off | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-guard-status"></a>

### Status

- **Pfad:** Menu → Msg Guard → Status

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Protection | Nur Anzeige; **On** | Aktueller Schutzstatus. |

#### PM / NOTICE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| New senders | Nur Anzeige; **4/1s** | Massengrenzwert für neue Absender. |
| Per sender | Nur Anzeige; **8/3s** | Nachrichtengrenzwert je Absender. |
| Mass block | Nur Anzeige; **60s** | Dauer der Massensperre. |
| Max PMs | Nur Anzeige; **40** | Grenzwert der maximalen Query-Anzahl. |
| Flood cleanup | Nur Anzeige; **On** | Durch Floods erzeugte Query-Fenster automatisch schließen. |

#### CTCP

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mode / Paused | Nur Anzeige; **Strict** | Aktueller CTCP-Modus. |
| Senders | Nur Anzeige; **4/1s** | CTCP-Grenzwert für neue Absender. |
| Per sender | Nur Anzeige; **3/10s** | CTCP-Grenzwert je Absender. |
| Mass block | Nur Anzeige; **60s** | Dauer der CTCP-Massensperre. |
| PING/VER | Nur Anzeige; **On** | Sichere Diagnoseanfragen innerhalb der Guard-Grenzen zulassen. |

#### NETWORK LOCKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| PM | Nur Anzeige | Aktuelle Übersicht der PM-Sperren. |
| CTCP | Nur Anzeige | Aktuelle Übersicht der CTCP-Sperren. |
| < Back | Aktion | Zu Msg Guard zurückkehren. |

<a name="menu-guard-unlock"></a>

### Unlock

- **Pfad:** Menu → Msg Guard → Unlock

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Sperren bestehen lassen. |
| Clear all blocks | Aktion | Alle Guard-Zähler und Sperren zurücksetzen. |

<a name="menu-guard-purge"></a>

### Purge PMs

- **Pfad:** Menu → Msg Guard → Purge PMs

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | PMs offen lassen. |
| Close all PMs | Aktion | Alle offenen PM-Gespräche schließen. |

<a name="menu-away-options"></a>

### Away

- **Pfad:** Menu → Away

#### AUTOMATIC

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Auto Away | On / Off; **Off** | Nach der Leerlaufzeit als abwesend markieren. Eine Kanalnachricht oder /me beendet das automatische Away. |
| Idle time | 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480 min; **60 min** | Zeit ohne Aktivität vor Auto Away. Ein vorhandener positiver benutzerdefinierter Wert kann ebenfalls angeboten werden. |
| Away reason | Texteditor (siehe Away-Texteditor); **Away (leerer benutzerdefinierter Text)** | Den an IRC gesendeten Abwesenheitsgrund einstellen. Der [Away-Texteditor](#menu-away-edit) bietet Save, Use default und Cancel. Einfachen einzeiligen Text mit höchstens 220 UTF-8-Bytes verwenden. |

#### NOTIFICATIONS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Auto NOTICE | On / Off; **On** | Bei Abwesenheit automatisch eine private NOTICE an Personen senden, die dich erwähnen. Ratenbegrenzungen reduzieren Spam. |
| Reply to PM | On / Off; **Off** | Bei Abwesenheit auch automatisch auf Privatnachrichten antworten, abhängig von Auto NOTICE und Flood-Schutz. |
| NOTICE text | Texteditor (siehe Away-Texteditor); **I'm currently away. (leerer benutzerdefinierter Text)** | Text der automatischen Abwesenheitsantwort wählen. Den [Away-Texteditor](#menu-away-edit) verwenden. Dasselbe Limit von einer Zeile und 220 Bytes gilt. |
| Include reason | On / Off; **Off** | Den Abwesenheitsgrund bei Bedarf an automatische Notices anhängen. Dadurch kann er anderen Personen mitgeteilt werden. |

#### REPORT

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Unread PMs | On / Off; **On** | Ungelesene Privatnachrichten in den Bericht bei deiner Rückkehr aufnehmen. |
| Message text | On / Off; **On** | Nachrichtentext statt nur Zusammenfassungen für den Away-Bericht behalten. |

<a name="menu-cycle-options"></a>

### Auto cycle

- **Pfad:** Menu → Auto cycle

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Rejoin on kick | On / Off; **Off** | Nach einem Kick versuchen, den Kanal erneut zu betreten, mit Schutz vor wiederholten Versuchen. IRC-Sperren und Berechtigungen können dies verhindern. |
| Alone, no op | On / Off; **Off** | Versuchen, einen Kanal zu verlassen und erneut zu betreten, wenn du einziges Mitglied ohne Operatorstatus bist. Geschützte Einladungs- oder Schlüsselkanäle werden übersprungen. Operatorstatus ist nicht garantiert. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s; **5 s** | Wartezeit vor automatischem Cycle oder Wiedereintritt. Weitere Sicherheitsprüfungen können den Vorgang verzögern oder abbrechen. |

<a name="menu-logs"></a>

### Logs

- **Pfad:** Menu → Logs

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Logging | On / Off; **Off** | Eigene lokale Textprotokolle von MATRIX aktivieren. Bei Error Speicher und Berechtigungen prüfen. |

#### RECORD

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Channels | On / Off; **On** | Kanalgespräche protokollieren. |
| Private messages | On / Off; **On** | Gewöhnliche Privatgespräche protokollieren. MATRIX überspringt bekannte IRC-Dienstziele und erkannte Authentifizierungsbefehlspräfixe. Keine vertraulichen Texte teilen, da die Filterung keine Geheimhaltung garantiert. |
| Channel events | On / Off; **On** | Kanalereignisse protokollieren. |
| Network status | On / Off; **On** | Statusnachrichten protokollieren. |

#### PRIVACY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Hidden channels | On / Off; **Off** | Mit Hide maskierte Kanäle einschließen. Der Privacy-Modus selbst pausiert die Protokollierung nicht. |

#### STORAGE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Rotation](#menu-rotation) | Öffnet Untermenü | Festlegen, wie Dateien nach Datum aufgeteilt werden. |
| [Retention](#menu-retention) | Öffnet Untermenü | Festlegen, wie lange MATRIX Protokolle aufbewahrt. |
| [Log details](#menu-details) | Öffnet Untermenü | Aktuelle Protokoll- und Speicherinformationen anzeigen. |

<a name="menu-rotation"></a>

### Rotation

- **Pfad:** Menu → Logs → Rotation

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Daily | Select; **Default** | Dateien nach Tagen trennen. |
| Monthly | Aktion | Dateien nach Monaten trennen. |
| Single | Aktion | Pro Ziel ein fortlaufendes Protokoll verwenden. |

<a name="menu-retention"></a>

### Retention

- **Pfad:** Menu → Logs → Retention

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Forever | Select; **Default** | Alte Protokolle nicht automatisch löschen. |
| [7 days](#menu-keep-7) | Öffnet Untermenü | Protokolle so viele Tage behalten; kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [30 days](#menu-keep-30) | Öffnet Untermenü | Protokolle so viele Tage behalten; kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [90 days](#menu-keep-90) | Öffnet Untermenü | Protokolle so viele Tage behalten; kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [180 days](#menu-keep-180) | Öffnet Untermenü | Protokolle so viele Tage behalten; kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [365 days](#menu-keep-365) | Öffnet Untermenü | Protokolle so viele Tage behalten; kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |

<a name="menu-keep-7"></a>

### 7 days

- **Pfad:** Menu → Logs → Retention → 7 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 7 Tagen anwenden; ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-30"></a>

### 30 days

- **Pfad:** Menu → Logs → Retention → 30 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 30 Tagen anwenden; ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-90"></a>

### 90 days

- **Pfad:** Menu → Logs → Retention → 90 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 90 Tagen anwenden; ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-180"></a>

### 180 days

- **Pfad:** Menu → Logs → Retention → 180 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 180 Tagen anwenden; ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-365"></a>

### 365 days

- **Pfad:** Menu → Logs → Retention → 365 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 365 Tagen anwenden; ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-details"></a>

### Log details

- **Pfad:** Menu → Logs → Log details

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Logging | Nur Anzeige | Aktueller Zustand: On, Off oder Error. |
| Networks | Nur Anzeige | Anzahl protokollierter Netzwerke. |
| Channels | Nur Anzeige | Anzahl protokollierter Kanäle. |
| PM | Nur Anzeige | Anzahl protokollierter Privatgespräche. |
| Today (session) | Nur Anzeige | Heute in dieser Sitzung geschriebene Bytes. |
| Total | Nur Anzeige | Erfasster gesamter Protokollspeicher. |
| Rotation | Nur Anzeige | Aktuelle Dateirotation. |
| Keep | Nur Anzeige | Aktuelle Aufbewahrungsdauer. |
| Errors | Nur Anzeige | Anzahl der Protokollierungsfehler. |
| Skipped | Nur Anzeige | Beim Scan übersprungene Einträge oder Dateien. |
| Refresh | Aktion | Ausstehende Protokollschreibvorgänge ausführen und Speicher erneut erfassen. Große Verzeichnisse können Zeit benötigen. |

<a name="menu-screen-settings"></a>

### GNU Screen

- **Pfad:** Menu → GNU Screen

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Nicklist | Screen / Off; **Screen** | Rechte Nickliste von GNU Screen anzeigen oder ausblenden. Diese Zeile entfällt, wenn die separate FIFO-Nickliste aktiv ist. |
| Transitions | On / Off; **On** | Fensterübergänge innerhalb von GNU Screen erlauben, sofern die allgemeinen Übergangseinstellungen dies zulassen. |
| Typing FX | On / Off; **On** | Tippeffekte innerhalb von GNU Screen zulassen, sofern globale Tippeffekte und Animationen aktiviert sind. |

<a name="menu-profile-new"></a>

### Save As

- **Pfad:** Menu → Save As

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Type profile name | 1–16 Zeichen: a–z, 0–9, _ oder -; erstes Zeichen alphanumerisch | Eindeutigen Namen eingeben. Eingabe wird in Kleinbuchstaben umgewandelt. |
| Save | Aktion | Aktuelle Einstellungen unter diesem Namen speichern. |
| Cancel | Aktion | Editor ohne Speichern verlassen. |

<a name="menu-profile-load"></a>

### Load Matrix

- **Pfad:** Menu → Load Matrix

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Saved profile name | Aktion | Ausgewähltes gespeichertes Profil wiederherstellen. Das aktive Profil ist mit * markiert. Beim Start wird das zuletzt ausgewählte Profil geladen. |
| No profiles yet | Nur Anzeige | Wird bei leerer Liste angezeigt. |

<a name="menu-profiles"></a>

### Manage profiles

- **Pfad:** Menu → Manage profiles

#### ACTIVE PROFILE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Active profile name | Nur Anzeige | Zeigt das aktive Profil oder den Werkszustand bzw. nicht zugeordneten Zustand. |
| [Rename profile](#menu-profile-rename) | Öffnet Untermenü | Ein benanntes Profil zum Umbenennen auswählen. |
| [Delete profile](#menu-profile-delete) | Öffnet Untermenü | Ein benanntes Profil zum Löschen auswählen. |
| [Import colours](#menu-profile-legacy) | Öffnet Untermenü | Erscheint nur, wenn ältere gespeicherte Themen verfügbar sind. Farben importieren, ohne andere Einstellungen zu ersetzen. |
| [Factory reset](#menu-profile-reset) | Öffnet Untermenü | default auf anfängliche MATRIX-Einstellungen zurücksetzen. Andere Profile bleiben gespeichert. |

<a name="menu-profile-rename"></a>

### Rename profile

- **Pfad:** Menu → Manage profiles → Rename profile

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| default (locked) | Nur Anzeige | default kann nicht umbenannt werden. |
| [Saved profile name](#menu-profile-rename-edit) | Öffnet Untermenü | Ein anderes Profil als default wählen. |

<a name="menu-profile-rename-edit"></a>

### Rename profile — editor

- **Pfad:** Menu → Manage profiles → Rename profile → Saved profile name

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Profile name | Gleiche Namensregeln wie bei Save As | Neuen Namen eingeben. |
| Rename | Aktion | Ausgewähltes Profil umbenennen. |
| Cancel | Aktion | Ursprünglichen Namen beibehalten. |

<a name="menu-profile-delete"></a>

### Delete profile

- **Pfad:** Menu → Manage profiles → Delete profile

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| default (locked) | Nur Anzeige | default kann nicht gelöscht werden. |
| [Saved profile name](#menu-profile-delete-confirm) | Öffnet Untermenü | Zu löschendes Profil auswählen. |

<a name="menu-profile-delete-confirm"></a>

### Delete profile?

- **Pfad:** Menu → Manage profiles → Delete profile → Saved profile name

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Profil behalten. |
| Yes, delete | Aktion | Ausgewähltes Profil dauerhaft löschen. Falls aktiv, default laden oder erstellen; war es für den Start ausgewählt, nächstes Mal mit default starten. |

<a name="menu-profile-legacy"></a>

### Import colours

- **Pfad:** Menu → Manage profiles → Import colours

#### OLD THEMES

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Saved theme name](#menu-profile-legacy-apply) | Öffnet Untermenü | Ein altes Thema auswählen. |
| No saved colours | Nur Anzeige | Wird angezeigt, wenn keine verfügbar sind. |

<a name="menu-profile-legacy-apply"></a>

### Import colours — confirmation

- **Pfad:** Menu → Manage profiles → Import colours → Saved theme name

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Farben unverändert lassen. |
| Apply colours | Aktion | Nur Farbeinstellungen des älteren Themas anwenden. Mit Save Matrix im vollständigen Profil behalten. |

<a name="menu-profile-reset"></a>

### Factory reset

- **Pfad:** Menu → Manage profiles → Factory reset

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Aktuelle Einstellungen unverändert lassen. |
| Reset default | Aktion | default auf Werkseinstellungen zurücksetzen und Auto Save ausschalten. Andere gespeicherte Profile bleiben erhalten. |

<a name="menu-channel-manage"></a>

### Channel Management ([i])

- **Pfad:** Channel Management ([i])

#### CHANNEL

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Information](#menu-cm-info) | Öffnet Untermenü | Kanaldetails und Topic anzeigen. |
| [Modes](#menu-cm-modes) | Öffnet Untermenü | Unterstützte Kanalmodi anzeigen oder ändern. |
| [Edit topic](#menu-cm-topic) | Öffnet Untermenü | Kanal-Topic bearbeiten, sofern erlaubt. Andernfalls erscheint Locked. |

#### ACCESS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Ban list](#menu-cm-b) | Öffnet Untermenü | +b-Masken anzeigen oder verwalten. |
| [Exceptions +e](#menu-cm-e) | Öffnet Untermenü | Ban-Ausnahmen anzeigen oder verwalten, sofern unterstützt. |
| [Invite except. +I](#menu-cm-i) | Öffnet Untermenü | Einladungsausnahmen anzeigen oder verwalten, sofern unterstützt. |

#### PEOPLE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Operators](#menu-cm-ops) | Öffnet Untermenü | Operatoren und Benutzer mit Voice anzeigen; auf einen Nick klicken, um dessen Aktionen zu öffnen. |
| [Statistics](#menu-cm-stats) | Öffnet Untermenü | Kanalaktivität der lokalen Sitzung anzeigen. |

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| View only | Nur Anzeige | Wird angezeigt, wenn du keine Berechtigung zum Bearbeiten von Topic oder Modi hast. |

<a name="menu-cm-info"></a>

### Channel information

- **Pfad:** Channel Management ([i]) → Information

#### CHANNEL

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Network / channel | Nur Anzeige | Identität des ausgewählten Kanals. |
| Access | Nur Anzeige | Deine Rolle: Operator oder Member. |
| Users | Nur Anzeige | Anzahl der Benutzer. |
| Operators | Nur Anzeige | Anzahl der Operatoren. |
| Voiced | Nur Anzeige | Anzahl der Benutzer mit Voice. |
| Modes | Nur Anzeige | Aktuelle Kanalmodi. |
| Key | Nur Anzeige | Bei gesetztem Wert als ****** maskiert, sonst Off. |
| Limit | Nur Anzeige | Aktuelles Benutzerlimit oder Off. |

#### TOPIC

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Topic text | Nur Anzeige | Aktuelles Topic oder (empty). |
| Set by | Nur Anzeige | Topic-Setzer, falls bekannt. |
| [Edit topic](#menu-cm-topic) | Öffnet Untermenü | Topic-Editor öffnen, wenn du es ändern darfst. |

<a name="menu-cm-topic"></a>

### Edit topic

- **Pfad:** Channel Management ([i]) → Information → Edit topic
- **Pfad:** Channel Management ([i]) → Edit topic

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| TYPE HERE | Klartext; **Aktuelles Topic** | Aktuelles Topic bearbeiten. Mit Clear bewusst entfernen. Bei Änderung des Topics wird vorhandene IRC-Formatierung entfernt. Es gelten TOPICLEN und Zeilenlängenlimits des Servers. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Änderung validieren und genauen Kanal sowie geplante Aktion anzeigen. Enter öffnet ebenfalls Review. |
| [ Clear ] | Aktion | Editor leeren (Ctrl+U). |
| [ Cancel ] | Aktion | Bearbeitung abbrechen (Ctrl+G). |

<a name="menu-cm-review"></a>

### Review channel changes

- **Pfad:** Channel Management ([i]) → Information → Edit topic → [ Review ]
- **Pfad:** Channel Management ([i]) → Modes → [ Review ]
- **Pfad:** Channel Management ([i]) → Modes → Set key → [ Review ]
- **Pfad:** Channel Management ([i]) → Modes → Remove key → [ Review ]
- **Pfad:** Channel Management ([i]) → Modes → Set limit → [ Review ]
- **Pfad:** Channel Management ([i]) → Modes → Remove limit → Review (opens directly)
- **Pfad:** Channel Management ([i]) → Edit topic → [ Review ]
- **Pfad:** Channel Management ([i]) → Ban list → Add ban → [ Review ]
- **Pfad:** Channel Management ([i]) → Ban list → Mask → Remove ban → Review
- **Pfad:** Channel Management ([i]) → Exceptions +e → Add exception → [ Review ]
- **Pfad:** Channel Management ([i]) → Exceptions +e → Mask → Remove exception → Review
- **Pfad:** Channel Management ([i]) → Invite except. +I → Add exception → [ Review ]
- **Pfad:** Channel Management ([i]) → Invite except. +I → Mask → Remove exception → Review

#### TARGET

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Network / channel | Nur Anzeige | Prüfen, ob die geplante Operation den vorgesehenen Kanal betrifft. |

#### CURRENT (topic edits only)

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Aktuelles Topic | Nur Anzeige | Vorhandenes Topic und Formatierungswarnung, falls zutreffend. |

#### PROPOSED CHANGE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Action and detail | Nur Anzeige | Zeigt vorgesehenes Topic, Moduszeichenfolge, Maske, Limit oder verborgenen Schlüssel. |
| [ Cancel ] | Aktion | Zurückkehren, ohne die Änderung zu senden. |
| [ Confirm ] | Aktion | Erst senden, nachdem die letzte Review-Seite und vorherige Seiten angesehen wurden. Bei fehlgeschlagener Validierung nicht verfügbar. Antwort des IRC-Servers abwarten. |

<a name="menu-cm-modes"></a>

### Channel modes

- **Pfad:** Channel Management ([i]) → Modes

#### CHANNEL MODES

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Confirm changes | On / Off; **On** | On merkt gewöhnliche Flag-Änderungen mit * für Review vor. Off sendet unterstützte Flag-Umschaltungen direkt beim Klick. Deaktiviert, solange eine vorgemerkte Änderung besteht. Schlüssel-, Limit-, Topic- und Zugriffslistenänderungen erfordern weiterhin Review. |
| +i Invite only | On / Off | Zum Betreten eine Einladung oder passende Einladungsausnahme verlangen. |
| +m Moderated | On / Off | Nur sprechberechtigte Benutzer (meist Ops und Benutzer mit Voice) dürfen schreiben. |
| +n No external | On / Off | Personen außerhalb des Kanals am Senden von Nachrichten dorthin hindern. |
| +p Private | On / Off | Öffentliche Sichtbarkeit des Kanals gemäß Serverregeln begrenzen. MATRIX behandelt +p und +s als gegenseitig ausschließend. |
| +s Secret | On / Off | Kanal nach Serverregeln aus gewöhnlichen öffentlichen Listen ausblenden. MATRIX entfernt bei Bedarf +p. |
| +t Topic lock | On / Off | Topic-Bearbeitung auf Kanaloperatoren beschränken. |

#### PENDING (when staged changes exist)

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Pending mode string | Nur Anzeige | Zeigt, was gesendet wird, z. B. +im oder -p+s. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Geplante Moduszeichenfolge und Ziel vor dem Anwenden prüfen. |
| [ Reset ] | Aktion | Ausstehende Änderungen verwerfen und ursprünglichen Moduszustand aktualisieren. |

#### ACCESS (when no staged changes exist)

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Channel key | Nur Anzeige | Zeigt maskierten Schlüssel oder Off. |
| [Set key](#menu-cm-key) | Öffnet Untermenü | Neuen Kanalschlüssel setzen, wenn +k fehlt. |
| [Remove key](#menu-cm-remove-key) | Öffnet Untermenü | Vorhandenen Schlüssel entfernen; öffnet bei bekanntem Schlüssel direkt Review, sonst den Editor Current key. |
| User limit | Nur Anzeige | Zeigt Limit oder Off. |
| [Set limit](#menu-cm-limit) | Öffnet Untermenü | Positives Benutzerlimit für den Kanal festlegen. |
| [Remove limit](#menu-cm-unlimit) | Öffnet Untermenü | +l entfernen, wenn gesetzt; öffnet direkt Review. |

<a name="menu-cm-key"></a>

### New key

- **Pfad:** Channel Management ([i]) → Modes → Set key

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| TYPE HERE | Klartext; **Leer** | Schlüssel eingeben. Leerzeichen, Kommas, Doppelpunkte und ein einzelnes * sind ungültig. KEYLEN und IRC-Längenlimits gelten. Er wird am Bildschirm maskiert. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Änderung validieren und genauen Kanal sowie geplante Aktion anzeigen. Enter öffnet ebenfalls Review. |
| [ Clear ] | Aktion | Editor leeren (Ctrl+U). |
| [ Cancel ] | Aktion | Bearbeitung abbrechen (Ctrl+G). |

<a name="menu-cm-remove-key"></a>

### Current key / Review

- **Pfad:** Channel Management ([i]) → Modes → Remove key

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| TYPE HERE | Klartext; **Aktueller Schlüssel, falls bekannt** | Aktuellen Schlüssel entfernen; falls bekannt, kann MATRIX direkt mit dem bereits angegebenen Schlüssel zu Review wechseln. Der Schlüssel bleibt maskiert. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Änderung validieren und genauen Kanal sowie geplante Aktion anzeigen. Enter öffnet ebenfalls Review. |
| [ Clear ] | Aktion | Editor leeren (Ctrl+U). |
| [ Cancel ] | Aktion | Bearbeitung abbrechen (Ctrl+G). |

<a name="menu-cm-limit"></a>

### User limit

- **Pfad:** Channel Management ([i]) → Modes → Set limit

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| TYPE HERE | Ganzzahl 1–2147483647; **Aktuelles Limit oder leer** | Maximale erlaubte Mitgliederzahl eingeben. Der Server kann ein kleineres Limit erzwingen. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Änderung validieren und genauen Kanal sowie geplante Aktion anzeigen. Enter öffnet ebenfalls Review. |
| [ Clear ] | Aktion | Editor leeren (Ctrl+U). |
| [ Cancel ] | Aktion | Bearbeitung abbrechen (Ctrl+G). |

<a name="menu-cm-unlimit"></a>

### Remove limit — Review

- **Pfad:** Channel Management ([i]) → Modes → Remove limit

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Review (opens directly)](#menu-cm-review) | Öffnet Untermenü | Entfernung des bestehenden Benutzerlimits (-l) prüfen. |

<a name="menu-cm-b"></a>

### Ban list

- **Pfad:** Channel Management ([i]) → Ban list

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Loading... | Nur Anzeige | Wird beim Abrufen der Serverliste angezeigt. |
| Refresh | Aktion | Aktuelle Liste vom Server abrufen. |
| [Add ban](#menu-cm-add-b) | Öffnet Untermenü | Maskeneditor öffnen (nur Operatoren, Liste muss bereit sein). |

#### MASKS +b

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| No entries | Nur Anzeige | Wird angezeigt, wenn die aktuelle Liste leer ist. |
| [Mask](#menu-cm-entry-b) | Öffnet Untermenü | Auf eine vorhandene Maske klicken, um Setzer und Zeitpunkt anzuzeigen. |

<a name="menu-cm-add-b"></a>

### Add ban

- **Pfad:** Channel Management ([i]) → Ban list → Add ban

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Leer** | Maske passend zu nick!user@host eingeben, z. B. SomeNick!*@*. Die Liste muss aktuell sein; doppelte Masken werden abgelehnt. Bei weitreichenden Wildcards beachten, wer betroffen ist. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Änderung validieren und genauen Kanal sowie geplante Aktion anzeigen. Enter öffnet ebenfalls Review. |
| [ Clear ] | Aktion | Editor leeren (Ctrl+U). |
| [ Cancel ] | Aktion | Bearbeitung abbrechen (Ctrl+G). |

<a name="menu-cm-entry-b"></a>

### Selected ban

- **Pfad:** Channel Management ([i]) → Ban list → Mask

#### MASK +b

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mask | Nur Anzeige | Ausgewählte Servermaske. |

#### SET BY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Setter | Nur Anzeige | Wer die Maske hinzugefügt hat, falls bekannt. |
| Date and time | Nur Anzeige | Wann sie hinzugefügt wurde, falls vom Server angegeben. |
| [Remove ban](#menu-cm-remove-b) | Öffnet Untermenü | Zum Entfernen dieser Maske direkt Review öffnen; für Operatoren verfügbar, wenn der Eintrag noch aktuell ist. |

<a name="menu-cm-remove-b"></a>

### Remove ban — Review

- **Pfad:** Channel Management ([i]) → Ban list → Mask → Remove ban

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Review](#menu-cm-review) | Öffnet Untermenü | Entfernung der genau ausgewählten Maske prüfen. |

<a name="menu-cm-e"></a>

### Exceptions

- **Pfad:** Channel Management ([i]) → Exceptions +e

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Loading... | Nur Anzeige | Wird beim Abrufen der Serverliste angezeigt. |
| Refresh | Aktion | Aktuelle Liste vom Server abrufen. |
| [Add exception](#menu-cm-add-e) | Öffnet Untermenü | Maskeneditor öffnen (nur Operatoren, Liste muss bereit sein). |

#### MASKS +e

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| No entries | Nur Anzeige | Wird angezeigt, wenn die aktuelle Liste leer ist. |
| [Mask](#menu-cm-entry-e) | Öffnet Untermenü | Auf eine vorhandene Maske klicken, um Setzer und Zeitpunkt anzuzeigen. |

<a name="menu-cm-add-e"></a>

### Add ban exception

- **Pfad:** Channel Management ([i]) → Exceptions +e → Add exception

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Leer** | Maske passend zu nick!user@host eingeben, z. B. SomeNick!*@*. Die Liste muss aktuell sein; doppelte Masken werden abgelehnt. Bei weitreichenden Wildcards beachten, wer betroffen ist. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Änderung validieren und genauen Kanal sowie geplante Aktion anzeigen. Enter öffnet ebenfalls Review. |
| [ Clear ] | Aktion | Editor leeren (Ctrl+U). |
| [ Cancel ] | Aktion | Bearbeitung abbrechen (Ctrl+G). |

<a name="menu-cm-entry-e"></a>

### Selected ban exception

- **Pfad:** Channel Management ([i]) → Exceptions +e → Mask

#### MASK +e

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mask | Nur Anzeige | Ausgewählte Servermaske. |

#### SET BY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Setter | Nur Anzeige | Wer die Maske hinzugefügt hat, falls bekannt. |
| Date and time | Nur Anzeige | Wann sie hinzugefügt wurde, falls vom Server angegeben. |
| [Remove exception](#menu-cm-remove-e) | Öffnet Untermenü | Zum Entfernen dieser Maske direkt Review öffnen; für Operatoren verfügbar, wenn der Eintrag noch aktuell ist. |

<a name="menu-cm-remove-e"></a>

### Remove ban exception — Review

- **Pfad:** Channel Management ([i]) → Exceptions +e → Mask → Remove exception

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Review](#menu-cm-review) | Öffnet Untermenü | Entfernung der genau ausgewählten Maske prüfen. |

<a name="menu-cm-i"></a>

### Invite exceptions

- **Pfad:** Channel Management ([i]) → Invite except. +I

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Loading... | Nur Anzeige | Wird beim Abrufen der Serverliste angezeigt. |
| Refresh | Aktion | Aktuelle Liste vom Server abrufen. |
| [Add exception](#menu-cm-add-i) | Öffnet Untermenü | Maskeneditor öffnen (nur Operatoren, Liste muss bereit sein). |

#### MASKS +I

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| No entries | Nur Anzeige | Wird angezeigt, wenn die aktuelle Liste leer ist. |
| [Mask](#menu-cm-entry-i) | Öffnet Untermenü | Auf eine vorhandene Maske klicken, um Setzer und Zeitpunkt anzuzeigen. |

<a name="menu-cm-add-i"></a>

### Add invite exception

- **Pfad:** Channel Management ([i]) → Invite except. +I → Add exception

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Leer** | Maske passend zu nick!user@host eingeben, z. B. SomeNick!*@*. Die Liste muss aktuell sein; doppelte Masken werden abgelehnt. Bei weitreichenden Wildcards beachten, wer betroffen ist. |
| [\[ Review \]](#menu-cm-review) | Öffnet Untermenü | Änderung validieren und genauen Kanal sowie geplante Aktion anzeigen. Enter öffnet ebenfalls Review. |
| [ Clear ] | Aktion | Editor leeren (Ctrl+U). |
| [ Cancel ] | Aktion | Bearbeitung abbrechen (Ctrl+G). |

<a name="menu-cm-entry-i"></a>

### Selected invite exception

- **Pfad:** Channel Management ([i]) → Invite except. +I → Mask

#### MASK +I

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mask | Nur Anzeige | Ausgewählte Servermaske. |

#### SET BY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Setter | Nur Anzeige | Wer die Maske hinzugefügt hat, falls bekannt. |
| Date and time | Nur Anzeige | Wann sie hinzugefügt wurde, falls vom Server angegeben. |
| [Remove exception](#menu-cm-remove-i) | Öffnet Untermenü | Zum Entfernen dieser Maske direkt Review öffnen; für Operatoren verfügbar, wenn der Eintrag noch aktuell ist. |

<a name="menu-cm-remove-i"></a>

### Remove invite exception — Review

- **Pfad:** Channel Management ([i]) → Invite except. +I → Mask → Remove exception

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Review](#menu-cm-review) | Öffnet Untermenü | Entfernung der genau ausgewählten Maske prüfen. |

<a name="menu-cm-ops"></a>

### Operators and voiced users

- **Pfad:** Channel Management ([i]) → Operators

#### OPERATORS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [@nickname](#menu-nick-menu) | Öffnet Untermenü | Aktuellen Operator auswählen, um dessen Nickmenü zu öffnen. |

#### VOICED

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [+nickname](#menu-nick-menu) | Öffnet Untermenü | Mitglied mit Voice auswählen, um dessen Nickmenü zu öffnen. |

<a name="menu-nick-menu"></a>

### Nickname context menu

- **Pfad:** Channel Management ([i]) → Operators → @nickname
- **Pfad:** Channel Management ([i]) → Operators → +nickname
- **Pfad:** Nickname context menu

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Query | Aktion | Privatgespräch mit dem ausgewählten Nick öffnen. |
| WHOIS | Aktion | Benutzerinformationen anfordern; Ausgabe folgt Menu → Nicknames → WHOIS. |
| Ping | Aktion | CTCP-PING-Anfrage zur Messung der Antwortzeit senden. |
| Version | Aktion | IRC-Clientversion des Benutzers anfordern. |
| [Nick colour >](#menu-nick-colour) | Öffnet Untermenü | Eine Farbe nur für diesen Nick auf dieser Verbindung vergeben oder entfernen. |
| Copy nick | Aktion | Kopieren des Nicks in die Terminalzwischenablage anfordern. Das Terminal kann OSC-52-Schreibvorgänge ablehnen; Auswahl mit Shift ist eine Alternative. |
| [Ignore >](#menu-ignore) | Öffnet Untermenü | Zu ignorierende Nachrichtenarten für diesen Nick auf dieser Verbindung wählen. |
| [Kick...](#menu-kick) | Öffnet Untermenü | Nick nach Bestätigung aus dem Kanal entfernen; erfordert Operatorrechte. |
| [Op... / Deop...](#menu-nick-op) | Öffnet Untermenü | Operatorstatus des ausgewählten Mitglieds vergeben oder entfernen. Die sichtbare Option hängt vom aktuellen Rang ab. |
| [Voice... / Devoice...](#menu-nick-voice) | Öffnet Untermenü | Voice für das ausgewählte Mitglied vergeben oder entfernen. |
| Close | Aktion | Nickmenü schließen. Auch [x] im Titel schließt es. |

<a name="menu-nick-colour"></a>

### Individual nick colour

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Nick colour >
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Nick colour >
- **Pfad:** Nickname context menu → Nick colour >

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green; **Auto** | Auto entfernt die individuelle Einstellung. Style folgt dem Thema; eine benannte oder nummerierte Farbe setzt diesen Nick individuell. Das Menü bleibt während der Vorschau geöffnet. Der Titel [List] kennzeichnet reine Listenfarbe. Eine Farbauswahl reaktiviert diesen Nick nach einem Stilwechsel. |

<a name="menu-ignore"></a>

### Ignore >

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore >
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore >
- **Pfad:** Nickname context menu → Ignore >

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Back | Aktion | Zum Nickmenü zurückkehren. |
| On network | Nur Anzeige | Genaue Verbindung, für die der Filter gilt. |
| [Private messages](#menu-ig-msgs) | Öffnet Untermenü | Ignorieren dieser Nachrichtenart umschalten. [x] bedeutet derzeit ignoriert. |
| [Channel text](#menu-ig-public) | Öffnet Untermenü | Ignorieren dieser Nachrichtenart umschalten. [x] bedeutet derzeit ignoriert. |
| [Notices](#menu-ig-notices) | Öffnet Untermenü | Ignorieren dieser Nachrichtenart umschalten. [x] bedeutet derzeit ignoriert. |
| [CTCP](#menu-ig-ctcps) | Öffnet Untermenü | Ignorieren dieser Nachrichtenart umschalten. [x] bedeutet derzeit ignoriert. |
| [Actions (/me)](#menu-ig-actions) | Öffnet Untermenü | Ignorieren dieser Nachrichtenart umschalten. [x] bedeutet derzeit ignoriert. |
| [Ignore all...](#menu-ig-all) | Öffnet Untermenü | Alle verfügbaren Nachrichtenebenen für diesen Nick ignorieren. |
| [Clear filters...](#menu-ig-clear) | Öffnet Untermenü | Alle Filter aus der passenden einfachen Regel entfernen, sofern vorhanden. |

<a name="menu-ig-msgs"></a>

### Ignore — Private messages

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore > → Private messages
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore > → Private messages
- **Pfad:** Nickname context menu → Ignore > → Private messages

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-public"></a>

### Ignore — Channel text

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore > → Channel text
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore > → Channel text
- **Pfad:** Nickname context menu → Ignore > → Channel text

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-notices"></a>

### Ignore — Notices

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore > → Notices
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore > → Notices
- **Pfad:** Nickname context menu → Ignore > → Notices

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-ctcps"></a>

### Ignore — CTCP

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore > → CTCP
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore > → CTCP
- **Pfad:** Nickname context menu → Ignore > → CTCP

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-actions"></a>

### Ignore — Actions

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore > → Actions (/me)
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore > → Actions (/me)
- **Pfad:** Nickname context menu → Ignore > → Actions (/me)

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-all"></a>

### Ignore — Ignore all

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore > → Ignore all...
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore > → Ignore all...
- **Pfad:** Nickname context menu → Ignore > → Ignore all...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-clear"></a>

### Ignore — Clear filters

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Ignore > → Clear filters...
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Ignore > → Clear filters...
- **Pfad:** Nickname context menu → Ignore > → Clear filters...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-kick"></a>

### Kick...

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Kick...
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Kick...
- **Pfad:** Nickname context menu → Kick...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Nichts unternehmen. |
| From channel | Nur Anzeige | Ausgewählten Kanal bestätigen. |
| Confirm kick | Aktion | Ausgewähltes aktuelles Mitglied kicken, wenn weiterhin berechtigt. |

<a name="menu-nick-op"></a>

### Op / Deop confirmation

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Op... / Deop...
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Op... / Deop...
- **Pfad:** Nickname context menu → Op... / Deop...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Back | Aktion | Zurückkehren, ohne den Rang zu ändern. |
| On channel | Nur Anzeige | Zielkanal. |
| Confirm Op | Aktion | +o für dieses Mitglied senden, sofern weiterhin erlaubt. |
| Confirm Deop | Aktion | -o für dieses Mitglied senden, sofern weiterhin erlaubt. |

<a name="menu-nick-voice"></a>

### Voice / Devoice confirmation

- **Pfad:** Channel Management ([i]) → Operators → @nickname → Voice... / Devoice...
- **Pfad:** Channel Management ([i]) → Operators → +nickname → Voice... / Devoice...
- **Pfad:** Nickname context menu → Voice... / Devoice...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Back | Aktion | Zurückkehren, ohne den Rang zu ändern. |
| On channel | Nur Anzeige | Zielkanal. |
| Confirm Voice | Aktion | +v für dieses Mitglied senden, sofern weiterhin erlaubt. |
| Confirm Devoice | Aktion | -v für dieses Mitglied senden, sofern weiterhin erlaubt. |

<a name="menu-cm-stats"></a>

### Statistics

- **Pfad:** Channel Management ([i]) → Statistics

#### LOCAL SESSION

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Since | Nur Anzeige | Zeitpunkt des Beginns der lokalen Statistik. |
| Messages | Nur Anzeige | In der lokalen Sitzung gezählte Nachrichten. |
| Joins | Nur Anzeige | Lokal gezählte Joins. |
| Departures | Nur Anzeige | Lokal gezählte Abgänge. |
| Peak users | Nur Anzeige | Höchste lokale Benutzerzahl. |

#### MOST ACTIVE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Nickname and count | Nur Anzeige | Bis zu drei aktivste Sprecher nach Nachrichtenanzahl; No messages bei leerer Liste. |

<a name="menu-inbox-panel"></a>

### Inbox panel

- **Pfad:** Inbox panel

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| INBOX (count) | Nur Anzeige | Zeigt ungelesene PMs und Erwähnungen, älteste dringende Einträge zuerst. [x] schließt den Bereich. |
| UNREAD (count) | Nur Anzeige | Alternative Ansicht über /inbox all oder /matrix unread; schließt auch gewöhnliche ungelesene Kanäle ein. |
| Message preview | Aktion | Auf einen Eintrag klicken, um das Gespräch zu öffnen und den ersten ungelesenen PM anzuzeigen, falls verfügbar. Zeigt Zeit, Netzwerk, Typ, Anzahl, Fensternummer und Nick/Kanal. Verborgene Kanäle haben maskierte Namen ohne Vorschau; stummgeschaltete Kanäle werden ausgelassen. |
| Page [>] | Aktion | Nächste Seite. Mausrad oder /inbox prev und /inbox more funktionieren ebenfalls. |
| All caught up | Nur Anzeige | Keine passenden ungelesenen Gespräche. |

<a name="menu-privacy-panel"></a>

### Privacy button / Notifications

- **Pfad:** Privacy button / Notifications

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Privacy OFF / Privacy ON | Aktion | Untere Schaltfläche anklicken, um Chats zu maskieren oder wiederherzustellen. Während der Aktivierung sind Chatinhalte verborgen und normale Eingaben blockiert; Benachrichtigungssummen je Netzwerk bleiben sichtbar. Unlock setzt diese Zähler zurück. Protokollierung läuft weiter, falls aktiviert. |
| Notifications | Nur Anzeige | Neue angenommene Privatnachrichten je Netzwerk seit Beginn von Privacy. Dieser Bereich zeigt weder Nick noch Nachrichtenvorschau. |

<a name="menu-away-edit"></a>

### Away text editor (Away reason / NOTICE text)

- **Pfad:** Away text editor (Away reason / NOTICE text)

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Save | Aktion | Bearbeiteten Text speichern (Enter). |
| Use default | Aktion | Benutzerdefinierten Text löschen und eingebaute Nachricht wiederherstellen. |
| Cancel | Aktion | Vorherigen Eingabeentwurf wiederherstellen, ohne die Einstellung zu ändern. |

## Farbeinstellungen verwenden

- **Default** behält die eingebaute Farbe für die jeweilige Rolle. **Style** verwendet den Akzent des aktuellen Themas. Eine benannte Farbe ist unabhängig vom aktuellen Thema.
- **256 colours** öffnet 16 Bereiche mit je 16 indizierten Farben. Wähle einen Bereich und ein einzelnes Farbfeld. Im 16-Farben-Modus verwendet MATRIX Näherungen; die Terminalpalette kann das tatsächliche Aussehen verändern.
- Ändern oder erneutes Auswählen von Style setzt die wichtigsten individuellen Farben auf Stil- oder eingebaute Standardwerte zurück, stellt Nick colours auf Style und Nicklist colours auf Follow chat und pausiert bestehende individuelle Nickfarben. Rangfarbwerte bleiben erhalten, der Rangmodus ist aber nicht mehr ausgewählt. Speichere vor dem Ändern von Style ein Profil, um dein individuelles Aussehen zu erhalten.
- Klicke rechts auf einen Nick in der Autorenspalte oder der Screen-Nickliste, wähle **Nick colour** und dann eine Farbe. **Auto** entfernt die individuelle Einstellung für diesen Nick. Eine manuelle Änderung nach einem Style-Wechsel reaktiviert sie. Bei Nick colours Off kann eine explizite individuelle Farbe weiterhin gelten. Mixed und Follow chat unterstützen Nick-spezifische Farben; feste Listenpaletten und By rank nutzen stattdessen eigene Listenfarben.
- Das Menü **Colour settings** bietet Verknüpfungen zu denselben Einstellungen unter Appearance, Nicknames, Sidebar, Nicklist und Effects. Eine Änderung über die Verknüpfung ändert auch die ursprüngliche Einstellung. Regen- und Sternfarben wirken auf normale Kanaleffekte und Privacy-Effekte.

**Beispiel.** Wähle Violet unter Appearance → Style. Setze unter Colour settings → Events Join auf Green und Quit auf Red. Ändere unter Colour settings → Sidebar Blink colour auf Gold. Klicke rechts auf einen Freund und setze seine individuelle Nickfarbe auf Cyan. Speichere mit Save Matrix, wenn du zufrieden bist.

## Nickliste und Seitenleiste verwenden

Die rechte Nickliste benötigt GNU Screen für die integrierte Screen-Ansicht. Wähle unter GNU Screen → Nicklist Screen oder Off. Ein separater FIFO-Modus lässt sich per Befehl konfigurieren; die Zeile Screen/Off ist bei laufendem FIFO ausgeblendet. Ein zu schmales Terminal kann die Anzeige der Liste vorübergehend verhindern.

**Beispiel.** Öffne Menu → Nicklist. Setze Nick order auf Activity, Activity limit auf 20 und Activity timeout auf 5 Minuten. Bis zu 20 kürzlich aktive berechtigte Sprecher erscheinen über der vollständigen Liste (weniger bei einem niedrigen Terminal). Der individuelle Timer wird bei einer Nachricht zurückgesetzt; nach fünf Minuten ohne Nachricht verlässt das Mitglied die Activity-Gruppe, bleibt aber in der normalen Liste.

| Steuerelement | Funktion |
| --- | --- |
| Kanal- oder PM-Zeile, Linksklick | Gespräch öffnen. |
| Kanalzeile, Rechtsklick | Kanal schließen/verlassen oder Channel Management öffnen, abhängig von Sidebar → Right click. |
| PM-Zeile, Rechtsklick | PM schließen, bei aktivem Confirm close mit zweitem Klick innerhalb von 1,5 Sekunden. |
| Einen Kanal auf einen anderen ziehen | Kanalpositionen tauschen. Nur Kanäle auf derselben Verbindung und innerhalb derselben angehefteten oder nicht angehefteten Gruppe können getauscht werden. Mit /matrixundo einen gültigen letzten Tausch rückgängig machen. |
| P / p | Kanal anheften oder lösen. Sidebar → Controls → Full aktivieren, um P/M/H zu sehen. |
| M / m | Kanalbenachrichtigungen stummschalten oder wieder aktivieren. Nachrichten bleiben im Chat. Für zeitgesteuertes Stummschalten `/mute #channel 30m` oder Fensternummer verwenden. |
| H / h | Kanalname und Topic maskieren oder wiederherstellen. Du bleibst im Kanal und Chat/Nicks bleiben sichtbar; nützlich für Screenshots. Privacy zum Verbergen von Chatinhalten verwenden. |
| [-] / [+] | Netzwerk ein- oder ausklappen. Ein blinkendes + signalisiert ungelesene Erwähnungen oder PMs. |
| Netzwerk-/Statuszeile | Netzwerk auswählen oder dessen Status öffnen. |
| Mausrad im linken Bereich | Je nach Zeigerposition Gespräche navigieren, Überlauf scrollen oder Menü-/Inbox-/PM-Seiten wechseln. |
| Scroll-Steuerelemente der Nickliste | Rechten Bereich durchsuchen. |
| Doppelter Linksklick auf Autor/Nicklistenbenutzer | PM öffnen. |
| Rechtsklick auf Autor/Nicklistenbenutzer | Nick-Aktionsmenü eines aktuellen Kanalmitglieds öffnen. |
| Shift beim Auswählen/Einfügen | Gewöhnliche Terminalauswahl und Einfügen verwenden, sofern unterstützt. |

MATRIX 5.3.2 lässt GNU Screen das Mouse-Reporting verwalten. Nach dem Trennen mit Ctrl+A, D sollte Einfügen per Rechtsklick am Shell-Prompt wieder verfügbar sein. Mit `screen -r` erneut verbinden. Falls du die MATRIX-Mausunterstützung deaktiviert hattest, nutze `/matrixmouse on` in Irssi.

## Mit Channel Management arbeiten

Öffne einen Kanal, dem du beigetreten bist, und klicke auf **[i]** neben Menu oder gib `/matrix channel` ein. Mitglieder können Informationen und unterstützte Zugriffslisten lesen. Modi, Schlüssel, Limits und Masken zu verwalten erfordert Operatorrechte. Mitglieder dürfen das Topic ändern, wenn +t nicht gesetzt ist. Nicht unterstützte Optionen sind ausgeblendet oder als n/a markiert. Ein verborgener Kanal kann das Öffnen des Bereichs verhindern.

**Beispiel.** Um einen Kanal zu moderieren, wähle Modes → +m Moderated. Bei Confirm changes On ist der geplante Modus mit * markiert und unter Pending aufgeführt. Klicke auf Review, prüfe Kanal und Änderung und dann Confirm. Mit Reset verwirfst du eine nicht gesendete Änderung. Confirm changes Off sendet unterstützte Flag-Umschaltungen direkt; andere Änderungen erfordern weiterhin Review. Die Serverantwort bestimmt das tatsächliche Ergebnis.

**Beispiel.** Um einen Ban hinzuzufügen, wähle Ban list, warte auf die Liste, wähle Add ban, gib die Maske (z. B. ExampleNick!*@*) ein und klicke auf Review und Confirm. Zum Entfernen wähle die exakt vorhandene Maske und Remove ban. Bei geänderter Liste Refresh ausführen. IRC-Serverregeln und Berechtigungen gelten.

Die Statistikseite zeigt lokale Zählwerte, keine globalen oder historischen Serveranalysen. Serverbestätigungen können dauern. Wenn MATRIX State changed, Refresh list, Awaiting IRC oder Verify before retry meldet, prüfe den aktuellen Zustand vor einem weiteren Befehl.

## Nachrichten, Privatsphäre und Sicherheit

- Inbox kombiniert PMs und Erwähnungen über Netzwerke hinweg. Stummgeschaltete Kanäle werden ausgelassen und Vorschauen verborgener Kanäle maskiert. `/inbox all` schließt gewöhnliche ungelesene Kanalaktivität ein. Die Auswahl öffnet den Eintrag. Mit `/pmclear nick` oder `/pmclear all` PM-Hinweise löschen, ohne Chats zu schließen.
- Msg Guard begrenzt Floods von PMs, Notices und technischen CTCP-Anfragen. Die Statusseite dient zur Information; die Ratenlimits sind Irssi-Einstellungen und dort nicht bearbeitbar. Standards umfassen 4 neue Absender pro Sekunde, 8 Nachrichten pro Absender in 3 Sekunden, Massensperren von 60 Sekunden und 40 als Query-Grenzwert. CTCP hat unabhängige Grenzwerte. Vertrauenswürdiger/zulässiger Verkehr und gültige Antworten können Ausnahmen haben. Er schützt den lokalen Client und bannt keine Benutzer aus IRC.
- Das Nick-Menü Ignore ändert einen einfachen Filter für den exakten Nick auf der aktuellen Verbindung. Nicht zugehörige globale, kanalspezifische und komplexe Masken bleiben erhalten. Wenn eine Regel nicht sicher zugeordnet werden kann, erscheint Check /ignore. Wähle den Nachrichtentyp und bestätige. Clear filters entfernt die Ebenen der passenden einfachen Regel, nicht alle Irssi-Ignore-Regeln.
- Privacy verbirgt die Gesprächsansicht und blockiert normale Eingaben. Es löscht weder Chatverlauf noch trennt es die Verbindung oder stoppt Protokolle. Benachrichtigungszähler sind je Netzwerk anonym. Privacy ausschalten stellt die Anzeige wieder her.
- Protokollierung ist von Profilen getrennt. MATRIX schreibt private Textdateien im Irssi-Verzeichnis `matrix/logs`, normalerweise `~/.irssi/matrix/logs`. Das Deaktivieren der MATRIX-Protokolle deaktiviert nicht die native Irssi-Protokollierung. Retention kann alte MATRIX-Protokolleinträge löschen; prüfe daher die Bestätigung. Sei beim Speichern privater Gespräche vorsichtig.
- Die Editoren Away reason und NOTICE text sind lokal. Save sendet keine Chatnachricht; tatsächliche Away-Nachrichten/Notices werden nur im Rahmen des entsprechenden Away-Verhaltens gesendet. Auto NOTICE kann bei Aktivierung deinen Grund offenlegen.

## Konfiguration speichern

Mit Save As eigene Profile für verschiedene Konfigurationen erstellen, z. B. `violet` oder `minimal`. Profilnamen bestehen aus 1–16 Zeichen, beginnen mit Buchstabe oder Ziffer und verwenden Kleinbuchstaben, Ziffern, Unterstrich und Bindestrich. Save Matrix aktualisiert das aktive Profil; Auto Save hält es automatisch aktuell. Load Matrix stellt das gewählte Profil wieder her. Das eingebaute default kann weder umbenannt noch gelöscht werden. Factory reset stellt default wieder her und deaktiviert Auto Save; andere Profile bleiben erhalten. Protokolle sind global, getrennt von Profilen. Individuelle Nickfarben sind in den gespeicherten Profilen enthalten.

## Überprüfung und Geltungsbereich

Diese Referenz gilt für die angegebene Version. Sie ist eine Übersetzung der Dokumentation, die aus dem Quellcode von MATRIX 5.3.2 FINAL (einschließlich eingebettetem Perl-Code) erstellt wurde. Der Quellcode wurde ohne Änderungen gelesen. Menüs wurden mit Menükonstruktoren, Klick-Handlern, Farbwähler, Befehls-Handlern und Einstellungsdefinitionen abgeglichen. Dynamische Listen und berechtigungsabhängige Zeilen sind als solche beschrieben. Bei der Dokumentationsprüfung wurden keine Live-IRC-Verbindungen oder Terminalinteraktionen ausgeführt; terminalspezifische Darstellung und serverabhängige Ergebnisse können variieren.

SHA-256 des Quellcodes: `d6e21e43bf9d0a281f5295a0b98d505223e677068eef60372812d85e8dd924ef`.
