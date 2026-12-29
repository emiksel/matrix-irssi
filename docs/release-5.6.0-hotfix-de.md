# MATRIX 5.6.0 HOTFIX · Versionshinweise

[English](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix.md) · [Polski](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-pl.md) · [Italiano](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-it.md) · [Deutsch](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-de.md)

## Änderungen gegenüber 5.6.0 FINAL

**Windows Terminal** · Wenn ein kurzer Link einen längeren ersetzte, unterstrich Windows Terminal mitunter auch Leerstellen oder meldete „Invalid URI“. Sobald ein Link erscheint, seine Position wechselt oder verschwindet, pausiert MATRIX die Anzeige von Rain und Stars für 200 ms. So kann das Terminal die Links neu erkennen. Normal und Fast behalten ihre Geschwindigkeit. Du kannst weiterhin schreiben und Nachrichten empfangen.

**Privacy** · Der Hinweis zum Entsperren und zu Ctrl+U entfällt in der Privacy-Ansicht. Gib `/matrix privacy off` ein und drücke die Eingabetaste, um zum Chat zurückzukehren. Bei einem Tippfehler löscht Ctrl+U den angefangenen Befehl. Gespeicherte Einstellungen bleiben erhalten.

Falls du wegen der Links Slow gewählt hast, kannst du mit `/rain speed normal` oder `/rain speed fast` zurückwechseln. Standardfarben, Profile und Menüaufbau bleiben unverändert.

## Installation und Aktualisierung

Sichere dein Irssi-Verzeichnis. Ermittle mit `/script list` den Namen des aktiven MATRIX-Skripts und entlade es. Ersetze bei Bedarf den alten Autostart-Link. Lade nur eine Kopie.

[Perl](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/MATRIX-5.6.0-HOTFIX.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/SHA256SUMS)

**Linux**

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl &&
printf '%s\n' 'dd40aec6f7d3f200b2b89ddca5980720f1a10cc5f378173f463b1f1118a846b9  matrix-5.6.0-hotfix.pl' | sha256sum -c - &&
install -Dm644 matrix-5.6.0-hotfix.pl "$HOME/.irssi/scripts/matrix-5.6.0-hotfix.pl"
```

**Irssi**

```text
/script load matrix-5.6.0-hotfix.pl
/matrix doctor
```

[Anleitung](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/user-guide-de.md) · [Menüübersicht](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/menu-map-de.md) · [Befehle](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/commands-de.md) · [Entwicklungsplan](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/roadmap-de.md) · [Tests (EN)](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/testing-5.6.0-hotfix.md) · [5.6.0 FINAL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-de.md)
