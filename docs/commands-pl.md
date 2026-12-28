# MATRIX 5.5.0 FINAL · Polecenia

[EN](commands.md) · **PL** · [IT](commands-it.md) · [DE](commands-de.md)

[Instrukcja obsługi](user-guide-pl.md) · [Mapa Menu](menu-map-pl.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Plan rozwoju](roadmap-pl.md) · [Mapa skryptu](source-map-pl.md) · [Opis wydania](release-5.5.0-pl.md)


Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

Bieżący tryb sprawdzisz przez `/matrix colours`. Polecenie `/matrix colours 256` przywraca pełną paletę, a `/matrix colours auto` dobiera tryb według `TERM` widocznego w Irssi, również pod GNU Screen. Wybór dotyczy całej sesji Irssi. ANSI 16 korzysta z palety terminala, więc dokładne odcienie zależą od jego ustawień.

Przy pierwszym przełączeniu na ANSI 16 skrypt dobiera najbliższe kolory podstawowe i jasne. Każda paleta zachowuje własny styl i kolory. Na wąskim panelu szukaj pozycji Mode. Znak `[x]` oznacza aktywny wybór. Nowy profil utwórz przez **Save As**, a kolejne zmiany zachowaj przez **Save Matrix** lub **Auto Save**. Samo `/save` w Irssi nie zapisuje profilu MATRIX.

Polecenia wydawaj w Irssi. Zastąp przykładowe cele własnymi. `/matrixhelp`, `/matrix help` i Menu → System → Help wypisują sześć linków projektu. Sprawdź Status, jeżeli nie widzisz ich w aktywnym oknie.

| Polecenie | Działanie |
| --- | --- |
| `/matrixhelp` · `/matrix help` | Same linki projektu |
| `/matrix` · `/matrix doctor` | Stan i diagnostyka |
| `/matrix menu` · `/matrix menu off` | Otwórz lub zamknij Menu |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Wyszukaj według sieci, numeru lub fragmentu |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Następna sieć i nawigacja kanałami |
| `/matrixnavleft` · `/matrixnavright` | Przełączaj okna prywatne |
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
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect off` · `/matrix effect on` | Tło kanału |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Ustawienia Rain |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Ustawienia Stars |
| `/gaway Back in 10 minutes` · `/gaway off` | Ustaw lub wyłącz Away we wszystkich sieciach |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Próg bezczynności, powód i powiadomienie |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Zasłoń, odblokuj lub wybierz efekt |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | Zegar jednorazowy i bezczynności w minutach |
| `/matrix logs status` · `/matrix logs on` | Sprawdź lub włącz logi. Wyłącz przez Menu → System → Logs → Logging |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | Lista, zapis i odczyt profili |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Zmień nazwę i ustaw Auto Save |
| `/matrix profile import` · `/matrix profile reset` | Podgląd importu lub reset profilu domyślnego. Najpierw zapisz kopię |
