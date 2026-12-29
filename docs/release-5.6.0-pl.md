# MATRIX 5.6.0 FINAL · Opis wydania

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-de.md)

## Zmiany od wersji 5.5.0

**Mobile Auto · Touch On** · MATRIX dostosowuje widok do wąskiego terminala, także w sesji SSH na telefonie. Wpisz `/matrix mobile status`, aby sprawdzić wymiary i układ. Desktop zachowuje pełne menu ustawień. W trybie Mobile rozmowa zajmuje więcej miejsca, bo znikają lewy panel i nicklista Screen, a animacje zostają wstrzymane.

Auto opuszcza Desktop poniżej 90 kolumn lub 21 wierszy. Powrót wymaga 100 kolumn **i** 24 wierszy. Od 40 × 14 działa Compact, poniżej dowolnego z tych progów działa Safe. Różne progi ograniczają przełączanie widoku przy wysuwaniu klawiatury. Przed zmianą układu zakończ edycję lub zatwierdź albo anuluj oczekujące zmiany kanału.

Dotknij **[#]**, aby otworzyć rozmowy pogrupowane według sieci. **PM** i **@** pokazują alerty. **R** oznacza aktywne przypomnienia. Dotyk wymaga obsługi zdarzeń myszy w terminalu. Aby zaznaczyć tekst, zamknij panel i wypróbuj `/matrix mobile touch off`. Ustawienia myszy na pulpicie są niezależne.

Skrót `/mm` działa w trybie Mobile, jeśli jest wolny. Gdy używa go inny skrypt, wpisz `/matrix mobile menu` lub zamień `/mm` na `/matrix mobile` w przykładach. Tryb obowiązuje do końca sesji skryptu. Po ponownym załadowaniu skrypt zaczyna od Auto.

Po `/mm remind 30` wpisz treść notatki. Naciśnij Enter, sprawdź tekst i po wyświetleniu prośby potwierdź ponownie Enterem. Odliczanie 30 minut zaczyna się przy zapisie. Esc lub `/cancel` anuluje edycję. Potwierdzenie przypomnienia zachowuje notatkę.

W Mobile automatyczna blokada po bezczynności jest wstrzymana. Nadal działają jednorazowy timer i ręczne włączenie Privacy. Zmiana rozmiaru nie zdejmie maski. Aby ją wyłączyć, wpisz `/matrix privacy off`. Privacy zasłania widok, a ruch IRC i włączone logowanie mogą trwać.

## Menu → Sidebar → Channels

Wybierz **Active indicator**, aby ustawić razem **Active arrow** i **Selection lines**. Oba ustawienia nadal działają niezależnie. **Mixed** informuje o różnych zapisanych wartościach i nie jest dostępne do wyboru. **Default** przywraca oba ustawienia domyślne, **Style** używa akcentu stylu. Active channel ma własny kolor.

Selection lines przeniesiono z Panel do Channels. Linie nadal obejmują wiadomości prywatne. Pionowy separator, ukośnik przy kanale i nawiasy sieci mają osobne ustawienia. Wąski panel może pokazać skróty Indicator, Selection i Typing FX.

## Menu → Effects → Typing Effects

W **Typing Effects** znajdziesz Enabled, Colour i Flash time oraz sekcje **Cursor** (Shape, Colour) i **Input** (Prompt, Input text). Po wyłączeniu rozbłysków nadal możesz ustawić kursor i kolory tekstu. Przeniesiono tu opcje z Appearance i Colour settings, zachowując zapisane wartości.

## Menu → Nicklist → Colours → Divider

**Follow Sidebar** przejmuje kolor z lewego Panel → Dividers, także gdy panel jest ukryty. **Default** przywraca wcześniejszy prefiks, **Style** używa akcentu stylu, a **Off** wyłącza dodatkową linię. Kolor wybrany z palety jest niezależny. Linia zajmuje istniejącą kolumnę prefiksu do ostatniego dostępnego wiersza. Własny tekst prefiksu ma pierwszeństwo.

Czarnej linii na czarnym tle nie widać. Wybierz Style lub jasny kolor. Przy dużym ruchu w GNU Screen dodatkowa kolumna może zwiększyć ilość danych przesyłanych do terminala. Opcja Off ogranicza ten koszt.

## Irssi · Privacy · `/reload`

Po `/reload` domyślna granica okien Irssi pozostaje ciemna. Usunięto dodatkową niebieską belkę obok panelu. Własne motywy zachowują swoje obramowanie. Po wyładowaniu wraca wygląd Irssi.

Przy szybkim przełączaniu sieci skrypt dokładniej sprawdza docelową rozmowę. Zmiana rozmiaru zachowuje szkic i kursor. Po wyjściu z Privacy wracają pozycja w historii, obsługa PageUp i panele pulpitu. Ochrona wklejania pozostaje aktywna.

## Kolory terminala

Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

Bieżący tryb sprawdzisz przez `/matrix colours`. Polecenie `/matrix colours 256` przywraca pełną paletę, a `/matrix colours auto` dobiera tryb według `TERM` widocznego w Irssi, również pod GNU Screen. Wybór dotyczy całej sesji Irssi. ANSI 16 korzysta z palety terminala, więc dokładne odcienie zależą od jego ustawień.

Przy pierwszym przełączeniu na ANSI 16 skrypt dobiera najbliższe kolory podstawowe i jasne. Każda paleta zachowuje własny styl i kolory. Na wąskim panelu szukaj pozycji Mode. Znak `[x]` oznacza aktywny wybór. Nowy profil utwórz przez **Save As**, a kolejne zmiany zachowaj przez **Save Matrix** lub **Auto Save**. Samo `/save` w Irssi nie zapisuje profilu MATRIX.

## Testy i ograniczenia

Ostatni kandydat pracował przez 60 minut w rzeczywistym Irssi w dwóch lokalnych sieciach IRC. Odebrał wszystkie 17 102 wiadomości. W trzech osobnych seriach wykonano 300 przeładowań skryptu i 300 odczytów konfiguracji. Nie testowano fizycznych telefonów ani natywnych aplikacji SSH.

Po serii skrajnych zmian rozmiaru panel może chwilowo zniknąć. Załaduj MATRIX przed ręcznym podziałem okna po prawej. Gdy część długiego szkicu pozostanie poza widokiem, Ctrl+A i Ctrl+E przeniosą kursor na początek i koniec. Sprawdź adresata przed wysłaniem.

## Instalacja i aktualizacja

Starsze profile zachowują kolory. Brakująca wartość Divider przyjmuje Follow Sidebar. Nowy profil utworzysz przez Save As. Pozostaw jedną aktywną kopię MATRIX.

Zrób kopię całego katalogu `~/.irssi/matrix/`, również plików `profile-ansi16.json` i `notes-ansi16.json`, jeśli istnieją. Zapisane tryby kolorów pozostają aktywne. Starsze profile przejmują brakujące ustawienia Privacy z dotychczasowych efektów. Przed zastąpieniem używanego profilu sprawdź nowy.

[matrix-5.6.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/matrix-5.6.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/MATRIX-5.6.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/SHA256SUMS)

`/script list` · Przed załadowaniem 5.6.0 wyładuj starą wersję po nazwie z listy. Gdy Status pozostanie w trybie History, wybierz go i wpisz `/scrollback end`.

Uruchom poniższe polecenia powłoki w pustym katalogu. Sprawdź sumę przed instalacją. W Irssi załaduj skrypt i sprawdź wynik diagnostyki. Automatyczny start włącz po udanej próbie ręcznej.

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

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/user-guide-pl.md#ch-03) · [Mapa menu](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/menu-map-pl.md) · [Mapa skryptu](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/source-map-pl.md) · [Plan rozwoju](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/roadmap-pl.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/testing-5.6.0.md) · [5.5.0 → 5.6.0](https://github.com/emiksel/matrix-irssi/compare/v5.5.0...v5.6.0)
