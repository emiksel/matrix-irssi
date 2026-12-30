# MATRIX 5.7.0 FINAL · Benutzerhandbuch

[EN](user-guide.md) · [PL](user-guide-pl.md) · [IT](user-guide-it.md) · **DE**

[Menüübersicht](menu-map-de.md) · [Befehle](commands-de.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Entwicklungsplan](roadmap-de.md) · [Skriptübersicht](source-map-de.md) · [Versionshinweise](release-5.7.0-de.md)

**[5.7.0 FINAL](release-5.7.0-de.md)** · Mit **Strg+R** nutzt du in einem Kanal oder privaten Gespräch die volle Breite von Irssi. Während du liest, Text markierst oder schreibst, kommen weiterhin Nachrichten an. **Strg+B** oder **Strg+R** bringt die MATRIX-Seitenleisten zurück.

[Kopieren und Einfügen in Red Pill](#red-pill) · [Werkseinstellungen](#factory57)

Inhalt

1. [Einführung](#ch-01)
2. [Voraussetzungen](#ch-02)
3. [Installation](#ch-03)
4. [Aktualisierung](#ch-04)
5. [Erste Sitzung](#ch-05)
6. [Oberfläche](#ch-06)
7. [Maussteuerung](#ch-07)
8. [Tastenkürzel](#ch-08)
9. [Netze und Kanäle](#ch-09)
10. [Kanalansicht [i]](#ch-10)
11. [Kanalmodi und Einstellungen](#ch-11)
12. [Zugriffslisten](#ch-12)
13. [People und Statistics](#ch-13)
14. [Nickliste](#ch-14)
15. [Private Nachrichten](#ch-15)
16. [Inbox und Benachrichtigungen](#ch-16)
17. [Hide, Park, Mute](#ch-17)
18. [Farbeinstellungen](#ch-18)
19. [Chatereignisse](#ch-19)
20. [Sichtbarkeit von Ereignissen](#ch-20)
21. [Stile und Effekte](#ch-21)
22. [Notizen und Erinnerungen](#ch-22)
23. [Privatsphäre](#ch-23)
24. [Automatisierung](#ch-24)
25. [Nachrichtenschutz](#ch-25)
26. [Protokollierung](#ch-26)
27. [Profile und Einstellungen](#ch-27)
28. [GNU Screen](#ch-28)
29. [Befehlsreferenz](#ch-29)
30. [Fehlersuche](#ch-30)
31. [Häufige Fragen](#ch-31)
32. [Änderungen](#ch-32)

[Optionsverzeichnis](#menu-home) · [Mobile Ansicht und SSH](#mobile) · [Typing Effects](#menu-typing-options) · [Divider](#menu-nicklist-divider)

<a name="ch-01"></a>

## 1. Einführung

MATRIX gruppiert die Irssi-Netze links. In der Mitte steht der Chat, rechts die optionale Nickliste. Öffne bei einer Erwähnung die Inbox, wähle den Eintrag und prüfe das Ziel neben der Eingabe.

<a name="ch-02"></a>

## 2. Voraussetzungen

Du brauchst Irssi mit Perl und ein UTF-8-Terminal mit Mausunterstützung. Die integrierte rechte Nickliste nutzt GNU Screen. Die linke Leiste funktioniert unabhängig davon. Getestet mit Debian 13, Irssi 1.4.5 und Perl 5.40.

<a name="ch-03"></a>

## 3. Installation

Führe die Shell-Befehle in einem leeren Verzeichnis aus. Prüfe die Prüfsumme vor der Installation. Lade das Skript in Irssi und prüfe die Diagnose. Aktiviere den Autostart erst nach einem erfolgreichen manuellen Start.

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

## 4. Aktualisierung

Sichere die Irssi-Konfiguration, Skripte und `~/.irssi/matrix/` privat. Ermittle mit `/script list` den alten Namen. Entlade nur diese Version mit `/script unload NAME` und entferne ihren alten Autostart-Link. Halte nur eine Kopie aktiv. Installiere die neue Version, lade das Profil und prüfe Pfeil und Erinnerung. Überschreibe bei einer Rückkehr zur alten Version das neue Profil nicht.

Sichere das gesamte Verzeichnis `~/.irssi/matrix/` einschließlich `profile-ansi16.json` und `notes-ansi16.json`, sofern vorhanden. Gespeicherte Farbmodi bleiben aktiv. Ältere Profile übernehmen fehlende Privacy-Werte aus vorhandenen Effekten. Teste ein neues Profil, bevor du dein gewohntes überschreibst.

Ältere Profile behalten ihre Farben. Fehlt Divider, gilt Follow Sidebar. Erstelle mit Save As ein neues Profil. Lass nur eine Kopie von MATRIX aktiv.

<a name="ch-05"></a>

## 5. Erste Sitzung

**Mobile Auto · Touch On** · MATRIX passt sich an schmale Terminals an, auch bei SSH auf dem Smartphone. Mit `/matrix mobile status` prüfst du Größe und Ansicht. Desktop bietet das vollständige Menü. Mobile schafft mehr Platz für den Chat, blendet die Seitenleiste aus und pausiert die Screen-Nickliste und die Animationen. [Mobile](#mobile)

**Desktop** · Verbinde dich wie gewohnt, tritt einem Testkanal bei und öffne Menu oder gib `/matrix menu` ein. Wähle Appearance → Style und speichere mit Save As. Schließe mit [x] oder `/matrix menu off`.

Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

<a name="ch-06"></a>

## 6. Oberfläche

Der Pfeil markiert das aktive Fenster. [i] gehört zum Kanal, Menu enthält die allgemeinen Einstellungen. Unten in der Leiste steht REMINDER links, Privacy rechts. Nutze Prev und Next bei wenig Platz. Verbreitere das Terminal, wenn die Leiste verschwindet.

<a name="ch-07"></a>

## 7. Maussteuerung

Linksklick wählt den Kanal. Doppel- und Dreifachklick auf den Kanal haben keine Zusatzfunktion. Rechtsklick kann Kanäle oder PMs schließen. Prüfe Sidebar → Confirm close. Ältere Manage-Profile zeigen beim Kanal einen Hinweis. Ziehe Kanäle innerhalb derselben Netz- und Anheftgruppe. Halte zur Textauswahl Shift oder nutze `/matrixmouse off`.

<a name="ch-08"></a>

## 8. Tastenkürzel

Alt+↑ und Alt+↓ wechseln Kanäle, **MATRIX** · Alt+← und Alt+→ wechseln private Chats. Fängt das Terminal die Tasten ab, nutze die vier matrixnav-Befehle. Ctrl+G beendet die Bearbeitung in Notes und stellt den Chatentwurf wieder her.

<a name="red-pill"></a>

## Kopieren und Einfügen in Red Pill

Mit **Strg+R** nutzt du in einem Kanal oder privaten Gespräch die volle Breite von Irssi. Während du liest, Text markierst oder schreibst, kommen weiterhin Nachrichten an. **Strg+B** oder **Strg+R** bringt die MATRIX-Seitenleisten zurück.

Am Desktop steht **Profiles** jetzt vor **System**. Unter Help schließt **Menu → System → Take the Red Pill** (Strg+R) das Menü ab. Bei wenig Platz steht dort **Red Pill**. GNU Screen erscheint nur in einer Screen-Sitzung. Mobile behält die bisherige Reihenfolge ohne Red Pill.

Red Pill blendet beide Seitenleisten aus und stellt Irssi-Design, Uhr, Statusleisten und Textauswahl wieder her. Rechts in der Themenleiste steht **Take the Blue Pill [Ctrl+B]**. Bei 20–39 Spalten siehst du nur das Kürzel. Unter 20 Spalten oder ohne Themenleiste entfällt der Hinweis. Das Thema auf dem Server bleibt unverändert. Beide Kürzel schalten im Desktop-Chat in beide Richtungen. Schließe vorher offene Editoren und Dialoge.

**Alt+← / Alt+→** wechselt in MATRIX zwischen privaten Gesprächen. In Red Pill durchläufst du zyklisch die verbundenen Kanäle nach Fensternummer, ohne Status und private Fenster. Falls das Terminal die Tasten abfängt, verwende `/matrixnavleft` und `/matrixnavright`. Entwürfe und Cursorpositionen bleiben beim jeweiligen Gespräch, auch bei gleichnamigen Kanälen in verschiedenen Netzen.

Markiere die Unterhaltung mit der linken Maustaste ohne Umschalt oder Alt. Lass die Statusleisten aus.

- **Windows Terminal, manuell** · Klicke bei aktiver Auswahl einmal rechts auf eine freie Stelle. Wähle gegebenenfalls Kopieren. **Umschalt + Rechtsklick** kann Zeilen mit Leerzeichen verbinden, sodass zwei Spalten entstehen.
- **Windows Terminal, automatisch** · Aktiviere unter Einstellungen → Interaktion das automatische Kopieren (`"copyOnSelect": true`). Lass die linke Taste los. Ein weiterer Rechtsklick kann bereits einfügen.
- **PuTTY und KiTTY für Windows** · Markiere und lass die Taste los. Prüfe bei Bedarf Window → Selection → Auto-copy selected text to system clipboard. Ein Rechtsklick fügt üblicherweise ein.
- **Kontrolle** · Füge drei kurze Nachrichten in einen Editor ohne Zeilenumbruch ein. Terminal und GNU Screen bestimmen die Umbrüche. MATRIX setzt umgebrochene Zeilen nicht selbst zusammen.
- **In Irssi** · Prüfe das Ziel. Üblich sind Strg+Umschalt+V in Windows Terminal und Umschalt+Einfg in PuTTY/KiTTY. Bei der mehrzeiligen Abfrage zeigt Strg+P die Vorschau, Strg+C bricht ab und Strg+K sendet.

<a name="ch-09"></a>

## 9. Netze und Kanäle

Mit [−] klappst du ein Netz ein. [+] zeigt offene Erwähnungen oder PMs. Das Aufklappen lässt sie ungelesen. Unterscheide gleichnamige Kanäle mit `/matrixfind IRCnet/#linux`.

Bei aktivem `matrix_order_autosave` wird die Reihenfolge 1,1 Sekunden nach dem letzten Verschieben oder Rückgängigmachen gespeichert. Privacy und offene Kanal- oder Notizeditoren verzögern den Vorgang. Beim Entladen oder Beenden versucht MATRIX sofort zu speichern. Bei einem erzwungenen Abbruch kann die letzte Änderung verloren gehen.

Im Desktop-Modus gruppiert MATRIX normale Kanalfenster nach Netz und ordnet private Fenster dahinter ein. Beim Betreten und Verlassen können sich die Nummern nachfolgender Netze ändern. Der Verlauf leerer Fenster bleibt erhalten. Park (`/pin`) verschiebt einen Kanal in die Gruppe der angehefteten Kanäle am Anfang seines Netzes. `/unpin` stellt die frühere Position nach Möglichkeit wieder her. Benannte, fixierte und spezielle Fenster können Nummern belegen. Prüfe dies mit `/window list`.

<a name="ch-10"></a>

## 10. Kanalansicht [i]

Wähle einen beigetretenen Kanal und oben links [i]. Hier findest du lokale Schalter, Modi, Einstellungen, Zugriffslisten, Übersicht und Ereignisfilter. Scrolle für die unteren Abschnitte. Prüfe vor dem Bestätigen Netz und Kanal.

Beginne in einem Testkanal. Prüfe Netzwerk und Kanal in der Kopfzeile. Scrolle zu Channel Overview und Event Visibility. Mit Back kehrst du zurück. Klicke auf einen Kanalnamen, um den Chat zu wechseln. Gleichnamige Kanäle in verschiedenen Netzwerken können ganz andere Räume sein.

[Menüübersicht](menu-map-de.md)

<a name="ch-11"></a>

## 11. Kanalmodi und Einstellungen

Prüfe Current, wähle eine bis drei Änderungen und lies Pending. Der Server kann weniger erlauben. Ein Wechsel zwischen +p und +s kann zwei Plätze belegen. Erneutes Anklicken nimmt eine Auswahl zurück, Reset verwirft alle. Confirm sendet MODE sofort mit den Änderungen in Pending. Edit topic, Channel key und User limit haben eigene Vorschauen. Graue Einträge zeigen Grenzen oder fehlende Rechte.

Übung ohne Befehlsversand. Wähle bei `+nt` zuerst `+i` und dann `+m`. Prüfe beide Änderungen unter Pending. Klicke erneut auf `+m`, um nur `+i` zu behalten, und dann auf Reset. Bei einer echten Änderung klicke auf Confirm und prüfe unter Current die vom Server gemeldeten Modi.

<a name="ch-12"></a>

## 12. Zugriffslisten

Bans +b zeigt Sperren, Exceptions +e deren Ausnahmen und Invites +I Ausnahmen von der Einladungspflicht. Prüfe die Maske vor dem Entfernen oder Hinzufügen. Bleibt die Antwort unvollständig, warte 12 Sekunden und nutze Refresh. Nicht unterstützte Listen zeigen n/a.

<a name="ch-13"></a>

## 13. People und Statistics

Channel Overview → Information zeigt Thema und Zähler. People trennt Kanaloperatoren, Nutzer mit Voice und vom Server bestätigte IRC-Operatoren. Rollen können sich überschneiden. Fehlende IRC@-Angaben können an den WHO-Regeln liegen. Statistics zeigt beobachtete Aktivität.

<a name="ch-14"></a>

## 14. Nickliste

Nicklist → Nick order → Activity zeigt die letzten Sprecher. Passe Activity limit und Activity timeout an. Wiederhole `/findnick ali` für weitere Treffer. Doppelklick auf einen Autor oder Screen-Nick öffnet eine PM, Rechtsklick die Aktionen.

Nicklist bündelt Anzeige, Sortierung, Breite und Rangfarben. Wähle Activity unter Nick order, um Activity limit und Activity timeout zu sehen. Needs Screen weist auf das erforderliche GNU Screen hin. FIFO wird getrennt gesteuert. Unter Nicknames findest du My nick colour, Ausrichtung und WHOIS-Ziel.

<a name="ch-15"></a>

## 15. Private Nachrichten

Öffne eine PM über ihre Zeile. Close read PMs behält ungelesene Chats. Close all PMs umfasst auch ungelesene Chats aller Netze. Prüfe die Auswahl vor der Bestätigung.

<a name="ch-16"></a>

## 16. Inbox und Benachrichtigungen

Wähle Menu → Messages → Inbox oder `/inbox`. Klicke eine Vorschau für den passenden Chat an. `/matrix next` wechselt zur nächsten Meldung. `/matrix unread` berücksichtigt gewöhnliche ungelesene Kanäle.

<a name="ch-17"></a>

## 17. Hide, Park, Mute

In [i] verdeckt Hide Namen und Thema, Park heftet den Kanal an und Mute unterdrückt Hinweise. Nachrichten kommen weiter an. Hole Fenster 24 mit `/unhide 24` zurück. `/mute 24 30m` schaltet es eine halbe Stunde stumm.

<a name="ch-18"></a>

## 18. Farbeinstellungen

**Menu → Sidebar → Channels** · Mit **Active indicator** stellst du **Active arrow** und **Selection lines** gemeinsam ein. Beide lassen sich weiterhin einzeln ändern. **Mixed** zeigt abweichende Werte an und ist keine wählbare Farbe. **Default** setzt beide zurück, **Style** übernimmt den Akzent des Stils. Active channel hat eine eigene Farbe.

`/matrix colours` zeigt den aktuellen Modus. `/matrix colours 256` stellt die erweiterte Palette wieder her. `/matrix colours auto` wertet `TERM` aus Sicht von Irssi aus, auch in GNU Screen. Die Wahl gilt für die gesamte Sitzung. ANSI 16 nutzt die Palette des Terminals. Die genauen Farbtöne hängen von dessen Einstellungen ab.

Beim ersten Start prüft Auto den Wert von `TERM` in Irssi. Enthält er `256`, `direct` oder `truecolor`, wird die 256-Farben-Vorgabe geladen, sonst ANSI 16. Der Name des Programms, etwa PuTTY, ist nicht entscheidend. Prüfe `/matrix colours`. Mit `/matrix colours 16`, `/matrix colours 256` oder `/matrix colours auto` wechselst du sofort. Gespeicherte Einstellungen haben Vorrang. Save As erstellt ein benanntes Profil. `/save` in Irssi allein speichert es nicht.

Selection lines ist von Panel zu Channels gewandert und gilt weiterhin für private Nachrichten. Die senkrechte Trennlinie, der Schrägstrich am Kanal und die Netzwerkklammern bleiben getrennt einstellbar. Bei wenig Platz erscheinen Indicator, Selection und Typing FX.

Der Index zeigt die Auswahl für 256 Colours. ANSI 16 verwendet die Terminalpalette und die verfügbaren vererbten Werte. CLOCK → Colour ändert die Farbe der Zeitstempel im Chat. Uhr, Infoleiste, Nachrichten und Ereignisse. Prompt und Input text stehen unter Effects → Typing Effects.

<a name="ch-19"></a>

## 19. Chatereignisse

Unter Colour settings → Events bestimmen Join, Part und Quit die Grundfarben. In Event details findest du Nickname, Ident@Host, Brackets und Reason. Wähle etwa Ice für Ident@Host und Amber für PART Ident@Host. JOIN und QUIT behalten Ice ohne eigene Einstellung. Default beim Ereignis stellt die gemeinsame Farbe wieder her.

<a name="ch-20"></a>

## 20. Sichtbarkeit von Ereignissen

Menu → Messages → Event Visibility steuert JOIN, PART, QUIT und Netsplit in allen Netzen. Ein geänderter globaler Schalter ersetzt die lokalen Ausnahmen für dieses Ereignis. [i] → Event Visibility gilt nur hier. Show all events aktiviert hier alle vier Ereignisse. Reset to global im Menu entfernt nach Bestätigung sämtliche Kanalausnahmen und behält die globalen Werte.

Um JOIN nur in einem Raum zu sehen, deaktiviere Show JOIN zunächst global. Aktiviere Show JOIN im gewünschten Kanal über `[i]`. Reset to global im Menu löscht diese und alle anderen lokalen Ausnahmen. JOIN bleibt global deaktiviert.

<a name="ch-21"></a>

## 21. Stile und Effekte

Verfügbar sind Classic, Neon, Ice, Amber, Pink, Violet, White, Dark und Minimal. Erneute Stilwahl setzt manuelle Palettenfarben zurück. Effects → CHANNEL EFFECTS → Mode bietet Rain, Stars und Off. Minimal pausiert Animationen. `/matrix motion off` hält Bewegungen an und erhält die Oberfläche.

[Effects → Typing Effects](#menu-typing-options) · **Typing Effects** enthält Enabled, Colour und Flash time sowie **Cursor** (Shape, Colour) und **Input** (Prompt, Input text). Cursor und Text bleiben bei deaktiviertem Blitzeffekt einstellbar. Die Einträge aus Appearance und Colour settings behalten ihre gespeicherten Werte.

<a name="ch-22"></a>

## 22. Notizen und Erinnerungen

Öffne Menu → Messages → Notes → + Add note. Schreibe unten bei Note >. Lasse Reminder OFF für reinen Text oder aktiviere ON, prüfe Zone und fülle Date (TT/MM/JJJJ) und Time (HH:MM) aus. Wähle Save note. Ein Klick auf eine gespeicherte Zeile zeigt Edit und Delete. Delete note bestätigt das Löschen. Alert colour bestimmt die Farbe links unten. Klicke REMINDER und OK, um die Notiz zu behalten und die Meldung zu quittieren. Die Notizen gelten lokal für alle Netze im selben Irssi-Verzeichnis. Verpasste Erinnerungen erscheinen beim nächsten Laden.

Gib eine Zeile Klartext mit bis zu 510 UTF-8-Bytes ein. Ctrl+G bricht die Bearbeitung ab. Leere ein fehlerhaftes Datums- oder Zeitfeld mit Ctrl+U. Wähle einen Zeitpunkt in der Zukunft. Doppelte oder fehlende Ortszeiten bei der Zeitumstellung werden abgelehnt. Wähle eine andere Uhrzeit oder UTC.

Neue Notizbücher verwenden **Local**, die Zeitzone des Irssi-Prozesses. Zone wechselt zwischen Local → UTC → Europe/London. Gespeicherte Zeitzonen und Erinnerungszeitpunkte bleiben erhalten. Die Hinweisfarbe wird je Palette sofort gespeichert und gilt für alle Profile.

`Menu → Messages → Notes → + Add note → Note > → Reminder ON → Date → Time → Save note`

<a name="ch-23"></a>

## 23. Privatsphäre

Der Hinweis zum Entsperren und zu Ctrl+U entfällt in der Privacy-Ansicht. Gib `/matrix privacy off` ein und drücke die Eingabetaste, um zum Chat zurückzukehren. Bei einem Tippfehler löscht Ctrl+U den angefangenen Befehl. Gespeicherte Einstellungen bleiben erhalten.

**Desktop** · Klicke Privacy OFF zum Abdecken und Privacy ON zur Rückkehr. Senden ist blockiert. Uhr und Netzsummen können sichtbar bleiben. Aktive Protokollierung läuft weiter. Hinweise warten bis zur Rückkehr. Sperre beim Verlassen des Geräts auch die Sitzung.

**Mobile** · Auto Privacy pausiert in Mobile. Der einmalige Timer und die manuelle Sperre bleiben verfügbar. Eine Größenänderung hebt die Sperre nicht auf. Mit `/matrix privacy off` entsperrst du die Ansicht. IRC-Verkehr und aktivierte Protokollierung können im Hintergrund weiterlaufen.

**Menu → Automation → Privacy** enthält eigene Einstellungen für Rain, Stars und Clock. Geschwindigkeit, Dichte, Helligkeit und Häufigkeit der Lichtblitze sind unabhängig von den Chat-Effekten. Für Uhrzeit und Datum gibt es eigene Farben und für die Uhr ein eigenes Format. Effect Off verdeckt den Chat weiterhin.

Nach Privacy erscheint wieder die aktuelle Ansicht oder die Leseposition, auch bei umgebrochenen Zeilen und nach `/clear`. Wählst du innerhalb von zwei Sekunden einen Kanal, beginnen Fensterwechsel und Window-Animation in derselben Aktualisierung. Eine ungelesene Erwähnung hat Vorrang. Die eingestellte Dauer bleibt erhalten.

<a name="ch-24"></a>

## 24. Automatisierung

Menu → Automation → Privacy bietet 5, 10, 15, 30 oder 60 Minuten. Privacy Timer gilt einmal und muss erneut gesetzt werden. Auto Privacy reagiert auf lokale Maus- und Tastaturinaktivität, bleibt nach Neustart erhalten und startet nach der Freigabe erneut. IRC-Verkehr setzt die Zeit nicht zurück. Away steuert Abwesenheitsmeldungen, Auto cycle den Wiedereintritt. Prüfe das Netz vor automatischen Antworten.

Für eine einzelne Pause verwende `/matrix privacy timer 10`. Mit `/matrix privacy timer off` stoppst du den Countdown. Aktiviere den wiederkehrenden Schutz mit `/matrix privacy auto 15` und deaktiviere ihn mit `/matrix privacy auto off`. Teste beide Regeln einzeln.

<a name="ch-25"></a>

## 25. Nachrichtenschutz

Prüfe zuerst Messages → Msg Guard → Status. Unlock löscht vorübergehende Sperren. CTCP bietet Off, Limit, Strict und Block. Purge PMs schließt alle privaten Gespräche einschließlich ungelesener in allen Netzen.

Erkannte Server-NOTICE werden an Irssi übergeben, bevor PRV-GUARD die Zähler aktualisiert. Die PM-, NOTICE- und CTCP-Limits für Benutzer und die Ignorierregeln von Irssi gelten weiterhin. Status wählt den Server des jeweiligen Netzwerks im gemeinsamen Fenster 1.

<a name="ch-26"></a>

## 26. Protokollierung

**Menu → System → Logs → Log details** zeigt Status, Zähler und Speicherbedarf. Die Protokolle liegen unter `matrix/logs/` im Irssi-Konfigurationsverzeichnis, normalerweise unter `~/.irssi/matrix/logs/`. Protokollierung ist zunächst aus. Prüfe vor dem Einschalten private Chats und versteckte Kanäle getrennt. Wähle Rotation und Retention bewusst. Kürzere Aufbewahrung kann alte Protokolle löschen.

Sehr lange Namen von Netzwerken oder Gesprächen stoppen die Protokollierung in MATRIX nicht mehr. Wartende Einträge anderer Gespräche bleiben erhalten. Bei Aktionen wie `* oper waves` bleibt der Nick sichtbar. MATRIX blendet vertrauliche Inhalte und mehrdeutige Formulierungen wie `secret recipe` weiterhin aus.

Die Grenze von 250 Byte gilt für jeden kodierten Ordnernamen. Längere Namen ersetzt MATRIX durch `long.` und einen SHA-256-Hash. Fehlt Digest::SHA, warnt MATRIX einmal pro Ladevorgang und überspringt nur Einträge, die einen gekürzten Namen erfordern. Bestehende Pfade bleiben unverändert.

Prüfe den Status mit `/matrix logs status`. Behebe zuerst den Fehler und aktiviere die Protokollierung wieder mit `/matrix logs on`. Bereits verlorene Einträge lassen sich nicht wiederherstellen.

<a name="ch-27"></a>

## 27. Profile und Einstellungen

Save As erstellt ein benanntes Profil, Save Matrix speichert im aktiven Profil. Prüfe vor dem Überschreiben Load Matrix. Auto Save gilt für das aktive Profil. Notes und Auto Privacy nutzen eigene Dateien unter matrix/notes.json und matrix/privacy.json. Der einmalige Timer endet beim Neustart.

<a name="factory57"></a>

### Werkseinstellungen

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
| Logging / Privacy Timer / Auto Privacy / Auto Save | Off | Off |

Sichere deine Einstellungen zuerst mit **Save As**. **Menu → Manage profiles → Factory reset → Reset default** ersetzt `default` für beide Paletten. Auto Save, MATRIX-Protokollierung, Privacy Timer und Auto Privacy werden ausgeschaltet. Protokollfilter und Notizoptionen werden zurückgesetzt. Andere benannte Profile, bestehende Protokolle, Notizen und Erinnerungstermine bleiben erhalten. Irssi protokolliert unabhängig davon. **`/matrix profile reset` wirkt sofort.**

<a name="ch-28"></a>

## 28. GNU Screen

Starte Irssi in GNU Screen und führe `/nicklist screen` aus. Nach einer Größenänderung hilft `/nicklist screensize`. Die Screen-Optionen sind umgebungsabhängig. Nutze `/nicklist fifo` mit einem separaten Leser. Beende die Liste mit `/nicklist off`.

Die Nickliste in GNU Screen kehrt nach Größenänderungen schneller zurück. Klickbereiche bleiben auch bei breiten Kanallisten ausgerichtet. Ein Palettenwechsel bricht eine laufende Mausgeste ab. Der Logfilter erkennt sensible Befehle auch mit Tabulatoren.

<a name="ch-29"></a>

## 29. Befehlsreferenz

Führe die Befehle in Irssi mit deinen Zielen aus. `/matrixhelp`, `/matrix help` und Menu → System → Help geben sechs Projektlinks aus. Prüfe bei Bedarf das Statusfenster.

| Befehl | Aktion |
| --- | --- |
| `/matrixhelp` · `/matrix help` | Nur Projektlinks |
| `/matrix` · `/matrix doctor` | Status und Diagnose |
| `/matrix menu` · `/matrix menu off` | Menu öffnen oder schließen |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Nach Netz, Nummer oder Text suchen |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Nächstes Netz und Kanalwechsel |
| `/matrixnavleft` · `/matrixnavright` | Private Fenster in MATRIX, Kanäle in Red Pill |
| `/collapse IRCnet` · `/expand IRCnet` | Netz ein- oder ausklappen |
| `/matrix controls full` · `/matrix controls off` | P/M/H ein- oder ausblenden |
| `/pin 24` · `/unpin 24` | Kanal anheften oder lösen |
| `/mute 24 30m` · `/mute #linux` · `/unmute 24` | Meldungen stummschalten. Einheiten s, m, h und d |
| `/hide 24 26` · `/unhide 24` · `/unhide all` | Namen und Themen aus- oder einblenden |
| `/matrixundo` | Letzten Kanaltausch rückgängig machen |
| `/netbars refresh` · `/netbars rebuild` | Leiste aktualisieren oder neu aufbauen |
| `/clientsmap` · `/clientsmap all` | Netzstatistik abrufen |
| `/clientsreset` · `/clientsreset all` | Aktivitätszähler hier oder überall zurücksetzen |
| `/inbox` · `/inbox more` · `/inbox prev` · `/inbox off` | Inbox und Seitenwechsel |
| `/inbox 24` · `/matrix next` · `/matrix unread` | Eintrag, nächste Meldung oder ungelesene Chats |
| `/pmunread` · `/pmclear alice` · `/pmclear all` | PM-Markierungen anzeigen oder ohne Schließen löschen |
| `/pmtest alice` | Testmeldung erzeugen |
| `/prvguard status` · `/prvguard on` · `/prvguard off` · `/prvguard unlock` | PM-Schutz und zeitweise Sperren |
| `/prvguard ctcp limit` · `/prvguard ctcp strict` · `/prvguard ctcp block` · `/prvguard ctcp off` | CTCP-Regel wählen |
| `/prvguard purge` | Schließt alle PMs, auch ungelesene |
| `/nickmenu alice` · `/matrix whois active` · `/matrix whois status` | Nickmenü und WHOIS-Ziel |
| `/nicklist` · `/nicklist help` · `/nicklist screen` · `/nicklist fifo` · `/nicklist off` | Nicklistenbefehle, Ausgabe und Hilfe |
| `/nicklist sort rank` · `/nicklist sort activity` · `/findnick ali` · `/findnick` | Sortieren, weitersuchen, Suche beenden |
| `/nicklist scroll 10` · `/nicklist screensize` · `/nicklist update` | Scrollen, Größe messen, aktualisieren |
| `/nickalign left` · `/nickalign right` · `/matrix nickcolors mixed` · `/matrix nickcolors style` | Namen ausrichten und Farben wählen |
| `/matrixmouse status` · `/matrixmouse on` · `/matrixmouse off` · `/matrixmouse precise` · `/matrixmouse offset 0` | Maussteuerung und Ausrichtung |
| `/matrixmousexterm` · `/matrixmousesgr` | Interne Mausbefehle. Nicht manuell belegen |
| `/matrixformats` | Uhr, Eingabezeile und Formate erneut anwenden |
| `/matrix style dark` · `/matrix colours` · `/matrix colours auto` · `/matrix colours 16` · `/matrix colours 256` | Stil und Terminalfarben |
| `/matrix on` · `/matrix off` · `/matrix join` · `/matrix window` · `/matrix duration 400` | Übergänge und Dauer in ms (180–900) |
| `/matrix screen on` · `/matrix screen off` · `/matrix screen input on` | Effekte und Eingabe in Screen |
| `/matrix motion on` · `/matrix motion off` · `/matrix input on` · `/matrix input off` · `/matrix input test` · `/matrix input duration 60` | Animation und Tippblitz in ms (20–120) |
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect off` · `/matrix effect on` | Kanalhintergrund |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Rain-Einstellungen |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Stars-Einstellungen |
| `/gaway Back in 10 minutes` · `/gaway off` | Away in allen Netzen setzen oder beenden |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Leerlaufzeit, Grund und Hinweis |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Abdecken, freigeben oder Effekt wählen |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | Einmal- und Leerlauftimer in Minuten |
| `/matrix logs status` · `/matrix logs on` | Status oder einschalten. Ausschalten über Menu → System → Logs → Logging |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | Profile anzeigen, speichern und laden |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Umbenennen und Auto Save einstellen |
| `/matrix profile import` · `/matrix profile reset` | Farbimport oder sofortiges Zurücksetzen. Zuerst mit Save As sichern |

<a name="mobile"></a>

### Mobile Ansicht und SSH

**Mobile Auto · Touch On** · MATRIX passt sich an schmale Terminals an, auch bei SSH auf dem Smartphone. Mit `/matrix mobile status` prüfst du Größe und Ansicht. Desktop bietet das vollständige Menü. Mobile schafft mehr Platz für den Chat, blendet die Seitenleiste aus und pausiert die Screen-Nickliste und die Animationen.

Auto verlässt Desktop bei weniger als 90 Spalten oder 21 Zeilen. Die Rückkehr erfordert 100 Spalten **und** 24 Zeilen. Ab 40 × 14 verwendet Mobile die Ansicht Compact, darunter Safe, sobald ein Wert unterschritten wird. Die unterschiedlichen Schwellen vermeiden häufige Wechsel beim Öffnen der Tastatur. Beende die lokale Eingabe und bestätige oder verwerfe ausstehende Kanaländerungen vor dem Wechsel.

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

Gib nach `/mm remind 30` den Text ein. Drücke die Eingabetaste zum Prüfen und nach Aufforderung erneut zum Speichern. Die 30 Minuten beginnen beim Speichern. Esc oder `/cancel` verwirft die Eingabe. Beim Bestätigen einer Erinnerung bleibt die Notiz erhalten.

Auto Privacy pausiert in Mobile. Der einmalige Timer und die manuelle Sperre bleiben verfügbar. Eine Größenänderung hebt die Sperre nicht auf. Mit `/matrix privacy off` entsperrst du die Ansicht. IRC-Verkehr und aktivierte Protokollierung können im Hintergrund weiterlaufen.

<a name="ch-30"></a>

## 30. Fehlersuche

Nach vielen extremen Größenänderungen kann die Seitenleiste kurz verschwinden. Lade MATRIX vor einer manuellen rechten Fensterteilung. Ist ein langer Entwurf nur teilweise sichtbar, führen Ctrl+A und Ctrl+E zum Anfang und Ende. Prüfe vor dem Senden das Ziel.

Leiste weg? Verbreitere das Terminal und prüfe `/matrix doctor`, dann `/netbars refresh`. Schließe doppelte Skripte vor `/netbars rebuild` aus. Bei versetzten Klicks hilft `/matrixmouse status`. Melde Versionen, Größe und Schritte ohne Nachrichten, Adressen oder Schlüssel.

Falls ein Chat die Seitenleiste ersetzt, notiere Netzwerk, Kanal, Fensternummern und Terminalgröße vor und nach dem Wechsel. Vermerke WHOIS, PART, Verbindungsabbrüche und Größenänderungen. Schwärze private Daten. Prüfe die Fenster, bevor du sie schließt.

<a name="ch-31"></a>

## 31. Häufige Fragen

**Stoppt Hide den Chat?** Nachrichten kommen weiterhin an.

**Braucht jede Notiz einen Termin?** Lasse Reminder OFF.

**Warum sind Modi grau?** Prüfe Rechte, Server und Zähler.

**[Kopieren und Einfügen in Red Pill](#red-pill)** · Mit **Strg+R** nutzt du in einem Kanal oder privaten Gespräch die volle Breite von Irssi. Während du liest, Text markierst oder schreibst, kommen weiterhin Nachrichten an. **Strg+B** oder **Strg+R** bringt die MATRIX-Seitenleisten zurück.

<a name="ch-32"></a>

## 32. Änderungen

Mit **Strg+R** nutzt du in einem Kanal oder privaten Gespräch die volle Breite von Irssi. Während du liest, Text markierst oder schreibst, kommen weiterhin Nachrichten an. **Strg+B** oder **Strg+R** bringt die MATRIX-Seitenleisten zurück.

Am Desktop steht **Profiles** jetzt vor **System**. Unter Help schließt **Menu → System → Take the Red Pill** (Strg+R) das Menü ab. Bei wenig Platz steht dort **Red Pill**. GNU Screen erscheint nur in einer Screen-Sitzung. Mobile behält die bisherige Reihenfolge ohne Red Pill.

Red Pill blendet beide Seitenleisten aus und stellt Irssi-Design, Uhr, Statusleisten und Textauswahl wieder her. Rechts in der Themenleiste steht **Take the Blue Pill [Ctrl+B]**. Bei 20–39 Spalten siehst du nur das Kürzel. Unter 20 Spalten oder ohne Themenleiste entfällt der Hinweis. Das Thema auf dem Server bleibt unverändert. Beide Kürzel schalten im Desktop-Chat in beide Richtungen. Schließe vorher offene Editoren und Dialoge.

**Alt+← / Alt+→** wechselt in MATRIX zwischen privaten Gesprächen. In Red Pill durchläufst du zyklisch die verbundenen Kanäle nach Fensternummer, ohne Status und private Fenster. Falls das Terminal die Tasten abfängt, verwende `/matrixnavleft` und `/matrixnavright`. Entwürfe und Cursorpositionen bleiben beim jeweiligen Gespräch, auch bei gleichnamigen Kanälen in verschiedenen Netzen.

Im Desktop-Modus gruppiert MATRIX normale Kanalfenster nach Netz und ordnet private Fenster dahinter ein. Beim Betreten und Verlassen können sich die Nummern nachfolgender Netze ändern. Der Verlauf leerer Fenster bleibt erhalten. Park (`/pin`) verschiebt einen Kanal in die Gruppe der angehefteten Kanäle am Anfang seines Netzes. `/unpin` stellt die frühere Position nach Möglichkeit wieder her. Benannte, fixierte und spezielle Fenster können Nummern belegen. Prüfe dies mit `/window list`.

Nach **Esc** und einem Mausklick konnte eine SGR-Maussequenz in der Eingabe landen. MATRIX erkennt diese Meldung auch in mehreren Teilen. Bei Bracketed Paste lösen eingefügte Steuerzeichen keinen Ansichtswechsel aus. Irssi bestätigt weiterhin mehrzeilige Eingaben. Save As und Rename prüfen den ganzen eingefügten Namen und verlangen eine eigene Bestätigung. Beim Entladen kehren die ursprünglichen Leisten, die Uhr und das Design zurück.
[CHANGELOG](../CHANGELOG.md) · [5.7.0 FINAL](release-5.7.0-de.md)

## Optionsverzeichnis

<a name="menu-home"></a>

### MATRIX MENU

- **Pfad:** Menu

#### PERSONALISATION

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Öffnet Untermenü | Stil und Farbmodus. |
| [Sidebar](#menu-sidebar) | Öffnet Untermenü | Die Gesprächsliste links konfigurieren. |
| [Nicklist](#menu-list-options) | Öffnet Untermenü | Die Liste der Kanalmitglieder rechts konfigurieren. |
| [Nicknames](#menu-nicknames) | Öffnet Untermenü | Nickfarben im Chat, Ausrichtung und WHOIS-Ausgabe ändern. |
| [Effects](#menu-effects) | Öffnet Untermenü | Motion · Channel Effects · Window Transitions · [Typing Effects](#menu-typing-options) · GNU Screen |
| [Colour settings](#menu-colour-settings) | Öffnet Untermenü | Uhr, Infoleiste, Nachrichten und Ereignisse. Prompt und Input text stehen unter Effects → Typing Effects. |

#### MESSAGES

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Inbox | Aktion | Liste ungelesener Privatnachrichten und Erwähnungen öffnen. |
| [Notes](#ch-22) | Benutzerhandbuch | Öffne Menu → Messages → Notes → + Add note |
| [Event Visibility](#ch-20) | Benutzerhandbuch | Menu → Messages → Event Visibility steuert JOIN, PART, QUIT und Netsplit in allen Netzen |
| [Msg Guard](#menu-guard) | Öffnet Untermenü | Schutz vor Privatnachrichten- und CTCP-Floods steuern. |
| [Close read PMs](#menu-close-read) | Öffnet Untermenü | Gelesene Privatgespräche in allen Netzwerken schließen. |
| [Close all PMs](#menu-close-all) | Öffnet Untermenü | Alle Privatgespräche einschließlich ungelesener schließen. |

#### AUTOMATION

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Privacy](#ch-23) | Benutzerhandbuch | Menu → Automation → Privacy bietet 5, 10, 15, 30 oder 60 Minuten |
| [Away](#menu-away-options) | Öffnet Untermenü | Automatisch als abwesend markieren und Abwesenheitsantworten verwalten. |
| [Auto cycle](#menu-cycle-options) | Öffnet Untermenü | In bestimmten Situationen Kanäle automatisch erneut betreten oder verlassen und wieder betreten. |

#### PROFILES

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Save Matrix | Aktion | Aktuelle Einstellungen im aktiven Profil speichern. Beim ersten Speichern wird default erstellt. nicht zugeordnete Einstellungen können Save As erfordern. |
| [Save As](#menu-profile-new) | Öffnet Untermenü | Ein benanntes Profil aus den aktuellen Einstellungen erstellen. |
| [Load Matrix](#menu-profile-load) | Öffnet Untermenü | Ein gespeichertes Profil zum Wiederherstellen auswählen. |
| Auto Save | On / Off · **Off** | Änderungen automatisch im aktiven Profil speichern. Bei einer neuen Einrichtung wird durch Aktivieren default erstellt. |
| [Manage profiles](#menu-profiles) | Öffnet Untermenü | Umbenennen, löschen, alte Farben importieren oder das Profil default zurücksetzen. |

#### SYSTEM

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [GNU Screen](#menu-screen-settings) | Öffnet Untermenü | Screen-spezifische Funktionen konfigurieren (nur in GNU Screen sichtbar). |
| [Logs](#menu-logs) | Öffnet Untermenü | Chats protokollieren und Protokollspeicher verwalten. |
| Help | Aktion | Sechs Projektlinks |
| [Take the Red Pill](#red-pill) | Ctrl+R | Irssi in voller Breite |

<a name="menu-appearance"></a>

### Appearance

Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal · **Classic** | Den visuellen Hauptstil auswählen. Das Auswählen oder erneute Auswählen setzt manuelle Rollenfarben zurück und pausiert individuelle Nickfarben. Minimal pausiert Animationen. |
| Colour mode | **Auto** / ANSI 16 / 256 Colours | `/matrix colours` · `/matrix colours 16` · `/matrix colours 256` · `/matrix colours auto` |

<a name="menu-sidebar"></a>
<a name="menu-side-colours"></a>

### Sidebar

Selection lines ist von Panel zu Channels gewandert und gilt weiterhin für private Nachrichten. Die senkrechte Trennlinie, der Schrägstrich am Kanal und die Netzwerkklammern bleiben getrennt einstellbar. Bei wenig Platz erscheinen Indicator, Selection und Typing FX.

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Controls | Full / Off · **Off** | Full zeigt die Steuerelemente P, M und H in Kanalzeilen. Off blendet sie aus, ohne die Kanäle unzugänglich zu machen. |
| Accents | On / Off · **On** | Dekorative Akzente der Bereiche aktivieren. |
| Blink numbers | On / Off · **On** | Benachrichtigungsnummern bei ungelesener Aufmerksamkeit blinken lassen. Beim Deaktivieren bleiben die Gesprächsanzeigen verfügbar. |
| Confirm close | On / Off · **On** | Zum Schließen eines ausgewählten Gesprächs einen zweiten Rechtsklick innerhalb von 1,5 Sekunden verlangen. |

#### NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Netzwerküberschriften. |
| Network brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `[network]` → `[ ]` |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Beschriftungen der Statusfenster. |
| Status brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `[nick]` → `[ ]` |
| Channel separator | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `2/#channel` → `/` |

#### CHANNELS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Aktuell ausgewählter Kanal. |
| [Active indicator](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Mixed** | Beide Markierungen einstellen. Mixed zeigt unterschiedliche Werte an. |
| [Active arrow](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Nur Pfeil |
| Selection lines | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Markierungen für Kanäle und private Nachrichten. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Namen der anderen Kanäle. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Fensternummern neben den Kanälen. |

#### ACTIVITY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Anzeigen gewöhnlicher ungelesener Aktivität. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Anzeigen für Nachrichten, die dich erwähnen. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Privatnachrichtenanzeigen. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Farbe beim Blinken der Benachrichtigungen. |

#### PANEL

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Controls colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Steuersymbole der Seitenleiste. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `│` |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Schaltfläche zum Öffnen des Menüs. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Privacy-Schaltfläche. |

<a name="menu-list-options"></a>
<a name="menu-list-tints"></a>
<a name="menu-list-ranks"></a>

### Nicklist

Nicklist bündelt Anzeige, Sortierung, Breite und Rangfarben. Wähle Activity unter Nick order, um Activity limit und Activity timeout zu sehen. Needs Screen weist auf das erforderliche GNU Screen hin. FIFO wird getrennt gesteuert. Unter Nicknames findest du My nick colour, Ausrichtung und WHOIS-Ziel.

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Display | Screen / Off · Needs Screen / FIFO | `/nicklist screen` · `/nicklist off` · `/nicklist fifo` |
| Nick order | Rank / Activity · **Activity** | Rank sortiert zuerst nach Rang, dann nach Nick. Activity stellt der vollständigen nach Rang sortierten Liste eine Gruppe kürzlich aktiver Sprecher voran. |

#### ACTIVITY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Activity limit | 5 / 10 / 15 / 20 · **20** | Maximale Anzahl kürzlich aktiver Sprecher in Activity, nach jüngster Aktivität sortiert. Kurze Bereiche zeigen weniger an, damit die vollständige Liste erreichbar bleibt. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min · **10 min** | Jeder kürzlich aktive Sprecher scheidet nach dieser Zeit ohne weitere Nachricht einzeln aus. Der Benutzer bleibt in der vollständigen Liste. |

#### WIDTH

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Auto width | On / Off · **Off** | Breite des rechten Bereichs automatisch zwischen eingestelltem Minimum und Maximum anpassen. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32 · **16 Spalten** | Feste Breite bei deaktiviertem Auto width. Mindestbreite bei Aktivierung. Eine Erhöhung über Maximum hebt auch Maximum an. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80 · **24 Spalten** | Obere Breitengrenze im automatischen Modus. Eine Verringerung unter Minimum senkt auch Minimum. |

#### COLOURS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Nick colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Farbgebung der rechten Nickliste wählen. Follow chat folgt den Chat-Nickfarben (verwendet das Thema, wenn diese ohne Ausnahmen deaktiviert sind). Default nutzt eingebaute Rangfarben. Mixed vergibt Nickfarben. By rank nutzt Rank colours. eine benannte oder nummerierte Palette gibt allen den gewählten Farbton. |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Lime / ANSI 16 → Bright Cyan** | Farbe der Nicks in der Gruppe kürzlich aktiver Sprecher. Die vollständige Liste behält normale Farben. dein eigener Nick nutzt My nick, falls eingestellt. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Farbe deines eigenen Nicks in der Liste. |
| [Divider](#menu-nicklist-divider) | Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours | Rechte Trennlinie der Nickliste in GNU Screen. |

<a name="menu-nicklist-divider"></a>

##### Nicklist → Colours → Divider

**Follow Sidebar** verwendet die Farbe von Panel → Dividers auch bei ausgeblendeter Seitenleiste. **Default** stellt das bisherige Präfix wieder her, **Style** folgt der Akzentfarbe und **Off** blendet die zusätzliche Linie aus. Eine gewählte Palettenfarbe bleibt unabhängig. Die Linie nutzt die vorhandene Präfixspalte bis zur letzten verfügbaren Zeile. Eigener Präfixtext hat Vorrang.

Schwarz auf Schwarz bleibt unsichtbar. Probiere Style oder eine helle Farbe aus. Bei viel Verkehr in GNU Screen kann die zusätzliche Spalte mehr Terminaldaten erzeugen. Off verringert die Datenmenge.

#### RANK COLOURS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Red / ANSI 16 → Bright Red** | Farbe der Kanaloperatoren. |
| % Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Yellow / ANSI 16 → Bright Yellow** | Farbe der Half-Operatoren, sofern unterstützt. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Green / ANSI 16 → Bright Green** | Farbe der Mitglieder mit Voice. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Grey / ANSI 16 → White** | Farbe der Mitglieder ohne diese Ränge. |

<a name="menu-nicknames"></a>

### Nicknames

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours · **256 → White / ANSI 16 → Bright White** | Die Palette für Chat-Nicks auswählen. Mixed vergibt unterschiedliche Farben. Style folgt dem Thema. eine benannte oder nummerierte Farbe vereinheitlicht Nickfarben. Off entfernt die allgemeine Palette. Explizite individuelle Farben sind auch bei Off möglich. Die Auswahl von Off löscht aktive individuelle Ausnahmen. Die native Erwähnungshervorhebung bleibt aktiv. |
| My nick colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Dein eigener Nick im Chat. |
| Nick align | Left / Right · **Right** | Nickspalten im Chat links oder rechts ausrichten. |
| WHOIS | Status / Active window · **Active window** | WHOIS-Ausgabe an Status oder das anfragende Fenster senden. Gilt für Nickmenüs und unterstützte WHOIS-Befehle. |

<a name="menu-effects"></a>
<a name="menu-channel-fx"></a>

### Effects

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Motion | On / Off · **On** | Hauptschalter für MATRIX-Animationen. Off pausiert Animationen. Minimal pausiert ebenfalls normale Animationen. |

#### CHANNEL EFFECTS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mode | Rain / Stars / Off · **Rain** | Dekorativen Kanaleffekt auswählen. Er gilt für aktive Kanalansichten. alleinige Änderungen der Rain- oder Stars-Einstellungen ändern den gewählten Effekt nicht. |
| [Rain](#menu-rain-options) | Öffnet Untermenü | Farbe, Geschwindigkeit und Dichte des Regens einstellen. |
| [Stars](#menu-star-options) | Öffnet Untermenü | Aussehen und Animation der Sterne einstellen. |

#### WINDOW TRANSITIONS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mode | Window / Join / Off · **Window** | Window animiert Kanalwechsel per Maus. Join animiert das Betreten eines Kanals. Off deaktiviert Übergänge. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Farbe der Fensterübergangsanimation. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms · **360 ms** | Dauer eines Fensterübergangs. Eine vorhandene gültige benutzerdefinierte Dauer im Bereich kann ebenfalls erscheinen. |

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Typing Effects](#menu-typing-options) | Öffnet Untermenü | Enabled · Colour · Flash time · Cursor · Input |
| [GNU Screen](#menu-screen-settings) | Öffnet Untermenü | Screen-spezifische Funktionen konfigurieren (nur in GNU Screen sichtbar). |

<a name="menu-typing-options"></a>

### Effects → Typing Effects

**Typing Effects** enthält Enabled, Colour und Flash time sowie **Cursor** (Shape, Colour) und **Input** (Prompt, Input text). Cursor und Text bleiben bei deaktiviertem Blitzeffekt einstellbar. Die Einträge aus Appearance und Colour settings behalten ihre gespeicherten Werte.

#### TYPING EFFECTS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Enabled | On / Off · **On** | Visuelle Tippblitze aktivieren. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Farbe des Tippblitzes. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms · **256 → 35 ms / ANSI 16 → 80 ms** | Dauer eines Tippblitzes. Eine gültige vorhandene benutzerdefinierte Dauer im Bereich kann ebenfalls erscheinen. |

#### CURSOR

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Shape | Block / Underscore · **Underscore** | Einen ausgefüllten Block oder Unterstrich als Eingabecursor wählen. Das tatsächliche Aussehen hängt vom Terminal ab. |
| Colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Cursorfarbe festlegen, sofern vom Terminal unterstützt. |

#### INPUT

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Farbe des Eingabeprompts. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Farbe des eingegebenen Textes. |

<a name="menu-rain-options"></a>

### Effects → Rain

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Rain · CHANNEL EFFECTS |
| Speed | Slow / Normal / Fast · **Normal** | Bewegungsgeschwindigkeit der Regenströme. |
| Density | Light / Normal / Heavy · **Normal** | Anzahl dargestellter Regenströme. |

<a name="menu-star-options"></a>

### Effects → Stars

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Stars · CHANNEL EFFECTS |
| Brightness | Normal / Soft / Bright · **Normal** | Maximale Leuchtstärke der Sterne. |
| Frequency | Normal / Rare / Often · **Normal** | Häufigkeit neuer Lichtpunkte. |
| Twinkle speed | Normal / Slow / Fast · **Normal** | Geschwindigkeit, mit der Sterne aufleuchten und verblassen. |
| Star density | Normal / Light / Heavy · **Normal** | Anzahl dargestellter Sterne. |

<a name="menu-colour-settings"></a>
<a name="menu-info-colours"></a>
<a name="menu-entry-colours"></a>

### Colour settings

Der Index zeigt die Auswahl für 256 Colours. ANSI 16 verwendet die Terminalpalette und die verfügbaren vererbten Werte. CLOCK → Colour ändert die Farbe der Zeitstempel im Chat. Uhr, Infoleiste, Nachrichten und Ereignisse. Prompt und Input text stehen unter Effects → Typing Effects.

#### CLOCK

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM · **HH:MM:SS** | Uhr mit oder ohne Sekunden anzeigen. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Farbe der Uhr und Chat-Zeitstempel festlegen. Style folgt dem gewählten Thema. |

#### INFO BAR

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Silver / ANSI 16 → White** | Gesamtfarbe der Infoleiste festlegen. Follow clock verwendet die Uhrenfarbe. |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Netzwerkfeld der Infoleiste. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Kanalfeld der Infoleiste. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Privatnachrichtenfeld. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Erwähnungsfeld. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Feld für letzte Aktivität. |

#### CHAT

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Öffnet Untermenü | Farben für verschiedene Chat-Textarten wählen. |
| [Events](#menu-chat-events) | Öffnet Untermenü | Farben für Chat-Ereignisse wählen. |
| [Event details](#menu-chat-details) | Öffnet Untermenü | Nickname · Ident@Host · Brackets · Reason |

<a name="menu-chat-colours"></a>

### Colour settings → Messages

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Text deiner eigenen Kanalnachrichten. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Text gewöhnlicher eingehender Kanalnachrichten. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Text hervorgehobener Kanalnachrichten. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Nachrichtentext in Privatgesprächen. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Aktionszeilen wie /me waves. |

<a name="menu-chat-events"></a>

### Colour settings → Events

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Wenn jemand einen Kanal betritt. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Wenn jemand einen Kanal verlässt. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Wenn jemand die IRC-Verbindung trennt. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Wenn jemand den Nick ändert. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Topic-Informationen und Änderungen. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Änderungen der Kanalmodi. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Text von Kick- und Ban-Ereignissen. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Visuelle Trennlinie für ungelesene Nachrichten. |

<a name="menu-chat-details"></a>

### Colour settings → Event details

Unter Colour settings → Events bestimmen Join, Part und Quit die Grundfarben. In Event details findest du Nickname, Ident@Host, Brackets und Reason. Wähle etwa Ice für Ident@Host und Amber für PART Ident@Host. JOIN und QUIT behalten Ice ohne eigene Einstellung. Default beim Ereignis stellt die gemeinsame Farbe wieder her.

| Option | Werte / Standard | Funktion |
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

**Menu → Automation → Privacy** enthält eigene Einstellungen für Rain, Stars und Clock. Geschwindigkeit, Dichte, Helligkeit und Häufigkeit der Lichtblitze sind unabhängig von den Chat-Effekten. Für Uhrzeit und Datum gibt es eigene Farben und für die Uhr ein eigenes Format. Effect Off verdeckt den Chat weiterhin.

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Effect | Rain / Stars / Off · **Rain** | `/matrix privacy effect stars` |
| Rain | Privacy | Colour / Speed / Density |
| Stars | Privacy | Colour / Brightness / Frequency / Twinkle speed / Star density |
| Clock | **HH:MM:SS** / HH:MM | Uhrzeit und Datum in Privacy · Colour / Date colour |

<a name="menu-close-read"></a>

### Close read PMs

- **Pfad:** Menu → Messages → Close read PMs

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Zurückkehren, ohne PMs zu schließen. |
| Close read PMs | Aktion | Ungelesene PMs offen lassen und gelesene in allen Netzwerken schließen. |

<a name="menu-close-all"></a>

### Close all PMs

- **Pfad:** Menu → Messages → Close all PMs

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Zurückkehren, ohne PMs zu schließen. |
| Close all PMs | Aktion | Alle offenen PMs in allen Netzwerken einschließlich ungelesener schließen. |

<a name="menu-guard"></a>

### Msg Guard

- **Pfad:** Menu → Messages → Msg Guard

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

- **Pfad:** Menu → Messages → Msg Guard → Protection

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| On | Aktion | Schutz aktivieren (Werkseinstellung). |
| [Off](#menu-guard-off) | Öffnet Untermenü | Schutz erst nach Bestätigung deaktivieren. aktuelle Sperren und Zähler zurücksetzen. |

<a name="menu-guard-off"></a>

### Off

- **Pfad:** Menu → Messages → Msg Guard → Protection → Off

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Schutz unverändert lassen. |
| Disable guard | Aktion | Schutz deaktivieren und Sperren zurücksetzen. |

<a name="menu-guard-ctcp"></a>

### CTCP mode / CTCP paused

- **Pfad:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Öffnet Untermenü | Standard. Begrenzt technische Anfragen und weist nicht vertrauenswürdige Anfragen außer sicheren Diagnosen wie PING und VERSION ab. |
| [Limit](#menu-ctcp-limit) | Öffnet Untermenü | Technische CTCP-Anfragen ratenbegrenzen. Neue nicht vertrauenswürdige DCC-Anfragen können weiterhin blockiert werden. |
| [Block](#menu-ctcp-block) | Öffnet Untermenü | Eingehende technische CTCP-Anfragen, die der Guard verarbeitet, blockieren. zulässige oder verfolgte Antwortpfade bleiben berücksichtigt. |
| [Off](#menu-ctcp-off) | Öffnet Untermenü | Technische CTCP-Filterung deaktivieren. Der gewöhnliche PM-Schutz bleibt unabhängig. |

<a name="menu-ctcp-strict"></a>

### Strict

- **Pfad:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Strict

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Strict | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-ctcp-limit"></a>

### Limit

- **Pfad:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Limit

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Limit | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-ctcp-block"></a>

### Block

- **Pfad:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Block

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Block | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-ctcp-off"></a>

### Off

- **Pfad:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Off

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Vorherigen Modus beibehalten. |
| Set CTCP Off | Aktion | Modus anwenden und CTCP-Sperren zurücksetzen. Die Auswahl des bereits aktiven Modus schließt das Menü ohne Zurücksetzen der Zähler. |

<a name="menu-guard-status"></a>

### Status

- **Pfad:** Menu → Messages → Msg Guard → Status

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Protection | Nur Anzeige · **On** | Aktueller Schutzstatus. |

#### PM / NOTICE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| New senders | Nur Anzeige · **4/1s** | Massengrenzwert für neue Absender. |
| Per sender | Nur Anzeige · **8/3s** | Nachrichtengrenzwert je Absender. |
| Mass block | Nur Anzeige · **60s** | Dauer der Massensperre. |
| Max PMs | Nur Anzeige · **40** | Grenzwert der maximalen Query-Anzahl. |
| Flood cleanup | Nur Anzeige · **On** | Durch Floods erzeugte Query-Fenster automatisch schließen. |

#### CTCP

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Mode / Paused | Nur Anzeige · **Strict** | Aktueller CTCP-Modus. |
| Senders | Nur Anzeige · **4/1s** | CTCP-Grenzwert für neue Absender. |
| Per sender | Nur Anzeige · **3/10s** | CTCP-Grenzwert je Absender. |
| Mass block | Nur Anzeige · **60s** | Dauer der CTCP-Massensperre. |
| PING/VER | Nur Anzeige · **On** | Sichere Diagnoseanfragen innerhalb der Guard-Grenzen zulassen. |

#### NETWORK LOCKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| PM | Nur Anzeige | Aktuelle Übersicht der PM-Sperren. |
| CTCP | Nur Anzeige | Aktuelle Übersicht der CTCP-Sperren. |
| < Back | Aktion | Zu Msg Guard zurückkehren. |

<a name="menu-guard-unlock"></a>

### Unlock

- **Pfad:** Menu → Messages → Msg Guard → Unlock

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Sperren bestehen lassen. |
| Clear all blocks | Aktion | Alle Guard-Zähler und Sperren zurücksetzen. |

<a name="menu-guard-purge"></a>

### Purge PMs

- **Pfad:** Menu → Messages → Msg Guard → Purge PMs

#### ALL NETWORKS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | PMs offen lassen. |
| Close all PMs | Aktion | Alle offenen PM-Gespräche schließen. |

<a name="menu-away-options"></a>

### Away

- **Pfad:** Menu → Automation → Away

#### AUTOMATIC

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Auto Away | On / Off · **Off** | Nach der Leerlaufzeit als abwesend markieren. Eine Kanalnachricht oder /me beendet das automatische Away. |
| Idle time | 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480 min · **60 min** | Zeit ohne Aktivität vor Auto Away. Ein vorhandener positiver benutzerdefinierter Wert kann ebenfalls angeboten werden. |
| Away reason | Texteditor (siehe Away-Texteditor) · **Away (leerer benutzerdefinierter Text)** | Den an IRC gesendeten Abwesenheitsgrund einstellen. Der [Away-Texteditor](#menu-away-edit) bietet Save, Use default und Cancel. Einfachen einzeiligen Text mit höchstens 220 UTF-8-Bytes verwenden. |

#### NOTIFICATIONS

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Auto NOTICE | On / Off · **On** | Bei Abwesenheit automatisch eine private NOTICE an Personen senden, die dich erwähnen. Ratenbegrenzungen reduzieren Spam. |
| Reply to PM | On / Off · **Off** | Bei Abwesenheit auch automatisch auf Privatnachrichten antworten, abhängig von Auto NOTICE und Flood-Schutz. |
| NOTICE text | Texteditor (siehe Away-Texteditor) · **I'm currently away. (leerer benutzerdefinierter Text)** | Text der automatischen Abwesenheitsantwort wählen. Den [Away-Texteditor](#menu-away-edit) verwenden. Dasselbe Limit von einer Zeile und 220 Bytes gilt. |
| Include reason | On / Off · **Off** | Den Abwesenheitsgrund bei Bedarf an automatische Notices anhängen. Dadurch kann er anderen Personen mitgeteilt werden. |

#### REPORT

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Unread PMs | On / Off · **On** | Ungelesene Privatnachrichten in den Bericht bei deiner Rückkehr aufnehmen. |
| Message text | On / Off · **On** | Nachrichtentext statt nur Zusammenfassungen für den Away-Bericht behalten. |

<a name="menu-cycle-options"></a>

### Auto cycle

- **Pfad:** Menu → Automation → Auto cycle

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Rejoin on kick | On / Off · **Off** | Nach einem Kick versuchen, den Kanal erneut zu betreten, mit Schutz vor wiederholten Versuchen. IRC-Sperren und Berechtigungen können dies verhindern. |
| Alone, no op | On / Off · **Off** | Versuchen, einen Kanal zu verlassen und erneut zu betreten, wenn du einziges Mitglied ohne Operatorstatus bist. Geschützte Einladungs- oder Schlüsselkanäle werden übersprungen. Operatorstatus ist nicht garantiert. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s · **5 s** | Wartezeit vor automatischem Cycle oder Wiedereintritt. Weitere Sicherheitsprüfungen können den Vorgang verzögern oder abbrechen. |

<a name="menu-logs"></a>

### Logs

- **Pfad:** Menu → System → Logs

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Logging | On / Off · **Off** | Eigene lokale Textprotokolle von MATRIX aktivieren. Bei Error Speicher und Berechtigungen prüfen. |

#### RECORD

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Channels | On / Off · **On** | Kanalgespräche protokollieren. |
| Private messages | On / Off · **On** | Gewöhnliche Privatgespräche protokollieren. MATRIX überspringt bekannte IRC-Dienstziele und erkannte Authentifizierungsbefehlspräfixe. Keine vertraulichen Texte teilen, da die Filterung keine Geheimhaltung garantiert. |
| Channel events | On / Off · **On** | Kanalereignisse protokollieren. |
| Network status | On / Off · **On** | Statusnachrichten protokollieren. |

#### PRIVACY

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Hidden channels | On / Off · **Off** | Mit Hide maskierte Kanäle einschließen. Der Privacy-Modus selbst pausiert die Protokollierung nicht. |

#### STORAGE

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Rotation](#menu-rotation) | Öffnet Untermenü | Festlegen, wie Dateien nach Datum aufgeteilt werden. |
| [Retention](#menu-retention) | Öffnet Untermenü | Festlegen, wie lange MATRIX Protokolle aufbewahrt. |
| [Log details](#menu-details) | Öffnet Untermenü | Aktuelle Protokoll- und Speicherinformationen anzeigen. |

<a name="menu-rotation"></a>

### Rotation

- **Pfad:** Menu → System → Logs → Rotation

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Daily | Select · **Default** | Dateien nach Tagen trennen. |
| Monthly | Aktion | Dateien nach Monaten trennen. |
| Single | Aktion | Pro Ziel ein fortlaufendes Protokoll verwenden. |

<a name="menu-retention"></a>

### Retention

- **Pfad:** Menu → System → Logs → Retention

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Forever | Select · **Default** | Alte Protokolle nicht automatisch löschen. |
| [7 days](#menu-keep-7) | Öffnet Untermenü | Protokolle so viele Tage behalten. kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [30 days](#menu-keep-30) | Öffnet Untermenü | Protokolle so viele Tage behalten. kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [90 days](#menu-keep-90) | Öffnet Untermenü | Protokolle so viele Tage behalten. kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [180 days](#menu-keep-180) | Öffnet Untermenü | Protokolle so viele Tage behalten. kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |
| [365 days](#menu-keep-365) | Öffnet Untermenü | Protokolle so viele Tage behalten. kürzere Aufbewahrung kann nach Zustimmung ältere MATRIX-Protokolleinträge entfernen. |

<a name="menu-keep-7"></a>

### 7 days

- **Pfad:** Menu → System → Logs → Retention → 7 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 7 Tagen anwenden. ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-30"></a>

### 30 days

- **Pfad:** Menu → System → Logs → Retention → 30 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 30 Tagen anwenden. ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-90"></a>

### 90 days

- **Pfad:** Menu → System → Logs → Retention → 90 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 90 Tagen anwenden. ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-180"></a>

### 180 days

- **Pfad:** Menu → System → Logs → Retention → 180 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 180 Tagen anwenden. ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-keep-365"></a>

### 365 days

- **Pfad:** Menu → System → Logs → Retention → 365 days

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Bisherige Aufbewahrungsdauer beibehalten. |
| Apply | Aktion | Aufbewahrung von 365 Tagen anwenden. ältere MATRIX-Protokolleinträge können gelöscht werden. |

<a name="menu-details"></a>

### Log details

- **Pfad:** Menu → System → Logs → Log details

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

- **Pfad:** Menu → System → GNU Screen · Menu → Effects → GNU Screen

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Transitions | On / Off · **On** | Fensterübergänge innerhalb von GNU Screen erlauben, sofern die allgemeinen Übergangseinstellungen dies zulassen. |
| Typing FX | On / Off · **On** | Tippeffekte innerhalb von GNU Screen zulassen, sofern globale Tippeffekte und Animationen aktiviert sind. |

<a name="menu-profile-new"></a>

### Save As

- **Pfad:** Menu → Save As

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Type profile name | 1–16 Zeichen: a–z, 0–9, _ oder -. erstes Zeichen alphanumerisch | Eindeutigen Namen eingeben. Eingabe wird in Kleinbuchstaben umgewandelt. |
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

### Rename profile · editor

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
| Yes, delete | Aktion | Ausgewähltes Profil dauerhaft löschen. Falls aktiv, default laden oder erstellen. war es für den Start ausgewählt, nächstes Mal mit default starten. |

<a name="menu-profile-legacy"></a>

### Import colours

- **Pfad:** Menu → Manage profiles → Import colours

#### OLD THEMES

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| [Saved theme name](#menu-profile-legacy-apply) | Öffnet Untermenü | Ein altes Thema auswählen. |
| No saved colours | Nur Anzeige | Wird angezeigt, wenn keine verfügbar sind. |

<a name="menu-profile-legacy-apply"></a>

### Import colours · confirmation

- **Pfad:** Menu → Manage profiles → Import colours → Saved theme name

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Farben unverändert lassen. |
| Apply colours | Aktion | Nur Farbeinstellungen des älteren Themas anwenden. Mit Save Matrix im vollständigen Profil behalten. |

<a name="menu-profile-reset"></a>

### Factory reset

- **Pfad:** Menu → Manage profiles → Factory reset

Sichere deine Einstellungen zuerst mit **Save As**. **Menu → Manage profiles → Factory reset → Reset default** ersetzt `default` für beide Paletten. Auto Save, MATRIX-Protokollierung, Privacy Timer und Auto Privacy werden ausgeschaltet. Protokollfilter und Notizoptionen werden zurückgesetzt. Andere benannte Profile, bestehende Protokolle, Notizen und Erinnerungstermine bleiben erhalten. Irssi protokolliert unabhängig davon. **`/matrix profile reset` wirkt sofort.**

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Aktuelle Einstellungen unverändert lassen. |
| Reset default | Aktion | [Werkseinstellungen](#factory57) · Auto Save, Logging, Privacy Timer, Auto Privacy → Off |

<a name="menu-nick-menu"></a>

### Nickname context menu

- **Pfad:** [i] → Channel Overview → People → @nickname
- **Pfad:** [i] → Channel Overview → People → +nickname
- **Pfad:** Nickname context menu

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Query | Aktion | Privatgespräch mit dem ausgewählten Nick öffnen. |
| WHOIS | Aktion | Benutzerinformationen anfordern. Ausgabe folgt Menu → Nicknames → WHOIS. |
| Ping | Aktion | CTCP-PING-Anfrage zur Messung der Antwortzeit senden. |
| Version | Aktion | IRC-Clientversion des Benutzers anfordern. |
| [Nick colour >](#menu-nick-colour) | Öffnet Untermenü | Eine Farbe nur für diesen Nick auf dieser Verbindung vergeben oder entfernen. |
| Copy nick | Aktion | Kopieren des Nicks in die Terminalzwischenablage anfordern. Das Terminal kann OSC-52-Schreibvorgänge ablehnen. Auswahl mit Shift ist eine Alternative. |
| [Ignore >](#menu-ignore) | Öffnet Untermenü | Zu ignorierende Nachrichtenarten für diesen Nick auf dieser Verbindung wählen. |
| [Kick...](#menu-kick) | Öffnet Untermenü | Nick nach Bestätigung aus dem Kanal entfernen. erfordert Operatorrechte. |
| [Op... / Deop...](#menu-nick-op) | Öffnet Untermenü | Operatorstatus des ausgewählten Mitglieds vergeben oder entfernen. Die sichtbare Option hängt vom aktuellen Rang ab. |
| [Voice... / Devoice...](#menu-nick-voice) | Öffnet Untermenü | Voice für das ausgewählte Mitglied vergeben oder entfernen. |
| Close | Aktion | Nickmenü schließen. Auch [x] im Titel schließt es. |

<a name="menu-nick-colour"></a>

### Individual nick colour

- **Pfad:** [i] → Channel Overview → People → @nickname → Nick colour >
- **Pfad:** [i] → Channel Overview → People → +nickname → Nick colour >
- **Pfad:** Nickname context menu → Nick colour >

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green · **Auto** | Auto entfernt die individuelle Einstellung. Style folgt dem Thema. eine benannte oder nummerierte Farbe setzt diesen Nick individuell. Das Menü bleibt während der Vorschau geöffnet. Der Titel [List] kennzeichnet reine Listenfarbe. Eine Farbauswahl reaktiviert diesen Nick nach einem Stilwechsel. |

<a name="menu-ignore"></a>

### Ignore >

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore >
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore >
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

### Ignore · Private messages

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore > → Private messages
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore > → Private messages
- **Pfad:** Nickname context menu → Ignore > → Private messages

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-public"></a>

### Ignore · Channel text

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore > → Channel text
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore > → Channel text
- **Pfad:** Nickname context menu → Ignore > → Channel text

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-notices"></a>

### Ignore · Notices

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore > → Notices
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore > → Notices
- **Pfad:** Nickname context menu → Ignore > → Notices

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-ctcps"></a>

### Ignore · CTCP

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore > → CTCP
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore > → CTCP
- **Pfad:** Nickname context menu → Ignore > → CTCP

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-actions"></a>

### Ignore · Actions

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore > → Actions (/me)
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore > → Actions (/me)
- **Pfad:** Nickname context menu → Ignore > → Actions (/me)

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-all"></a>

### Ignore · Ignore all

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore > → Ignore all...
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore > → Ignore all...
- **Pfad:** Nickname context menu → Ignore > → Ignore all...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-ig-clear"></a>

### Ignore · Clear filters

- **Pfad:** [i] → Channel Overview → People → @nickname → Ignore > → Clear filters...
- **Pfad:** [i] → Channel Overview → People → +nickname → Ignore > → Clear filters...
- **Pfad:** Nickname context menu → Ignore > → Clear filters...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Ignore | Aktion | Zurückgehen, ohne anzuwenden. |
| On network | Nur Anzeige | Zeigt die betroffene Verbindung. |
| Filter type | Nur Anzeige | Zeigt, welcher Filter geändert wird. |
| Confirm ignore / Confirm removal | Aktion | Geplanten Filter oder dessen Entfernung anwenden. Aktuelle Regel zuerst erneut prüfen. |

<a name="menu-kick"></a>

### Kick...

- **Pfad:** [i] → Channel Overview → People → @nickname → Kick...
- **Pfad:** [i] → Channel Overview → People → +nickname → Kick...
- **Pfad:** Nickname context menu → Kick...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Cancel | Aktion | Nichts unternehmen. |
| From channel | Nur Anzeige | Ausgewählten Kanal bestätigen. |
| Confirm kick | Aktion | Ausgewähltes aktuelles Mitglied kicken, wenn weiterhin berechtigt. |

<a name="menu-nick-op"></a>

### Op / Deop confirmation

- **Pfad:** [i] → Channel Overview → People → @nickname → Op... / Deop...
- **Pfad:** [i] → Channel Overview → People → +nickname → Op... / Deop...
- **Pfad:** Nickname context menu → Op... / Deop...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Back | Aktion | Zurückkehren, ohne den Rang zu ändern. |
| On channel | Nur Anzeige | Zielkanal. |
| Confirm Op | Aktion | +o für dieses Mitglied senden, sofern weiterhin erlaubt. |
| Confirm Deop | Aktion | -o für dieses Mitglied senden, sofern weiterhin erlaubt. |

<a name="menu-nick-voice"></a>

### Voice / Devoice confirmation

- **Pfad:** [i] → Channel Overview → People → @nickname → Voice... / Devoice...
- **Pfad:** [i] → Channel Overview → People → +nickname → Voice... / Devoice...
- **Pfad:** Nickname context menu → Voice... / Devoice...

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| < Back | Aktion | Zurückkehren, ohne den Rang zu ändern. |
| On channel | Nur Anzeige | Zielkanal. |
| Confirm Voice | Aktion | +v für dieses Mitglied senden, sofern weiterhin erlaubt. |
| Confirm Devoice | Aktion | -v für dieses Mitglied senden, sofern weiterhin erlaubt. |

<a name="menu-cm-stats"></a>

### Statistics

- **Pfad:** [i] → Channel Overview → Statistics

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
| Nickname and count | Nur Anzeige | Bis zu drei aktivste Sprecher nach Nachrichtenanzahl. No messages bei leerer Liste. |

<a name="menu-inbox-panel"></a>

### Inbox panel

- **Pfad:** Inbox panel

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| INBOX (count) | Nur Anzeige | Zeigt ungelesene PMs und Erwähnungen, älteste dringende Einträge zuerst. [x] schließt den Bereich. |
| UNREAD (count) | Nur Anzeige | Alternative Ansicht über /inbox all oder /matrix unread. schließt auch gewöhnliche ungelesene Kanäle ein. |
| Message preview | Aktion | Auf einen Eintrag klicken, um das Gespräch zu öffnen und den ersten ungelesenen PM anzuzeigen, falls verfügbar. Zeigt Zeit, Netzwerk, Typ, Anzahl, Fensternummer und Nick/Kanal. Verborgene Kanäle haben maskierte Namen ohne Vorschau. stummgeschaltete Kanäle werden ausgelassen. |
| Page [>] | Aktion | Nächste Seite. Mausrad oder /inbox prev und /inbox more funktionieren ebenfalls. |
| All caught up | Nur Anzeige | Keine passenden ungelesenen Gespräche. |

<a name="menu-privacy-panel"></a>

### Privacy button / Notifications

- **Pfad:** Privacy button / Notifications

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Privacy OFF / Privacy ON | Aktion | Untere Schaltfläche anklicken, um Chats zu maskieren oder wiederherzustellen. Während der Aktivierung sind Chatinhalte verborgen und normale Eingaben blockiert. Benachrichtigungssummen je Netzwerk bleiben sichtbar. Unlock setzt diese Zähler zurück. Protokollierung läuft weiter, falls aktiviert. |
| Notifications | Nur Anzeige | Neue angenommene Privatnachrichten je Netzwerk seit Beginn von Privacy. Dieser Bereich zeigt weder Nick noch Nachrichtenvorschau. |

<a name="menu-away-edit"></a>

### Away text editor (Away reason / NOTICE text)

- **Pfad:** Away text editor (Away reason / NOTICE text)

| Option | Werte / Standard | Funktion |
| --- | --- | --- |
| Save | Aktion | Bearbeiteten Text speichern (Enter). |
| Use default | Aktion | Benutzerdefinierten Text löschen und eingebaute Nachricht wiederherstellen. |
| Cancel | Aktion | Vorherigen Eingabeentwurf wiederherstellen, ohne die Einstellung zu ändern. |
