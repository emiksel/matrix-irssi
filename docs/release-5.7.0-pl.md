# MATRIX 5.7.0 FINAL · Opis wydania

[EN](release-5.7.0.md) · **PL** · [DE](release-5.7.0-de.md) · [IT](release-5.7.0-it.md)

[Instrukcja](user-guide-pl.md) · [Mapa menu](menu-map-pl.md) · [Polecenia](commands-pl.md) · [Testy](testing-5.7.0.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.0)

[matrix-5.7.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl) · [MATRIX-5.7.0-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-FINAL.zip) · [MATRIX-5.7.0-Website.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-Website.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/SHA256SUMS)

## Zmiany od 5.6.0 HOTFIX

Naciśnij **Ctrl+R** na kanale lub w rozmowie prywatnej, aby otworzyć Irssi na całą szerokość okna. Nadal odbierasz wiadomości, możesz pisać i zaznaczać tekst. **Ctrl+B** lub **Ctrl+R** przywraca panele MATRIX.

Na komputerze **Profiles** jest teraz przed **System**. Ostatnia pozycja to **Menu → System → Take the Red Pill** (Ctrl+R), zaraz pod Help. W wąskim panelu nazwa może się skrócić do **Red Pill**. Wiersz GNU Screen widać tylko w sesji Screen. Mobile zachowuje dotychczasową kolejność bez Red Pill.

Red Pill chowa oba panele i przywraca motyw Irssi, zegar, paski stanu i zaznaczanie myszą. Po prawej stronie paska tematu pojawia się **Take the Blue Pill [Ctrl+B]**. Przy szerokości 20–39 kolumn zostaje sam skrót. Poniżej 20 kolumn lub po wyłączeniu paska podpowiedź znika. Temat na serwerze pozostaje bez zmian. Oba skróty przełączają widok w obie strony na komputerze. Najpierw zamknij edytor lub otwarte okno potwierdzenia.

**Alt+← / Alt+→** w MATRIX przełącza prywatne rozmowy. W Red Pill przechodzi w pętli po otwartych kanałach według numerów okien, pomijając Status i PM. Gdy terminal przechwytuje skróty, użyj `/matrixnavleft` i `/matrixnavright`. Szkic i pozycja kursora są przypisane do rozmowy, także na kanałach o identycznych nazwach w różnych sieciach.

## Kopiowanie i wklejanie w Red Pill

Przeciągnij lewym przyciskiem po rozmowie bez Shift i Alt. Pomiń paski stanu.

- **Windows Terminal, ręcznie** · Przy aktywnym zaznaczeniu kliknij raz prawym w puste miejsce. Jeśli pojawi się menu, wybierz Kopiuj. **Shift + prawy przycisk** może połączyć wiersze spacjami i dać efekt dwóch kolumn.
- **Windows Terminal, automatycznie** · Włącz Ustawienia → Interakcja → Automatycznie kopiuj zaznaczenie do schowka (`"copyOnSelect": true`). Puść lewy przycisk. Kolejny klik prawym może już wkleić tekst.
- **PuTTY i KiTTY dla Windows** · Zaznacz i puść lewy przycisk. W razie potrzeby zaznacz Window → Selection → Auto-copy selected text to system clipboard. Domyślnie prawy przycisk wkleja.
- **Kontrola** · Wklej trzy krótkie wiadomości do Notatnika z wyłączonym zawijaniem. Podziały wierszy zależą od terminala i GNU Screen. MATRIX nie odtwarza długich wiadomości z wierszy ekranu.
- **Wklejanie w Irssi** · Sprawdź adresata. Zwykle działa Ctrl+Shift+V w Windows Terminal lub Shift+Insert w PuTTY i KiTTY. Gdy Irssi pyta o wiele wierszy, Ctrl+P pokazuje podgląd, Ctrl+C anuluje, Ctrl+K wysyła.

## Rozmowy i numeracja

W trybie Desktop MATRIX grupuje zwykłe okna kanałów według sieci, a prywatne rozmowy umieszcza za nimi. Wejście na kanał lub wyjście z niego może przesunąć numery następnych sieci. Puste okna mogą zmienić miejsce bez utraty historii. Park (`/pin`) przenosi kanał do grupy przypiętych kanałów na początku listy danej sieci. `/unpin` w miarę możliwości przywraca wcześniejszą pozycję. Nazwane, zablokowane i specjalne okna mogą nadal zajmować numery. Sprawdzisz je przez `/window list`.

## Poprawki

**Lokalne logi** · Bardzo długa nazwa sieci lub rozmowy nie zatrzymuje już logowania MATRIX ani nie usuwa oczekujących wpisów z innych rozmów. W akcjach takich jak `* oper waves` widać nick autora. MATRIX nadal maskuje poufne dane w treści oraz niejednoznaczne zwroty, np. `secret recipe`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

Po **Esc** i kliknięciu myszą do pola tekstowego mogła trafić surowa sekwencja SGR. MATRIX rozpoznaje teraz taki raport myszy, także odebrany w częściach. Przy Bracketed Paste wklejone znaki sterujące nie przełączają widoku. Irssi nadal obsługuje potwierdzanie wielu wierszy. Save As i Rename sprawdzają wklejoną nazwę w całości i wymagają osobnego zatwierdzenia. Po wyładowaniu skryptu wracają paski, zegar i motyw Irssi.

## Ustawienia fabryczne

Przy pierwszym uruchomieniu Auto sprawdza `TERM` widoczny w Irssi. Gdy zawiera `256`, `direct` lub `truecolor`, wczytuje paletę 256. W pozostałych przypadkach wybiera ANSI 16. Sama nazwa programu, np. PuTTY, nie przesądza o wyniku. Sprawdź `/matrix colours`. Zmianę od razu zastosują `/matrix colours 16`, `/matrix colours 256` i `/matrix colours auto`. Zapisane ustawienia mają pierwszeństwo. Nazwany profil utworzysz przez Save As. Samo `/save` w Irssi go nie zapisze.

| Ustawienie | 256 Colours | ANSI 16 |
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

Najpierw zachowaj ustawienia przez **Save As**. **Menu → Manage profiles → Factory reset → Reset default** zastępuje profil `default` dla obu palet. Wyłącza Auto Save, logowanie rozmów w MATRIX, Privacy Timer i Auto Privacy. Przywraca domyślne filtry logów i opcje notatek. Pozostawia inne nazwane profile, dotychczasowe logi, notatki i terminy przypomnień. Logowanie w samym Irssi jest niezależne. **`/matrix profile reset` działa od razu.**

## [Zakres testów](testing-5.7.0.md)

Testy przeprowadzono w Irssi na Debianie, bezpośrednio i w GNU Screen. Wcześniejszą wersję sprawdzono również w PuTTY GTK na Linuksie. W tej serii nie uruchamiano natywnych aplikacji PuTTY, KiTTY ani Windows Terminal w systemie Windows. Nie testowano macOS ani BSD.

### SHA-256

```text
29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl
```
