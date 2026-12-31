# MATRIX 5.7.1 FINAL · Opis wydania

[EN](release-5.7.1.md) · **PL** · [DE](release-5.7.1-de.md) · [IT](release-5.7.1-it.md)

[Instrukcja](user-guide-pl.md) · [Mapa menu](menu-map-pl.md) · [Polecenia](commands-pl.md) · [Testy](testing-5.7.1.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1)

## Logowanie Irssi · [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Aktualizacja z 5.7.0** · Sprawdź `/matrix logs status`. MATRIX korzysta teraz z globalnego ustawienia `autolog` w Irssi. Jeśli rozmowy zapisywał dotąd tylko MATRIX, sprawdź zakres zapisu i włącz `/matrix logs on`, żeby kontynuować logowanie. Polecenie `/save` zapisuje ustawienia Irssi.

**Menu → System → Logs → Logging** steruje automatycznym zapisem w Irssi. Menu od razu pokazuje zmiany wprowadzone przez `/set autolog`. Status informuje o ustawieniu. Nie sprawdza możliwości zapisu do poszczególnych plików.

| MATRIX | Irssi |
| --- | --- |
| `/matrix logs on` | `/set autolog ON` |
| `/matrix logs off` | `/set autolog OFF` |
| `/matrix logs status` | `/set autolog` |

Sprawdź ścieżkę przez `/set autolog_path`, typy wiadomości przez `/set autolog_level` i wykluczenia przez `/set autolog_ignore_targets`. Zrób to przed włączeniem zapisu. Irssi może zapisywać PM, ukryte kanały oraz ruch podczas Privacy. MATRIX nie maskuje już słów ani danych dostępowych w treści rozmów. Osobne logi sprawdzisz przez `/log`. Mogą nadal działać po wyłączeniu autolog.

Stare archiwum `matrix/logs/` i plik `matrix/logging.json` pozostają bez zmian. MATRIX przestaje rotować i usuwać pliki. Dawne ustawienia kategorii i retencji nie przechodzą do Irssi. Ograniczenia nazw zależą od Irssi i systemu plików. Przy błędzie otwarcia sprawdź ścieżkę i uprawnienia. Polecenie `/reload` przywraca zapisaną wartość autolog.

## MATRIX 5.7.0 → 5.7.1

**Przeładowanie** · Przy niezmienionej konfiguracji `/reload` zachowuje Red Pill, szkice, numery okien, ostatnią prawidłową operację `/matrixundo`, kolory i wyrównanie. Menu kompaktowe zachowuje bieżącą stronę. W testach po przeładowaniu nie pojawił się niebieski pasek przy separatorze. Zapisane na dysku zmiany nadal są wczytywane.

**Mysz** · W sprawdzonych scenariuszach kliknięcie po Esc nie dopisuje już współrzędnych typu `0;126;28M` do pola tekstowego. Testy objęły brakujące przypisania oraz zdarzenia odebrane w częściach. Irssi nadal potwierdza wklejanie wielu wierszy.

**GNU Screen** · MATRIX sprawdza dodatkowe katalogi instalacyjne oraz zaufane ścieżki bezwzględne w `PATH`. Dobiera sposób odczytu rozmiaru terminala do systemu i architektury Perla. Po zmianie rozmiaru lub powrocie przez `screen -r` sprawdź prawą listę nicków i mysz poleceniem `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

## Aktualizacja

Zrób kopię konfiguracji oraz `~/.irssi/matrix/`. Zostaw jedną aktywną kopię. Usuń stary link z autorun. Sprawdź `/script list` i wyładuj poprzedni skrypt pod jego faktyczną nazwą. Dla standardowego 5.7.0 użyj `/script unload matrix_5_7_0`. Pobierz i sprawdź nowy plik w pustym katalogu.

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

## [Weryfikacja](testing-5.7.1.md)

Porównanie trwało 30 minut na Debianie 13 z Irssi 1.4.5, bezpośrednio i w GNU Screen 4.9.1. Ruch pochodził z lokalnych serwerów IRC. Dla innych systemów porównano wartości ioctl z definicjami. Test na żywo nie obejmował macOS, BSD ani natywnych terminali Windows.

[matrix-5.7.1.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl) · [MATRIX-5.7.1-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/MATRIX-5.7.1-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/SHA256SUMS)
