# MATRIX 5.5.0 FINAL · Mappa dei menu

[EN](menu-map.md) · [PL](menu-map-pl.md) · **IT** · [DE](menu-map-de.md)

[Guida utente](user-guide-it.md) · [Comandi](commands-it.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Piano di sviluppo](roadmap-it.md) · [Mappa dello script](source-map-it.md)

La freccia indica la finestra attiva. [i] riguarda il canale, Menu le preferenze generali. In basso nella barra trovi REMINDER a sinistra e Privacy a destra. Usa Prev e Next negli spazi ridotti. Allarga il terminale se il pannello scompare.

Le intestazioni raggruppano le opzioni. Seleziona le righe sottostanti. La disponibilità dipende da rete, permessi e terminale.

La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

Appearance riunisce stile, modalità colore e cursore. In Sidebar puoi regolare separatamente Network brackets, Status brackets, Channel separator e Selection lines. Dividers controlla la linea verticale. Nelle barre strette cerca Network [], Status [], Channel / e Selection. Back riapre la pagina precedente.

Nicklist riunisce visualizzazione, ordine, larghezza e colori dei ruoli. Scegli Activity in Nick order per vedere Activity limit e Activity timeout. Needs Screen indica che la lista integrata richiede GNU Screen. FIFO ha comandi separati. Nicknames contiene My nick colour, allineamento e destinazione WHOIS.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide-it.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
        - **CURSOR**
            - Shape · Block / Underscore
            - Colour
    - [Sidebar](user-guide-it.md#menu-sidebar)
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
    - [Nicklist](user-guide-it.md#menu-list-options)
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
    - [Nicknames](user-guide-it.md#menu-nicknames)
        - Nick colours
        - My nick colour
        - Nick align · Left / Right
        - WHOIS · Status / Active
    - [Effects](user-guide-it.md#menu-effects)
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
    - [Colour settings](user-guide-it.md#menu-colour-settings)
        - **CLOCK**
            - Format · HH:MM:SS / HH:MM
            - Colour
        - **INFO BAR**
            - Bar colour
            - Network / Channel / PM / Mentions / Last
        - **CHAT**
            - [Messages](user-guide-it.md#menu-chat-colours) → My messages / Messages / Mentions / Private messages / Actions
            - [Events](user-guide-it.md#menu-chat-events) → Join / Part / Quit / Nick changes / Topic / Modes / Kick / Ban / New messages
            - [Event details](user-guide-it.md#menu-chat-details) → Nickname / Ident@Host / JOIN Ident@Host / PART Ident@Host / QUIT Ident@Host / Brackets / Reason
        - **INPUT**
            - Prompt
            - Input text
- **MESSAGES**
    - Inbox · [Inbox e notifiche](user-guide-it.md#ch-16)
        - PM
        - Mentions
        - Prev
        - Next
        - Close
    - Notes · [Note e promemoria](user-guide-it.md#ch-22)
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
    - Event Visibility · [Visibilità degli eventi](user-guide-it.md#ch-20)
        - Show JOIN
        - Show PART
        - Show QUIT
        - Show Netsplit
        - Reset to global
    - Msg Guard · [Protezione messaggi](user-guide-it.md#ch-25)
        - Protection
        - CTCP mode
        - Status
        - Unlock
        - Purge PMs
    - Close read PMs · cancel / close
    - Close all PMs · cancel / close
- **AUTOMATION**
    - [Privacy](user-guide-it.md#menu-privacy-options) · [Automazione](user-guide-it.md#ch-24)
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
    - Away · [Automazione](user-guide-it.md#ch-24)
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
    - Auto cycle · [Automazione](user-guide-it.md#ch-24)
        - Rejoin on kick · on / off
        - Alone, no op · on / off
        - Delay · 2 / 3 / 5 / 10 / 15 / 30 / 60
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide-it.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Registrazione](user-guide-it.md#ch-26)
        - Logging
        - Channels
        - Private messages
        - Channel events
        - Network status
        - Hidden channels
        - Rotation
        - Retention
        - Log details
    - Help · [Comandi](user-guide-it.md#ch-29)
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profili e impostazioni](user-guide-it.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours
        - Factory reset

## [i] · Channel

Seleziona un canale a cui partecipi e poi [i] in alto a sinistra. Trovi interruttori locali, modalità, impostazioni, liste, riepilogo e filtri. Scorri per le sezioni inferiori. Controlla rete e canale prima di confermare.

- **MATRIX CONTROLS** · [Hide, Park, Mute](user-guide-it.md#ch-17)
    - Hide channel / Park channel / Mute channel
- **CHANNEL MODES** · [Modalità e impostazioni](user-guide-it.md#ch-11)
    - Current / Changes
    - +i Invite only / +m Moderated / +n No external
    - +p Private / +s Secret / +t Topic lock
    - Pending / Confirm / Reset
- **CHANNEL SETTINGS**
    - Edit topic / Channel key / User limit
- **ACCESS LISTS** · [Liste di accesso](user-guide-it.md#ch-12)
    - Bans +b / Exceptions +e / Invites +I
    - Refresh / Add / Remove → Review
- **CHANNEL OVERVIEW** · [People e Statistics](user-guide-it.md#ch-13)
    - Information / People / Statistics
- **EVENT VISIBILITY** · [Visibilità degli eventi](user-guide-it.md#ch-20)
    - Show JOIN / Show PART / Show QUIT / Show Netsplit / Show all events

## Nickname · Inbox · REMINDER · Privacy

Nicklist → Nick order → Activity mostra gli utenti attivi di recente. Regola Activity limit e Activity timeout. Ripeti `/findnick ali` per scorrere i risultati. Doppio clic su un autore o nick in Screen per il privato, clic destro per le azioni.

Apri Menu → Messages → Inbox o `/inbox`. Seleziona un’anteprima per aprire la chat. `/matrix next` passa al prossimo avviso. `/matrix unread` comprende i canali con messaggi non letti.

Apri Menu → Messages → Notes → + Add note. Scrivi in basso dopo Note >. Lascia Reminder OFF per il solo testo o attivalo, controlla Zone e imposta Date (GG/MM/AAAA) e Time (OO:MM). Scegli Save note. Clicca la riga salvata per vedere Edit e Delete. Delete note conferma la rimozione. Alert colour cambia il colore in basso a sinistra. Clicca REMINDER e OK per conservare la nota e fermare l’avviso. Le note sono locali e condivise dalle reti nella stessa cartella Irssi. Un avviso scaduto durante l’assenza appare al prossimo avvio.

Clicca Privacy OFF per coprire lo schermo e Privacy ON per tornare. L’invio è bloccato. Testo digitato, orologio e totali di rete possono restare visibili. I log attivi continuano. Gli avvisi attendono lo sblocco. Blocca anche la sessione quando lasci il dispositivo.

[Indice delle opzioni](user-guide-it.md#menu-home)
