# MATRIX 5.5.0 FINAL · Opis wydania

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-de.md)

Efekty rozmów i Privacy mają osobne ustawienia. MATRIX zapamiętuje dwie palety, przywraca pozycję historii po Privacy i pomija rozpoznane serwerowe NOTICE w licznikach antyspamowych.

## Kolory terminala

Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

Bieżący tryb sprawdzisz przez `/matrix colours`. Polecenie `/matrix colours 256` przywraca pełną paletę, a `/matrix colours auto` dobiera tryb według `TERM` widocznego w Irssi, również pod GNU Screen. Wybór dotyczy całej sesji Irssi. ANSI 16 korzysta z palety terminala, więc dokładne odcienie zależą od jego ustawień.

Przy pierwszym przełączeniu na ANSI 16 skrypt dobiera najbliższe kolory podstawowe i jasne. Każda paleta zachowuje własny styl i kolory. Na wąskim panelu szukaj pozycji Mode. Znak `[x]` oznacza aktywny wybór. Nowy profil utwórz przez **Save As**, a kolejne zmiany zachowaj przez **Save Matrix** lub **Auto Save**. Samo `/save` w Irssi nie zapisuje profilu MATRIX.

## Menu · Sidebar · Nicklist

W Appearance znajdziesz styl, tryb kolorów i kursor. W Sidebar osobno ustawisz Network brackets, Status brackets, Channel separator i Selection lines. Dividers odpowiada za pionową kreskę. Na wąskim panelu szukaj Network [], Status [], Channel / i Selection. Back przywraca poprzednią stronę menu.

Nicklist grupuje wyświetlanie, kolejność, szerokość i kolory rang. W Nick order wybierz Activity, żeby zobaczyć Activity limit i Activity timeout. Needs Screen oznacza, że wbudowana lista wymaga GNU Screen. FIFO ma oddzielne sterowanie. W Nicknames ustawisz My nick colour, wyrównanie i miejsce wyświetlania WHOIS.

W Colour settings pozycja CLOCK → Colour zmienia kolor czasu na kanałach i w rozmowach prywatnych. Osobne ustawienia mają INFO BAR, Messages, Events, Event details oraz INPUT. Spis opcji pokazuje wybory dla trybu 256. W ANSI 16 dostępne są kolory od `c0` do `c15` oraz właściwe dla danej opcji tryby automatyczne i dziedziczone.

## Privacy

W **Menu → Automation → Privacy** znajdziesz niezależne ustawienia Rain, Stars i Clock. Prędkość, gęstość, jasność i częstotliwość rozbłysków można zmieniać niezależnie od efektów rozmowy. Zegar ma własny format i osobne kolory godziny i daty. Wybranie Effect Off nadal zasłania rozmowę.

Po wyjściu z Privacy wracasz do bieżących wiadomości lub miejsca czytania, również w zawiniętej linii i po `/clear`. Gdy w ciągu dwóch sekund wybierzesz kanał, zmiana okna i początek animacji Window nastąpią w jednym odświeżeniu. Nieprzeczytana wzmianka ma pierwszeństwo. Ustawiony czas animacji nadal obowiązuje.

## Notes · REMINDER

Nowy notes domyślnie używa strefy **Local**, czyli czasu procesu Irssi. Zone przełącza kolejno Local → UTC → Europe/London. Zapisane strefy i terminy pozostają bez zmian. Kolor alertu zapisuje się od razu, osobno dla obu palet i wspólnie dla wszystkich profili.

## PRV-GUARD · Komunikaty serwera

Rozpoznane serwerowe NOTICE trafiają do Irssi, zanim PRV-GUARD zaktualizuje liczniki. Nadal działają limity PM, NOTICE i CTCP użytkowników oraz reguły ignorowania Irssi. Status danej sieci wybiera odpowiedni serwer we wspólnym oknie nr 1.

## Przeciąganie i cofanie · GNU Screen · Logs

Przy włączonym `matrix_order_autosave` przeciągnięcie kanału lub cofnięcie ruchu planuje zapis 1,1 s po ostatniej zmianie. Privacy i otwarty edytor kanału lub notatek opóźniają zapis. Przy zwykłym zamknięciu lub wyładowaniu skrypt próbuje zapisać zmiany od razu. Wymuszone zakończenie może utracić ostatnią zmianę.

Nicklista w GNU Screen szybciej wraca po zmianie rozmiaru terminala. Pola kliknięć pozostają wyrównane przy szerokich listach kanałów. Zmiana palety anuluje niedokończony gest myszy. Filtr logów rozpoznaje też wrażliwe polecenia z tabulatorami.

## Instalacja

Zrób kopię całego katalogu `~/.irssi/matrix/`, również plików `profile-ansi16.json` i `notes-ansi16.json`, jeśli istnieją. Zapisane tryby kolorów pozostają aktywne. Starsze profile przejmują brakujące ustawienia Privacy z dotychczasowych efektów. Przed zastąpieniem używanego profilu sprawdź nowy.

[matrix-5.5.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/matrix-5.5.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/MATRIX-5.5.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/SHA256SUMS)

```sh
sha256sum -c SHA256SUMS
```

```text
/script list
```

Przed załadowaniem 5.5.0 wyładuj starą wersję po nazwie z listy. Gdy Status pozostanie w trybie History, wybierz go i wpisz `/scrollback end`.

```text
/script load matrix-5.5.0.pl
/matrix doctor
/matrix colours
```

**SHA-256** · `371ac395b3483f121de9f19b8ee3f536d85c5d3b44352d5980da12a22051e10d`

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/user-guide-pl.md#ch-03) · [Mapa menu](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/menu-map-pl.md) · [Mapa skryptu](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/source-map-pl.md) · [Plan rozwoju](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/roadmap-pl.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/testing-5.5.0.md) · [5.4.0 → 5.5.0](https://github.com/emiksel/matrix-irssi/compare/v5.4.0...v5.5.0)
