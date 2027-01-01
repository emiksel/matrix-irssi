# MATRIX 5.9.0 FINAL · Polecenia

[EN](commands.md) · **PL** · [IT](commands-it.md) · [DE](commands-de.md)

[Instrukcja obsługi](user-guide-pl.md) · [Mapa Menu](menu-map-pl.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Plan rozwoju](roadmap-pl.md) · [Mapa skryptu](source-map-pl.md) · [Opis wydania](release-5.9.0-pl.md)

## [5.9.0 FINAL](release-5.9.0-pl.md) · Split View

Kliknij prawym przyciskiem kanał na bocznej liście. **Sticky Vertical** przypina go po lewej, a **Sticky Horizontal** u góry. Kolejne kanały otwierają się w wolnym panelu.

```text
/matrix split vertical
/matrix split horizontal
/matrix split sticky vertical 3
/matrix split sticky horizontal 3
/matrix split next
/matrix split unstick
/matrix split remember on
/matrix split remember off
/matrix split off
```

---

**Aktualizacja z 5.7.0** · Sprawdź `/matrix logs status`. MATRIX korzysta teraz z globalnego ustawienia `autolog` w Irssi. Jeśli rozmowy zapisywał dotąd tylko MATRIX, sprawdź zakres zapisu i włącz `/matrix logs on`, żeby kontynuować logowanie. Polecenie `/save` zapisuje ustawienia Irssi.

**Alt+← / Alt+→** w MATRIX przełącza prywatne rozmowy. W Red Pill przechodzi w pętli po otwartych kanałach według numerów okien, pomijając Status i PM. Gdy terminal przechwytuje skróty, użyj `/matrixnavleft` i `/matrixnavright`. Szkic i pozycja kursora są przypisane do rozmowy, także na kanałach o identycznych nazwach w różnych sieciach.

Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

Bieżący tryb sprawdzisz przez `/matrix colours`. Polecenie `/matrix colours 256` przywraca pełną paletę, a `/matrix colours auto` dobiera tryb według `TERM` widocznego w Irssi, również pod GNU Screen. Wybór dotyczy całej sesji Irssi. ANSI 16 korzysta z palety terminala, więc dokładne odcienie zależą od jego ustawień.

Zachowaj kopię aktywnego profilu przez **Save As**. **Menu → Manage profiles → Factory reset → Reset default** zastępuje `default` dla obu palet, wyłącza Auto Save i oba timery Privacy oraz resetuje opcje notatnika. Pozostałe profile, notatki, terminy przypomnień i autolog Irssi pozostają bez zmian. Polecenie `/matrix profile reset` działa od razu.

Polecenia wydawaj w Irssi. Zastąp przykładowe cele własnymi. `/matrixhelp`, `/matrix help` i Menu → System → Help wypisują sześć linków projektu. Sprawdź Status, jeżeli nie widzisz ich w aktywnym oknie.

| Polecenie | Działanie |
| --- | --- |
| `Ctrl+R` · `Ctrl+B` | Irssi na całą szerokość ↔ MATRIX (Desktop) |
| `/matrixhelp` · `/matrix help` | Same linki projektu |
| `/matrix` · `/matrix doctor` | Stan i diagnostyka |
| `/matrix menu` · `/matrix menu off` | Otwórz lub zamknij Menu |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Wyszukaj według sieci, numeru lub fragmentu |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Następna sieć i nawigacja kanałami |
| `/matrixnavleft` · `/matrixnavright` | PM w MATRIX, kanały w Red Pill |
| `/collapse IRCnet` · `/expand IRCnet` | Zwiń lub rozwiń sieć |
| `/matrix controls full` · `/matrix controls off` | Pokaż lub ukryj P/M/H |
| `/pin 24` · `/unpin 24` | Przypnij lub odepnij kanał |
| `/mute 24 30m` · `/mute #linux` · `/unmute 24` | Wycisz alerty. Jednostki s, m, h i d |
| `/hide 24 26` · `/unhide 24` · `/unhide all` | Ukryj lub odsłoń nazwy i tematy |
| `/matrixundo` | Cofnij zamianę kanałów |
| `/netbars refresh` · `/netbars rebuild` | Odśwież lub odbuduj panel |
| `/clientsmap` · `/clientsmap all` | Pobierz statystyki sieci |
| `/clientsreset` · `/clientsreset all` | Wyzeruj liczniki tej sieci lub wszystkich |
| `/inbox` · `/inbox more` · `/inbox prev` · `/inbox off` | Skrzynka i zmiana stron |
| `/inbox 24` · `/matrix next` · `/matrix unread` | Otwórz wpis, kolejny alert lub listę nieprzeczytanych |
| `/pmunread` · `/pmclear alice` · `/pmclear all` | Pokaż lub usuń oznaczenia PM bez zamykania rozmów |
| `/pmtest alice` | Wygeneruj testowe powiadomienie |
| `/prvguard status` · `/prvguard on` · `/prvguard off` · `/prvguard unlock` | Ochrona PM i blokady tymczasowe |
| `/prvguard ctcp limit` · `/prvguard ctcp strict` · `/prvguard ctcp block` · `/prvguard ctcp off` | Wybierz zasady CTCP |
| `/prvguard purge` | Zamyka wszystkie PM, także nieprzeczytane |
| `/nickmenu alice` · `/matrix whois active` · `/matrix whois status` | Menu nicka i miejsce odpowiedzi WHOIS |
| `/nicklist` · `/nicklist help` · `/nicklist screen` · `/nicklist fifo` · `/nicklist off` | Polecenia nicklisty, tryb i pomoc |
| `/nicklist sort rank` · `/nicklist sort activity` · `/findnick ali` · `/findnick` | Sortuj, znajdź kolejny wynik, wyczyść |
| `/nicklist scroll 10` · `/nicklist screensize` · `/nicklist update` | Przewiń, przelicz rozmiar, odśwież |
| `/nickalign left` · `/nickalign right` · `/matrix nickcolors mixed` · `/matrix nickcolors style` | Wyrównanie nicków i paleta |
| `/matrixmouse status` · `/matrixmouse on` · `/matrixmouse off` · `/matrixmouse precise` · `/matrixmouse offset 0` | Obsługa i kalibracja myszy |
| `/matrixmousexterm` · `/matrixmousesgr` | Wewnętrzna obsługa myszy. Nie przypisuj ręcznie |
| `/matrixformats` | Zastosuj ponownie zegar, prompt i formaty zdarzeń |
| `/matrix style dark` · `/matrix colours` · `/matrix colours auto` · `/matrix colours 16` · `/matrix colours 256` | Styl i paleta terminala |
| `/matrix on` · `/matrix off` · `/matrix join` · `/matrix window` · `/matrix duration 400` | Przejścia i czas w ms (180–900) |
| `/matrix screen on` · `/matrix screen off` · `/matrix screen input on` | Efekty i pisanie w Screen |
| `/matrix motion on` · `/matrix motion off` · `/matrix input on` · `/matrix input off` · `/matrix input test` · `/matrix input duration 60` | Animacje i błysk podczas pisania w ms (20–120) |
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect random` · `/matrix effect off` · `/matrix effect on` | Tło kanału |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Ustawienia Rain |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Ustawienia Stars |
| `/gaway Back in 10 minutes` · `/gaway off` | Ustaw lub wyłącz Away we wszystkich sieciach |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Próg bezczynności, powód i powiadomienie |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Zasłoń, odblokuj lub wybierz efekt |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | Zegar jednorazowy i bezczynności w minutach |
| `/matrix logs on` · `/matrix logs off` · `/matrix logs status` | Sprawdź, włącz lub wyłącz autolog Irssi. [Menu → System → Logs → Logging](user-guide-pl.md#ch-26) |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | Lista, zapis i odczyt profili |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Zmień nazwę i ustaw Auto Save |
| `/matrix profile import` · `/matrix profile reset` | Import kolorów lub natychmiastowy reset. Najpierw użyj Save As |

## Tryb mobilny i SSH

**Mobile Auto · Touch On** · MATRIX dostosowuje widok do wąskiego terminala, także w sesji SSH na telefonie. Wpisz `/matrix mobile status`, aby sprawdzić wymiary i układ. Desktop zachowuje pełne menu ustawień. W trybie Mobile rozmowa zajmuje więcej miejsca, bo znikają lewy panel i nicklista Screen, a animacje zostają wstrzymane.

Skrót `/mm` działa w trybie Mobile, jeśli jest wolny. Gdy używa go inny skrypt, wpisz `/matrix mobile menu` lub zamień `/mm` na `/matrix mobile` w przykładach. Tryb obowiązuje do końca sesji skryptu. Po ponownym załadowaniu skrypt zaczyna od Auto.

| Polecenie | Działanie |
| --- | --- |
| `/matrix mobile status` | Sprawdź wymiary, układ i stan dotyku |
| `/matrix mobile auto` · `/matrix mobile on` · `/matrix mobile off` | Dostosuj automatycznie, wymuś Mobile lub pozostań na pulpicie |
| `/matrix mobile touch on` · `/matrix mobile touch off` · `/matrix mobile touch status` | Włącz, wyłącz lub sprawdź obsługę dotyku |
| `/mm` · `/mm menu` · `/mm x` | Otwórz lub zamknij panel mobilny |
| `/mm c` · `/mm n` · `/mm a` | Pokaż rozmowy, nicki lub alerty |
| `/mm +` · `/mm -` | Następna lub poprzednia strona |
| `/mm go 2` · `/mm go 2.1` | Wybierz numer okna lub pozycję we wspólnym oknie |
| `/mm net` · `/mm next` | Następna sieć lub kolejna nieprzeczytana rozmowa |
| `/mm up` · `/mm down` · `/mm live` | Cofnij lub przewiń o dziesięć wierszy albo wróć do bieżących wiadomości |
| `/mm notes` · `/mm read 1` | Pokaż notatki lub przeczytaj notatkę według ID |
| `/mm new` · `/mm remind 30` | Dodaj notatkę lub ustaw przypomnienie za podaną liczbę minut |
| `/mm r` · `/mm ack 1` | Pokaż aktywne przypomnienia lub potwierdź podane ID |
| `/matrix cursor status` · `/matrix cursor block` · `/matrix cursor underscore` | Sprawdź lub zmień kształt kursora |

Po `/mm remind 30` wpisz treść notatki. Naciśnij Enter, sprawdź tekst i po wyświetleniu prośby potwierdź ponownie Enterem. Odliczanie 30 minut zaczyna się przy zapisie. Esc lub `/cancel` anuluje edycję. Potwierdzenie przypomnienia zachowuje notatkę.

W Mobile automatyczna blokada po bezczynności jest wstrzymana. Nadal działają jednorazowy timer i ręczne włączenie Privacy. Zmiana rozmiaru nie zdejmie maski. Aby ją wyłączyć, wpisz `/matrix privacy off`. Privacy zasłania widok, a ruch IRC i włączone logowanie mogą trwać.

[Mobile · SSH](user-guide-pl.md#mobile) · [Typing Effects](user-guide-pl.md#menu-typing-options) · [Divider](user-guide-pl.md#menu-nicklist-divider)
