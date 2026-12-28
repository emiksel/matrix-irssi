# MATRIX · Plan rozwoju

[EN](roadmap.md) · **PL** · [IT](roadmap-it.md) · [DE](roadmap-de.md)

[Opis wydania](release-5.5.0-pl.md) · [Mapa menu](menu-map-pl.md) · [Mapa skryptu](source-map-pl.md) · [CHANGELOG](../CHANGELOG.md)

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

Obsługa mobilnych klientów SSH pozostaje otwartym tematem. Przed wyborem układu kompaktowego trzeba sprawdzić wąskie ekrany, obracanie telefonu, dotyk, klawiaturę ekranową, zaznaczanie i wklejanie w iOS i Androidzie. Termin wydania pozostaje otwarty.

- [ ] Zachować dotychczasowy układ na komputerze i istniejące profile.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Do zgłoszenia dołącz nazwę terminala, system, wymiary okna i kroki odtworzenia. Najpierw usuń prywatne dane.
