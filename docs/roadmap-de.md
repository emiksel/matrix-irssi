# MATRIX · Entwicklungsplan

[EN](roadmap.md) · [PL](roadmap-pl.md) · [IT](roadmap-it.md) · **DE**

[Versionshinweise](release-5.5.0-de.md) · [Menüübersicht](menu-map-de.md) · [Skriptübersicht](source-map-de.md) · [CHANGELOG](../CHANGELOG.md)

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

Mobile SSH-Clients werden noch untersucht. Vor der Entscheidung über eine kompakte Ansicht stehen Tests mit schmalen Displays, Drehung, Touchbedienung, Bildschirmtastatur, Auswahl und Einfügen unter iOS und Android an. Ein Termin steht noch nicht fest.

- [ ] Desktop-Ansicht und bestehende Profile beibehalten.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Nenne Terminal, Betriebssystem, Fenstergröße und Schritte zum Nachstellen. Entferne vorher persönliche Daten.
