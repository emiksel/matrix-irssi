# MATRIX 5.5.0 FINAL · Versionshinweise

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-de.md)

Chat und Privacy haben eigene Effekte. MATRIX merkt sich zwei Paletten, stellt die Leseposition nach Privacy wieder her und nimmt erkannte Server-NOTICE von den Spamzählern aus.

## Terminalfarben

Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

`/matrix colours` zeigt den aktuellen Modus. `/matrix colours 256` stellt die erweiterte Palette wieder her. `/matrix colours auto` wertet `TERM` aus Sicht von Irssi aus, auch in GNU Screen. Die Wahl gilt für die gesamte Sitzung. ANSI 16 nutzt die Palette des Terminals. Die genauen Farbtöne hängen von dessen Einstellungen ab.

Beim ersten Wechsel zu ANSI 16 wählt MATRIX die nächstliegenden normalen oder hellen Farben. Jede Palette speichert Stil und Farben getrennt. Bei schmaler Seitenleiste heißt die Option Mode. `[x]` kennzeichnet die Auswahl. Erstelle mit **Save As** ein Profil. Nutze danach **Save Matrix** oder **Auto Save**. Der Irssi-Befehl `/save` allein speichert kein MATRIX-Profil.

## Menu · Sidebar · Nicklist

Appearance enthält Stil, Farbmodus und Cursor. In Sidebar lassen sich Network brackets, Status brackets, Channel separator und Selection lines getrennt einstellen. Dividers steuert die senkrechte Linie. Bei wenig Platz heißen die Einträge Network [], Status [], Channel / und Selection. Back kehrt zur vorherigen Menüseite zurück.

Nicklist bündelt Anzeige, Sortierung, Breite und Rangfarben. Wähle Activity unter Nick order, um Activity limit und Activity timeout zu sehen. Needs Screen weist auf das erforderliche GNU Screen hin. FIFO wird getrennt gesteuert. Unter Nicknames findest du My nick colour, Ausrichtung und WHOIS-Ziel.

Unter Colour settings ändert CLOCK → Colour die Zeitstempel in Kanälen und privaten Gesprächen. INFO BAR, Messages, Events, Event details und INPUT haben eigene Einstellungen. Das Verzeichnis nennt die Auswahl im 256-Farben-Modus. ANSI 16 bietet `c0` bis `c15` sowie passende automatische oder vererbte Werte.

## Privacy

**Menu → Automation → Privacy** enthält eigene Einstellungen für Rain, Stars und Clock. Geschwindigkeit, Dichte, Helligkeit und Häufigkeit der Lichtblitze sind unabhängig von den Chat-Effekten. Für Uhrzeit und Datum gibt es eigene Farben und für die Uhr ein eigenes Format. Effect Off verdeckt den Chat weiterhin.

Nach Privacy erscheint wieder die aktuelle Ansicht oder die Leseposition, auch bei umgebrochenen Zeilen und nach `/clear`. Wählst du innerhalb von zwei Sekunden einen Kanal, beginnen Fensterwechsel und Window-Animation in derselben Aktualisierung. Eine ungelesene Erwähnung hat Vorrang. Die eingestellte Dauer bleibt erhalten.

## Notes · REMINDER

Neue Notizbücher verwenden **Local**, die Zeitzone des Irssi-Prozesses. Zone wechselt zwischen Local → UTC → Europe/London. Gespeicherte Zeitzonen und Erinnerungszeitpunkte bleiben erhalten. Die Hinweisfarbe wird je Palette sofort gespeichert und gilt für alle Profile.

## PRV-GUARD · Servermeldungen

Erkannte Server-NOTICE werden an Irssi übergeben, bevor PRV-GUARD die Zähler aktualisiert. Die PM-, NOTICE- und CTCP-Limits für Benutzer und die Ignorierregeln von Irssi gelten weiterhin. Status wählt den Server des jeweiligen Netzwerks im gemeinsamen Fenster 1.

## Verschieben und Rückgängig · GNU Screen · Logs

Bei aktivem `matrix_order_autosave` wird die Reihenfolge 1,1 Sekunden nach dem letzten Verschieben oder Rückgängigmachen gespeichert. Privacy und offene Kanal- oder Notizeditoren verzögern den Vorgang. Beim Entladen oder Beenden versucht MATRIX sofort zu speichern. Bei einem erzwungenen Abbruch kann die letzte Änderung verloren gehen.

Die Nickliste in GNU Screen kehrt nach Größenänderungen schneller zurück. Klickbereiche bleiben auch bei breiten Kanallisten ausgerichtet. Ein Palettenwechsel bricht eine laufende Mausgeste ab. Der Logfilter erkennt sensible Befehle auch mit Tabulatoren.

## Installation

Sichere das gesamte Verzeichnis `~/.irssi/matrix/` einschließlich `profile-ansi16.json` und `notes-ansi16.json`, sofern vorhanden. Gespeicherte Farbmodi bleiben aktiv. Ältere Profile übernehmen fehlende Privacy-Werte aus vorhandenen Effekten. Teste ein neues Profil, bevor du dein gewohntes überschreibst.

[matrix-5.5.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/matrix-5.5.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/MATRIX-5.5.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/SHA256SUMS)

```sh
sha256sum -c SHA256SUMS
```

```text
/script list
```

Entlade vor dem Laden von 5.5.0 die alte Version unter dem angezeigten Namen. Bleibt Status in History, wähle das Fenster und gib `/scrollback end` ein.

```text
/script load matrix-5.5.0.pl
/matrix doctor
/matrix colours
```

**SHA-256** · `371ac395b3483f121de9f19b8ee3f536d85c5d3b44352d5980da12a22051e10d`

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/user-guide-de.md#ch-03) · [Menüübersicht](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/menu-map-de.md) · [Skriptübersicht](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/source-map-de.md) · [Entwicklungsplan](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/roadmap-de.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/testing-5.5.0.md) · [5.4.0 → 5.5.0](https://github.com/emiksel/matrix-irssi/compare/v5.4.0...v5.5.0)
