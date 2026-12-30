# MATRIX 5.7.0 FINAL · Versionshinweise

[EN](release-5.7.0.md) · [PL](release-5.7.0-pl.md) · **DE** · [IT](release-5.7.0-it.md)

[Handbuch](user-guide-de.md) · [Menüübersicht](menu-map-de.md) · [Befehle](commands-de.md) · [Tests](testing-5.7.0.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.0)

[matrix-5.7.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl) · [MATRIX-5.7.0-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-FINAL.zip) · [MATRIX-5.7.0-Website.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-Website.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/SHA256SUMS)

## Änderungen seit 5.6.0 HOTFIX

Mit **Strg+R** nutzt du in einem Kanal oder privaten Gespräch die volle Breite von Irssi. Während du liest, Text markierst oder schreibst, kommen weiterhin Nachrichten an. **Strg+B** oder **Strg+R** bringt die MATRIX-Seitenleisten zurück.

Am Desktop steht **Profiles** jetzt vor **System**. Unter Help schließt **Menu → System → Take the Red Pill** (Strg+R) das Menü ab. Bei wenig Platz steht dort **Red Pill**. GNU Screen erscheint nur in einer Screen-Sitzung. Mobile behält die bisherige Reihenfolge ohne Red Pill.

Red Pill blendet beide Seitenleisten aus und stellt Irssi-Design, Uhr, Statusleisten und Textauswahl wieder her. Rechts in der Themenleiste steht **Take the Blue Pill [Ctrl+B]**. Bei 20–39 Spalten siehst du nur das Kürzel. Unter 20 Spalten oder ohne Themenleiste entfällt der Hinweis. Das Thema auf dem Server bleibt unverändert. Beide Kürzel schalten im Desktop-Chat in beide Richtungen. Schließe vorher offene Editoren und Dialoge.

**Alt+← / Alt+→** wechselt in MATRIX zwischen privaten Gesprächen. In Red Pill durchläufst du zyklisch die verbundenen Kanäle nach Fensternummer, ohne Status und private Fenster. Falls das Terminal die Tasten abfängt, verwende `/matrixnavleft` und `/matrixnavright`. Entwürfe und Cursorpositionen bleiben beim jeweiligen Gespräch, auch bei gleichnamigen Kanälen in verschiedenen Netzen.

## Kopieren und Einfügen in Red Pill

Markiere die Unterhaltung mit der linken Maustaste ohne Umschalt oder Alt. Lass die Statusleisten aus.

- **Windows Terminal, manuell** · Klicke bei aktiver Auswahl einmal rechts auf eine freie Stelle. Wähle gegebenenfalls Kopieren. **Umschalt + Rechtsklick** kann Zeilen mit Leerzeichen verbinden, sodass zwei Spalten entstehen.
- **Windows Terminal, automatisch** · Aktiviere unter Einstellungen → Interaktion das automatische Kopieren (`"copyOnSelect": true`). Lass die linke Taste los. Ein weiterer Rechtsklick kann bereits einfügen.
- **PuTTY und KiTTY für Windows** · Markiere und lass die Taste los. Prüfe bei Bedarf Window → Selection → Auto-copy selected text to system clipboard. Ein Rechtsklick fügt üblicherweise ein.
- **Kontrolle** · Füge drei kurze Nachrichten in einen Editor ohne Zeilenumbruch ein. Terminal und GNU Screen bestimmen die Umbrüche. MATRIX setzt umgebrochene Zeilen nicht selbst zusammen.
- **In Irssi** · Prüfe das Ziel. Üblich sind Strg+Umschalt+V in Windows Terminal und Umschalt+Einfg in PuTTY/KiTTY. Bei der mehrzeiligen Abfrage zeigt Strg+P die Vorschau, Strg+C bricht ab und Strg+K sendet.

## Gespräche und Nummerierung

Im Desktop-Modus gruppiert MATRIX normale Kanalfenster nach Netz und ordnet private Fenster dahinter ein. Beim Betreten und Verlassen können sich die Nummern nachfolgender Netze ändern. Der Verlauf leerer Fenster bleibt erhalten. Park (`/pin`) verschiebt einen Kanal in die Gruppe der angehefteten Kanäle am Anfang seines Netzes. `/unpin` stellt die frühere Position nach Möglichkeit wieder her. Benannte, fixierte und spezielle Fenster können Nummern belegen. Prüfe dies mit `/window list`.

## Korrekturen

**Lokale Protokolle** · Sehr lange Namen von Netzwerken oder Gesprächen stoppen die Protokollierung in MATRIX nicht mehr. Wartende Einträge anderer Gespräche bleiben erhalten. Bei Aktionen wie `* oper waves` bleibt der Nick sichtbar. MATRIX blendet vertrauliche Inhalte und mehrdeutige Formulierungen wie `secret recipe` weiterhin aus. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

Nach **Esc** und einem Mausklick konnte eine SGR-Maussequenz in der Eingabe landen. MATRIX erkennt diese Meldung auch in mehreren Teilen. Bei Bracketed Paste lösen eingefügte Steuerzeichen keinen Ansichtswechsel aus. Irssi bestätigt weiterhin mehrzeilige Eingaben. Save As und Rename prüfen den ganzen eingefügten Namen und verlangen eine eigene Bestätigung. Beim Entladen kehren die ursprünglichen Leisten, die Uhr und das Design zurück.

## Werkseinstellungen

Beim ersten Start prüft Auto den Wert von `TERM` in Irssi. Enthält er `256`, `direct` oder `truecolor`, wird die 256-Farben-Vorgabe geladen, sonst ANSI 16. Der Name des Programms, etwa PuTTY, ist nicht entscheidend. Prüfe `/matrix colours`. Mit `/matrix colours 16`, `/matrix colours 256` oder `/matrix colours auto` wechselst du sofort. Gespeicherte Einstellungen haben Vorrang. Save As erstellt ein benanntes Profil. `/save` in Irssi allein speichert es nicht.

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

## [Testumfang](testing-5.7.0.md)

Getestet mit Irssi unter Debian, direkt und in GNU Screen. Die Vorgängerversion wurde auch mit PuTTY GTK unter Linux geprüft. Die nativen Windows-Programme PuTTY, KiTTY und Windows Terminal sowie macOS und BSD wurden in dieser Testreihe nicht geprüft.

### SHA-256

```text
29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl
```
