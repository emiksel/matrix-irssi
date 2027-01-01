# MATRIX · Entwicklungsplan

[EN](roadmap.md) · [PL](roadmap-pl.md) · [IT](roadmap-it.md) · **DE**

[Versionshinweise](release-5.9.0-de.md) · [Menüübersicht](menu-map-de.md) · [Skriptübersicht](source-map-de.md) · [CHANGELOG](../CHANGELOG.md)

## [5.9.0 FINAL](release-5.9.0-de.md) · 2027-01-01

Klicke mit der rechten Maustaste auf einen Kanal in der Seitenleiste. **Sticky Vertical** fixiert ihn links, **Sticky Horizontal** oben. Weitere Kanäle öffnen sich im freien Bereich.

<a id="für-571-geplant"></a>

## 5.7.1 FINAL · 2026-12-31

**Umstieg von 5.7.0** · Prüfe `/matrix logs status`. MATRIX verwendet jetzt die globale Irssi-Einstellung `autolog`. Falls bisher nur MATRIX deine Gespräche protokolliert hat, prüfe die Auswahl der Gespräche und aktiviere die Aufzeichnung mit `/matrix logs on`. Mit `/save` speicherst du deine Irssi-Einstellungen. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Neu laden** · Bei unveränderten Einstellungen behält `/reload` Red Pill, Entwürfe, Fensternummern, die letzte gültige Aktion für `/matrixundo`, Farben und Ausrichtung bei. Beim erneuten Laden war in den Tests kein blauer Streifen neben der Trennlinie zu sehen. Kompakte Menüs behalten ihre Seite. Auf der Festplatte gespeicherte Änderungen werden weiterhin eingelesen.

**Maus** · In den geprüften Fällen fügt ein Klick nach Esc keine Koordinaten wie `0;126;28M` mehr in die Eingabezeile ein. Geprüft wurden auch fehlende Tastenzuordnungen und aufgeteilte Sequenzen. Die Bestätigung beim Einfügen bleibt erhalten.

**GNU Screen** · MATRIX prüft weitere Installationsverzeichnisse und vertrauenswürdige absolute Pfade in `PATH`. Die Ermittlung der Terminalgröße berücksichtigt Betriebssystem und Perl-Architektur. Prüfe nach einer Größenänderung oder nach `screen -r` die rechte Nickliste und die Maus mit `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

[Versionshinweise](release-5.7.1-de.md) · [Tests](testing-5.7.1.md)

## 5.7.0 FINAL · 2026-12-30

Mit **Strg+R** nutzt du in einem Kanal oder privaten Gespräch die volle Breite von Irssi. Während du liest, Text markierst oder schreibst, kommen weiterhin Nachrichten an. **Strg+B** oder **Strg+R** bringt die MATRIX-Seitenleisten zurück.

Am Desktop steht **Profiles** jetzt vor **System**. Unter Help schließt **Menu → System → Take the Red Pill** (Strg+R) das Menü ab. Bei wenig Platz steht dort **Red Pill**. GNU Screen erscheint nur in einer Screen-Sitzung. Mobile behält die bisherige Reihenfolge ohne Red Pill.

Nach **Esc** und einem Mausklick konnte eine SGR-Maussequenz in der Eingabe landen. MATRIX erkennt diese Meldung auch in mehreren Teilen. Bei Bracketed Paste lösen eingefügte Steuerzeichen keinen Ansichtswechsel aus. Irssi bestätigt weiterhin mehrzeilige Eingaben. Save As und Rename prüfen den ganzen eingefügten Namen und verlangen eine eigene Bestätigung. Beim Entladen kehren die ursprünglichen Leisten, die Uhr und das Design zurück.

[Versionshinweise](release-5.7.0-de.md) · [Tests](testing-5.7.0.md)

Sehr lange Namen von Netzwerken oder Gesprächen stoppen die Protokollierung in MATRIX nicht mehr. Wartende Einträge anderer Gespräche bleiben erhalten. Bei Aktionen wie `* oper waves` bleibt der Nick sichtbar. MATRIX blendet vertrauliche Inhalte und mehrdeutige Formulierungen wie `secret recipe` weiterhin aus. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

## 5.6.0 HOTFIX · 2026-12-29

**Windows Terminal** · Wenn ein kurzer Link einen längeren ersetzte, unterstrich Windows Terminal mitunter auch Leerstellen oder meldete „Invalid URI“. Sobald ein Link erscheint, seine Position wechselt oder verschwindet, pausiert MATRIX die Anzeige von Rain und Stars für 200 ms. So kann das Terminal die Links neu erkennen. Normal und Fast behalten ihre Geschwindigkeit. Du kannst weiterhin schreiben und Nachrichten empfangen.

**Privacy** · Der Hinweis zum Entsperren und zu Ctrl+U entfällt in der Privacy-Ansicht. Gib `/matrix privacy off` ein und drücke die Eingabetaste, um zum Chat zurückzukehren. Bei einem Tippfehler löscht Ctrl+U den angefangenen Befehl. Gespeicherte Einstellungen bleiben erhalten.

## Veröffentlicht in 5.6.0 FINAL · 2026-12-29

- [x] **Mobile · SSH** MATRIX passt sich an schmale Terminals an, auch bei SSH auf dem Smartphone. Mit `/matrix mobile status` prüfst du Größe und Ansicht. Desktop bietet das vollständige Menü. Mobile schafft mehr Platz für den Chat, blendet die Seitenleiste aus und pausiert die Screen-Nickliste und die Animationen.
- [x] **Touch · `/mm`** Tippe auf **[#]**, um die nach Netzwerk gruppierten Gespräche zu öffnen. **PM** und **@** zeigen Hinweise an, **R** fällige Erinnerungen. Das Terminal muss Mausereignisse übertragen. Zur Textauswahl schließe die Ansicht und probiere `/matrix mobile touch off`. Die Desktop-Maus bleibt separat einstellbar.
- [x] **Notes · Reminder** Gib nach `/mm remind 30` den Text ein. Drücke die Eingabetaste zum Prüfen und nach Aufforderung erneut zum Speichern. Die 30 Minuten beginnen beim Speichern. Esc oder `/cancel` verwirft die Eingabe. Beim Bestätigen einer Erinnerung bleibt die Notiz erhalten.
- [x] **Privacy** Auto Privacy pausiert in Mobile. Der einmalige Timer und die manuelle Sperre bleiben verfügbar. Eine Größenänderung hebt die Sperre nicht auf. Mit `/matrix privacy off` entsperrst du die Ansicht. IRC-Verkehr und aktivierte Protokollierung können im Hintergrund weiterlaufen.
- [x] **Sidebar → Channels** Mit **Active indicator** stellst du **Active arrow** und **Selection lines** gemeinsam ein. Beide lassen sich weiterhin einzeln ändern. **Mixed** zeigt abweichende Werte an und ist keine wählbare Farbe. **Default** setzt beide zurück, **Style** übernimmt den Akzent des Stils. Active channel hat eine eigene Farbe. Selection lines ist von Panel zu Channels gewandert und gilt weiterhin für private Nachrichten. Die senkrechte Trennlinie, der Schrägstrich am Kanal und die Netzwerkklammern bleiben getrennt einstellbar. Bei wenig Platz erscheinen Indicator, Selection und Typing FX.
- [x] **Effects → Typing Effects** **Typing Effects** enthält Enabled, Colour und Flash time sowie **Cursor** (Shape, Colour) und **Input** (Prompt, Input text). Cursor und Text bleiben bei deaktiviertem Blitzeffekt einstellbar. Die Einträge aus Appearance und Colour settings behalten ihre gespeicherten Werte.
- [x] **Nicklist → Colours → Divider** **Follow Sidebar** verwendet die Farbe von Panel → Dividers auch bei ausgeblendeter Seitenleiste. **Default** stellt das bisherige Präfix wieder her, **Style** folgt der Akzentfarbe und **Off** blendet die zusätzliche Linie aus. Eine gewählte Palettenfarbe bleibt unabhängig. Die Linie nutzt die vorhandene Präfixspalte bis zur letzten verfügbaren Zeile. Eigener Präfixtext hat Vorrang.
- [x] **Irssi · `/reload`** Nach `/reload` bleibt der normale Irssi-Fensterrand dunkel. Der zusätzliche blaue Balken neben der Seitenleiste entfällt. Eigene Themes behalten ihren Rand. Beim Entladen stellt Irssi das ursprüngliche Erscheinungsbild wieder her.
- [x] **IRC · PageUp** Beim schnellen Netzwerkwechsel prüft MATRIX das Zielgespräch genauer. Größenänderungen erhalten Entwurf und Cursorposition. Nach dem Entsperren von Privacy werden Leseposition, PageUp-Verhalten und Desktop-Leisten wiederhergestellt. Der Einfügeschutz bleibt aktiv.

## Veröffentlicht in 5.5.0 FINAL · 2026-12-28

- [x] **Terminalfarben** · Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

- [x] **Menu · Sidebar · Nicklist** · Appearance enthält Stil, Farbmodus und Cursor. In Sidebar lassen sich Network brackets, Status brackets, Channel separator und Selection lines getrennt einstellen. Dividers steuert die senkrechte Linie. Bei wenig Platz heißen die Einträge Network [], Status [], Channel / und Selection. Back kehrt zur vorherigen Menüseite zurück.

- [x] **Privacy** · **Menu → Automation → Privacy** enthält eigene Einstellungen für Rain, Stars und Clock. Geschwindigkeit, Dichte, Helligkeit und Häufigkeit der Lichtblitze sind unabhängig von den Chat-Effekten. Für Uhrzeit und Datum gibt es eigene Farben und für die Uhr ein eigenes Format. Effect Off verdeckt den Chat weiterhin.

- [x] **Notes · REMINDER** · Neue Notizbücher verwenden **Local**, die Zeitzone des Irssi-Prozesses. Zone wechselt zwischen Local → UTC → Europe/London. Gespeicherte Zeitzonen und Erinnerungszeitpunkte bleiben erhalten. Die Hinweisfarbe wird je Palette sofort gespeichert und gilt für alle Profile.

- [x] **PRV-GUARD** · Erkannte Server-NOTICE werden an Irssi übergeben, bevor PRV-GUARD die Zähler aktualisiert. Die PM-, NOTICE- und CTCP-Limits für Benutzer und die Ignorierregeln von Irssi gelten weiterhin. Status wählt den Server des jeweiligen Netzwerks im gemeinsamen Fenster 1.

- [x] **Verschieben und Rückgängig** · Bei aktivem `matrix_order_autosave` wird die Reihenfolge 1,1 Sekunden nach dem letzten Verschieben oder Rückgängigmachen gespeichert. Privacy und offene Kanal- oder Notizeditoren verzögern den Vorgang. Beim Entladen oder Beenden versucht MATRIX sofort zu speichern. Bei einem erzwungenen Abbruch kann die letzte Änderung verloren gehen.

- [x] **GNU Screen · Logs** · Die Nickliste in GNU Screen kehrt nach Größenänderungen schneller zurück. Klickbereiche bleiben auch bei breiten Kanallisten ausgerichtet. Ein Palettenwechsel bricht eine laufende Mausgeste ab. Der Logfilter erkennt sensible Befehle auch mit Tabulatoren.

## Veröffentlicht in 5.4.0 FINAL · 2026-12-27

- [x] **Kanalsteuerung** · Der aktive Pfeil hat eine eigene Farbe. Über `[i]` lassen sich Kanäle ausblenden, parken oder stummschalten sowie Thema, Schlüssel, Limit und Zugriffslisten bearbeiten. Prüfe vor dem Bestätigen ein bis drei Modusänderungen. Channel Overview enthält Information, People und Statistics.

- [x] **Maus und Berechtigungen** · Ein Klick wählt den Kanal. Wiederholte Linksklicks blenden ihn weder aus noch schalten sie ihn stumm. Das Schließen hat eine eigene Bestätigung. People trennt die vom Netzwerk gemeldeten IRC-Operatoren von Kanalrechten.

- [x] **Sichtbare Ereignisse** · JOIN, PART, QUIT und Netsplits lassen sich global oder pro Kanal einblenden. Neben gemeinsamen Detailfarben gibt es getrennte Ident@Host-Farben für JOIN, PART und QUIT.

- [x] **Notizen und Erinnerungen** · Notizen sind lokal und netzübergreifend. Erstelle, ändere oder lösche Notizen, wähle Zeitzone und Hinweisfarbe, bestätige Erinnerungen und prüfe überfällige Termine.

- [x] **Privacy und Wiederherstellung** · Ein einmaliger Timer oder lokale Inaktivität aktiviert Privacy. Erinnerungen warten bis zur Entsperrung. Kleine Fenster, scrollbare Bereiche, Netzwerkwechsel, die Seitenleiste und gespeicherte Profile werden besser unterstützt.

## Nächste Schritte · SSH

- [ ] Drehung, Tastatur, Berührung, Scrollen, Auswahl und Einfügen über SSH müssen noch auf echten iOS- und Android-Geräten geprüft werden. Notiere Client, Terminalgröße und Mobile-Status.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Nenne Terminal, Betriebssystem, Fenstergröße und Schritte zum Nachstellen. Entferne vorher persönliche Daten.
