# MATRIX 5.3.2 FINAL — Instrukcja obsługi

[English](user-guide.md) · [Mapa menu](menu-map-pl.md) · [Strona MATRIX](https://matrix.ipv4.pl/)

[EN](user-guide.md) · **PL** · [IT](user-guide-it.md) · [DE](user-guide-de.md)

## Szybki start

### Od czego zacząć

Otwórz **Menu** u góry lewego panelu lub wpisz `/matrix menu`. Kliknij wybraną opcję. Back albo prawy przycisk myszy wraca do poprzedniej strony. Nagłówki tylko grupują opcje. Prev / Next i kółko myszy pozwalają przewijać strony.

### Dostosuj kolory

Najpierw wybierz Style, następnie ustaw kolory poszczególnych elementów. Zmiana lub ponowne wybranie stylu resetuje ręczne kolory i wstrzymuje indywidualne wyjątki. Kliknij nick prawym przyciskiem → Nick colour, aby ustawić jego kolor. Auto usuwa wyjątek. Paleta 256 colours zawiera 16 grup po 16 odcieni.

### Wypróbuj Nicklist Activity

Menu → Nicklist → Nick order → Activity. Ustaw Activity limit na 20, a Activity timeout na 5 min. Ostatnio piszące osoby pojawią się nad pełną listą. Każda znika z grupy po własnym czasie bez aktywności. Na niskim ekranie może być ich mniej. Zintegrowana prawa lista wymaga GNU Screen.

### Zarządzaj kanałem

Kliknij [i] obok Menu. Sprawdź Information, Modes, bany, wyjątki, operatorów i lokalne Statistics. Gdy Confirm changes jest On, najpierw przygotowujesz zmiany trybów. Użyj Review, sprawdź kanał i zatwierdź Confirm. Obowiązują uprawnienia i obsługiwane tryby serwera.

### Mysz i panel boczny

Kliknięcie lewym otwiera rozmowę. Przeciągnij dwa kanały na tej samej sieci i w tej samej grupie przypięcia, aby zamienić ich kolejność. Sidebar → Controls → Full pokazuje P (przypnij), M (wycisz), H (ukryj nazwę i temat). Dwuklik nicku otwiera PM, prawy przycisk otwiera menu. [+] i [-] rozwijają lub zwijają sieć.

### Zapis i ochrona

Save Matrix lub Save As zapisuje ustawienia. Auto Save zapisuje zmiany aktywnego profilu. Privacy zasłania rozmowy i blokuje zwykłe wysyłanie, ale nie zatrzymuje rejestrowania. Msg Guard chroni przed zalewem wiadomości. Uważaj przy usuwaniu profili i skracaniu czasu przechowywania dzienników.

### Ustawienia domyślne

Przy opcjach podano wartości fabryczne. Zapisany profil może mieć inne wartości. Nazwy pozycji pozostają angielskie jak w Irssi. Wąski panel może je skracać. Instrukcja dotyczy MATRIX 5.3.2 FINAL i powstała na podstawie kodu, bez testów na żywo w IRC.

<a name="menu-home"></a>

## Menu główne

- **Ścieżka** Menu

### PERSONALIZACJA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Otwiera podmenu | Wybierz ogólny wygląd, zegary i kursor. |
| [Colour settings](#menu-colour-settings) | Otwiera podmenu | Wszystkie ustawienia kolorów w jednym miejscu. |
| [Sidebar](#menu-sidebar) | Otwiera podmenu | Dostosuj listę rozmów po lewej stronie. |
| [Nicknames](#menu-nicknames) | Otwiera podmenu | Zmieniaj kolory nicków, wyrównanie oraz miejsce wyświetlania WHOIS. |
| [Nicklist](#menu-list-options) | Otwiera podmenu | Dostosuj listę użytkowników kanału po prawej stronie. |
| [Effects](#menu-effects) | Otwiera podmenu | Steruj animacjami na kanałach, w trybie prywatności i podczas pisania. |

### WIADOMOŚCI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Inbox | Akcja | Otwórz listę nieprzeczytanych wiadomości prywatnych i wzmianek o Tobie. |
| [Close read PMs](#menu-close-read) | Otwiera podmenu | Zamknij przeczytane rozmowy prywatne we wszystkich sieciach. |
| [Close all PMs](#menu-close-all) | Otwiera podmenu | Zamknij wszystkie rozmowy prywatne, również nieprzeczytane. |
| [Msg Guard](#menu-guard) | Otwiera podmenu | Zarządzaj ochroną przed zalewem wiadomości prywatnych i zapytań CTCP. |

### AUTOMATYZACJA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Away](#menu-away-options) | Otwiera podmenu | Automatycznie ustawiaj status nieobecności i zarządzaj odpowiedziami. |
| [Auto cycle](#menu-cycle-options) | Otwiera podmenu | Automatycznie wracaj na kanał lub wychodź i wchodź ponownie w określonych sytuacjach. |

### SYSTEM

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Logs](#menu-logs) | Otwiera podmenu | Zapisuj rozmowy i zarządzaj plikami dzienników. |
| [GNU Screen](#menu-screen-settings) | Otwiera podmenu | Ustaw funkcje dostępne w GNU Screen. Opcja pojawia się podczas korzystania z Screen. |
| Help | Akcja | Wyświetl polecenia MATRIX i wskazówki w Irssi. |

### PROFILE

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Save Matrix | Akcja | Zapisz ustawienia w aktywnym profilu. Pierwszy zapis tworzy profil default. Jeśli ustawienia nie są przypisane do profilu, może być potrzebne Save As. |
| [Save As](#menu-profile-new) | Otwiera podmenu | Utwórz profil o własnej nazwie z bieżących ustawień. |
| [Load Matrix](#menu-profile-load) | Otwiera podmenu | Wybierz zapisany profil i przywróć jego ustawienia. |
| Auto Save | On / Off · Domyślnie: Off | Automatycznie zapisuj zmiany do aktywnego profilu. Przy pierwszym uruchomieniu włączenie tej opcji tworzy profil default. |
| [Manage profiles](#menu-profiles) | Otwiera podmenu | Zmieniaj nazwy profili, usuwaj je, importuj stare kolory lub przywróć ustawienia fabryczne. |

<a name="menu-appearance"></a>

## Appearance

- **Ścieżka** Menu → Appearance

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal · Domyślnie: Classic | Wybierz główny styl. Wybranie lub ponowne wybranie stylu resetuje ręcznie ustawione kolory i wstrzymuje indywidualne kolory nicków. Minimal wstrzymuje animacje. |
| Colours | Auto / 16 / 256 · Domyślnie: Auto | Auto rozpoznaje obsługę kolorów na podstawie TERM. Wybierz 16 dla prostych terminali lub 256, jeśli terminal i Screen obsługują tę paletę. |

### ZEGAR

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM · Domyślnie: HH:MM:SS | Wyświetl zegar z sekundami lub bez nich. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Ustaw kolor zegara i czasu przy wiadomościach. Style dopasowuje kolor do wybranego stylu. |

### PASEK INFORMACJI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Follow clock | Ustaw ogólny kolor paska informacji. Follow clock korzysta z koloru zegara. |

### KURSOR

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Shape | Block / Underscore · Domyślnie: Underscore | Wybierz kursor w postaci bloku lub podkreślenia. Wygląd zależy od obsługi przez terminal. |

<a name="menu-colour-settings"></a>

## Colour settings

- **Ścieżka** Menu → Colour settings

### STYL

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal · Domyślnie: Classic | Wybierz główny styl. Wybranie lub ponowne wybranie stylu resetuje ręcznie ustawione kolory i wstrzymuje indywidualne kolory nicków. Minimal wstrzymuje animacje. |
| Colour mode | Auto / 16 / 256 · Domyślnie: Auto | Auto rozpoznaje obsługę kolorów na podstawie TERM. Wybierz 16 dla prostych terminali lub 256, jeśli terminal i Screen obsługują tę paletę. |

### ROZMOWY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Otwiera podmenu | Wybierz kolory różnych rodzajów tekstu w rozmowie. |
| [Events](#menu-chat-events) | Otwiera podmenu | Wybierz kolory zdarzeń w rozmowie. |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours · Domyślnie: Off | Wybierz paletę nicków w rozmowach. Mixed przydziela różne kolory, Style dopasowuje je do stylu, a kolor nazwany lub numerowany ujednolica nicki. Off wyłącza ogólną paletę. Nadal możesz ustawić indywidualny kolor nawet w trybie Off. Ponowne wybranie Off usuwa aktywne indywidualne wyjątki ustawione w tym trybie. Wyróżnianie wzmianek przez Irssi nadal działa. |
| Clock | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Ustaw kolor zegara i czasu przy wiadomościach. Style dopasowuje kolor do wybranego stylu. |

### PANELE

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Sidebar](#menu-side-colours) | Otwiera podmenu | Wybierz kolory panelu bocznego. |
| [Nicklist](#menu-list-tints) | Otwiera podmenu | Ustaw paletę prawego panelu, kolory rang, aktywnych osób i własnego nicku. |
| [Info bar](#menu-info-colours) | Otwiera podmenu | Ustaw ogólny kolor paska i poszczególnych pól. |
| [Cursor & Input](#menu-entry-colours) | Otwiera podmenu | Ustaw kolory wpisywanego tekstu, znaku zachęty, kursora i efektu pisania. |

### EFEKTY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Rain | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor animacji deszczu. Wspólny dla Channel FX i Privacy FX. |
| Stars | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor animacji gwiazd. Wspólny dla Channel FX i Privacy FX. |
| Windows | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor animacji przejścia między oknami. |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor błysku podczas pisania. |

<a name="menu-chat-colours"></a>

## Messages

- **Ścieżka** Menu → Colour settings → Messages

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Twój nick w rozmowie. |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Treść Twoich wiadomości na kanale. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Treść zwykłych przychodzących wiadomości na kanale. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Treść wyróżnionych wiadomości na kanale. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Tekst rozmów prywatnych. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wiersze akcji, np. /me waves. |

<a name="menu-chat-events"></a>

## Events

- **Ścieżka** Menu → Colour settings → Events

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Gdy ktoś wchodzi na kanał. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Gdy ktoś wychodzi z kanału. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Gdy ktoś rozłącza się z IRC. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Gdy ktoś zmienia nick. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Informacje o temacie kanału i jego zmianach. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Zmiany trybów kanału. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Komunikaty związane z wyrzuceniami i banami. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Linia oddzielająca nieprzeczytane wiadomości. |

<a name="menu-side-colours"></a>

## Colours

- **Ścieżka** Menu → Colour settings → Sidebar
- **Ścieżka** Menu → Sidebar → Colours

### SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Nagłówki sieci. |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Etykiety okien Status. |

### KANAŁY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Aktualnie wybrany kanał. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Nazwy pozostałych kanałów. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Numery okien przy kanałach. |

### AKTYWNOŚĆ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wskaźniki zwykłych nieprzeczytanych wiadomości. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wskaźniki wiadomości zawierających wzmiankę o Tobie. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Wskaźniki wiadomości prywatnych. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor używany podczas migania powiadomień. |

### PANEL

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Controls | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Symbole przycisków w panelu bocznym. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Linie oddzielające elementy panelu. |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Przycisk otwierający Menu. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Przycisk Privacy. |

<a name="menu-list-tints"></a>

## Nicklist

- **Ścieżka** Menu → Colour settings → Nicklist

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Follow chat | Wybierz sposób kolorowania listy użytkowników po prawej. Follow chat korzysta z kolorów nicków w rozmowie (lub stylu, gdy są wyłączone i brak wyjątków), Default używa wbudowanych odcieni rang, Mixed przydziela kolory nickom, By rank korzysta z Rank colours. Wybranie konkretnego koloru nadaje go wszystkim. |
| [Rank colours](#menu-list-ranks) | Otwiera podmenu | Ustaw osobny kolor dla każdej rangi użytkownika. Zmiana koloru rangi przełącza listę na By rank. |

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor nicków w grupie ostatnio piszących. Pełna lista zachowuje zwykłe kolory, a Twój nick korzysta z My nick, jeśli go ustawiono. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor Twojego nicku na liście użytkowników. |

<a name="menu-list-ranks"></a>

## Rank colours

- **Ścieżka** Menu → Colour settings → Nicklist → Rank colours
- **Ścieżka** Menu → Nicklist → Rank colours

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · Domyślnie: Red | Kolor operatorów kanału. |
| Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · Domyślnie: Yellow | Kolor półoperatorów na serwerach obsługujących tę rangę. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · Domyślnie: Green | Kolor użytkowników z voice. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · Domyślnie: Grey | Kolor zwykłych użytkowników bez wymienionych rang. |

<a name="menu-info-colours"></a>

## Info bar

- **Ścieżka** Menu → Colour settings → Info bar

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Follow clock | Ustaw ogólny kolor paska informacji. Follow clock korzysta z koloru zegara. |

### SZCZEGÓŁY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole sieci na pasku informacji. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole kanału na pasku informacji. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole wiadomości prywatnych. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole wzmianek. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Pole ostatniej aktywności. |

<a name="menu-entry-colours"></a>

## Cursor & Input

- **Ścieżka** Menu → Colour settings → Cursor & Input

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cursor | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Ustaw kolor kursora, jeśli terminal go obsługuje. |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor znaku zachęty do wpisywania wiadomości. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Default | Kolor wpisywanego tekstu. |

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor błysku podczas pisania. |

<a name="menu-sidebar"></a>

## Sidebar

- **Ścieżka** Menu → Sidebar

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Colours](#menu-side-colours) | Otwiera podmenu | Otwórz ustawienia poszczególnych kolorów panelu bocznego. |
| Controls | Full / Off · Domyślnie: Off | Full pokazuje przyciski P, M i H przy kanałach. Off ukrywa przyciski, ale nadal możesz otwierać kanały. |
| Accents | On / Off · Domyślnie: On | Włącz ozdobne akcenty panelu. |
| Blink numbers | On / Off · Domyślnie: On | Włącz miganie numerów w powiadomieniach o nieprzeczytanej aktywności. Wyłączenie migania pozostawia wskaźniki rozmów. |
| Right click | Close / Manage · Domyślnie: Close | Prawym przyciskiem myszy zamknij kanał lub otwórz zarządzanie kanałem. Kliknięcie prawym na PM nadal zamyka rozmowę prywatną. |
| Confirm close | On / Off · Domyślnie: On | Aby zamknąć rozmowę, wymagane jest ponowne kliknięcie prawym przyciskiem w ciągu 1,5 sekundy. |

<a name="menu-nicknames"></a>

## Nicknames

- **Ścieżka** Menu → Nicknames

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours · Domyślnie: Off | Wybierz paletę nicków w rozmowach. Mixed przydziela różne kolory, Style dopasowuje je do stylu, a kolor nazwany lub numerowany ujednolica nicki. Off wyłącza ogólną paletę. Nadal możesz ustawić indywidualny kolor nawet w trybie Off. Ponowne wybranie Off usuwa aktywne indywidualne wyjątki ustawione w tym trybie. Wyróżnianie wzmianek przez Irssi nadal działa. |
| Nick align | Left / Right · Domyślnie: Right | Wyrównaj nicki w rozmowach do lewej lub prawej. |
| WHOIS | Status / Active window · Domyślnie: Status | Wynik WHOIS wyświetlaj w Status lub w oknie, z którego wysłano zapytanie. Dotyczy menu nicków i obsługiwanych poleceń WHOIS. |

<a name="menu-list-options"></a>

## Nicklist

- **Ścieżka** Menu → Nicklist

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Follow chat | Wybierz sposób kolorowania listy użytkowników po prawej. Follow chat korzysta z kolorów nicków w rozmowie (lub stylu, gdy są wyłączone i brak wyjątków), Default używa wbudowanych odcieni rang, Mixed przydziela kolory nickom, By rank korzysta z Rank colours. Wybranie konkretnego koloru nadaje go wszystkim. |
| [Rank colours](#menu-list-ranks) | Otwiera podmenu | Ustaw osobny kolor dla każdej rangi użytkownika. Zmiana koloru rangi przełącza listę na By rank. |
| Nick order | Rank / Activity · Domyślnie: Rank | Rank sortuje według rangi, a następnie nicku. Activity pokazuje osobną grupę ostatnio piszących nad pełną listą uporządkowaną według rangi. |
| Activity limit | 5 / 10 / 15 / 20 · Domyślnie: 5 | Maksymalna liczba ostatnio piszących osób w grupie Activity, według ostatniej aktywności. Na niskim ekranie może pojawić się mniej osób, aby pełna lista nadal była dostępna. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min · Domyślnie: 15 min | Każdy użytkownik znika z grupy aktywnych po określonym czasie bez kolejnej wiadomości. Pozostaje na pełnej liście. |

### SZEROKOŚĆ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Auto width | On / Off · Domyślnie: Off | Automatycznie dopasuj szerokość prawego panelu w granicach ustawionego minimum i maksimum. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32 · Domyślnie: 16 kolumn | Stała szerokość przy wyłączonym Auto width; minimalna szerokość przy włączonym. Podniesienie minimum powyżej maksimum zwiększa również maksimum. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80 · Domyślnie: 24 kolumny | Górna granica automatycznej szerokości. Zmniejszenie jej poniżej minimum obniża także minimum. |

<a name="menu-effects"></a>

## Effects

- **Ścieżka** Menu → Effects

### ANIMACJA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Motion | On / Off · Domyślnie: On | Główny przełącznik animacji MATRIX. Off wstrzymuje animacje. Styl Minimal również wstrzymuje zwykłe animacje. |
| [Channel FX](#menu-channel-fx) | Otwiera podmenu | Wybierz i dostosuj efekt wyświetlany na kanałach. |
| Privacy FX | Rain / Stars / Off · Domyślnie: Rain | Wybierz animację w trybie prywatności. Off nadal zasłania rozmowy i pozostawia zegar oraz datę. |

### OKNA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Transitions | Window / Join / Off · Domyślnie: Window | Window animuje zmianę kanału za pomocą myszy, Join animuje wejście na kanał, a Off wyłącza przejścia. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor animacji przejścia między oknami. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms · Domyślnie: 360 ms | Czas trwania przejścia. Może pojawić się także istniejąca niestandardowa wartość mieszcząca się w zakresie. |

### KLAWIATURA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Typing FX | On / Off · Domyślnie: On | Włącz błyski podczas pisania. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor błysku podczas pisania. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms · Domyślnie: 35 ms | Czas trwania błysku podczas pisania. Może pojawić się również istniejąca niestandardowa wartość w zakresie. |

<a name="menu-channel-fx"></a>

## Channel FX

- **Ścieżka** Menu → Effects → Channel FX

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Mode | Rain / Stars / Off · Domyślnie: Rain | Wybierz ozdobny efekt na aktywnych kanałach. Sama zmiana ustawień Rain lub Stars nie przełącza wybranego efektu. |
| [Rain](#menu-rain-options) | Otwiera podmenu | Dostosuj kolor, szybkość i gęstość deszczu. |
| [Stars](#menu-star-options) | Otwiera podmenu | Dostosuj wygląd oraz animację gwiazd. |

<a name="menu-rain-options"></a>

## Rain

- **Ścieżka** Menu → Effects → Channel FX → Rain

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor animacji deszczu. Wspólny dla Channel FX i Privacy FX. |
| Speed | Slow / Normal / Fast · Domyślnie: Normal | Szybkość poruszania się strumieni deszczu. |
| Density | Light / Normal / Heavy · Domyślnie: Normal | Liczba widocznych strumieni deszczu. |

<a name="menu-star-options"></a>

## Stars

- **Ścieżka** Menu → Effects → Channel FX → Stars

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · Domyślnie: Style | Kolor animacji gwiazd. Wspólny dla Channel FX i Privacy FX. |
| Brightness | Normal / Soft / Bright · Domyślnie: Normal | Jasność gwiazd w szczytowym momencie świecenia. |
| Frequency | Normal / Rare / Often · Domyślnie: Normal | Częstotliwość pojawiania się nowych błysków. |
| Twinkle speed | Normal / Slow / Fast · Domyślnie: Normal | Szybkość rozjaśniania i przygasania gwiazd. |
| Star density | Normal / Light / Heavy · Domyślnie: Normal | Liczba wyświetlanych gwiazd. |

<a name="menu-close-read"></a>

## Close read PMs

- **Ścieżka** Menu → Close read PMs

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Wróć bez zamykania PM. |
| Close read PMs | Akcja | Zachowaj nieprzeczytane PM, zamykając przeczytane we wszystkich sieciach. |

<a name="menu-close-all"></a>

## Close all PMs

- **Ścieżka** Menu → Close all PMs

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Wróć bez zamykania PM. |
| Close all PMs | Akcja | Zamknij wszystkie otwarte PM we wszystkich sieciach, także nieprzeczytane. |

<a name="menu-guard"></a>

## Msg Guard

- **Ścieżka** Menu → Msg Guard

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

- **Ścieżka** Menu → Msg Guard → Protection

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| On | Akcja | Włącz ochronę. To ustawienie fabryczne. |
| [Off](#menu-guard-off) | Otwiera podmenu | Wyłącz ochronę po potwierdzeniu. Usuwa aktualne blokady i liczniki. |

<a name="menu-guard-off"></a>

## Off

- **Ścieżka** Menu → Msg Guard → Protection → Off

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw ochronę bez zmian. |
| Disable guard | Akcja | Wyłącz ochronę i wyczyść blokady. |

<a name="menu-guard-ctcp"></a>

## CTCP mode / CTCP paused

- **Ścieżka** Menu → Msg Guard → CTCP mode / CTCP paused

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Otwiera podmenu | Domyślny tryb. Ogranicza zapytania techniczne i odrzuca niezaufane, z wyjątkiem bezpiecznych zapytań diagnostycznych, np. PING i VERSION. |
| [Limit](#menu-ctcp-limit) | Otwiera podmenu | Ogranicz częstotliwość technicznych zapytań CTCP. Nowe niezaufane DCC nadal mogą być blokowane. |
| [Block](#menu-ctcp-block) | Otwiera podmenu | Blokuj przychodzące techniczne zapytania CTCP obsługiwane przez ochronę, z uwzględnieniem dozwolonych i śledzonych odpowiedzi. |
| [Off](#menu-ctcp-off) | Otwiera podmenu | Wyłącz filtrowanie technicznego CTCP. Ochrona zwykłych PM działa niezależnie. |

<a name="menu-ctcp-strict"></a>

## Strict

- **Ścieżka** Menu → Msg Guard → CTCP mode / CTCP paused → Strict

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Strict | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-ctcp-limit"></a>

## Limit

- **Ścieżka** Menu → Msg Guard → CTCP mode / CTCP paused → Limit

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Limit | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-ctcp-block"></a>

## Block

- **Ścieżka** Menu → Msg Guard → CTCP mode / CTCP paused → Block

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Block | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-ctcp-off"></a>

## Off

- **Ścieżka** Menu → Msg Guard → CTCP mode / CTCP paused → Off

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Zachowaj poprzedni tryb. |
| Set CTCP Off | Akcja | Zastosuj tryb i wyczyść blokady CTCP. Wybranie już aktywnego trybu zamyka menu bez czyszczenia liczników. |

<a name="menu-guard-status"></a>

## Status

- **Ścieżka** Menu → Msg Guard → Status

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

- **Ścieżka** Menu → Msg Guard → Unlock

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw blokady. |
| Clear all blocks | Akcja | Wyczyść wszystkie liczniki i blokady ochrony. |

<a name="menu-guard-purge"></a>

## Purge PMs

- **Ścieżka** Menu → Msg Guard → Purge PMs

### WSZYSTKIE SIECI

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw rozmowy prywatne otwarte. |
| Close all PMs | Akcja | Zamknij wszystkie otwarte rozmowy prywatne. |

<a name="menu-away-options"></a>

## Away

- **Ścieżka** Menu → Away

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

- **Ścieżka** Menu → Auto cycle

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Rejoin on kick | On / Off · Domyślnie: Off | Spróbuj ponownie wejść na kanał po wyrzuceniu. Zabezpieczenia ograniczają kolejne próby. Bany i zasady serwera mogą uniemożliwić powrót. |
| Alone, no op | On / Off · Domyślnie: Off | Spróbuj wyjść i wrócić na kanał, gdy jesteś na nim sam i nie masz operatora. Pomija kanały na zaproszenie lub z kluczem. Uzyskanie operatora nie jest gwarantowane. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s · Domyślnie: 5 s | Czas oczekiwania na automatyczny powrót lub ponowne wejście. Kontrole bezpieczeństwa mogą opóźnić lub anulować operację. |

<a name="menu-logs"></a>

## Logs

- **Ścieżka** Menu → Logs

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

- **Ścieżka** Menu → Logs → Rotation

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Daily | Wybór · Domyślnie: Default | Oddzielne pliki dla każdego dnia. |
| Monthly | Akcja | Oddzielne pliki dla każdego miesiąca. |
| Single | Akcja | Jeden ciągle uzupełniany dziennik dla każdego miejsca docelowego. |

<a name="menu-retention"></a>

## Retention

- **Ścieżka** Menu → Logs → Retention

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

- **Ścieżka** Menu → Logs → Retention → 7 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 7 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-30"></a>

## 30 days

- **Ścieżka** Menu → Logs → Retention → 30 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 30 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-90"></a>

## 90 days

- **Ścieżka** Menu → Logs → Retention → 90 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 90 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-180"></a>

## 180 days

- **Ścieżka** Menu → Logs → Retention → 180 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 180 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-keep-365"></a>

## 365 days

- **Ścieżka** Menu → Logs → Retention → 365 days

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw dotychczasowy okres przechowywania. |
| Apply | Akcja | Zastosuj okres 365 dni. Starsze wpisy mogą zostać usunięte. |

<a name="menu-details"></a>

## Log details

- **Ścieżka** Menu → Logs → Log details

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

- **Ścieżka** Menu → GNU Screen

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nicklist | Screen / Off · Domyślnie: Screen | Pokaż lub ukryj prawą listę nicków w GNU Screen. Gdy działa oddzielny tryb FIFO, tej pozycji nie ma. |
| Transitions | On / Off · Domyślnie: On | Zezwalaj na animacje przejść w GNU Screen, jeśli pozwalają na to główne ustawienia. |
| Typing FX | On / Off · Domyślnie: On | Zezwalaj na efekty pisania w GNU Screen, jeśli włączono ogólny efekt pisania i animacje. |

<a name="menu-profile-new"></a>

## Save As

- **Ścieżka** Menu → Save As

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Type profile name | 1–16 znaków: a–z, 0–9, _ lub -; pierwszy znak litera lub cyfra | Wpisz unikatową nazwę. Litery zostaną zamienione na małe. |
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

## Rename profile — editor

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

## Import colours — confirmation

- **Ścieżka** Menu → Manage profiles → Import colours → Saved theme name

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw kolory bez zmian. |
| Apply colours | Akcja | Zastosuj wyłącznie kolory starszego motywu. Save Matrix zapisze je w pełnym profilu. |

<a name="menu-profile-reset"></a>

## Factory reset

- **Ścieżka** Menu → Manage profiles → Factory reset

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Pozostaw bieżące ustawienia bez zmian. |
| Reset default | Akcja | Przywróć ustawienia fabryczne default i wyłącz Auto Save. Inne zapisane profile pozostają. |

<a name="menu-channel-manage"></a>

## Zarządzanie kanałem ([i])

- **Ścieżka** Channel Management ([i])

### KANAŁ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Information](#menu-cm-info) | Otwiera podmenu | Pokaż szczegóły i temat kanału. |
| [Modes](#menu-cm-modes) | Otwiera podmenu | Wyświetl lub zmień obsługiwane tryby kanału. |
| [Edit topic](#menu-cm-topic) | Otwiera podmenu | Edytuj temat kanału, jeśli masz uprawnienia. W przeciwnym razie opcja pokazuje Locked. |

### DOSTĘP

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Ban list](#menu-cm-b) | Otwiera podmenu | Wyświetl lub zarządzaj maskami +b. |
| [Exceptions +e](#menu-cm-e) | Otwiera podmenu | Wyświetl lub zarządzaj wyjątkami od banów, jeśli serwer je obsługuje. |
| [Invite except. +I](#menu-cm-i) | Otwiera podmenu | Wyświetl lub zarządzaj wyjątkami od zaproszeń, jeśli serwer je obsługuje. |

### UŻYTKOWNICY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Operators](#menu-cm-ops) | Otwiera podmenu | Zobacz operatorów i osoby z voice. Kliknij nick, aby otworzyć jego menu. |
| [Statistics](#menu-cm-stats) | Otwiera podmenu | Sprawdź aktywność kanału w bieżącej lokalnej sesji. |

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| View only | Tylko odczyt | Pokazywane przy braku uprawnień do zmiany tematu lub trybów. |

<a name="menu-cm-info"></a>

## Channel information

- **Ścieżka** Channel Management ([i]) → Information

### KANAŁ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Network / channel | Tylko odczyt | Tożsamość wybranego kanału. |
| Access | Tylko odczyt | Twoja rola: Operator lub Member (zwykły użytkownik). |
| Users | Tylko odczyt | Liczba użytkowników. |
| Operators | Tylko odczyt | Liczba operatorów. |
| Voiced | Tylko odczyt | Liczba użytkowników z voice. |
| Modes | Tylko odczyt | Aktualne tryby kanału. |
| Key | Tylko odczyt | Klucz jest zasłonięty gwiazdkami, gdy został ustawiony. W innym przypadku Off. |
| Limit | Tylko odczyt | Aktualny limit użytkowników lub Off. |

### TEMAT

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Topic text | Tylko odczyt | Aktualny temat lub (empty), gdy go nie ma. |
| Set by | Tylko odczyt | Autor tematu, jeśli znany. |
| [Edit topic](#menu-cm-topic) | Otwiera podmenu | Otwórz edytor tematu, jeśli masz uprawnienia do zmiany. |

<a name="menu-cm-topic"></a>

## Edit topic

- **Ścieżka** Channel Management ([i]) → Information → Edit topic
- **Ścieżka** Channel Management ([i]) → Edit topic

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| TYPE HERE | Zwykły tekst · Domyślnie: Aktualny temat | Edytuj obecny temat. Użyj Clear, aby celowo go usunąć. Przy zmianie usuwane jest dotychczasowe formatowanie IRC. Obowiązuje limit TOPICLEN i długości linii. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź poprawność edycji i pokaż dokładny kanał oraz proponowane działanie. Enter również otwiera Review. |
| [ Clear ] | Akcja | Wyczyść edytor (Ctrl+U). |
| [ Cancel ] | Akcja | Anuluj edycję (Ctrl+G). |

<a name="menu-cm-review"></a>

## Review channel changes

- **Ścieżka** Channel Management ([i]) → Information → Edit topic → [ Review ]
- **Ścieżka** Channel Management ([i]) → Modes → [ Review ]
- **Ścieżka** Channel Management ([i]) → Modes → Set key → [ Review ]
- **Ścieżka** Channel Management ([i]) → Modes → Remove key → [ Review ]
- **Ścieżka** Channel Management ([i]) → Modes → Set limit → [ Review ]
- **Ścieżka** Channel Management ([i]) → Modes → Remove limit → Review (opens directly)
- **Ścieżka** Channel Management ([i]) → Edit topic → [ Review ]
- **Ścieżka** Channel Management ([i]) → Ban list → Add ban → [ Review ]
- **Ścieżka** Channel Management ([i]) → Ban list → Mask → Remove ban → Review
- **Ścieżka** Channel Management ([i]) → Exceptions +e → Add exception → [ Review ]
- **Ścieżka** Channel Management ([i]) → Exceptions +e → Mask → Remove exception → Review
- **Ścieżka** Channel Management ([i]) → Invite except. +I → Add exception → [ Review ]
- **Ścieżka** Channel Management ([i]) → Invite except. +I → Mask → Remove exception → Review

### CEL

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Network / channel | Tylko odczyt | Upewnij się, że planowana operacja dotyczy właściwego kanału. |

### OBECNY TEMAT (tylko przy edycji tematu)

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Current topic | Tylko odczyt | Dotychczasowy temat oraz ostrzeżenie o formatowaniu, jeśli dotyczy. |

### PROPONOWANA ZMIANA

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Action and detail | Tylko odczyt | Pokazuje planowany temat, tryby, maskę, limit lub zasłonięty klucz. |
| [ Cancel ] | Akcja | Wróć bez wysyłania zmiany. |
| [ Confirm ] | Akcja | Wyślij zmianę dopiero po obejrzeniu ostatniej i poprzednich stron Review. Przycisk nie jest dostępny przy błędzie sprawdzenia. Zaczekaj na odpowiedź serwera IRC. |

<a name="menu-cm-modes"></a>

## Channel modes

- **Ścieżka** Channel Management ([i]) → Modes

### TRYBY KANAŁU

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Confirm changes | On / Off · Domyślnie: On | On przygotowuje zmiany zwykłych trybów do sprawdzenia w Review, oznaczając je *. Off wysyła obsługiwane przełączenia trybów od razu po kliknięciu. Opcja jest niedostępna podczas oczekującej edycji. Klucze, limity, temat i listy dostępu nadal wymagają sprawdzenia. |
| +i Invite only | On / Off | Wymagaj zaproszenia lub pasującego wyjątku od zaproszeń do wejścia na kanał. |
| +m Moderated | On / Off | Rozmawiać mogą tylko osoby z odpowiednimi uprawnieniami, zwykle operatorzy i osoby z voice. |
| +n No external | On / Off | Nie pozwalaj osobom spoza kanału wysyłać na niego wiadomości. |
| +p Private | On / Off | Ogranicz publiczną widoczność kanału zgodnie z zasadami serwera. MATRIX traktuje +p i +s jako wzajemnie wykluczające się. |
| +s Secret | On / Off | Ukryj kanał w zwykłych publicznych listach zgodnie z zasadami serwera. MATRIX w razie potrzeby usuwa +p. |
| +t Topic lock | On / Off | Ogranicz edycję tematu do operatorów kanału. |

### OCZEKUJĄCE (gdy są przygotowane zmiany)

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Pending mode string | Tylko odczyt | Pokazuje, co ma zostać wysłane, np. +im lub -p+s. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź proponowane tryby oraz kanał przed zastosowaniem. |
| [ Reset ] | Akcja | Odrzuć oczekujące zmiany i odśwież bieżący stan trybów. |

### DOSTĘP (gdy nie ma przygotowanych zmian)

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Channel key | Tylko odczyt | Pokazuje zasłonięty klucz lub Off. |
| [Set key](#menu-cm-key) | Otwiera podmenu | Ustaw nowy klucz kanału, gdy nie ma +k. |
| [Remove key](#menu-cm-remove-key) | Otwiera podmenu | Usuń istniejący klucz. Jeśli jest znany, od razu otwiera Review. W przeciwnym razie pojawia się edytor Current key. |
| User limit | Tylko odczyt | Pokazuje limit lub Off. |
| [Set limit](#menu-cm-limit) | Otwiera podmenu | Ustaw dodatni limit użytkowników kanału. |
| [Remove limit](#menu-cm-unlimit) | Otwiera podmenu | Usuń +l, jeśli jest ustawiony. Od razu otwiera Review. |

<a name="menu-cm-key"></a>

## New key

- **Ścieżka** Channel Management ([i]) → Modes → Set key

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| TYPE HERE | Zwykły tekst · Domyślnie: Puste | Wpisz klucz. Spacje, przecinki, dwukropki i samotna gwiazdka są niedozwolone. Obowiązuje limit KEYLEN i długości linii IRC. Klucz pozostaje zasłonięty. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź poprawność edycji i pokaż dokładny kanał oraz proponowane działanie. Enter również otwiera Review. |
| [ Clear ] | Akcja | Wyczyść edytor (Ctrl+U). |
| [ Cancel ] | Akcja | Anuluj edycję (Ctrl+G). |

<a name="menu-cm-remove-key"></a>

## Current key / Review

- **Ścieżka** Channel Management ([i]) → Modes → Remove key

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| TYPE HERE | Zwykły tekst · Domyślnie: Aktualny klucz, jeśli znany | Usuń aktualny klucz. Jeśli jest znany, MATRIX może od razu pokazać Review z jego wartością. Klucz pozostaje zasłonięty. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź poprawność edycji i pokaż dokładny kanał oraz proponowane działanie. Enter również otwiera Review. |
| [ Clear ] | Akcja | Wyczyść edytor (Ctrl+U). |
| [ Cancel ] | Akcja | Anuluj edycję (Ctrl+G). |

<a name="menu-cm-limit"></a>

## User limit

- **Ścieżka** Channel Management ([i]) → Modes → Set limit

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| TYPE HERE | Liczba całkowita 1–2147483647 · Domyślnie: Aktualny limit lub puste | Wpisz maksymalną liczbę użytkowników. Serwer może narzucać niższy limit. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź poprawność edycji i pokaż dokładny kanał oraz proponowane działanie. Enter również otwiera Review. |
| [ Clear ] | Akcja | Wyczyść edytor (Ctrl+U). |
| [ Cancel ] | Akcja | Anuluj edycję (Ctrl+G). |

<a name="menu-cm-unlimit"></a>

## Remove limit — Review

- **Ścieżka** Channel Management ([i]) → Modes → Remove limit

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Review (opens directly)](#menu-cm-review) | Otwiera podmenu | Sprawdź usunięcie istniejącego limitu użytkowników (-l). |

<a name="menu-cm-b"></a>

## Ban list

- **Ścieżka** Channel Management ([i]) → Ban list

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Loading... | Tylko odczyt | Pojawia się podczas pobierania listy z serwera. |
| Refresh | Akcja | Pobierz aktualną listę z serwera. |
| [Add ban](#menu-cm-add-b) | Otwiera podmenu | Otwórz edytor maski. Wymaga operatora i gotowej listy. |

### MASKI +b

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| No entries | Tylko odczyt | Pojawia się, gdy aktualna lista jest pusta. |
| [Mask](#menu-cm-entry-b) | Otwiera podmenu | Kliknij istniejącą maskę, aby zobaczyć jej autora i czas ustawienia. |

<a name="menu-cm-add-b"></a>

## Add ban

- **Ścieżka** Channel Management ([i]) → Ban list → Add ban

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| TYPE HERE | nick!user@host · Domyślnie: Puste | Wpisz maskę w formacie nick!user@host, np. SomeNick!*@*. Lista musi być aktualna, a powtórzone maski są odrzucane. Uważaj przy szerokich maskach z gwiazdkami. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź poprawność edycji i pokaż dokładny kanał oraz proponowane działanie. Enter również otwiera Review. |
| [ Clear ] | Akcja | Wyczyść edytor (Ctrl+U). |
| [ Cancel ] | Akcja | Anuluj edycję (Ctrl+G). |

<a name="menu-cm-entry-b"></a>

## Selected ban

- **Ścieżka** Channel Management ([i]) → Ban list → Mask

### MASKA +b

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Mask | Tylko odczyt | Wybrana maska serwera. |

### USTAWIONE PRZEZ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Setter | Tylko odczyt | Osoba, która dodała maskę, jeśli jest znana. |
| Date and time | Tylko odczyt | Czas dodania, jeśli serwer go udostępnia. |
| [Remove ban](#menu-cm-remove-b) | Otwiera podmenu | Otwórz od razu Review, aby usunąć maskę. Dostępne dla operatorów, gdy wpis jest nadal aktualny. |

<a name="menu-cm-remove-b"></a>

## Remove ban — Review

- **Ścieżka** Channel Management ([i]) → Ban list → Mask → Remove ban

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Review](#menu-cm-review) | Otwiera podmenu | Sprawdź usunięcie dokładnie tej maski, którą wybrano. |

<a name="menu-cm-e"></a>

## Exceptions

- **Ścieżka** Channel Management ([i]) → Exceptions +e

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Loading... | Tylko odczyt | Pojawia się podczas pobierania listy z serwera. |
| Refresh | Akcja | Pobierz aktualną listę z serwera. |
| [Add exception](#menu-cm-add-e) | Otwiera podmenu | Otwórz edytor maski. Wymaga operatora i gotowej listy. |

### MASKI +e

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| No entries | Tylko odczyt | Pojawia się, gdy aktualna lista jest pusta. |
| [Mask](#menu-cm-entry-e) | Otwiera podmenu | Kliknij istniejącą maskę, aby zobaczyć jej autora i czas ustawienia. |

<a name="menu-cm-add-e"></a>

## Add ban exception

- **Ścieżka** Channel Management ([i]) → Exceptions +e → Add exception

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| TYPE HERE | nick!user@host · Domyślnie: Puste | Wpisz maskę w formacie nick!user@host, np. SomeNick!*@*. Lista musi być aktualna, a powtórzone maski są odrzucane. Uważaj przy szerokich maskach z gwiazdkami. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź poprawność edycji i pokaż dokładny kanał oraz proponowane działanie. Enter również otwiera Review. |
| [ Clear ] | Akcja | Wyczyść edytor (Ctrl+U). |
| [ Cancel ] | Akcja | Anuluj edycję (Ctrl+G). |

<a name="menu-cm-entry-e"></a>

## Selected ban exception

- **Ścieżka** Channel Management ([i]) → Exceptions +e → Mask

### MASKA +e

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Mask | Tylko odczyt | Wybrana maska serwera. |

### USTAWIONE PRZEZ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Setter | Tylko odczyt | Osoba, która dodała maskę, jeśli jest znana. |
| Date and time | Tylko odczyt | Czas dodania, jeśli serwer go udostępnia. |
| [Remove exception](#menu-cm-remove-e) | Otwiera podmenu | Otwórz od razu Review, aby usunąć maskę. Dostępne dla operatorów, gdy wpis jest nadal aktualny. |

<a name="menu-cm-remove-e"></a>

## Remove ban exception — Review

- **Ścieżka** Channel Management ([i]) → Exceptions +e → Mask → Remove exception

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Review](#menu-cm-review) | Otwiera podmenu | Sprawdź usunięcie dokładnie tej maski, którą wybrano. |

<a name="menu-cm-i"></a>

## Invite exceptions

- **Ścieżka** Channel Management ([i]) → Invite except. +I

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Loading... | Tylko odczyt | Pojawia się podczas pobierania listy z serwera. |
| Refresh | Akcja | Pobierz aktualną listę z serwera. |
| [Add exception](#menu-cm-add-i) | Otwiera podmenu | Otwórz edytor maski. Wymaga operatora i gotowej listy. |

### MASKI +I

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| No entries | Tylko odczyt | Pojawia się, gdy aktualna lista jest pusta. |
| [Mask](#menu-cm-entry-i) | Otwiera podmenu | Kliknij istniejącą maskę, aby zobaczyć jej autora i czas ustawienia. |

<a name="menu-cm-add-i"></a>

## Add invite exception

- **Ścieżka** Channel Management ([i]) → Invite except. +I → Add exception

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| TYPE HERE | nick!user@host · Domyślnie: Puste | Wpisz maskę w formacie nick!user@host, np. SomeNick!*@*. Lista musi być aktualna, a powtórzone maski są odrzucane. Uważaj przy szerokich maskach z gwiazdkami. |
| [\[ Review \]](#menu-cm-review) | Otwiera podmenu | Sprawdź poprawność edycji i pokaż dokładny kanał oraz proponowane działanie. Enter również otwiera Review. |
| [ Clear ] | Akcja | Wyczyść edytor (Ctrl+U). |
| [ Cancel ] | Akcja | Anuluj edycję (Ctrl+G). |

<a name="menu-cm-entry-i"></a>

## Selected invite exception

- **Ścieżka** Channel Management ([i]) → Invite except. +I → Mask

### MASKA +I

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Mask | Tylko odczyt | Wybrana maska serwera. |

### USTAWIONE PRZEZ

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Setter | Tylko odczyt | Osoba, która dodała maskę, jeśli jest znana. |
| Date and time | Tylko odczyt | Czas dodania, jeśli serwer go udostępnia. |
| [Remove exception](#menu-cm-remove-i) | Otwiera podmenu | Otwórz od razu Review, aby usunąć maskę. Dostępne dla operatorów, gdy wpis jest nadal aktualny. |

<a name="menu-cm-remove-i"></a>

## Remove invite exception — Review

- **Ścieżka** Channel Management ([i]) → Invite except. +I → Mask → Remove exception

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [Review](#menu-cm-review) | Otwiera podmenu | Sprawdź usunięcie dokładnie tej maski, którą wybrano. |

<a name="menu-cm-ops"></a>

## Operators and voiced users

- **Ścieżka** Channel Management ([i]) → Operators

### OPERATORZY

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [@nickname](#menu-nick-menu) | Otwiera podmenu | Wybierz aktualnego operatora, aby otworzyć jego menu nicku. |

### VOICE

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| [+nickname](#menu-nick-menu) | Otwiera podmenu | Wybierz użytkownika z voice, aby otworzyć jego menu nicku. |

<a name="menu-nick-menu"></a>

## Menu kontekstowe nicku

- **Ścieżka** Channel Management ([i]) → Operators → @nickname
- **Ścieżka** Channel Management ([i]) → Operators → +nickname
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

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Nick colour >
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Nick colour >
- **Ścieżka** Nickname context menu → Nick colour >

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green · Domyślnie: Auto | Auto usuwa indywidualny kolor. Style korzysta ze stylu, a kolor nazwany lub numerowany ustawia go tylko dla tego nicku. Menu pozostaje otwarte podczas podglądu. [List] oznacza kolor dotyczący listy. Wybranie koloru przywraca go po zmianie stylu. |

<a name="menu-ignore"></a>

## Ignore >

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore >
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore >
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

## Ignore — Private messages

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore > → Private messages
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore > → Private messages
- **Ścieżka** Nickname context menu → Ignore > → Private messages

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-public"></a>

## Ignore — Channel text

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore > → Channel text
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore > → Channel text
- **Ścieżka** Nickname context menu → Ignore > → Channel text

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-notices"></a>

## Ignore — Notices

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore > → Notices
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore > → Notices
- **Ścieżka** Nickname context menu → Ignore > → Notices

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-ctcps"></a>

## Ignore — CTCP

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore > → CTCP
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore > → CTCP
- **Ścieżka** Nickname context menu → Ignore > → CTCP

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-actions"></a>

## Ignore — Actions

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore > → Actions (/me)
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore > → Actions (/me)
- **Ścieżka** Nickname context menu → Ignore > → Actions (/me)

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-all"></a>

## Ignore — Ignore all

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore > → Ignore all...
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore > → Ignore all...
- **Ścieżka** Nickname context menu → Ignore > → Ignore all...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-ig-clear"></a>

## Ignore — Clear filters

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Ignore > → Clear filters...
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Ignore > → Clear filters...
- **Ścieżka** Nickname context menu → Ignore > → Clear filters...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Ignore | Akcja | Wróć bez zastosowania zmiany. |
| On network | Tylko odczyt | Pokazuje połączenie objęte zmianą. |
| Filter type | Tylko odczyt | Pokazuje zmieniany typ filtra. |
| Confirm ignore / Confirm removal | Akcja | Zastosuj zaproponowany filtr lub jego usunięcie. Najpierw ponownie sprawdza regułę. |

<a name="menu-kick"></a>

## Kick...

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Kick...
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Kick...
- **Ścieżka** Nickname context menu → Kick...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| Cancel | Akcja | Nie wykonuj żadnej akcji. |
| From channel | Tylko odczyt | Sprawdź wybrany kanał. |
| Confirm kick | Akcja | Wyrzuć wybranego aktualnego użytkownika, jeśli nadal masz uprawnienia. |

<a name="menu-nick-op"></a>

## Op / Deop confirmation

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Op... / Deop...
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Op... / Deop...
- **Ścieżka** Nickname context menu → Op... / Deop...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Back | Akcja | Wróć bez zmiany rangi. |
| On channel | Tylko odczyt | Kanał, którego dotyczy operacja. |
| Confirm Op | Akcja | Wyślij +o dla tej osoby, jeśli nadal masz uprawnienia. |
| Confirm Deop | Akcja | Wyślij -o dla tej osoby, jeśli nadal masz uprawnienia. |

<a name="menu-nick-voice"></a>

## Voice / Devoice confirmation

- **Ścieżka** Channel Management ([i]) → Operators → @nickname → Voice... / Devoice...
- **Ścieżka** Channel Management ([i]) → Operators → +nickname → Voice... / Devoice...
- **Ścieżka** Nickname context menu → Voice... / Devoice...

| Opcja | Wartości i ustawienie domyślne | Działanie |
| --- | --- | --- |
| < Back | Akcja | Wróć bez zmiany rangi. |
| On channel | Tylko odczyt | Kanał, którego dotyczy operacja. |
| Confirm Voice | Akcja | Wyślij +v dla tej osoby, jeśli nadal masz uprawnienia. |
| Confirm Devoice | Akcja | Wyślij -v dla tej osoby, jeśli nadal masz uprawnienia. |

<a name="menu-cm-stats"></a>

## Statistics

- **Ścieżka** Channel Management ([i]) → Statistics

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

## Weryfikacja

Instrukcja powstała na podstawie załączonego kodu MATRIX 5.3.2 FINAL. Nie modyfikowano skryptu ani nie wykonywano testów w działającym Irssi. Część opcji zależy od serwera, uprawnień, terminala i aktywnego profilu.
