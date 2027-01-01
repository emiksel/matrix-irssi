# MATRIX 5.9.0 FINAL · Mapa Menu

[EN](menu-map.md) · **PL** · [IT](menu-map-it.md) · [DE](menu-map-de.md)

[Instrukcja obsługi](user-guide-pl.md) · [Polecenia](commands-pl.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Plan rozwoju](roadmap-pl.md) · [Mapa skryptu](source-map-pl.md)

## [5.9.0 FINAL](release-5.9.0-pl.md) · Split View

Kliknij prawym przyciskiem kanał na bocznej liście. **Sticky Vertical** przypina go po lewej, a **Sticky Horizontal** u góry. Kolejne kanały otwierają się w wolnym panelu.

**Alt+S** lub kliknięcie rozmowy przenosi pole wpisywania. Każda rozmowa zachowuje szkic i pozycję kursora. Przed wysłaniem sprawdź sieć i kanał przy polu. **Tab** uzupełnia nicki. Własne przypisanie Meta+S ma pierwszeństwo.

**Unstick** zachowuje zwykły podział. **Remove Split** wraca do jednej rozmowy bez wychodzenia z kanałów. **Remember Sticky** zapamiętuje przypięcie. **Stick Here** i **Replace Sticky** pozwalają wybrać przypięty kanał.

**[x]** obok **[i]** dotyczy aktywnej rozmowy. **Leave channel** wysyła PART po domyślnym potwierdzeniu. **Close PM** zamyka rozmowę prywatną. W menu **[x]** zamyka samo menu.

W **Effects** możesz osobno wybrać efekt dla rozmowy i listy kanałów. Dostępne są Fireflies, Cyber Dust, Embers, Meteors, DNA, Glitch, Rain, Stars i Random.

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

**Desktop** · Strzałka wskazuje aktywne okno. Przycisk [i] dotyczy kanału, Menu zawiera ustawienia ogólne. Na dole panelu po lewej pojawia się REMINDER, a po prawej znajduje się Privacy. W małym oknie korzystaj z Prev i Next. Jeśli panel zniknie, poszerz terminal.

[Mobile · SSH](user-guide-pl.md#mobile) · [Typing Effects](user-guide-pl.md#menu-typing-options) · [Divider](user-guide-pl.md#menu-nicklist-divider)

**Aktualizacja z 5.7.0** · Sprawdź `/matrix logs status`. MATRIX korzysta teraz z globalnego ustawienia `autolog` w Irssi. Jeśli rozmowy zapisywał dotąd tylko MATRIX, sprawdź zakres zapisu i włącz `/matrix logs on`, żeby kontynuować logowanie. Polecenie `/save` zapisuje ustawienia Irssi.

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
| Privacy Timer / Auto Privacy / Auto Save | Off | Off |

Nagłówki grupują opcje. Klikaj wiersze pod nimi. Dostęp zależy od sieci, uprawnień i rozmiaru okna.

Przy pierwszym uruchomieniu Auto sprawdza `TERM` widoczny w Irssi. Gdy zawiera `256`, `direct` lub `truecolor`, wczytuje paletę 256. W pozostałych przypadkach wybiera ANSI 16. Sama nazwa programu, np. PuTTY, nie przesądza o wyniku. Sprawdź `/matrix colours`. Zmianę od razu zastosują `/matrix colours 16`, `/matrix colours 256` i `/matrix colours auto`. Zapisane ustawienia mają pierwszeństwo. Nazwany profil utworzysz przez Save As. Samo `/save` w Irssi go nie zapisze.

**Menu → Sidebar → Channels** · Selection lines przeniesiono z Panel do Channels. Linie nadal obejmują wiadomości prywatne. Pionowy separator, ukośnik przy kanale i nawiasy sieci mają osobne ustawienia. Wąski panel może pokazać skróty Indicator, Selection i Typing FX.

**Menu → Effects → Typing Effects** · W **Typing Effects** znajdziesz Enabled, Colour i Flash time oraz sekcje **Cursor** (Shape, Colour) i **Input** (Prompt, Input text). Po wyłączeniu rozbłysków nadal możesz ustawić kursor i kolory tekstu. Przeniesiono tu opcje z Appearance i Colour settings, zachowując zapisane wartości.

Wybierz **Active indicator**, aby ustawić razem **Active arrow** i **Selection lines**. Oba ustawienia nadal działają niezależnie. **Mixed** informuje o różnych zapisanych wartościach i nie jest dostępne do wyboru. **Default** przywraca oba ustawienia domyślne, **Style** używa akcentu stylu. Active channel ma własny kolor.

**Follow Sidebar** przejmuje kolor z lewego Panel → Dividers, także gdy panel jest ukryty. **Default** przywraca wcześniejszy prefiks, **Style** używa akcentu stylu, a **Off** wyłącza dodatkową linię. Kolor wybrany z palety jest niezależny. Linia zajmuje istniejącą kolumnę prefiksu do ostatniego dostępnego wiersza. Własny tekst prefiksu ma pierwszeństwo.

Nicklist grupuje wyświetlanie, kolejność, szerokość i kolory rang. W Nick order wybierz Activity, żeby zobaczyć Activity limit i Activity timeout. Needs Screen oznacza, że wbudowana lista wymaga GNU Screen. FIFO ma oddzielne sterowanie. W Nicknames ustawisz My nick colour, wyrównanie i miejsce wyświetlania WHOIS.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide-pl.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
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
            - [Active indicator](user-guide-pl.md#ch-18) · Default / Style / ANSI 16 / 256 Colours
            - Active arrow
            - Selection lines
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
            - Menu
            - Privacy
    - [Nicklist](user-guide-pl.md#menu-list-options)
        - Display · Screen / Off / Needs Screen / FIFO
        - Nick order · Rank / **Activity**
        - **ACTIVITY**
            - Activity limit · 5 / 10 / 15 / **20**
            - Activity timeout · 5 / **10** / 15 / 30 / 60 min
        - **WIDTH**
            - Auto width · On / Off
            - Minimum / Fixed width · 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32
            - Maximum · 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80
        - **COLOURS**
            - Nick colours
            - Activity
            - My nick
            - [Divider](user-guide-pl.md#menu-nicklist-divider) · Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours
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
            - Mode · Rain / Stars / Fireflies / Cyber Dust / Embers / Meteors / DNA / Glitch / Random / Off
            - Rain → Colour / Speed / Density
            - Stars → Colour / Brightness / Frequency / Twinkle speed / Star density
            - More effects / Random settings
        - **SIDEBAR EFFECTS**
            - Mode · Rain / Stars / Fireflies / Cyber Dust / Embers / Meteors / DNA / Glitch / Random / Off
            - Rain / Stars / More effects / Random settings
        - **WINDOW TRANSITIONS**
            - Mode · Window / Join / Off
            - Colour
            - Duration · 180 / 250 / 360 / 500 / 700 / 900 ms
        - [Typing Effects](user-guide-pl.md#menu-typing-options)
            - **TYPING EFFECTS**
                - Enabled · On / Off
                - Colour
                - Flash time · 20 / 35 / 50 / 80 / 100 / 120 ms
            - **CURSOR**
                - Shape · Block / Underscore
                - Colour
            - **INPUT**
                - Prompt
                - Input text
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
    - [Privacy](user-guide-pl.md#menu-privacy-options) · [Automatyzacja](user-guide-pl.md#ch-23)
        - **PRIVACY**
            - Privacy
            - Effect · Rain / Stars / Fireflies / Cyber Dust / Embers / Meteors / DNA / Glitch / Random / Off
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
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profile i ustawienia](user-guide-pl.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours · tylko starsze dane
        - Factory reset
            - Auto Save off · Keep Irssi autolog · Privacy timers off
            - Reset note options · Keep other profiles · Keep notes
            - Cancel / Reset default
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide-pl.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Dzienniki](user-guide-pl.md#ch-26)
        - Logging · On / Off · Irssi autolog
    - Help · [Lista poleceń](user-guide-pl.md#ch-29)
    - [Take the Red Pill](user-guide-pl.md#red-pill) · **Ctrl+R**

Zachowaj kopię aktywnego profilu przez **Save As**. **Menu → Manage profiles → Factory reset → Reset default** zastępuje `default` dla obu palet, wyłącza Auto Save i oba timery Privacy oraz resetuje opcje notatnika. Pozostałe profile, notatki, terminy przypomnień i autolog Irssi pozostają bez zmian. Polecenie `/matrix profile reset` działa od razu.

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

Z ekranu Privacy zniknęła podpowiedź z komendą i skrótem Ctrl+U. Aby wrócić do rozmowy, wpisz `/matrix privacy off` i naciśnij Enter. W razie pomyłki Ctrl+U czyści wpisywaną komendę. Zapisane ustawienia pozostają bez zmian.

Kliknij Privacy OFF, aby zasłonić ekran. Kliknij Privacy ON, by wrócić. Wysyłanie jest zablokowane. Zegar i zbiorcze statystyki mogą pozostać widoczne. Włączone logowanie trwa nadal. Alerty czekają na odsłonięcie. Odchodząc od komputera, zablokuj także sesję.

[Indeks opcji](user-guide-pl.md#menu-home)

## Tryb mobilny i SSH

**Mobile Auto · Touch On** · MATRIX dostosowuje widok do wąskiego terminala, także w sesji SSH na telefonie. Wpisz `/matrix mobile status`, aby sprawdzić wymiary i układ. Desktop zachowuje pełne menu ustawień. W trybie Mobile rozmowa zajmuje więcej miejsca, bo znikają lewy panel i nicklista Screen, a animacje zostają wstrzymane.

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
