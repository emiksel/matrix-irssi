# MATRIX 5.6.0 FINAL · Versionshinweise

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-de.md)

## Änderungen seit 5.5.0

**Mobile Auto · Touch On** · MATRIX passt sich an schmale Terminals an, auch bei SSH auf dem Smartphone. Mit `/matrix mobile status` prüfst du Größe und Ansicht. Desktop bietet das vollständige Menü. Mobile schafft mehr Platz für den Chat, blendet die Seitenleiste aus und pausiert die Screen-Nickliste und die Animationen.

Auto verlässt Desktop bei weniger als 90 Spalten oder 21 Zeilen. Die Rückkehr erfordert 100 Spalten **und** 24 Zeilen. Ab 40 × 14 verwendet Mobile die Ansicht Compact, darunter Safe, sobald ein Wert unterschritten wird. Die unterschiedlichen Schwellen vermeiden häufige Wechsel beim Öffnen der Tastatur. Beende die lokale Eingabe und bestätige oder verwerfe ausstehende Kanaländerungen vor dem Wechsel.

Tippe auf **[#]**, um die nach Netzwerk gruppierten Gespräche zu öffnen. **PM** und **@** zeigen Hinweise an, **R** fällige Erinnerungen. Das Terminal muss Mausereignisse übertragen. Zur Textauswahl schließe die Ansicht und probiere `/matrix mobile touch off`. Die Desktop-Maus bleibt separat einstellbar.

Das Kürzel `/mm` gilt nur in Mobile und nur, wenn es frei ist. Ist es belegt, nutze `/matrix mobile menu` oder ersetze `/mm` in den Beispielen durch `/matrix mobile`. Die Ansicht gilt für die laufende Skriptsitzung. Nach erneutem Laden startet Auto.

Gib nach `/mm remind 30` den Text ein. Drücke die Eingabetaste zum Prüfen und nach Aufforderung erneut zum Speichern. Die 30 Minuten beginnen beim Speichern. Esc oder `/cancel` verwirft die Eingabe. Beim Bestätigen einer Erinnerung bleibt die Notiz erhalten.

Auto Privacy pausiert in Mobile. Der einmalige Timer und die manuelle Sperre bleiben verfügbar. Eine Größenänderung hebt die Sperre nicht auf. Mit `/matrix privacy off` entsperrst du die Ansicht. IRC-Verkehr und aktivierte Protokollierung können im Hintergrund weiterlaufen.

## Menu → Sidebar → Channels

Mit **Active indicator** stellst du **Active arrow** und **Selection lines** gemeinsam ein. Beide lassen sich weiterhin einzeln ändern. **Mixed** zeigt abweichende Werte an und ist keine wählbare Farbe. **Default** setzt beide zurück, **Style** übernimmt den Akzent des Stils. Active channel hat eine eigene Farbe.

Selection lines ist von Panel zu Channels gewandert und gilt weiterhin für private Nachrichten. Die senkrechte Trennlinie, der Schrägstrich am Kanal und die Netzwerkklammern bleiben getrennt einstellbar. Bei wenig Platz erscheinen Indicator, Selection und Typing FX.

## Menu → Effects → Typing Effects

**Typing Effects** enthält Enabled, Colour und Flash time sowie **Cursor** (Shape, Colour) und **Input** (Prompt, Input text). Cursor und Text bleiben bei deaktiviertem Blitzeffekt einstellbar. Die Einträge aus Appearance und Colour settings behalten ihre gespeicherten Werte.

## Menu → Nicklist → Colours → Divider

**Follow Sidebar** verwendet die Farbe von Panel → Dividers auch bei ausgeblendeter Seitenleiste. **Default** stellt das bisherige Präfix wieder her, **Style** folgt der Akzentfarbe und **Off** blendet die zusätzliche Linie aus. Eine gewählte Palettenfarbe bleibt unabhängig. Die Linie nutzt die vorhandene Präfixspalte bis zur letzten verfügbaren Zeile. Eigener Präfixtext hat Vorrang.

Schwarz auf Schwarz bleibt unsichtbar. Probiere Style oder eine helle Farbe aus. Bei viel Verkehr in GNU Screen kann die zusätzliche Spalte mehr Terminaldaten erzeugen. Off verringert die Datenmenge.

## Irssi · Privacy · `/reload`

Nach `/reload` bleibt der normale Irssi-Fensterrand dunkel. Der zusätzliche blaue Balken neben der Seitenleiste entfällt. Eigene Themes behalten ihren Rand. Beim Entladen stellt Irssi das ursprüngliche Erscheinungsbild wieder her.

Beim schnellen Netzwerkwechsel prüft MATRIX das Zielgespräch genauer. Größenänderungen erhalten Entwurf und Cursorposition. Nach dem Entsperren von Privacy werden Leseposition, PageUp-Verhalten und Desktop-Leisten wiederhergestellt. Der Einfügeschutz bleibt aktiv.

## Terminalfarben

Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

`/matrix colours` zeigt den aktuellen Modus. `/matrix colours 256` stellt die erweiterte Palette wieder her. `/matrix colours auto` wertet `TERM` aus Sicht von Irssi aus, auch in GNU Screen. Die Wahl gilt für die gesamte Sitzung. ANSI 16 nutzt die Palette des Terminals. Die genauen Farbtöne hängen von dessen Einstellungen ab.

Beim ersten Wechsel zu ANSI 16 wählt MATRIX die nächstliegenden normalen oder hellen Farben. Jede Palette speichert Stil und Farben getrennt. Bei schmaler Seitenleiste heißt die Option Mode. `[x]` kennzeichnet die Auswahl. Erstelle mit **Save As** ein Profil. Nutze danach **Save Matrix** oder **Auto Save**. Der Irssi-Befehl `/save` allein speichert kein MATRIX-Profil.

## Tests und Einschränkungen

Der letzte Kandidat lief 60 Minuten in Irssi mit zwei lokalen IRC-Netzen und empfing alle 17 102 Nachrichten. In drei separaten Serien wurden Skript und Konfiguration jeweils 300-mal neu geladen. Physische Smartphones und native SSH-Apps wurden nicht getestet.

Nach vielen extremen Größenänderungen kann die Seitenleiste kurz verschwinden. Lade MATRIX vor einer manuellen rechten Fensterteilung. Ist ein langer Entwurf nur teilweise sichtbar, führen Ctrl+A und Ctrl+E zum Anfang und Ende. Prüfe vor dem Senden das Ziel.

## Installation und Aktualisierung

Ältere Profile behalten ihre Farben. Fehlt Divider, gilt Follow Sidebar. Erstelle mit Save As ein neues Profil. Lass nur eine Kopie von MATRIX aktiv.

Sichere das gesamte Verzeichnis `~/.irssi/matrix/` einschließlich `profile-ansi16.json` und `notes-ansi16.json`, sofern vorhanden. Gespeicherte Farbmodi bleiben aktiv. Ältere Profile übernehmen fehlende Privacy-Werte aus vorhandenen Effekten. Teste ein neues Profil, bevor du dein gewohntes überschreibst.

[matrix-5.6.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/matrix-5.6.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/MATRIX-5.6.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/SHA256SUMS)

`/script list` · Entlade vor dem Laden von 5.6.0 die alte Version unter dem angezeigten Namen. Bleibt Status in History, wähle das Fenster und gib `/scrollback end` ein.

Führe die Shell-Befehle in einem leeren Verzeichnis aus. Prüfe die Prüfsumme vor der Installation. Lade das Skript in Irssi und prüfe die Diagnose. Aktiviere den Autostart erst nach einem erfolgreichen manuellen Start.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/matrix-5.6.0.pl &&
printf '%s\n' '5ab365c10eae83ba3186a71980f36c5d15034611c18260d215af8c2810e3a5db  matrix-5.6.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.6.0.pl "$HOME/.irssi/scripts/matrix-5.6.0.pl"
```

**Irssi**

```text
/script load matrix-5.6.0.pl
/matrix doctor
/matrixhelp
```

**SHA-256** · `5ab365c10eae83ba3186a71980f36c5d15034611c18260d215af8c2810e3a5db`

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/user-guide-de.md#ch-03) · [Menüübersicht](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/menu-map-de.md) · [Skriptübersicht](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/source-map-de.md) · [Entwicklungsplan](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/roadmap-de.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/testing-5.6.0.md) · [5.5.0 → 5.6.0](https://github.com/emiksel/matrix-irssi/compare/v5.5.0...v5.6.0)
