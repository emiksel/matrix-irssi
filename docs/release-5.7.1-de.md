# MATRIX 5.7.1 FINAL · Versionshinweise

[EN](release-5.7.1.md) · [PL](release-5.7.1-pl.md) · **DE** · [IT](release-5.7.1-it.md)

[Handbuch](user-guide-de.md) · [Menüübersicht](menu-map-de.md) · [Befehle](commands-de.md) · [Tests](testing-5.7.1.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1)

## Irssi-Protokollierung · [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Umstieg von 5.7.0** · Prüfe `/matrix logs status`. MATRIX verwendet jetzt die globale Irssi-Einstellung `autolog`. Falls bisher nur MATRIX deine Gespräche protokolliert hat, prüfe die Auswahl der Gespräche und aktiviere die Aufzeichnung mit `/matrix logs on`. Mit `/save` speicherst du deine Irssi-Einstellungen.

**Menu → System → Logs → Logging** steuert die automatische Protokollierung in Irssi. Änderungen über `/set autolog` erscheinen sofort im Menü. Der Status zeigt den Schalter an. Er prüft keine Schreibrechte für einzelne Dateien.

| MATRIX | Irssi |
| --- | --- |
| `/matrix logs on` | `/set autolog ON` |
| `/matrix logs off` | `/set autolog OFF` |
| `/matrix logs status` | `/set autolog` |

Prüfe vor dem Einschalten die Dateinamen mit `/set autolog_path`, die Nachrichtentypen mit `/set autolog_level` und die Ausnahmen mit `/set autolog_ignore_targets`. Irssi kann auch ausgeblendete Kanäle, private Nachrichten und Gespräche bei aktiver Privacy-Funktion speichern. MATRIX maskiert keine Wörter oder Zugangsdaten im Nachrichtentext mehr. Separat geöffnete Protokolle siehst du mit `/log`. Sie können bei ausgeschaltetem autolog aktiv bleiben.

Das bisherige Archiv `matrix/logs/` und die Datei `matrix/logging.json` bleiben unverändert. MATRIX rotiert und löscht keine Protokolle mehr. Kategorien und Aufbewahrungsfristen werden nicht übernommen. Die Grenzen für Dateinamen hängen von Irssi und dem Dateisystem ab. Prüfe bei Problemen Pfad und Schreibrechte. Mit `/reload` gilt wieder der gespeicherte Wert von autolog.

## MATRIX 5.7.0 → 5.7.1

**Neu laden** · Bei unveränderten Einstellungen behält `/reload` Red Pill, Entwürfe, Fensternummern, die letzte gültige Aktion für `/matrixundo`, Farben und Ausrichtung bei. Beim erneuten Laden war in den Tests kein blauer Streifen neben der Trennlinie zu sehen. Kompakte Menüs behalten ihre Seite. Auf der Festplatte gespeicherte Änderungen werden weiterhin eingelesen.

**Maus** · In den geprüften Fällen fügt ein Klick nach Esc keine Koordinaten wie `0;126;28M` mehr in die Eingabezeile ein. Geprüft wurden auch fehlende Tastenzuordnungen und aufgeteilte Sequenzen. Die Bestätigung beim Einfügen bleibt erhalten.

**GNU Screen** · MATRIX prüft weitere Installationsverzeichnisse und vertrauenswürdige absolute Pfade in `PATH`. Die Ermittlung der Terminalgröße berücksichtigt Betriebssystem und Perl-Architektur. Prüfe nach einer Größenänderung oder nach `screen -r` die rechte Nickliste und die Maus mit `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

## Aktualisierung

Sichere die Konfiguration und `~/.irssi/matrix/`. Verwende nur eine aktive Kopie. Entferne den alten Link aus autorun. Prüfe `/script list` und entlade das alte Skript mit dem angezeigten Namen, zum Beispiel `/script unload matrix_5_7_0`. Lade die neue Datei in ein leeres Verzeichnis und prüfe sie.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl &&
printf '%s\n' '800028aa2db154b1c2cd0e75a7e3405c647bb69f31824cbdf5d468f7427db2c9  matrix-5.7.1.pl' | sha256sum -c - &&
install -Dm644 matrix-5.7.1.pl "$HOME/.irssi/scripts/matrix-5.7.1.pl"
```

**Irssi**

```text
/script load matrix-5.7.1.pl
/matrix doctor
/matrix logs status
```

## [Überprüfung](testing-5.7.1.md)

Der 30-minütige Vergleich lief auf Debian 13 mit Irssi 1.4.5 direkt und in GNU Screen 4.9.1. Die Nachrichten kamen von lokalen IRC-Servern. Für andere Systeme wurden die ioctl-Werte mit den Definitionen abgeglichen. macOS, BSD und native Windows-Terminals wurden nicht live getestet.

[matrix-5.7.1.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl) · [MATRIX-5.7.1-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/MATRIX-5.7.1-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/SHA256SUMS)
