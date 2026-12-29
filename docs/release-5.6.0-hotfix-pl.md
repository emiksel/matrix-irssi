# MATRIX 5.6.0 HOTFIX · Opis wydania

[English](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix.md) · [Polski](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-pl.md) · [Italiano](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-it.md) · [Deutsch](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-de.md)

## Zmiany od 5.6.0 FINAL

**Windows Terminal** · Windows Terminal czasem podkreślał puste miejsce za adresem lub zgłaszał „Invalid URI”, gdy krótszy link zastępował dłuższy. Gdy widoczny link pojawia się, przesuwa lub znika, MATRIX na 200 ms wstrzymuje rysowanie Rain i Stars, aby terminal mógł ponownie rozpoznać adresy. Tryby Normal i Fast zachowują dotychczasowe prędkości. Podczas tej przerwy można pisać i odbierać wiadomości.

**Privacy** · Z ekranu Privacy zniknęła podpowiedź z komendą i skrótem Ctrl+U. Aby wrócić do rozmowy, wpisz `/matrix privacy off` i naciśnij Enter. W razie pomyłki Ctrl+U czyści wpisywaną komendę. Zapisane ustawienia pozostają bez zmian.

Jeśli korzystasz ze Slow z powodu problemu z linkami, możesz wrócić do `/rain speed normal` lub `/rain speed fast`. Domyślne kolory, profile i układ menu pozostają bez zmian.

## Instalacja lub aktualizacja

Zrób kopię katalogu Irssi. Wpisz `/script list` i wyładuj aktywny skrypt MATRIX, używając jego nazwy. W razie potrzeby zastąp stary link w autorun. Ładuj tylko jedną kopię.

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

[Instrukcja](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/user-guide-pl.md) · [Mapa menu](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/menu-map-pl.md) · [Komendy](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/commands-pl.md) · [Plan rozwoju](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/roadmap-pl.md) · [Tests (EN)](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/testing-5.6.0-hotfix.md) · [5.6.0 FINAL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-pl.md)
