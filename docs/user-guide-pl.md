# MATRIX 5.7.0 FINAL · Instrukcja obsługi

[EN](user-guide.md) · **PL** · [IT](user-guide-it.md) · [DE](user-guide-de.md)

[Mapa Menu](menu-map-pl.md) · [Polecenia](commands-pl.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Plan rozwoju](roadmap-pl.md) · [Mapa skryptu](source-map-pl.md) · [Opis wydania](release-5.7.0-pl.md)

**[5.7.0 FINAL](release-5.7.0-pl.md)** · Naciśnij **Ctrl+R** na kanale lub w rozmowie prywatnej, aby otworzyć Irssi na całą szerokość okna. Nadal odbierasz wiadomości, możesz pisać i zaznaczać tekst. **Ctrl+B** lub **Ctrl+R** przywraca panele MATRIX.

[Kopiowanie i wklejanie w Red Pill](#red-pill) · [Ustawienia fabryczne](#factory57)

Spis treści

1. [Wprowadzenie](#ch-01)
2. [Wymagania](#ch-02)
3. [Instalacja](#ch-03)
4. [Aktualizacja MATRIX](#ch-04)
5. [Pierwsze uruchomienie](#ch-05)
6. [Interfejs](#ch-06)
7. [Obsługa myszy](#ch-07)
8. [Skróty klawiaturowe](#ch-08)
9. [Sieci i kanały](#ch-09)
10. [Panel kanału [i]](#ch-10)
11. [Tryby i ustawienia kanału](#ch-11)
12. [Listy dostępu](#ch-12)
13. [People i Statistics](#ch-13)
14. [Nicklista](#ch-14)
15. [Wiadomości prywatne](#ch-15)
16. [Skrzynka i powiadomienia](#ch-16)
17. [Hide, Park, Mute](#ch-17)
18. [Ustawienia kolorów](#ch-18)
19. [Zdarzenia rozmowy](#ch-19)
20. [Widoczność zdarzeń](#ch-20)
21. [Style i efekty](#ch-21)
22. [Notatki i przypomnienia](#ch-22)
23. [Prywatność](#ch-23)
24. [Automatyzacja](#ch-24)
25. [Ochrona wiadomości](#ch-25)
26. [Dzienniki](#ch-26)
27. [Profile i ustawienia](#ch-27)
28. [GNU Screen](#ch-28)
29. [Lista poleceń](#ch-29)
30. [Rozwiązywanie problemów](#ch-30)
31. [Najczęstsze pytania](#ch-31)
32. [Historia zmian](#ch-32)

[Indeks opcji](#menu-home) · [Tryb mobilny i SSH](#mobile) · [Typing Effects](#menu-typing-options) · [Divider](#menu-nicklist-divider)

<a name="ch-01"></a>

## 1. Wprowadzenie

MATRIX grupuje sieci Irssi po lewej. Na środku czytasz rozmowę, a po prawej możesz mieć listę osób. Aby odpowiedzieć na wzmiankę, otwórz Inbox, wybierz wpis i sprawdź adresata przy polu wpisywania.

<a name="ch-02"></a>

## 2. Wymagania

Potrzebujesz Irssi z Perlem i terminala UTF-8 z obsługą myszy. GNU Screen umożliwia używanie prawej nicklisty. Lewy panel działa niezależnie. Środowisko testowe obejmowało Debiana 13, Irssi 1.4.5 i Perla 5.40.

<a name="ch-03"></a>

## 3. Instalacja

Uruchom poniższe polecenia powłoki w pustym katalogu. Sprawdź sumę przed instalacją. W Irssi załaduj skrypt i sprawdź wynik diagnostyki. Automatyczny start włącz po udanej próbie ręcznej.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl &&
printf '%s\n' '29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.7.0.pl "$HOME/.irssi/scripts/matrix-5.7.0.pl"
```

**Irssi**

```text
/script load matrix-5.7.0.pl
/matrix doctor
/matrixhelp
```

**Autorun**

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.7.0.pl "$HOME/.irssi/scripts/autorun/matrix-5.7.0.pl"
```

<a name="ch-04"></a>

## 4. Aktualizacja MATRIX

Zrób prywatną kopię konfiguracji Irssi, skryptów i `~/.irssi/matrix/`. Odczytaj nazwę starej wersji przez `/script list`. Wyładuj ją przez `/script unload NAZWA` i usuń jej stary link z autorun. Zostaw jedną aktywną kopię. Wykonaj kroki instalacji, wczytaj profil, sprawdź strzałkę i przetestuj alert. Po powrocie do starszej wersji nie nadpisuj nowego profilu.

Zrób kopię całego katalogu `~/.irssi/matrix/`, również plików `profile-ansi16.json` i `notes-ansi16.json`, jeśli istnieją. Zapisane tryby kolorów pozostają aktywne. Starsze profile przejmują brakujące ustawienia Privacy z dotychczasowych efektów. Przed zastąpieniem używanego profilu sprawdź nowy.

Starsze profile zachowują kolory. Brakująca wartość Divider przyjmuje Follow Sidebar. Nowy profil utworzysz przez Save As. Pozostaw jedną aktywną kopię MATRIX.

<a name="ch-05"></a>

## 5. Pierwsze uruchomienie

**Mobile Auto · Touch On** · MATRIX dostosowuje widok do wąskiego terminala, także w sesji SSH na telefonie. Wpisz `/matrix mobile status`, aby sprawdzić wymiary i układ. Desktop zachowuje pełne menu ustawień. W trybie Mobile rozmowa zajmuje więcej miejsca, bo znikają lewy panel i nicklista Screen, a animacje zostają wstrzymane. [Mobile](#mobile)

**Desktop** · Połącz się jak zwykle, wejdź na kanał testowy i kliknij Menu lub wpisz `/matrix menu`. Wybierz Appearance → Style, potem zapisz profil przez Save As. Zamknij Menu przez [x] lub `/matrix menu off`.

Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

<a name="ch-06"></a>

## 6. Interfejs

Strzałka wskazuje aktywne okno. Przycisk [i] dotyczy kanału, Menu zawiera ustawienia ogólne. Na dole panelu po lewej pojawia się REMINDER, a po prawej znajduje się Privacy. W małym oknie korzystaj z Prev i Next. Jeśli panel zniknie, poszerz terminal.

<a name="ch-07"></a>

## 7. Obsługa myszy

Lewy klik wybiera kanał. Dwa i trzy kliknięcia nazwy nie mają dodatkowej akcji. Prawy może zamknąć kanał lub PM. Sprawdź Sidebar → Confirm close. Dawny profil Manage wyświetla podpowiedź dla kanału. Przeciągaj kanały w obrębie sieci i tej samej grupy przypięcia. Przy zaznaczaniu tekstu przytrzymaj Shift albo użyj `/matrixmouse off`.

<a name="ch-08"></a>

## 8. Skróty klawiaturowe

Alt+↑ i Alt+↓ przełączają kanały, **MATRIX** · Alt+← i Alt+→ rozmowy prywatne. Jeśli terminal przechwytuje te skróty, użyj czterech komend matrixnav. Ctrl+G anuluje wpis w Notes i przywraca szkic rozmowy.

<a name="red-pill"></a>

## Kopiowanie i wklejanie w Red Pill

Naciśnij **Ctrl+R** na kanale lub w rozmowie prywatnej, aby otworzyć Irssi na całą szerokość okna. Nadal odbierasz wiadomości, możesz pisać i zaznaczać tekst. **Ctrl+B** lub **Ctrl+R** przywraca panele MATRIX.

Na komputerze **Profiles** jest teraz przed **System**. Ostatnia pozycja to **Menu → System → Take the Red Pill** (Ctrl+R), zaraz pod Help. W wąskim panelu nazwa może się skrócić do **Red Pill**. Wiersz GNU Screen widać tylko w sesji Screen. Mobile zachowuje dotychczasową kolejność bez Red Pill.

Red Pill chowa oba panele i przywraca motyw Irssi, zegar, paski stanu i zaznaczanie myszą. Po prawej stronie paska tematu pojawia się **Take the Blue Pill [Ctrl+B]**. Przy szerokości 20–39 kolumn zostaje sam skrót. Poniżej 20 kolumn lub po wyłączeniu paska podpowiedź znika. Temat na serwerze pozostaje bez zmian. Oba skróty przełączają widok w obie strony na komputerze. Najpierw zamknij edytor lub otwarte okno potwierdzenia.

**Alt+← / Alt+→** w MATRIX przełącza prywatne rozmowy. W Red Pill przechodzi w pętli po otwartych kanałach według numerów okien, pomijając Status i PM. Gdy terminal przechwytuje skróty, użyj `/matrixnavleft` i `/matrixnavright`. Szkic i pozycja kursora są przypisane do rozmowy, także na kanałach o identycznych nazwach w różnych sieciach.

Przeciągnij lewym przyciskiem po rozmowie bez Shift i Alt. Pomiń paski stanu.

- **Windows Terminal, ręcznie** · Przy aktywnym zaznaczeniu kliknij raz prawym w puste miejsce. Jeśli pojawi się menu, wybierz Kopiuj. **Shift + prawy przycisk** może połączyć wiersze spacjami i dać efekt dwóch kolumn.
- **Windows Terminal, automatycznie** · Włącz Ustawienia → Interakcja → Automatycznie kopiuj zaznaczenie do schowka (`"copyOnSelect": true`). Puść lewy przycisk. Kolejny klik prawym może już wkleić tekst.
- **PuTTY i KiTTY dla Windows** · Zaznacz i puść lewy przycisk. W razie potrzeby zaznacz Window → Selection → Auto-copy selected text to system clipboard. Domyślnie prawy przycisk wkleja.
- **Kontrola** · Wklej trzy krótkie wiadomości do Notatnika z wyłączonym zawijaniem. Podziały wierszy zależą od terminala i GNU Screen. MATRIX nie odtwarza długich wiadomości z wierszy ekranu.
- **Wklejanie w Irssi** · Sprawdź adresata. Zwykle działa Ctrl+Shift+V w Windows Terminal lub Shift+Insert w PuTTY i KiTTY. Gdy Irssi pyta o wiele wierszy, Ctrl+P pokazuje podgląd, Ctrl+C anuluje, Ctrl+K wysyła.

<a name="ch-09"></a>

## 9. Sieci i kanały

Zwiń sieć przez [−]. [+] sygnalizuje oczekujące wzmianki lub PM. Rozwinięcie zachowuje stan nieprzeczytany. Przy tych samych nazwach kanałów podaj sieć w `/matrixfind IRCnet/#linux`.

Przy włączonym `matrix_order_autosave` przeciągnięcie kanału lub cofnięcie ruchu planuje zapis 1,1 s po ostatniej zmianie. Privacy i otwarty edytor kanału lub notatek opóźniają zapis. Przy zwykłym zamknięciu lub wyładowaniu skrypt próbuje zapisać zmiany od razu. Wymuszone zakończenie może utracić ostatnią zmianę.

W trybie Desktop MATRIX grupuje zwykłe okna kanałów według sieci, a prywatne rozmowy umieszcza za nimi. Wejście na kanał lub wyjście z niego może przesunąć numery następnych sieci. Puste okna mogą zmienić miejsce bez utraty historii. Park (`/pin`) przenosi kanał do grupy przypiętych kanałów na początku listy danej sieci. `/unpin` w miarę możliwości przywraca wcześniejszą pozycję. Nazwane, zablokowane i specjalne okna mogą nadal zajmować numery. Sprawdzisz je przez `/window list`.

<a name="ch-10"></a>

## 10. Panel kanału [i]

Wybierz otwarty kanał i [i] u góry po lewej. Znajdziesz przełączniki, tryby, ustawienia, listy dostępu, przegląd i filtry zdarzeń. Przewiń do dalszych sekcji. Przed zatwierdzeniem sprawdź sieć i kanał.

Zacznij na kanale testowym. W nagłówku sprawdź sieć i kanał. Przewiń panel do Channel Overview i Event Visibility. Aby wrócić, kliknij Back. Do innej rozmowy przejdziesz po kliknięciu nazwy kanału. Identyczna nazwa na drugiej sieci może oznaczać inny pokój.

[Mapa Menu](menu-map-pl.md)

<a name="ch-11"></a>

## 11. Tryby i ustawienia kanału

Sprawdź Current, zaznacz od jednej do trzech zmian i odczytaj Pending. Serwer może dopuścić mniej. Przejście między +p i +s może zużyć dwa miejsca. Kliknij ponownie, by cofnąć wybór, albo użyj Reset. Confirm od razu wysyła MODE ze zmianami widocznymi w Pending. Edit topic, Channel key i User limit mają oddzielny podgląd. Szare opcje oznaczają ograniczenia uprawnień lub limitu.

Ćwiczenie bez wysyłania komendy. Przy `+nt` zaznacz `+i` i `+m`. W Pending powinny być dwie zmiany. Kliknij ponownie `+m`, żeby zostawić tylko `+i`, a następnie użyj Reset. Przy rzeczywistej zmianie kliknij Confirm i sprawdź w Current, jakie tryby potwierdził serwer.

<a name="ch-12"></a>

## 12. Listy dostępu

Bans +b pokazuje bany, Exceptions +e wyjątki od banów, a Invites +I wyjątki od wymogu zaproszenia. Kliknij wpis, by sprawdzić maskę przed usunięciem. Sprawdź maskę też przed dodaniem. Jeśli brakuje końca odpowiedzi, po 12 sekundach użyj Refresh. Brak obsługi oznaczono n/a.

<a name="ch-13"></a>

## 13. People i Statistics

W Channel Overview → Information znajdziesz temat i liczniki. People rozdziela operatorów kanału, osoby z voice i potwierdzonych operatorów IRC. Role mogą się pokrywać. Brak danych IRC@ może wynikać z zasad WHO w sieci. Statistics pokazuje zaobserwowaną aktywność.

<a name="ch-14"></a>

## 14. Nicklista

Nicklist → Nick order → Activity pokazuje ostatnich rozmówców. Ustaw Activity limit i Activity timeout. Powtarzaj `/findnick ali`, by przechodzić po wynikach. Dwuklik autora lub nicka w Screen otwiera PM, prawy klik wyświetla akcje.

Nicklist grupuje wyświetlanie, kolejność, szerokość i kolory rang. W Nick order wybierz Activity, żeby zobaczyć Activity limit i Activity timeout. Needs Screen oznacza, że wbudowana lista wymaga GNU Screen. FIFO ma oddzielne sterowanie. W Nicknames ustawisz My nick colour, wyrównanie i miejsce wyświetlania WHOIS.

<a name="ch-15"></a>

## 15. Wiadomości prywatne

Otwórz PM z listy. Close read PMs zostawia nieprzeczytane. Close all PMs obejmuje też nieprzeczytane ze wszystkich sieci. Przed potwierdzeniem sprawdź wybór.

<a name="ch-16"></a>

## 16. Skrzynka i powiadomienia

Wybierz Menu → Messages → Inbox albo `/inbox`. Kliknij podgląd, aby przejść do rozmowy. `/matrix next` przeskakuje do następnego alertu. `/matrix unread` uwzględnia zwykłe nieprzeczytane kanały.

<a name="ch-17"></a>

## 17. Hide, Park, Mute

W [i] użyj Hide do zamaskowania nazwy i tematu, Park do przypięcia i Mute do wyciszenia alertów. Wiadomości nadal dochodzą. Przywróć np. okno 24 przez `/unhide 24`. `/mute 24 30m` wycisza je na pół godziny.

<a name="ch-18"></a>

## 18. Ustawienia kolorów

**Menu → Sidebar → Channels** · Wybierz **Active indicator**, aby ustawić razem **Active arrow** i **Selection lines**. Oba ustawienia nadal działają niezależnie. **Mixed** informuje o różnych zapisanych wartościach i nie jest dostępne do wyboru. **Default** przywraca oba ustawienia domyślne, **Style** używa akcentu stylu. Active channel ma własny kolor.

Bieżący tryb sprawdzisz przez `/matrix colours`. Polecenie `/matrix colours 256` przywraca pełną paletę, a `/matrix colours auto` dobiera tryb według `TERM` widocznego w Irssi, również pod GNU Screen. Wybór dotyczy całej sesji Irssi. ANSI 16 korzysta z palety terminala, więc dokładne odcienie zależą od jego ustawień.

Przy pierwszym uruchomieniu Auto sprawdza `TERM` widoczny w Irssi. Gdy zawiera `256`, `direct` lub `truecolor`, wczytuje paletę 256. W pozostałych przypadkach wybiera ANSI 16. Sama nazwa programu, np. PuTTY, nie przesądza o wyniku. Sprawdź `/matrix colours`. Zmianę od razu zastosują `/matrix colours 16`, `/matrix colours 256` i `/matrix colours auto`. Zapisane ustawienia mają pierwszeństwo. Nazwany profil utworzysz przez Save As. Samo `/save` w Irssi go nie zapisze.

Selection lines przeniesiono z Panel do Channels. Linie nadal obejmują wiadomości prywatne. Pionowy separator, ukośnik przy kanale i nawiasy sieci mają osobne ustawienia. Wąski panel może pokazać skróty Indicator, Selection i Typing FX.

Indeks przedstawia wybory w 256 Colours. ANSI 16 korzysta z palety terminala i dostępnych ustawień dziedziczonych. CLOCK → Colour zmienia kolor czasu rozmowy. Zegar, pasek informacji, wiadomości i zdarzenia. Prompt i Input text są w Effects → Typing Effects.

<a name="ch-19"></a>

## 19. Zdarzenia rozmowy

W Colour settings → Events opcje Join, Part i Quit odpowiadają za główne kolory. W Event details ustaw Nickname, Ident@Host, Brackets oraz Reason. Wybierz na przykład Ice dla Ident@Host i Amber dla PART Ident@Host. JOIN i QUIT zachowają Ice, jeśli nie mają własnego koloru. Default dla konkretnego zdarzenia przywraca wspólny wybór.

<a name="ch-20"></a>

## 20. Widoczność zdarzeń

Menu → Messages → Event Visibility steruje JOIN, PART, QUIT i Netsplit na wszystkich sieciach. Zmiana przełącznika globalnego zastępuje lokalne wybory dla tego zdarzenia. W [i] → Event Visibility zmieniasz tylko bieżący kanał. Show all events włącza na nim wszystkie cztery zdarzenia. Reset to global w Menu po potwierdzeniu usuwa wyjątki ze wszystkich kanałów, zachowując ustawienia globalne.

Żeby ukryć JOIN wszędzie z wyjątkiem jednego pokoju, najpierw wyłącz globalnie Show JOIN. Na wybranym kanale wejdź w `[i]` i włącz Show JOIN. Jeśli później wybierzesz w Menu Reset to global, usuniesz ten wyjątek razem ze wszystkimi pozostałymi lokalnymi wyjątkami. Globalne JOIN pozostanie wyłączone.

<a name="ch-21"></a>

## 21. Style i efekty

Dostępne style to Classic, Neon, Ice, Amber, Pink, Violet, White, Dark i Minimal. Ponowny wybór stylu resetuje własne kolory palety. Effects → CHANNEL EFFECTS → Mode pozwala wybrać Rain, Stars lub Off. Minimal wstrzymuje animacje. `/matrix motion off` wyłącza ruch, zachowując interfejs.

[Effects → Typing Effects](#menu-typing-options) · W **Typing Effects** znajdziesz Enabled, Colour i Flash time oraz sekcje **Cursor** (Shape, Colour) i **Input** (Prompt, Input text). Po wyłączeniu rozbłysków nadal możesz ustawić kursor i kolory tekstu. Przeniesiono tu opcje z Appearance i Colour settings, zachowując zapisane wartości.

<a name="ch-22"></a>

## 22. Notatki i przypomnienia

Menu → Messages → Notes → + Add note. Pisz na dole przy Note >. Pozostaw Reminder OFF dla zwykłej notatki albo wybierz ON, sprawdź Zone, ustaw Date (DD/MM/RRRR) i Time (GG:MM). Kliknij Save note. Kliknięcie zapisanego wiersza odsłania Edit i Delete. Delete note potwierdza usunięcie. Alert colour zmienia kolor przypomnienia na dole po lewej. Kliknij REMINDER i OK, by zachować wpis i zakończyć alert. Notatki są lokalne i wspólne dla sieci w tym katalogu Irssi. Zaległy termin pojawi się po załadowaniu skryptu.

Wpisz jeden wiersz tekstu do 510 bajtów UTF-8. Ctrl+G anuluje edycję. Błędne pole daty lub czasu wyczyścisz przez Ctrl+U. Podaj termin w przyszłości. Przy zmianie czasu program odrzuca godzinę, która występuje dwa razy albo nie występuje wcale. Wybierz inną godzinę lub UTC.

Nowy notes domyślnie używa strefy **Local**, czyli czasu procesu Irssi. Zone przełącza kolejno Local → UTC → Europe/London. Zapisane strefy i terminy pozostają bez zmian. Kolor alertu zapisuje się od razu, osobno dla obu palet i wspólnie dla wszystkich profili.

`Menu → Messages → Notes → + Add note → Note > → Reminder ON → Date → Time → Save note`

<a name="ch-23"></a>

## 23. Prywatność

Z ekranu Privacy zniknęła podpowiedź z komendą i skrótem Ctrl+U. Aby wrócić do rozmowy, wpisz `/matrix privacy off` i naciśnij Enter. W razie pomyłki Ctrl+U czyści wpisywaną komendę. Zapisane ustawienia pozostają bez zmian.

**Desktop** · Kliknij Privacy OFF, aby zasłonić ekran. Kliknij Privacy ON, by wrócić. Wysyłanie jest zablokowane. Zegar i zbiorcze statystyki mogą pozostać widoczne. Włączone logowanie trwa nadal. Alerty czekają na odsłonięcie. Odchodząc od komputera, zablokuj także sesję.

**Mobile** · W Mobile automatyczna blokada po bezczynności jest wstrzymana. Nadal działają jednorazowy timer i ręczne włączenie Privacy. Zmiana rozmiaru nie zdejmie maski. Aby ją wyłączyć, wpisz `/matrix privacy off`. Privacy zasłania widok, a ruch IRC i włączone logowanie mogą trwać.

W **Menu → Automation → Privacy** znajdziesz niezależne ustawienia Rain, Stars i Clock. Prędkość, gęstość, jasność i częstotliwość rozbłysków można zmieniać niezależnie od efektów rozmowy. Zegar ma własny format i osobne kolory godziny i daty. Wybranie Effect Off nadal zasłania rozmowę.

Po wyjściu z Privacy wracasz do bieżących wiadomości lub miejsca czytania, również w zawiniętej linii i po `/clear`. Gdy w ciągu dwóch sekund wybierzesz kanał, zmiana okna i początek animacji Window nastąpią w jednym odświeżeniu. Nieprzeczytana wzmianka ma pierwszeństwo. Ustawiony czas animacji nadal obowiązuje.

<a name="ch-24"></a>

## 24. Automatyzacja

Menu → Automation → Privacy oferuje 5, 10, 15, 30 lub 60 minut. Privacy Timer działa raz i wymaga ponownego ustawienia. Auto Privacy reaguje na brak lokalnej aktywności klawiatury i myszy, pamięta ustawienie po restarcie i uzbraja się ponownie po odblokowaniu. Sam ruch IRC nie resetuje licznika. Away steruje wiadomościami o nieobecności, a Auto cycle powrotem na kanał. Sprawdź sieć przed włączeniem wiadomości automatycznych.

Na jednorazową przerwę wpisz `/matrix privacy timer 10`. Odliczanie anulujesz przez `/matrix privacy timer off`. Automatyczne zasłanianie ustaw przez `/matrix privacy auto 15`. Wyłącz je przez `/matrix privacy auto off`. Przetestuj oba warianty osobno, żeby rozpoznać, która reguła zadziałała.

<a name="ch-25"></a>

## 25. Ochrona wiadomości

Przed zmianami zajrzyj do Messages → Msg Guard → Status. Unlock usuwa blokady tymczasowe. Tryby CTCP to Off, Limit, Strict i Block. Purge PMs zamyka rozmowy prywatne na wszystkich sieciach, także nieprzeczytane.

Rozpoznane serwerowe NOTICE trafiają do Irssi, zanim PRV-GUARD zaktualizuje liczniki. Nadal działają limity PM, NOTICE i CTCP użytkowników oraz reguły ignorowania Irssi. Status danej sieci wybiera odpowiedni serwer we wspólnym oknie nr 1.

<a name="ch-26"></a>

## 26. Dzienniki

**Menu → System → Logs → Log details** pokazuje stan, liczniki i zajęte miejsce. Pliki znajdziesz w `matrix/logs/` w katalogu konfiguracji Irssi, zwykle w `~/.irssi/matrix/logs/`. Domyślnie logowanie jest wyłączone. Przed włączeniem sprawdź oddzielnie PM i ukryte kanały. Dobierz Rotation i Retention. Skrócenie retencji może usuwać stare dzienniki.

Bardzo długa nazwa sieci lub rozmowy nie zatrzymuje już logowania MATRIX ani nie usuwa oczekujących wpisów z innych rozmów. W akcjach takich jak `* oper waves` widać nick autora. MATRIX nadal maskuje poufne dane w treści oraz niejednoznaczne zwroty, np. `secret recipe`.

Limit 250 bajtów dotyczy każdej nazwy katalogu po zakodowaniu. Dłuższe nazwy otrzymują prefiks `long.` i skrót SHA-256. Jeśli brakuje modułu Digest::SHA, MATRIX ostrzega raz po załadowaniu skryptu i pomija tylko wpisy wymagające skrócenia nazwy. Dotychczasowe ścieżki pozostają bez zmian.

Stan sprawdzisz przez `/matrix logs status`. Po usunięciu przyczyny błędu wznów zapis przez `/matrix logs on`. Utraconych wpisów nie da się przywrócić.

<a name="ch-27"></a>

## 27. Profile i ustawienia

Save As tworzy nazwany zestaw, Save Matrix zapisuje aktywny profil. Przed zastąpieniem sprawdź Load Matrix. Auto Save dotyczy aktywnego profilu. Notes i Auto Privacy korzystają z odrębnych plików matrix/notes.json oraz matrix/privacy.json. Jednorazowy zegar nie wraca po restarcie.

<a name="factory57"></a>

### Ustawienia fabryczne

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

<a name="ch-28"></a>

## 28. GNU Screen

Uruchom Irssi w GNU Screen i wydaj `/nicklist screen`. Po zmianie rozmiaru użyj `/nicklist screensize`. Opcje Screen pojawiają się warunkowo. Z osobnym czytnikiem użyj `/nicklist fifo`. Wyłącz prawą listę przez `/nicklist off`.

Nicklista w GNU Screen szybciej wraca po zmianie rozmiaru terminala. Pola kliknięć pozostają wyrównane przy szerokich listach kanałów. Zmiana palety anuluje niedokończony gest myszy. Filtr logów rozpoznaje też wrażliwe polecenia z tabulatorami.

<a name="ch-29"></a>

## 29. Lista poleceń

Polecenia wydawaj w Irssi. Zastąp przykładowe cele własnymi. `/matrixhelp`, `/matrix help` i Menu → System → Help wypisują sześć linków projektu. Sprawdź Status, jeżeli nie widzisz ich w aktywnym oknie.

| Polecenie | Działanie |
| --- | --- |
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
| `/matrix profile import` · `/matrix profile reset` | Import kolorów lub natychmiastowy reset. Najpierw użyj Save As |

<a name="mobile"></a>

### Tryb mobilny i SSH

**Mobile Auto · Touch On** · MATRIX dostosowuje widok do wąskiego terminala, także w sesji SSH na telefonie. Wpisz `/matrix mobile status`, aby sprawdzić wymiary i układ. Desktop zachowuje pełne menu ustawień. W trybie Mobile rozmowa zajmuje więcej miejsca, bo znikają lewy panel i nicklista Screen, a animacje zostają wstrzymane.

Auto opuszcza Desktop poniżej 90 kolumn lub 21 wierszy. Powrót wymaga 100 kolumn **i** 24 wierszy. Od 40 × 14 działa Compact, poniżej dowolnego z tych progów działa Safe. Różne progi ograniczają przełączanie widoku przy wysuwaniu klawiatury. Przed zmianą układu zakończ edycję lub zatwierdź albo anuluj oczekujące zmiany kanału.

Dotknij **[#]**, aby otworzyć rozmowy pogrupowane według sieci. **PM** i **@** pokazują alerty. **R** oznacza aktywne przypomnienia. Dotyk wymaga obsługi zdarzeń myszy w terminalu. Aby zaznaczyć tekst, zamknij panel i wypróbuj `/matrix mobile touch off`. Ustawienia myszy na pulpicie są niezależne.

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

<a name="ch-30"></a>

## 30. Rozwiązywanie problemów

Po serii skrajnych zmian rozmiaru panel może chwilowo zniknąć. Załaduj MATRIX przed ręcznym podziałem okna po prawej. Gdy część długiego szkicu pozostanie poza widokiem, Ctrl+A i Ctrl+E przeniosą kursor na początek i koniec. Sprawdź adresata przed wysłaniem.

Zniknął panel? Poszerz okno i wpisz `/matrix doctor`, następnie `/netbars refresh`. Wyklucz drugą kopię skryptu przed `/netbars rebuild`. Przy przesuniętym kliknięciu sprawdź `/matrixmouse status`. W zgłoszeniu podaj wersje, wymiary i kroki. Usuń wiadomości, adresy i klucze.

Jeżeli rozmowa zastąpi panel boczny, zanotuj sieć, kanał, numery okien i wymiary terminala przed zmianą i po niej. Zapisz kolejność WHOIS, PART, rozłączenia lub zmiany rozmiaru. Na zrzutach zasłoń dane prywatne. Nie zamykaj okien bez sprawdzenia ich zawartości.

<a name="ch-31"></a>

## 31. Najczęstsze pytania

**Czy Hide zatrzymuje rozmowę?** Wiadomości nadal dochodzą.

**Czy notatka wymaga terminu?** Pozostaw Reminder OFF.

**Dlaczego tryby są szare?** Sprawdź uprawnienia, możliwości serwera i licznik zmian.

**[Kopiowanie i wklejanie w Red Pill](#red-pill)** · Naciśnij **Ctrl+R** na kanale lub w rozmowie prywatnej, aby otworzyć Irssi na całą szerokość okna. Nadal odbierasz wiadomości, możesz pisać i zaznaczać tekst. **Ctrl+B** lub **Ctrl+R** przywraca panele MATRIX.

<a name="ch-32"></a>

## 32. Historia zmian

Naciśnij **Ctrl+R** na kanale lub w rozmowie prywatnej, aby otworzyć Irssi na całą szerokość okna. Nadal odbierasz wiadomości, możesz pisać i zaznaczać tekst. **Ctrl+B** lub **Ctrl+R** przywraca panele MATRIX.

Na komputerze **Profiles** jest teraz przed **System**. Ostatnia pozycja to **Menu → System → Take the Red Pill** (Ctrl+R), zaraz pod Help. W wąskim panelu nazwa może się skrócić do **Red Pill**. Wiersz GNU Screen widać tylko w sesji Screen. Mobile zachowuje dotychczasową kolejność bez Red Pill.

Red Pill chowa oba panele i przywraca motyw Irssi, zegar, paski stanu i zaznaczanie myszą. Po prawej stronie paska tematu pojawia się **Take the Blue Pill [Ctrl+B]**. Przy szerokości 20–39 kolumn zostaje sam skrót. Poniżej 20 kolumn lub po wyłączeniu paska podpowiedź znika. Temat na serwerze pozostaje bez zmian. Oba skróty przełączają widok w obie strony na komputerze. Najpierw zamknij edytor lub otwarte okno potwierdzenia.

**Alt+← / Alt+→** w MATRIX przełącza prywatne rozmowy. W Red Pill przechodzi w pętli po otwartych kanałach według numerów okien, pomijając Status i PM. Gdy terminal przechwytuje skróty, użyj `/matrixnavleft` i `/matrixnavright`. Szkic i pozycja kursora są przypisane do rozmowy, także na kanałach o identycznych nazwach w różnych sieciach.

W trybie Desktop MATRIX grupuje zwykłe okna kanałów według sieci, a prywatne rozmowy umieszcza za nimi. Wejście na kanał lub wyjście z niego może przesunąć numery następnych sieci. Puste okna mogą zmienić miejsce bez utraty historii. Park (`/pin`) przenosi kanał do grupy przypiętych kanałów na początku listy danej sieci. `/unpin` w miarę możliwości przywraca wcześniejszą pozycję. Nazwane, zablokowane i specjalne okna mogą nadal zajmować numery. Sprawdzisz je przez `/window list`.

Po **Esc** i kliknięciu myszą do pola tekstowego mogła trafić surowa sekwencja SGR. MATRIX rozpoznaje teraz taki raport myszy, także odebrany w częściach. Przy Bracketed Paste wklejone znaki sterujące nie przełączają widoku. Irssi nadal obsługuje potwierdzanie wielu wierszy. Save As i Rename sprawdzają wklejoną nazwę w całości i wymagają osobnego zatwierdzenia. Po wyładowaniu skryptu wracają paski, zegar i motyw Irssi.
[CHANGELOG](../CHANGELOG.md) · [5.7.0 FINAL](release-5.7.0-pl.md)

## Indeks opcji

<a name="menu-home"></a>

## Menu główne

- **Ścieżka** Menu

#### PERSONALISATION

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Otwiera podmenu | Styl i tryb kolorów. |
| [Sidebar](#menu-sidebar) | Otwiera podmenu | Dostosuj listę rozmów po lewej stronie. |
| [Nicklist](#menu-list-options) | Otwiera podmenu | Dostosuj listę użytkowników kanału po prawej stronie. |
| [Nicknames](#menu-nicknames) | Otwiera podmenu | Zmieniaj kolory nicków, wyrównanie oraz miejsce wyświetlania WHOIS. |
| [Effects](#menu-effects) | Otwiera podmenu | Motion · Channel Effects · Window Transitions · [Typing Effects](#menu-typing-options) · GNU Screen |
| [Colour settings](#menu-colour-settings) | Otwiera podmenu | Zegar, pasek informacji, wiadomości i zdarzenia. Prompt i Input text są w Effects → Typing Effects. |

#### MESSAGES

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Inbox | Akcja | Otwórz listę nieprzeczytanych wiadomości prywatnych i wzmianek o Tobie. |
| [Notes](#ch-22) | Instrukcja obsługi | Menu → Messages → Notes → + Add note |
| [Event Visibility](#ch-20) | Instrukcja obsługi | Menu → Messages → Event Visibility steruje JOIN, PART, QUIT i Netsplit na wszystkich sieciach |
| [Msg Guard](#menu-guard) | Otwiera podmenu | Zarządzaj ochroną przed zalewem wiadomości prywatnych i zapytań CTCP. |
| [Close read PMs](#menu-close-read) | Otwiera podmenu | Zamknij przeczytane rozmowy prywatne we wszystkich sieciach. |
| [Close all PMs](#menu-close-all) | Otwiera podmenu | Zamknij wszystkie rozmowy prywatne, również nieprzeczytane. |

#### AUTOMATION

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Privacy](#ch-23) | Instrukcja obsługi | Menu → Automation → Privacy oferuje 5, 10, 15, 30 lub 60 minut |
| [Away](#menu-away-options) | Otwiera podmenu | Automatycznie ustawiaj status nieobecności i zarządzaj odpowiedziami. |
| [Auto cycle](#menu-cycle-options) | Otwiera podmenu | Automatycznie wracaj na kanał lub wychodź i wchodź ponownie w określonych sytuacjach. |

#### PROFILES

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Save Matrix | Akcja | Zapisz ustawienia w aktywnym profilu. Pierwszy zapis tworzy profil default. Jeśli ustawienia nie są przypisane do profilu, może być potrzebne Save As. |
| [Save As](#menu-profile-new) | Otwiera podmenu | Utwórz profil o własnej nazwie z bieżących ustawień. |
| [Load Matrix](#menu-profile-load) | Otwiera podmenu | Wybierz zapisany profil i przywróć jego ustawienia. |
| Auto Save | On / Off · Domyślnie: Off | Automatycznie zapisuj zmiany do aktywnego profilu. Przy pierwszym uruchomieniu włączenie tej opcji tworzy profil default. |
| [Manage profiles](#menu-profiles) | Otwiera podmenu | Zmieniaj nazwy profili, usuwaj je, importuj stare kolory lub przywróć ustawienia fabryczne. |

#### SYSTEM

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [GNU Screen](#menu-screen-settings) | Otwiera podmenu | Ustaw funkcje dostępne w GNU Screen. Opcja pojawia się podczas korzystania z Screen. |
| [Logs](#menu-logs) | Otwiera podmenu | Zapisuj rozmowy i zarządzaj plikami dzienników. |
| Help | Działanie | Sześć linków projektu |
| [Take the Red Pill](#red-pill) | Ctrl+R | Irssi na całą szerokość |

<a name="menu-appearance"></a>

### Appearance

Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal · Domyślnie: Classic | Wybierz główny styl. Wybranie lub ponowne wybranie stylu resetuje ręcznie ustawione kolory i wstrzymuje indywidualne kolory nicków. Minimal wstrzymuje animacje. |
| Colour mode | **Auto** / ANSI 16 / 256 Colours | `/matrix colours` · `/matrix colours 16` · `/matrix colours 256` · `/matrix colours auto` |

<a name="menu-sidebar"></a>
<a name="menu-side-colours"></a>

### Sidebar

Selection lines przeniesiono z Panel do Channels. Linie nadal obejmują wiadomości prywatne. Pionowy separator, ukośnik przy kanale i nawiasy sieci mają osobne ustawienia. Wąski panel może pokazać skróty Indicator, Selection i Typing FX.

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Controls | Full / Off · Domyślnie: Off | Full pokazuje przyciski P, M i H przy kanałach. Off ukrywa przyciski, ale nadal możesz otwierać kanały. |
| Accents | On / Off · Domyślnie: On | Włącz ozdobne akcenty panelu. |
| Blink numbers | On / Off · Domyślnie: On | Włącz miganie numerów w powiadomieniach o nieprzeczytanej aktywności. Wyłączenie migania pozostawia wskaźniki rozmów. |
| Confirm close | On / Off · Domyślnie: On | Aby zamknąć rozmowę, wymagane jest ponowne kliknięcie prawym przyciskiem w ciągu 1,5 sekundy. |

#### NETWORKS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Nagłówki sieci. |
| Network brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | `[network]` → `[ ]` |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Etykiety okien Status. |
| Status brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | `[nick]` → `[ ]` |
| Channel separator | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | `2/#channel` → `/` |

#### CHANNELS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Aktualnie wybrany kanał. |
| [Active indicator](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Mixed** | Ustaw oba wskaźniki. Mixed oznacza różne wartości. |
| [Active arrow](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Tylko strzałka |
| Selection lines | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Linie zaznaczenia kanałów i wiadomości prywatnych. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Nazwy pozostałych kanałów. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Numery okien przy kanałach. |

#### ACTIVITY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wskaźniki zwykłych nieprzeczytanych wiadomości. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wskaźniki wiadomości zawierających wzmiankę o Tobie. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wskaźniki wiadomości prywatnych. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor używany podczas migania powiadomień. |

#### PANEL

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Controls colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Symbole przycisków w panelu bocznym. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | `│` |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Przycisk otwierający Menu. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Przycisk Privacy. |

<a name="menu-list-options"></a>
<a name="menu-list-tints"></a>
<a name="menu-list-ranks"></a>

### Nicklist

Nicklist grupuje wyświetlanie, kolejność, szerokość i kolory rang. W Nick order wybierz Activity, żeby zobaczyć Activity limit i Activity timeout. Needs Screen oznacza, że wbudowana lista wymaga GNU Screen. FIFO ma oddzielne sterowanie. W Nicknames ustawisz My nick colour, wyrównanie i miejsce wyświetlania WHOIS.

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Display | Screen / Off · Needs Screen / FIFO | `/nicklist screen` · `/nicklist off` · `/nicklist fifo` |
| Nick order | Rank / Activity · **Activity** | Rank sortuje według rangi, a następnie nicku. Activity pokazuje osobną grupę ostatnio piszących nad pełną listą uporządkowaną według rangi. |

#### ACTIVITY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Activity limit | 5 / 10 / 15 / 20 · **20** | Maksymalna liczba ostatnio piszących osób w grupie Activity, według ostatniej aktywności. Na niskim ekranie może pojawić się mniej osób, aby pełna lista nadal była dostępna. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min · **10 min** | Każdy użytkownik znika z grupy aktywnych po określonym czasie bez kolejnej wiadomości. Pozostaje na pełnej liście. |

#### WIDTH

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Auto width | On / Off · Domyślnie: Off | Automatycznie dopasuj szerokość prawego panelu w granicach ustawionego minimum i maksimum. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32 · Domyślnie: 16 kolumn | Stała szerokość przy wyłączonym Auto width. minimalna szerokość przy włączonym. Podniesienie minimum powyżej maksimum zwiększa również maksimum. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80 · Domyślnie: 24 kolumny | Górna granica automatycznej szerokości. Zmniejszenie jej poniżej minimum obniża także minimum. |

#### COLOURS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nick colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Wybierz sposób kolorowania listy użytkowników po prawej. Follow chat korzysta z kolorów nicków w rozmowie (lub stylu, gdy są wyłączone i brak wyjątków), Default używa wbudowanych odcieni rang, Mixed przydziela kolory nickom, By rank korzysta z Rank colours. Wybranie konkretnego koloru nadaje go wszystkim. |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Lime / ANSI 16 → Bright Cyan** | Kolor nicków w grupie ostatnio piszących. Pełna lista zachowuje zwykłe kolory, a Twój nick korzysta z My nick, jeśli go ustawiono. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor Twojego nicku na liście użytkowników. |
| [Divider](#menu-nicklist-divider) | Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours | Prawy separator nicklisty w GNU Screen. |

<a name="menu-nicklist-divider"></a>

##### Nicklist → Colours → Divider

**Follow Sidebar** przejmuje kolor z lewego Panel → Dividers, także gdy panel jest ukryty. **Default** przywraca wcześniejszy prefiks, **Style** używa akcentu stylu, a **Off** wyłącza dodatkową linię. Kolor wybrany z palety jest niezależny. Linia zajmuje istniejącą kolumnę prefiksu do ostatniego dostępnego wiersza. Własny tekst prefiksu ma pierwszeństwo.

Czarnej linii na czarnym tle nie widać. Wybierz Style lub jasny kolor. Przy dużym ruchu w GNU Screen dodatkowa kolumna może zwiększyć ilość danych przesyłanych do terminala. Opcja Off ogranicza ten koszt.

#### RANK COLOURS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Red / ANSI 16 → Bright Red** | Kolor operatorów kanału. |
| % Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Yellow / ANSI 16 → Bright Yellow** | Kolor półoperatorów na serwerach obsługujących tę rangę. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Green / ANSI 16 → Bright Green** | Kolor użytkowników z voice. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Grey / ANSI 16 → White** | Kolor zwykłych użytkowników bez wymienionych rang. |

<a name="menu-nicknames"></a>

### Nicknames

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours · **256 → White / ANSI 16 → Bright White** | Wybierz paletę nicków w rozmowach. Mixed przydziela różne kolory, Style dopasowuje je do stylu, a kolor nazwany lub numerowany ujednolica nicki. Off wyłącza ogólną paletę. Nadal możesz ustawić indywidualny kolor nawet w trybie Off. Ponowne wybranie Off usuwa aktywne indywidualne wyjątki ustawione w tym trybie. Wyróżnianie wzmianek przez Irssi nadal działa. |
| My nick colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Twój nick w rozmowie. |
| Nick align | Left / Right · Domyślnie: Right | Wyrównaj nicki w rozmowach do lewej lub prawej. |
| WHOIS | Status / Active window · **Active window** | Wynik WHOIS wyświetlaj w Status lub w oknie, z którego wysłano zapytanie. Dotyczy menu nicków i obsługiwanych poleceń WHOIS. |

<a name="menu-effects"></a>
<a name="menu-channel-fx"></a>

### Effects

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Motion | On / Off · Domyślnie: On | Główny przełącznik animacji MATRIX. Off wstrzymuje animacje. Styl Minimal również wstrzymuje zwykłe animacje. |

#### CHANNEL EFFECTS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Mode | Rain / Stars / Off · Domyślnie: Rain | Wybierz ozdobny efekt na aktywnych kanałach. Sama zmiana ustawień Rain lub Stars nie przełącza wybranego efektu. |
| [Rain](#menu-rain-options) | Otwiera podmenu | Dostosuj kolor, szybkość i gęstość deszczu. |
| [Stars](#menu-star-options) | Otwiera podmenu | Dostosuj wygląd oraz animację gwiazd. |

#### WINDOW TRANSITIONS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Mode | Window / Join / Off · Domyślnie: Window | Window animuje zmianę kanału za pomocą myszy, Join animuje wejście na kanał, a Off wyłącza przejścia. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor animacji przejścia między oknami. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms · Domyślnie: 360 ms | Czas trwania przejścia. Może pojawić się także istniejąca niestandardowa wartość mieszcząca się w zakresie. |

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Typing Effects](#menu-typing-options) | Otwiera podmenu | Enabled · Colour · Flash time · Cursor · Input |
| [GNU Screen](#menu-screen-settings) | Otwiera podmenu | Ustaw funkcje dostępne w GNU Screen. Opcja pojawia się podczas korzystania z Screen. |

<a name="menu-typing-options"></a>

### Effects → Typing Effects

W **Typing Effects** znajdziesz Enabled, Colour i Flash time oraz sekcje **Cursor** (Shape, Colour) i **Input** (Prompt, Input text). Po wyłączeniu rozbłysków nadal możesz ustawić kursor i kolory tekstu. Przeniesiono tu opcje z Appearance i Colour settings, zachowując zapisane wartości.

#### TYPING EFFECTS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Enabled | On / Off · Domyślnie: On | Włącz błyski podczas pisania. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor błysku podczas pisania. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms · **256 → 35 ms / ANSI 16 → 80 ms** | Czas trwania błysku podczas pisania. Może pojawić się również istniejąca niestandardowa wartość w zakresie. |

#### CURSOR

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Shape | Block / Underscore · Domyślnie: Underscore | Wybierz kursor w postaci bloku lub podkreślenia. Wygląd zależy od obsługi przez terminal. |
| Colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Ustaw kolor kursora, jeśli terminal go obsługuje. |

#### INPUT

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor znaku zachęty do wpisywania wiadomości. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor wpisywanego tekstu. |

<a name="menu-rain-options"></a>

### Effects → Rain

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Rain · CHANNEL EFFECTS |
| Speed | Slow / Normal / Fast · Domyślnie: Normal | Szybkość poruszania się strumieni deszczu. |
| Density | Light / Normal / Heavy · Domyślnie: Normal | Liczba widocznych strumieni deszczu. |

<a name="menu-star-options"></a>

### Effects → Stars

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Stars · CHANNEL EFFECTS |
| Brightness | Normal / Soft / Bright · Domyślnie: Normal | Jasność gwiazd w szczytowym momencie świecenia. |
| Frequency | Normal / Rare / Often · Domyślnie: Normal | Częstotliwość pojawiania się nowych błysków. |
| Twinkle speed | Normal / Slow / Fast · Domyślnie: Normal | Szybkość rozjaśniania i przygasania gwiazd. |
| Star density | Normal / Light / Heavy · Domyślnie: Normal | Liczba wyświetlanych gwiazd. |

<a name="menu-colour-settings"></a>
<a name="menu-info-colours"></a>
<a name="menu-entry-colours"></a>

### Colour settings

Indeks przedstawia wybory w 256 Colours. ANSI 16 korzysta z palety terminala i dostępnych ustawień dziedziczonych. CLOCK → Colour zmienia kolor czasu rozmowy. Zegar, pasek informacji, wiadomości i zdarzenia. Prompt i Input text są w Effects → Typing Effects.

#### CLOCK

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM · Domyślnie: HH:MM:SS | Wyświetl zegar z sekundami lub bez nich. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Ustaw kolor zegara i czasu przy wiadomościach. Style dopasowuje kolor do wybranego stylu. |

#### INFO BAR

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Silver / ANSI 16 → White** | Ustaw ogólny kolor paska informacji. Follow clock korzysta z koloru zegara. |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole sieci na pasku informacji. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole kanału na pasku informacji. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole wiadomości prywatnych. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Pole wzmianek. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole ostatniej aktywności. |

#### CHAT

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Otwiera podmenu | Wybierz kolory różnych rodzajów tekstu w rozmowie. |
| [Events](#menu-chat-events) | Otwiera podmenu | Wybierz kolory zdarzeń w rozmowie. |
| [Event details](#menu-chat-details) | Otwiera podmenu | Nickname · Ident@Host · Brackets · Reason |

<a name="menu-chat-colours"></a>

### Colour settings → Messages

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Treść Twoich wiadomości na kanale. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Treść zwykłych przychodzących wiadomości na kanale. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Treść wyróżnionych wiadomości na kanale. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Tekst rozmów prywatnych. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wiersze akcji, np. /me waves. |

<a name="menu-chat-events"></a>

### Colour settings → Events

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Gdy ktoś wchodzi na kanał. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Gdy ktoś wychodzi z kanału. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Gdy ktoś rozłącza się z IRC. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Gdy ktoś zmienia nick. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Informacje o temacie kanału i jego zmianach. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Zmiany trybów kanału. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Komunikaty związane z wyrzuceniami i banami. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Linia oddzielająca nieprzeczytane wiadomości. |

<a name="menu-chat-details"></a>

### Colour settings → Event details

W Colour settings → Events opcje Join, Part i Quit odpowiadają za główne kolory. W Event details ustaw Nickname, Ident@Host, Brackets oraz Reason. Wybierz na przykład Ice dla Ident@Host i Amber dla PART Ident@Host. JOIN i QUIT zachowają Ice, jeśli nie mają własnego koloru. Default dla konkretnego zdarzenia przywraca wspólny wybór.

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nickname | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Nickname |
| Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Ident@Host |
| JOIN Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → White / ANSI 16 → Bright White** | Ident@Host |
| PART Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Minimal / ANSI 16 → White** | Ident@Host |
| QUIT Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Dark / ANSI 16 → White** | Ident@Host |
| Brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Brackets |
| Reason | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → #40 / ANSI 16 → Bright Green** | Reason |

<a name="menu-privacy-options"></a>

### Automation → Privacy

W **Menu → Automation → Privacy** znajdziesz niezależne ustawienia Rain, Stars i Clock. Prędkość, gęstość, jasność i częstotliwość rozbłysków można zmieniać niezależnie od efektów rozmowy. Zegar ma własny format i osobne kolory godziny i daty. Wybranie Effect Off nadal zasłania rozmowę.

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Effect | Rain / Stars / Off · Domyślnie: Rain | `/matrix privacy effect stars` |
| Rain | Privacy | Colour / Speed / Density |
| Stars | Privacy | Colour / Brightness / Frequency / Twinkle speed / Star density |
| Clock | **HH:MM:SS** / HH:MM | Godzina i data w trybie Privacy · Colour / Date colour |

<a name="menu-close-read"></a>

## Close read PMs

- **Ścieżka** Menu → Messages → Close read PMs

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Wróć bez zamykania PM. |
| Close read PMs | Akcja | Zachowaj nieprzeczytane PM, zamykając przeczytane we wszystkich sieciach. |

<a name="menu-close-all"></a>

## Close all PMs

- **Ścieżka** Menu → Messages → Close all PMs

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Wróć bez zamykania PM. |
| Close all PMs | Akcja | Zamknij wszystkie otwarte PM we wszystkich sieciach, także nieprzeczytane. |

<a name="menu-guard"></a>

## Msg Guard

- **Ścieżka** Menu → Messages → Msg Guard

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Protection](#menu-guard-power) | Otwiera podmenu | Włącz lub wyłącz ochronę Msg Guard. |
| [CTCP mode / CTCP paused](#menu-guard-ctcp) | Otwiera podmenu | Wybierz sposób filtrowania zapytań między klientami IRC. Po wyłączeniu Protection zapisany tryb CTCP jest wstrzymany. |
| [Status](#menu-guard-status) | Otwiera podmenu | Sprawdź bieżące limity i aktywne blokady. |

### AKCJE

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Unlock](#menu-guard-unlock) | Otwiera podmenu | Wyczyść blokady i liczniki ochrony we wszystkich sieciach. |
| [Purge PMs](#menu-guard-purge) | Otwiera podmenu | Zamknij wszystkie prywatne rozmowy we wszystkich sieciach. |

<a name="menu-guard-power"></a>

## Protection

- **Ścieżka** Menu → Messages → Msg Guard → Protection

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| On | Akcja | Włącz ochronę. To ustawienie fabryczne. |
| [Off](#menu-guard-off) | Otwiera podmenu | Wyłącz ochronę po potwierdzeniu. Usuwa aktualne blokady i liczniki. |

<a name="menu-guard-off"></a>

## Off

- **Ścieżka** Menu → Messages → Msg Guard → Protection → Off

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw ochronę bez zmian. |
| Disable guard | Akcja | Wyłącz ochronę i wyczyść blokady. |

<a name="menu-guard-ctcp"></a>

## CTCP mode / CTCP paused

- **Ścieżka** Menu → Messages → Msg Guard → CTCP mode / CTCP paused

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Otwiera podmenu | Domyślny tryb. Ogranicza zapytania techniczne i odrzuca niezaufane, z wyjątkiem bezpiecznych zapytań diagnostycznych, np. PING i VERSION. |
| [Limit](#menu-ctcp-limit) | Otwiera podmenu | Ogranicz częstotliwość technicznych zapytań CTCP. Nowe niezaufane DCC nadal mogą być blokowane. |
| [Block](#menu-ctcp-block) | Otwiera podmenu | Blokuj przychodzące techniczne zapytania CTCP obsługiwane przez ochronę, z uwzględnieniem dozwolonych i śledzonych odpowiedzi. |
| [Off](#menu-ctcp-off) | Otwiera podmenu | Wyłącz filtrowanie technicznego CTCP. Ochrona zwykłych PM działa niezależnie. |

<a name="menu-ctcp-strict"></a>

## Strict

- **Ścieżka** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Strict

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Strict | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-ctcp-limit"></a>

## Limit

- **Ścieżka** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Limit

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Limit | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-ctcp-block"></a>

## Block

- **Ścieżka** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Block

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Block | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-ctcp-off"></a>

## Off

- **Ścieżka** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Off

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Off | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-guard-status"></a>

## Status

- **Ścieżka** Menu → Messages → Msg Guard → Status

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Protection | Tylko odczyt · Domyślnie: On | Bieżący stan ochrony. |

### PM / NOTICE

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| New senders | Tylko odczyt · Domyślnie: 4/1s | Próg masowego napływu nowych nadawców. |
| Per sender | Tylko odczyt · Domyślnie: 8/3s | Limit wiadomości od jednego nadawcy. |
| Mass block | Tylko odczyt · Domyślnie: 60s | Czas masowej blokady. |
| Max PMs | Tylko odczyt · Domyślnie: 40 | Maksymalny próg liczby okien prywatnych rozmów. |
| Flood cleanup | Tylko odczyt · Domyślnie: On | Automatycznie zamykaj okna utworzone przez zalew wiadomości. |

### CTCP

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Mode / Paused | Tylko odczyt · Domyślnie: Strict | Bieżący tryb CTCP. |
| Senders | Tylko odczyt · Domyślnie: 4/1s | Próg nowych nadawców CTCP. |
| Per sender | Tylko odczyt · Domyślnie: 3/10s | Próg CTCP od pojedynczego nadawcy. |
| Mass block | Tylko odczyt · Domyślnie: 60s | Czas masowej blokady CTCP. |
| PING/VER | Tylko odczyt · Domyślnie: On | Zezwalaj na bezpieczne zapytania diagnostyczne w granicach limitów. |

### BLOKADY SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| PM | Tylko odczyt | Podsumowanie bieżących blokad PM. |
| CTCP | Tylko odczyt | Podsumowanie bieżących blokad CTCP. |
| < Back | Akcja | Wróć do Msg Guard. |

<a name="menu-guard-unlock"></a>

## Unlock

- **Ścieżka** Menu → Messages → Msg Guard → Unlock

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw blokady. |
| Clear all blocks | Akcja | Wyczyść wszystkie liczniki i blokady ochrony. |

<a name="menu-guard-purge"></a>

## Purge PMs

- **Ścieżka** Menu → Messages → Msg Guard → Purge PMs

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw rozmowy prywatne otwarte. |
| Close all PMs | Akcja | Zamknij wszystkie otwarte rozmowy prywatne. |

<a name="menu-away-options"></a>

## Away

- **Ścieżka** Menu → Automation → Away

### AUTOMATYCZNE

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Auto Away | On / Off · Domyślnie: Off | Ustawiaj automatycznie status nieobecności po czasie bezczynności. Wysłanie wiadomości na kanał lub /me kończy automatyczną nieobecność. |
| Idle time | 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480 min · Domyślnie: 60 min | Czas bez aktywności przed włączeniem Auto Away. Może pojawić się także obecna dodatnia wartość niestandardowa. |
| Away reason | Edytor tekstu (Away reason / NOTICE text) · Domyślnie: Away (brak własnego tekstu) | Ustaw powód nieobecności wysyłany do IRC. Edytor oferuje Save, Use default i Cancel. Wpisz zwykły tekst w jednej linii, maksymalnie 220 bajtów UTF-8. |

### POWIADOMIENIA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Auto NOTICE | On / Off · Domyślnie: On | Wysyłaj automatyczny prywatny NOTICE osobom, które wspominają o Tobie podczas nieobecności. Ograniczenia częstotliwości zmniejszają spam. |
| Reply to PM | On / Off · Domyślnie: Off | Odpowiadaj automatycznie również na PM podczas nieobecności, zgodnie z Auto NOTICE i ochroną przed spamem. |
| NOTICE text | Edytor tekstu (Away reason / NOTICE text) · Domyślnie: I'm currently away. (brak własnego tekstu) | Wybierz treść automatycznej odpowiedzi podczas nieobecności. Edytor przyjmuje jedną linię, maksymalnie 220 bajtów UTF-8. |
| Include reason | On / Off · Domyślnie: Off | Dodawaj powód nieobecności do automatycznych powiadomień, gdy jest to możliwe. Inne osoby mogą poznać Twój powód. |

### RAPORT

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Unread PMs | On / Off · Domyślnie: On | Umieść nieprzeczytane PM w raporcie po powrocie. |
| Message text | On / Off · Domyślnie: On | Zachowaj treść wiadomości w raporcie nieobecności, oprócz samego podsumowania. |

<a name="menu-cycle-options"></a>

## Auto cycle

- **Ścieżka** Menu → Automation → Auto cycle

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Rejoin on kick | On / Off · Domyślnie: Off | Spróbuj ponownie wejść na kanał po wyrzuceniu. Zabezpieczenia ograniczają kolejne próby. Bany i zasady serwera mogą uniemożliwić powrót. |
| Alone, no op | On / Off · Domyślnie: Off | Spróbuj wyjść i wrócić na kanał, gdy jesteś na nim sam i nie masz operatora. Pomija kanały na zaproszenie lub z kluczem. Uzyskanie operatora nie jest gwarantowane. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s · Domyślnie: 5 s | Czas oczekiwania na automatyczny powrót lub ponowne wejście. Kontrole bezpieczeństwa mogą opóźnić lub anulować operację. |

<a name="menu-logs"></a>

## Logs

- **Ścieżka** Menu → System → Logs

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Logging | On / Off · Domyślnie: Off | Włącz własne lokalne dzienniki tekstowe MATRIX. Jeśli pojawia się Error, sprawdź miejsce na dysku i uprawnienia. |

### ZAPIS

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Channels | On / Off · Domyślnie: On | Zapisuj rozmowy na kanałach. |
| Private messages | On / Off · Domyślnie: On | Zapisuj zwykłe rozmowy prywatne. MATRIX pomija znane usługi IRC oraz rozpoznane początki poleceń uwierzytelniania. Nie udostępniaj poufnych treści, ponieważ filtrowanie nie gwarantuje tajemnicy. |
| Channel events | On / Off · Domyślnie: On | Zapisuj zdarzenia na kanałach. |
| Network status | On / Off · Domyślnie: On | Zapisuj komunikaty Status. |

### PRYWATNOŚĆ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Hidden channels | On / Off · Domyślnie: Off | Uwzględniaj kanały ukryte za pomocą Hide. Sam tryb Privacy nie wstrzymuje rejestrowania. |

### PRZECHOWYWANIE

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Rotation](#menu-rotation) | Otwiera podmenu | Wybierz sposób dzielenia plików według daty. |
| [Retention](#menu-retention) | Otwiera podmenu | Wybierz, jak długo MATRIX ma przechowywać dzienniki. |
| [Log details](#menu-details) | Otwiera podmenu | Pokaż stan rejestrowania i informacje o zajętym miejscu. |

<a name="menu-rotation"></a>

## Rotation

- **Ścieżka** Menu → System → Logs → Rotation

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Daily | Wybór · Domyślnie: Default | Oddzielne pliki dla każdego dnia. |
| Monthly | Akcja | Oddzielne pliki dla każdego miesiąca. |
| Single | Akcja | Jeden ciągle uzupełniany dziennik dla każdego miejsca docelowego. |

<a name="menu-retention"></a>

## Retention

- **Ścieżka** Menu → System → Logs → Retention

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Forever | Wybór · Domyślnie: Default | Nie usuwaj automatycznie starych wpisów z dzienników. |
| [7 days](#menu-keep-7) | Otwiera podmenu | Przechowuj dzienniki przez wybraną liczbę dni. Krótszy okres może po potwierdzeniu usunąć starsze wpisy MATRIX. |
| [30 days](#menu-keep-30) | Otwiera podmenu | Przechowuj dzienniki przez wybraną liczbę dni. Krótszy okres może po potwierdzeniu usunąć starsze wpisy MATRIX. |
| [90 days](#menu-keep-90) | Otwiera podmenu | Przechowuj dzienniki przez wybraną liczbę dni. Krótszy okres może po potwierdzeniu usunąć starsze wpisy MATRIX. |
| [180 days](#menu-keep-180) | Otwiera podmenu | Przechowuj dzienniki przez wybraną liczbę dni. Krótszy okres może po potwierdzeniu usunąć starsze wpisy MATRIX. |
| [365 days](#menu-keep-365) | Otwiera podmenu | Przechowuj dzienniki przez wybraną liczbę dni. Krótszy okres może po potwierdzeniu usunąć starsze wpisy MATRIX. |

<a name="menu-keep-7"></a>

## 7 days

- **Ścieżka** Menu → System → Logs → Retention → 7 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 7 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-30"></a>

## 30 days

- **Ścieżka** Menu → System → Logs → Retention → 30 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 30 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-90"></a>

## 90 days

- **Ścieżka** Menu → System → Logs → Retention → 90 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 90 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-180"></a>

## 180 days

- **Ścieżka** Menu → System → Logs → Retention → 180 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 180 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-365"></a>

## 365 days

- **Ścieżka** Menu → System → Logs → Retention → 365 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 365 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-details"></a>

## Log details

- **Ścieżka** Menu → System → Logs → Log details

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Logging | Tylko odczyt | Bieżący stan: On, Off lub Error. |
| Networks | Tylko odczyt | Liczba sieci z zapisanymi dziennikami. |
| Channels | Tylko odczyt | Liczba kanałów z zapisanymi dziennikami. |
| PM | Tylko odczyt | Liczba zapisanych rozmów prywatnych. |
| Today (session) | Tylko odczyt | Bajty zapisane dziś w trakcie tej sesji. |
| Total | Tylko odczyt | Łączna wielkość podliczonych plików dziennika. |
| Rotation | Tylko odczyt | Aktualny sposób dzielenia plików. |
| Keep | Tylko odczyt | Aktualny okres przechowywania. |
| Errors | Tylko odczyt | Liczba błędów rejestrowania. |
| Skipped | Tylko odczyt | Wpisy lub pliki pominięte podczas skanowania. |
| Refresh | Akcja | Zapisz oczekujące dane i ponownie sprawdź zajęte miejsce. Duże katalogi mogą wymagać czasu. |

<a name="menu-screen-settings"></a>

## GNU Screen

- **Ścieżka** Menu → System → GNU Screen · Menu → Effects → GNU Screen

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Transitions | On / Off · Domyślnie: On | Zezwalaj na animacje przejść w GNU Screen, jeśli pozwalają na to główne ustawienia. |
| Typing FX | On / Off · Domyślnie: On | Zezwalaj na efekty pisania w GNU Screen, jeśli włączono ogólny efekt pisania i animacje. |

<a name="menu-profile-new"></a>

## Save As

- **Ścieżka** Menu → Save As

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Type profile name | 1–16 znaków: a–z, 0–9, _ lub -. pierwszy znak litera lub cyfra | Wpisz unikatową nazwę. Litery zostaną zamienione na małe. |
| Save | Akcja | Zapisz bieżące ustawienia pod tą nazwą. |
| Cancel | Akcja | Opuść edytor bez zapisywania. |

<a name="menu-profile-load"></a>

## Load Matrix

- **Ścieżka** Menu → Load Matrix

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Saved profile name | Akcja | Przywróć wybrany zapisany profil. Aktywny profil jest oznaczony *. Ostatni wybrany profil wczytuje się przy starcie. |
| No profiles yet | Tylko odczyt | Pojawia się, gdy lista jest pusta. |

<a name="menu-profiles"></a>

## Manage profiles

- **Ścieżka** Menu → Manage profiles

### AKTYWNY PROFIL

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Active profile name | Tylko odczyt | Pokazuje aktywny profil albo stan fabryczny lub nieprzypisany. |
| [Rename profile](#menu-profile-rename) | Otwiera podmenu | Wybierz nazwany profil, którego nazwę chcesz zmienić. |
| [Delete profile](#menu-profile-delete) | Otwiera podmenu | Wybierz nazwany profil do usunięcia. |
| [Import colours](#menu-profile-legacy) | Otwiera podmenu | Pojawia się tylko, jeśli dostępne są starsze zapisane motywy. Importuje kolory z zachowaniem pozostałych ustawień. |
| [Factory reset](#menu-profile-reset) | Otwiera podmenu | Przywróć ustawienia fabryczne profilu default. Pozostałe zapisane profile pozostają. |

<a name="menu-profile-rename"></a>

## Rename profile

- **Ścieżka** Menu → Manage profiles → Rename profile

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| default (locked) | Tylko odczyt | Nie można zmienić nazwy default. |
| [Saved profile name](#menu-profile-rename-edit) | Otwiera podmenu | Wybierz profil inny niż default. |

<a name="menu-profile-rename-edit"></a>

## Rename profile · editor

- **Ścieżka** Menu → Manage profiles → Rename profile → Saved profile name

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Profile name | Takie same zasady nazwy jak w Save As | Wpisz nową nazwę. |
| Rename | Akcja | Zmień nazwę wybranego profilu. |
| Cancel | Akcja | Zachowaj poprzednią nazwę. |

<a name="menu-profile-delete"></a>

## Delete profile

- **Ścieżka** Menu → Manage profiles → Delete profile

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| default (locked) | Tylko odczyt | Nie można usunąć profilu default. |
| [Saved profile name](#menu-profile-delete-confirm) | Otwiera podmenu | Wybierz profil do usunięcia. |

<a name="menu-profile-delete-confirm"></a>

## Delete profile?

- **Ścieżka** Menu → Manage profiles → Delete profile → Saved profile name

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj profil. |
| Yes, delete | Akcja | Usuń trwale wybrany profil. Jeśli był aktywny, wczyta się lub utworzy default. Jeśli był wybrany na start, następnym razem uruchomi się default. |

<a name="menu-profile-legacy"></a>

## Import colours

- **Ścieżka** Menu → Manage profiles → Import colours

### STARE MOTYWY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Saved theme name](#menu-profile-legacy-apply) | Otwiera podmenu | Wybierz starszy motyw. |
| No saved colours | Tylko odczyt | Pojawia się, gdy nie ma zapisanych kolorów. |

<a name="menu-profile-legacy-apply"></a>

## Import colours · confirmation

- **Ścieżka** Menu → Manage profiles → Import colours → Saved theme name

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw kolory bez zmian. |
| Apply colours | Akcja | Zastosuj wyłącznie kolory starszego motywu. Save Matrix zapisze je w pełnym profilu. |

<a name="menu-profile-reset"></a>

## Factory reset

- **Ścieżka** Menu → Manage profiles → Factory reset

Najpierw zachowaj ustawienia przez **Save As**. **Menu → Manage profiles → Factory reset → Reset default** zastępuje profil `default` dla obu palet. Wyłącza Auto Save, logowanie rozmów w MATRIX, Privacy Timer i Auto Privacy. Przywraca domyślne filtry logów i opcje notatek. Pozostawia inne nazwane profile, dotychczasowe logi, notatki i terminy przypomnień. Logowanie w samym Irssi jest niezależne. **`/matrix profile reset` działa od razu.**

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw bieżące ustawienia bez zmian. |
| Reset default | Akcja | [Ustawienia fabryczne](#factory57) · Auto Save, Logging, Privacy Timer, Auto Privacy → Off |

<a name="menu-nick-menu"></a>

## Menu kontekstowe nicku

- **Ścieżka** [i] → Channel Overview → People → @nickname
- **Ścieżka** [i] → Channel Overview → People → +nickname
- **Ścieżka** Nickname context menu

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Query | Akcja | Otwórz prywatną rozmowę z wybranym nickiem. |
| WHOIS | Akcja | Zapytaj o informacje o użytkowniku. Wynik trafi w miejsce wybrane w Menu → Nicknames → WHOIS. |
| Ping | Akcja | Wyślij CTCP PING, aby zmierzyć czas odpowiedzi. |
| Version | Akcja | Zapytaj o wersję klienta IRC użytkownika. |
| [Nick colour >](#menu-nick-colour) | Otwiera podmenu | Przypisz lub usuń kolor tylko dla tego nicku w tym połączeniu. |
| Copy nick | Akcja | Skopiuj nick do schowka terminala. Terminal może odrzucić zapis OSC 52. Wtedy można zaznaczyć tekst z klawiszem Shift. |
| [Ignore >](#menu-ignore) | Otwiera podmenu | Wybierz typy wiadomości, które chcesz ignorować od tego nicku w tym połączeniu. |
| [Kick...](#menu-kick) | Otwiera podmenu | Wyrzuć nick z kanału po potwierdzeniu. Wymaga uprawnień operatora. |
| [Op... / Deop...](#menu-nick-op) | Otwiera podmenu | Nadaj lub odbierz operatora wybranemu użytkownikowi. Widoczna opcja zależy od jego obecnej rangi. |
| [Voice... / Devoice...](#menu-nick-voice) | Otwiera podmenu | Nadaj lub odbierz voice wybranemu użytkownikowi. |
| Close | Akcja | Zamknij menu nicku. Możesz też kliknąć [x] w nagłówku. |

<a name="menu-nick-colour"></a>

## Individual nick colour

- **Ścieżka** [i] → Channel Overview → People → @nickname → Nick colour >
- **Ścieżka** [i] → Channel Overview → People → +nickname → Nick colour >
- **Ścieżka** Nickname context menu → Nick colour >

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green · Domyślnie: Auto | Auto usuwa indywidualny kolor. Style korzysta ze stylu, a kolor nazwany lub numerowany ustawia go tylko dla tego nicku. Menu pozostaje otwarte podczas podglądu. [List] oznacza kolor dotyczący listy. Wybranie koloru przywraca go po zmianie stylu. |

<a name="menu-ignore"></a>

## Ignore >

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore >
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore >
- **Ścieżka** Nickname context menu → Ignore >

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Back | Akcja | Wróć do menu nicku. |
| On network | Tylko odczyt | Dokładne połączenie, którego dotyczy filtr. |
| [Private messages](#menu-ig-msgs) | Otwiera podmenu | Włącz lub wyłącz ignorowanie tego typu wiadomości. [x] oznacza aktualnie ignorowane. |
| [Channel text](#menu-ig-public) | Otwiera podmenu | Włącz lub wyłącz ignorowanie tego typu wiadomości. [x] oznacza aktualnie ignorowane. |
| [Notices](#menu-ig-notices) | Otwiera podmenu | Włącz lub wyłącz ignorowanie tego typu wiadomości. [x] oznacza aktualnie ignorowane. |
| [CTCP](#menu-ig-ctcps) | Otwiera podmenu | Włącz lub wyłącz ignorowanie tego typu wiadomości. [x] oznacza aktualnie ignorowane. |
| [Actions (/me)](#menu-ig-actions) | Otwiera podmenu | Włącz lub wyłącz ignorowanie tego typu wiadomości. [x] oznacza aktualnie ignorowane. |
| [Ignore all...](#menu-ig-all) | Otwiera podmenu | Ignoruj wszystkie poziomy wiadomości od tego nicku, jeśli opcja jest dostępna. |
| [Clear filters...](#menu-ig-clear) | Otwiera podmenu | Usuń wszystkie filtry z pasującej prostej reguły, jeśli istnieje. |

<a name="menu-ig-msgs"></a>

## Ignore · Private messages

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore > → Private messages
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore > → Private messages
- **Ścieżka** Nickname context menu → Ignore > → Private messages

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-public"></a>

## Ignore · Channel text

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore > → Channel text
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore > → Channel text
- **Ścieżka** Nickname context menu → Ignore > → Channel text

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-notices"></a>

## Ignore · Notices

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore > → Notices
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore > → Notices
- **Ścieżka** Nickname context menu → Ignore > → Notices

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-ctcps"></a>

## Ignore · CTCP

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore > → CTCP
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore > → CTCP
- **Ścieżka** Nickname context menu → Ignore > → CTCP

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-actions"></a>

## Ignore · Actions

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore > → Actions (/me)
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore > → Actions (/me)
- **Ścieżka** Nickname context menu → Ignore > → Actions (/me)

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-all"></a>

## Ignore · Ignore all

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore > → Ignore all...
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore > → Ignore all...
- **Ścieżka** Nickname context menu → Ignore > → Ignore all...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-clear"></a>

## Ignore · Clear filters

- **Ścieżka** [i] → Channel Overview → People → @nickname → Ignore > → Clear filters...
- **Ścieżka** [i] → Channel Overview → People → +nickname → Ignore > → Clear filters...
- **Ścieżka** Nickname context menu → Ignore > → Clear filters...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-kick"></a>

## Kick...

- **Ścieżka** [i] → Channel Overview → People → @nickname → Kick...
- **Ścieżka** [i] → Channel Overview → People → +nickname → Kick...
- **Ścieżka** Nickname context menu → Kick...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Nie wykonuj żadnej akcji. |
| From channel | Tylko odczyt | Sprawdź wybrany kanał. |
| Confirm kick | Akcja | Wyrzuć wybranego aktualnego użytkownika, jeśli nadal masz uprawnienia. |

<a name="menu-nick-op"></a>

## Op / Deop confirmation

- **Ścieżka** [i] → Channel Overview → People → @nickname → Op... / Deop...
- **Ścieżka** [i] → Channel Overview → People → +nickname → Op... / Deop...
- **Ścieżka** Nickname context menu → Op... / Deop...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Back | Akcja | Wróć bez zmiany rangi. |
| On channel | Tylko odczyt | Kanał, którego dotyczy operacja. |
| Confirm Op | Akcja | Wyślij +o dla tej osoby, jeśli nadal masz uprawnienia. |
| Confirm Deop | Akcja | Wyślij -o dla tej osoby, jeśli nadal masz uprawnienia. |

<a name="menu-nick-voice"></a>

## Voice / Devoice confirmation

- **Ścieżka** [i] → Channel Overview → People → @nickname → Voice... / Devoice...
- **Ścieżka** [i] → Channel Overview → People → +nickname → Voice... / Devoice...
- **Ścieżka** Nickname context menu → Voice... / Devoice...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Back | Akcja | Wróć bez zmiany rangi. |
| On channel | Tylko odczyt | Kanał, którego dotyczy operacja. |
| Confirm Voice | Akcja | Wyślij +v dla tej osoby, jeśli nadal masz uprawnienia. |
| Confirm Devoice | Akcja | Wyślij -v dla tej osoby, jeśli nadal masz uprawnienia. |

<a name="menu-cm-stats"></a>

## Statistics

- **Ścieżka** [i] → Channel Overview → Statistics

### LOKALNA SESJA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Since | Tylko odczyt | Godzina rozpoczęcia lokalnych statystyk. |
| Messages | Tylko odczyt | Wiadomości policzone w lokalnej sesji. |
| Joins | Tylko odczyt | Wejścia na kanał policzone lokalnie. |
| Departures | Tylko odczyt | Wyjścia z kanału policzone lokalnie. |
| Peak users | Tylko odczyt | Największa lokalnie zaobserwowana liczba użytkowników. |

### NAJAKTYWNIEJSI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nickname and count | Tylko odczyt | Do trzech najaktywniejszych osób według liczby wiadomości. No messages, gdy brak wiadomości. |

<a name="menu-inbox-panel"></a>

## Panel Inbox

- **Ścieżka** Inbox panel

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| INBOX (count) | Tylko odczyt | Pokazuje nieprzeczytane PM i wzmianki. Najstarsze pilne pozycje znajdują się pierwsze. [x] zamyka panel. |
| UNREAD (count) | Tylko odczyt | Alternatywny widok z /inbox all lub /matrix unread. Uwzględnia zwykłe nieprzeczytane wiadomości na kanałach. |
| Message preview | Akcja | Kliknij wpis, aby otworzyć rozmowę i przejść do pierwszego nieprzeczytanego PM, jeśli dostępny. Pokazuje czas, sieć, typ, liczbę, numer okna i nick lub kanał. Nazwy ukrytych kanałów są zasłonięte i nie mają podglądu. Wyciszone kanały są pomijane. |
| Page [>] | Akcja | Następna strona. Działa także kółko myszy oraz /inbox prev i /inbox more. |
| All caught up | Tylko odczyt | Brak pasujących nieprzeczytanych rozmów. |

<a name="menu-privacy-panel"></a>

## Privacy i powiadomienia

- **Ścieżka** Privacy button / Notifications

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Privacy OFF / Privacy ON | Akcja | Kliknij dolny przycisk, aby zasłonić lub przywrócić rozmowy. Podczas Privacy treść jest ukryta, zwykłe wysyłanie jest blokowane, a liczniki powiadomień na sieć pozostają widoczne. Wyłączenie resetuje liczniki. Jeśli rejestrowanie jest włączone, nadal działa. |
| Notifications | Tylko odczyt | Nowe zaakceptowane PM na każdej sieci od włączenia Privacy. Panel nie pokazuje nicku ani podglądu wiadomości. |

<a name="menu-away-edit"></a>

## Edytor tekstu nieobecności

- **Ścieżka** Away text editor (Away reason / NOTICE text)

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Save | Akcja | Zapisz edytowany tekst (Enter). |
| Use default | Akcja | Wyczyść własny tekst i przywróć wbudowaną wiadomość. |
| Cancel | Akcja | Przywróć poprzedni szkic wpisywania bez zmiany ustawienia. |
