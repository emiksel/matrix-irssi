# MATRIX · Plan rozwoju

[EN](roadmap.md) · **PL** · [IT](roadmap-it.md) · [DE](roadmap-de.md)

[Opis wydania](release-5.9.0-pl.md) · [Mapa menu](menu-map-pl.md) · [Mapa skryptu](source-map-pl.md) · [CHANGELOG](../CHANGELOG.md)

## [5.9.0 FINAL](release-5.9.0-pl.md) · 2027-01-01

Kliknij prawym przyciskiem kanał na bocznej liście. **Sticky Vertical** przypina go po lewej, a **Sticky Horizontal** u góry. Kolejne kanały otwierają się w wolnym panelu.

<a id="plan-na-571"></a>

## 5.7.1 FINAL · 2026-12-31

**Aktualizacja z 5.7.0** · Sprawdź `/matrix logs status`. MATRIX korzysta teraz z globalnego ustawienia `autolog` w Irssi. Jeśli rozmowy zapisywał dotąd tylko MATRIX, sprawdź zakres zapisu i włącz `/matrix logs on`, żeby kontynuować logowanie. Polecenie `/save` zapisuje ustawienia Irssi. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Przeładowanie** · Przy niezmienionej konfiguracji `/reload` zachowuje Red Pill, szkice, numery okien, ostatnią prawidłową operację `/matrixundo`, kolory i wyrównanie. Menu kompaktowe zachowuje bieżącą stronę. W testach po przeładowaniu nie pojawił się niebieski pasek przy separatorze. Zapisane na dysku zmiany nadal są wczytywane.

**Mysz** · W sprawdzonych scenariuszach kliknięcie po Esc nie dopisuje już współrzędnych typu `0;126;28M` do pola tekstowego. Testy objęły brakujące przypisania oraz zdarzenia odebrane w częściach. Irssi nadal potwierdza wklejanie wielu wierszy.

**GNU Screen** · MATRIX sprawdza dodatkowe katalogi instalacyjne oraz zaufane ścieżki bezwzględne w `PATH`. Dobiera sposób odczytu rozmiaru terminala do systemu i architektury Perla. Po zmianie rozmiaru lub powrocie przez `screen -r` sprawdź prawą listę nicków i mysz poleceniem `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

[Opis wydania](release-5.7.1-pl.md) · [Testy](testing-5.7.1.md)

## 5.7.0 FINAL · 2026-12-30

Naciśnij **Ctrl+R** na kanale lub w rozmowie prywatnej, aby otworzyć Irssi na całą szerokość okna. Nadal odbierasz wiadomości, możesz pisać i zaznaczać tekst. **Ctrl+B** lub **Ctrl+R** przywraca panele MATRIX.

Na komputerze **Profiles** jest teraz przed **System**. Ostatnia pozycja to **Menu → System → Take the Red Pill** (Ctrl+R), zaraz pod Help. W wąskim panelu nazwa może się skrócić do **Red Pill**. Wiersz GNU Screen widać tylko w sesji Screen. Mobile zachowuje dotychczasową kolejność bez Red Pill.

Po **Esc** i kliknięciu myszą do pola tekstowego mogła trafić surowa sekwencja SGR. MATRIX rozpoznaje teraz taki raport myszy, także odebrany w częściach. Przy Bracketed Paste wklejone znaki sterujące nie przełączają widoku. Irssi nadal obsługuje potwierdzanie wielu wierszy. Save As i Rename sprawdzają wklejoną nazwę w całości i wymagają osobnego zatwierdzenia. Po wyładowaniu skryptu wracają paski, zegar i motyw Irssi.

[Opis wydania](release-5.7.0-pl.md) · [Testy](testing-5.7.0.md)

Bardzo długa nazwa sieci lub rozmowy nie zatrzymuje już logowania MATRIX ani nie usuwa oczekujących wpisów z innych rozmów. W akcjach takich jak `* oper waves` widać nick autora. MATRIX nadal maskuje poufne dane w treści oraz niejednoznaczne zwroty, np. `secret recipe`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

## 5.6.0 HOTFIX · 2026-12-29

**Windows Terminal** · Windows Terminal czasem podkreślał puste miejsce za adresem lub zgłaszał „Invalid URI”, gdy krótszy link zastępował dłuższy. Gdy widoczny link pojawia się, przesuwa lub znika, MATRIX na 200 ms wstrzymuje rysowanie Rain i Stars, aby terminal mógł ponownie rozpoznać adresy. Tryby Normal i Fast zachowują dotychczasowe prędkości. Podczas tej przerwy można pisać i odbierać wiadomości.

**Privacy** · Z ekranu Privacy zniknęła podpowiedź z komendą i skrótem Ctrl+U. Aby wrócić do rozmowy, wpisz `/matrix privacy off` i naciśnij Enter. W razie pomyłki Ctrl+U czyści wpisywaną komendę. Zapisane ustawienia pozostają bez zmian.

## Wydano w 5.6.0 FINAL · 2026-12-29

- [x] **Mobile · SSH** MATRIX dostosowuje widok do wąskiego terminala, także w sesji SSH na telefonie. Wpisz `/matrix mobile status`, aby sprawdzić wymiary i układ. Desktop zachowuje pełne menu ustawień. W trybie Mobile rozmowa zajmuje więcej miejsca, bo znikają lewy panel i nicklista Screen, a animacje zostają wstrzymane.
- [x] **Touch · `/mm`** Dotknij **[#]**, aby otworzyć rozmowy pogrupowane według sieci. **PM** i **@** pokazują alerty. **R** oznacza aktywne przypomnienia. Dotyk wymaga obsługi zdarzeń myszy w terminalu. Aby zaznaczyć tekst, zamknij panel i wypróbuj `/matrix mobile touch off`. Ustawienia myszy na pulpicie są niezależne.
- [x] **Notes · Reminder** Po `/mm remind 30` wpisz treść notatki. Naciśnij Enter, sprawdź tekst i po wyświetleniu prośby potwierdź ponownie Enterem. Odliczanie 30 minut zaczyna się przy zapisie. Esc lub `/cancel` anuluje edycję. Potwierdzenie przypomnienia zachowuje notatkę.
- [x] **Privacy** W Mobile automatyczna blokada po bezczynności jest wstrzymana. Nadal działają jednorazowy timer i ręczne włączenie Privacy. Zmiana rozmiaru nie zdejmie maski. Aby ją wyłączyć, wpisz `/matrix privacy off`. Privacy zasłania widok, a ruch IRC i włączone logowanie mogą trwać.
- [x] **Sidebar → Channels** Wybierz **Active indicator**, aby ustawić razem **Active arrow** i **Selection lines**. Oba ustawienia nadal działają niezależnie. **Mixed** informuje o różnych zapisanych wartościach i nie jest dostępne do wyboru. **Default** przywraca oba ustawienia domyślne, **Style** używa akcentu stylu. Active channel ma własny kolor. Selection lines przeniesiono z Panel do Channels. Linie nadal obejmują wiadomości prywatne. Pionowy separator, ukośnik przy kanale i nawiasy sieci mają osobne ustawienia. Wąski panel może pokazać skróty Indicator, Selection i Typing FX.
- [x] **Effects → Typing Effects** W **Typing Effects** znajdziesz Enabled, Colour i Flash time oraz sekcje **Cursor** (Shape, Colour) i **Input** (Prompt, Input text). Po wyłączeniu rozbłysków nadal możesz ustawić kursor i kolory tekstu. Przeniesiono tu opcje z Appearance i Colour settings, zachowując zapisane wartości.
- [x] **Nicklist → Colours → Divider** **Follow Sidebar** przejmuje kolor z lewego Panel → Dividers, także gdy panel jest ukryty. **Default** przywraca wcześniejszy prefiks, **Style** używa akcentu stylu, a **Off** wyłącza dodatkową linię. Kolor wybrany z palety jest niezależny. Linia zajmuje istniejącą kolumnę prefiksu do ostatniego dostępnego wiersza. Własny tekst prefiksu ma pierwszeństwo.
- [x] **Irssi · `/reload`** Po `/reload` domyślna granica okien Irssi pozostaje ciemna. Usunięto dodatkową niebieską belkę obok panelu. Własne motywy zachowują swoje obramowanie. Po wyładowaniu wraca wygląd Irssi.
- [x] **IRC · PageUp** Przy szybkim przełączaniu sieci skrypt dokładniej sprawdza docelową rozmowę. Zmiana rozmiaru zachowuje szkic i kursor. Po wyjściu z Privacy wracają pozycja w historii, obsługa PageUp i panele pulpitu. Ochrona wklejania pozostaje aktywna.

## Wydano w 5.5.0 FINAL · 2026-12-28

- [x] **Kolory terminala** · Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

- [x] **Menu · Sidebar · Nicklist** · W Appearance znajdziesz styl, tryb kolorów i kursor. W Sidebar osobno ustawisz Network brackets, Status brackets, Channel separator i Selection lines. Dividers odpowiada za pionową kreskę. Na wąskim panelu szukaj Network [], Status [], Channel / i Selection. Back przywraca poprzednią stronę menu.

- [x] **Privacy** · W **Menu → Automation → Privacy** znajdziesz niezależne ustawienia Rain, Stars i Clock. Prędkość, gęstość, jasność i częstotliwość rozbłysków można zmieniać niezależnie od efektów rozmowy. Zegar ma własny format i osobne kolory godziny i daty. Wybranie Effect Off nadal zasłania rozmowę.

- [x] **Notes · REMINDER** · Nowy notes domyślnie używa strefy **Local**, czyli czasu procesu Irssi. Zone przełącza kolejno Local → UTC → Europe/London. Zapisane strefy i terminy pozostają bez zmian. Kolor alertu zapisuje się od razu, osobno dla obu palet i wspólnie dla wszystkich profili.

- [x] **PRV-GUARD** · Rozpoznane serwerowe NOTICE trafiają do Irssi, zanim PRV-GUARD zaktualizuje liczniki. Nadal działają limity PM, NOTICE i CTCP użytkowników oraz reguły ignorowania Irssi. Status danej sieci wybiera odpowiedni serwer we wspólnym oknie nr 1.

- [x] **Przeciąganie i cofanie** · Przy włączonym `matrix_order_autosave` przeciągnięcie kanału lub cofnięcie ruchu planuje zapis 1,1 s po ostatniej zmianie. Privacy i otwarty edytor kanału lub notatek opóźniają zapis. Przy zwykłym zamknięciu lub wyładowaniu skrypt próbuje zapisać zmiany od razu. Wymuszone zakończenie może utracić ostatnią zmianę.

- [x] **GNU Screen · Logs** · Nicklista w GNU Screen szybciej wraca po zmianie rozmiaru terminala. Pola kliknięć pozostają wyrównane przy szerokich listach kanałów. Zmiana palety anuluje niedokończony gest myszy. Filtr logów rozpoznaje też wrażliwe polecenia z tabulatorami.

## Wydano w 5.4.0 FINAL · 2026-12-27

- [x] **Sterowanie kanałem** · Aktywna strzałka ma własny kolor. Przez `[i]` można ukryć, zaparkować lub wyciszyć kanał, zmienić temat, klucz lub limit i zarządzać listami dostępu. Przed zatwierdzeniem sprawdź od jednej do trzech oczekujących zmian trybów. W Channel Overview są Information, People i Statistics.

- [x] **Mysz i uprawnienia** · Jedno kliknięcie wybiera kanał. Kolejne kliknięcia lewym przyciskiem nie ukrywają ani nie wyciszają kanału. Zamykanie ma osobne potwierdzenie. People rozdziela operatorów IRC wskazanych przez sieć i uprawnienia na kanale.

- [x] **Widoczność zdarzeń** · Widoczność JOIN, PART, QUIT i netsplitów można ustawić globalnie lub dla kanału. Szczegóły zdarzeń mają wspólne kolory, a Ident@Host można ustawić oddzielnie dla JOIN, PART i QUIT.

- [x] **Notatki i przypomnienia** · Notatki są lokalne i wspólne dla sieci. Można je tworzyć, edytować i usuwać, ustawić strefę czasową i kolor alertu, potwierdzić przypomnienie i sprawdzić zaległe terminy.

- [x] **Privacy i przywracanie widoku** · Privacy można włączyć jednorazowym timerem lub po bezczynności. Przypomnienia czekają na odblokowanie. Poprawiono obsługę małych okien, przewijania paneli, zmian sieci, odtwarzania paska i profili.

## Dalsze plany · SSH

- [ ] Na fizycznych urządzeniach z iOS i Androidem pozostają do sprawdzenia obrót ekranu, klawiatura, dotyk, przewijanie, zaznaczanie i wklejanie przez SSH. Zapisz nazwę klienta, rozmiar terminala i wynik sprawdzenia trybu Mobile.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Do zgłoszenia dołącz nazwę terminala, system, wymiary okna i kroki odtworzenia. Najpierw usuń prywatne dane.
