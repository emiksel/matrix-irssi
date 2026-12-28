# MATRIX 5.5.0 FINAL · Mapa Menu

[EN](menu-map.md) · **PL** · [IT](menu-map-it.md) · [DE](menu-map-de.md)

[Instrukcja obsługi](user-guide-pl.md) · [Polecenia](commands-pl.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Plan rozwoju](roadmap-pl.md) · [Mapa skryptu](source-map-pl.md)

Strzałka wskazuje aktywne okno. Przycisk [i] dotyczy kanału, Menu zawiera ustawienia ogólne. Na dole panelu po lewej pojawia się REMINDER, a po prawej znajduje się Privacy. W małym oknie korzystaj z Prev i Next. Jeśli panel zniknie, poszerz terminal.

Nagłówki grupują opcje. Klikaj wiersze pod nimi. Dostęp zależy od sieci, uprawnień i rozmiaru okna.

Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

W Appearance znajdziesz styl, tryb kolorów i kursor. W Sidebar osobno ustawisz Network brackets, Status brackets, Channel separator i Selection lines. Dividers odpowiada za pionową kreskę. Na wąskim panelu szukaj Network [], Status [], Channel / i Selection. Back przywraca poprzednią stronę menu.

Nicklist grupuje wyświetlanie, kolejność, szerokość i kolory rang. W Nick order wybierz Activity, żeby zobaczyć Activity limit i Activity timeout. Needs Screen oznacza, że wbudowana lista wymaga GNU Screen. FIFO ma oddzielne sterowanie. W Nicknames ustawisz My nick colour, wyrównanie i miejsce wyświetlania WHOIS.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide-pl.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
        - **CURSOR**
            - Shape · Block / Underscore
            - Colour
    - [Sidebar](user-guide-pl.md#menu-sidebar)
        - Controls · Full / Off
        - Accents · On / Off
        - Blink numbers · On / Off
        - Confirm close · On / Off
        - **NETWORKS**
            - Network
            - Network brackets
            - Status
            - Status brackets
            - Channel separator
        - **CHANNELS**
            - Active channel
            - Active arrow
            - Channel names
            - Channel numbers
        - **ACTIVITY**
            - Unread
            - Mentions
            - Private messages
            - Blink colour
        - **PANEL**
            - Controls colour
            - Dividers
            - Selection lines
            - Menu
            - Privacy
    - [Nicklist](user-guide-pl.md#menu-list-options)
        - Display · Screen / Off / Needs Screen / FIFO
        - Nick order · Rank / Activity
        - **ACTIVITY**
            - Activity limit · 5 / 10 / 15 / 20
            - Activity timeout · 5 / 10 / 15 / 30 / 60 min
        - **WIDTH**
            - Auto width · On / Off
            - Minimum / Fixed width · 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32
            - Maximum · 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80
        - **COLOURS**
            - Nick colours
            - Activity
            - My nick
        - **RANK COLOURS**
            - @ Operator
            - % Halfop
            - + Voice
            - Normal
    - [Nicknames](user-guide-pl.md#menu-nicknames)
        - Nick colours
        - My nick colour
        - Nick align · Left / Right
        - WHOIS · Status / Active
    - [Effects](user-guide-pl.md#menu-effects)
        - Motion · On / Off
        - **CHANNEL EFFECTS**
            - Mode · Rain / Stars / Off
            - Rain → Colour / Speed / Density
            - Stars → Colour / Brightness / Frequency / Twinkle speed / Star density
        - **WINDOW TRANSITIONS**
            - Mode · Window / Join / Off
            - Colour
            - Duration · 180 / 250 / 360 / 500 / 700 / 900 ms
        - **TYPING EFFECTS**
            - Enabled · On / Off
            - Colour
            - Flash time · 20 / 35 / 50 / 80 / 100 / 120 ms
        - GNU Screen → Transitions / Typing FX
    - [Colour settings](user-guide-pl.md#menu-colour-settings)
        - **CLOCK**
            - Format · HH:MM:SS / HH:MM
            - Colour
        - **INFO BAR**
            - Bar colour
            - Network / Channel / PM / Mentions / Last
        - **CHAT**
            - [Messages](user-guide-pl.md#menu-chat-colours) → My messages / Messages / Mentions / Private messages / Actions
            - [Events](user-guide-pl.md#menu-chat-events) → Join / Part / Quit / Nick changes / Topic / Modes / Kick / Ban / New messages
            - [Event details](user-guide-pl.md#menu-chat-details) → Nickname / Ident@Host / JOIN Ident@Host / PART Ident@Host / QUIT Ident@Host / Brackets / Reason
        - **INPUT**
            - Prompt
            - Input text
- **MESSAGES**
    - Inbox · [Skrzynka i powiadomienia](user-guide-pl.md#ch-16)
        - PM
        - Mentions
        - Prev
        - Next
        - Close
    - Notes · [Notatki i przypomnienia](user-guide-pl.md#ch-22)
        - + Add note
        - Edit
        - Delete
        - Reminder
        - Date
        - Time
        - Save note
        - Cancel
        - Zone · Local / UTC / Europe/London
        - Alert colour
        - Close
    - Event Visibility · [Widoczność zdarzeń](user-guide-pl.md#ch-20)
        - Show JOIN
        - Show PART
        - Show QUIT
        - Show Netsplit
        - Reset to global
    - Msg Guard · [Ochrona wiadomości](user-guide-pl.md#ch-25)
        - Protection
        - CTCP mode
        - Status
        - Unlock
        - Purge PMs
    - Close read PMs · cancel / close
    - Close all PMs · cancel / close
- **AUTOMATION**
    - [Privacy](user-guide-pl.md#menu-privacy-options) · [Automatyzacja](user-guide-pl.md#ch-24)
        - **PRIVACY**
            - Privacy
            - Effect · rain / stars / off
        - **AUTOMATION**
            - Privacy Timer · off / 5 / 10 / 15 / 30 / 60
            - Auto Privacy · off / 5 / 10 / 15 / 30 / 60
        - **APPEARANCE**
            - Rain → Colour / Speed / Density
            - Stars → Colour / Brightness / Frequency / Twinkle speed / Star density
            - Clock → Format / Colour / Date colour
        - **STATUS**
            - Timer left
            - Idle time
        - Close
    - Away · [Automatyzacja](user-guide-pl.md#ch-24)
        - **AUTOMATIC**
            - Auto Away · on / off
            - Idle time · 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480
            - Away reason
        - **NOTIFICATIONS**
            - Auto NOTICE · on / off
            - Reply to PM · on / off
            - NOTICE text
            - Include reason · on / off
        - **REPORT**
            - Unread PMs · on / off
            - Message text · on / off
    - Auto cycle · [Automatyzacja](user-guide-pl.md#ch-24)
        - Rejoin on kick · on / off
        - Alone, no op · on / off
        - Delay · 2 / 3 / 5 / 10 / 15 / 30 / 60
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide-pl.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Dzienniki](user-guide-pl.md#ch-26)
        - Logging
        - Channels
        - Private messages
        - Channel events
        - Network status
        - Hidden channels
        - Rotation
        - Retention
        - Log details
    - Help · [Lista poleceń](user-guide-pl.md#ch-29)
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profile i ustawienia](user-guide-pl.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours
        - Factory reset

## [i] · Channel

Wybierz otwarty kanał i [i] u góry po lewej. Znajdziesz przełączniki, tryby, ustawienia, listy dostępu, przegląd i filtry zdarzeń. Przewiń do dalszych sekcji. Przed zatwierdzeniem sprawdź sieć i kanał.

- **MATRIX CONTROLS** · [Hide, Park, Mute](user-guide-pl.md#ch-17)
    - Hide channel / Park channel / Mute channel
- **CHANNEL MODES** · [Tryby i ustawienia kanału](user-guide-pl.md#ch-11)
    - Current / Changes
    - +i Invite only / +m Moderated / +n No external
    - +p Private / +s Secret / +t Topic lock
    - Pending / Confirm / Reset
- **CHANNEL SETTINGS**
    - Edit topic / Channel key / User limit
- **ACCESS LISTS** · [Listy dostępu](user-guide-pl.md#ch-12)
    - Bans +b / Exceptions +e / Invites +I
    - Refresh / Add / Remove → Review
- **CHANNEL OVERVIEW** · [People i Statistics](user-guide-pl.md#ch-13)
    - Information / People / Statistics
- **EVENT VISIBILITY** · [Widoczność zdarzeń](user-guide-pl.md#ch-20)
    - Show JOIN / Show PART / Show QUIT / Show Netsplit / Show all events

## Nickname · Inbox · REMINDER · Privacy

Nicklist → Nick order → Activity pokazuje ostatnich rozmówców. Ustaw Activity limit i Activity timeout. Powtarzaj `/findnick ali`, by przechodzić po wynikach. Dwuklik autora lub nicka w Screen otwiera PM, prawy klik wyświetla akcje.

Wybierz Menu → Messages → Inbox albo `/inbox`. Kliknij podgląd, aby przejść do rozmowy. `/matrix next` przeskakuje do następnego alertu. `/matrix unread` uwzględnia zwykłe nieprzeczytane kanały.

Menu → Messages → Notes → + Add note. Pisz na dole przy Note >. Pozostaw Reminder OFF dla zwykłej notatki albo wybierz ON, sprawdź Zone, ustaw Date (DD/MM/RRRR) i Time (GG:MM). Kliknij Save note. Kliknięcie zapisanego wiersza odsłania Edit i Delete. Delete note potwierdza usunięcie. Alert colour zmienia kolor przypomnienia na dole po lewej. Kliknij REMINDER i OK, by zachować wpis i zakończyć alert. Notatki są lokalne i wspólne dla sieci w tym katalogu Irssi. Zaległy termin pojawi się po załadowaniu skryptu.

Kliknij Privacy OFF, aby zasłonić ekran. Kliknij Privacy ON, by wrócić. Wysyłanie jest zablokowane. Wpisywany tekst, zegar i zbiorcze statystyki mogą pozostać widoczne. Włączone logowanie trwa nadal. Alerty czekają na odsłonięcie. Odchodząc od komputera, zablokuj także sesję.

[Indeks opcji](user-guide-pl.md#menu-home)
