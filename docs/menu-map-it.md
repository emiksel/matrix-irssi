# MATRIX 5.9.0 FINAL · Mappa dei menu

[EN](menu-map.md) · [PL](menu-map-pl.md) · **IT** · [DE](menu-map-de.md)

[Guida utente](user-guide-it.md) · [Comandi](commands-it.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Piano di sviluppo](roadmap-it.md) · [Mappa dello script](source-map-it.md)

## [5.9.0 FINAL](release-5.9.0-it.md) · Split View

Fai clic destro su un canale nella barra laterale. **Sticky Vertical** lo fissa a sinistra e **Sticky Horizontal** in alto. Gli altri canali si aprono nel riquadro libero.

**Alt+S** o un clic nella conversazione sposta il campo di testo. Ogni conversazione conserva bozza e cursore. Controlla rete e canale prima di inviare. **Tab** completa i nick. Una combinazione Meta+S personalizzata ha la precedenza.

**Unstick** mantiene i due riquadri. **Remove Split** torna alla vista singola senza lasciare i canali. **Remember Sticky** ricorda il canale fissato. **Stick Here** e **Replace Sticky** cambiano il canale fisso.

**[x]** accanto a **[i]** agisce sulla conversazione attiva. **Leave channel** invia PART dopo la conferma predefinita. **Close PM** chiude la conversazione privata. Nel menu **[x]** chiude il menu.

In **Effects** puoi configurare separatamente canale e barra laterale con Fireflies, Cyber Dust, Embers, Meteors, DNA, Glitch, Rain, Stars e Random.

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

**Desktop** · La freccia indica la finestra attiva. [i] riguarda il canale, Menu le preferenze generali. In basso nella barra trovi REMINDER a sinistra e Privacy a destra. Usa Prev e Next negli spazi ridotti. Allarga il terminale se il pannello scompare.

[Mobile · SSH](user-guide-it.md#mobile) · [Typing Effects](user-guide-it.md#menu-typing-options) · [Divider](user-guide-it.md#menu-nicklist-divider)

**Aggiornamento dalla 5.7.0** · Controlla `/matrix logs status`. MATRIX usa ora l’impostazione globale `autolog` di Irssi. Se prima solo MATRIX registrava le chat, controlla quali conversazioni includere e usa `/matrix logs on` per continuare la registrazione. Con `/save` salvi le impostazioni di Irssi.

| Opzione | 256 Colours | ANSI 16 |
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

Le intestazioni raggruppano le opzioni. Seleziona le righe sottostanti. La disponibilità dipende da rete, permessi e terminale.

Al primo avvio Auto legge `TERM` dentro Irssi. Se contiene `256`, `direct` o `truecolor` seleziona il profilo a 256 colori, altrimenti ANSI 16. Il nome del terminale, ad esempio PuTTY, non basta. Controlla `/matrix colours`. Usa `/matrix colours 16`, `/matrix colours 256` o `/matrix colours auto` per cambiare subito. Le preferenze salvate hanno la precedenza. Save As crea un profilo con nome. Il solo `/save` di Irssi non lo salva.

**Menu → Sidebar → Channels** · Selection lines si sposta da Panel a Channels e continua a valere per i messaggi privati. Il divisore verticale, la barra del canale e le parentesi della rete hanno controlli separati. Nei pannelli stretti puoi vedere Indicator, Selection e Typing FX.

**Menu → Effects → Typing Effects** · **Typing Effects** riunisce Enabled, Colour e Flash time con **Cursor** (Shape, Colour) e **Input** (Prompt, Input text). Anche con i lampi disattivati puoi impostare cursore e testo. Le voci spostate da Appearance e Colour settings mantengono i valori salvati.

Con **Active indicator** imposti insieme **Active arrow** e **Selection lines**. Entrambe restano regolabili separatamente. **Mixed** segnala scelte diverse e non è selezionabile. **Default** ripristina i due valori iniziali, **Style** segue il colore del tema. Active channel ha un colore proprio.

**Follow Sidebar** usa il colore di Panel → Dividers anche con la barra sinistra nascosta. **Default** ripristina il prefisso precedente, **Style** segue il tema e **Off** nasconde la linea aggiunta. Il colore scelto nella tavolozza è indipendente. La linea occupa la colonna del prefisso fino all’ultima riga disponibile. Il testo di un prefisso personalizzato ha la precedenza.

Nicklist riunisce visualizzazione, ordine, larghezza e colori dei ruoli. Scegli Activity in Nick order per vedere Activity limit e Activity timeout. Needs Screen indica che la lista integrata richiede GNU Screen. FIFO ha comandi separati. Nicknames contiene My nick colour, allineamento e destinazione WHOIS.

## Menu

- **PERSONALISATION**
    - [Appearance](user-guide-it.md#menu-appearance)
        - Style · Classic / Neon / Ice / Amber / Pink / Violet / White / Dark / Minimal
        - Colour mode · **Auto** / ANSI 16 / 256 Colours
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
            - [Active indicator](user-guide-it.md#ch-18) · Default / Style / ANSI 16 / 256 Colours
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
    - [Nicklist](user-guide-it.md#menu-list-options)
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
            - [Divider](user-guide-it.md#menu-nicklist-divider) · Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours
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
        - [Typing Effects](user-guide-it.md#menu-typing-options)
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
    - [Privacy](user-guide-it.md#menu-privacy-options) · [Automazione](user-guide-it.md#ch-23)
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
- **PROFILES**
    - Save Matrix
    - Save As
    - Load Matrix
    - Auto Save
    - Manage profiles · [Profili e impostazioni](user-guide-it.md#ch-27)
        - Rename profile
        - Delete profile
        - Import colours · solo dati precedenti
        - Factory reset
            - Auto Save off · Keep Irssi autolog · Privacy timers off
            - Reset note options · Keep other profiles · Keep notes
            - Cancel / Reset default
- **SYSTEM**
    - GNU Screen · [GNU Screen](user-guide-it.md#ch-28)
        - Transitions · on / off
        - Typing FX · on / off
    - Logs · [Registrazione](user-guide-it.md#ch-26)
        - Logging · On / Off · Irssi autolog
    - Help · [Comandi](user-guide-it.md#ch-29)
    - [Take the Red Pill](user-guide-it.md#red-pill) · **Ctrl+R**

Prima salva una copia del profilo attivo con **Save As**. **Menu → Manage profiles → Factory reset → Reset default** sostituisce `default` in entrambe le tavolozze, disattiva Auto Save e i due timer Privacy e ripristina le opzioni delle note. Gli altri profili, le note, gli orari dei promemoria e autolog di Irssi restano invariati. Il comando `/matrix profile reset` ha effetto immediato.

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

La schermata Privacy non mostra più il comando di sblocco e il suggerimento Ctrl+U. Digita `/matrix privacy off` e premi Invio per tornare alla chat. Se sbagli, Ctrl+U cancella il comando in corso. Le impostazioni salvate restano invariate.

Clicca Privacy OFF per coprire lo schermo e Privacy ON per tornare. L’invio è bloccato. Orologio e totali di rete possono restare visibili. I log attivi continuano. Gli avvisi attendono lo sblocco. Blocca anche la sessione quando lasci il dispositivo.

[Indice delle opzioni](user-guide-it.md#menu-home)

## Interfaccia mobile e SSH

**Mobile Auto · Touch On** · MATRIX adatta la vista ai terminali stretti, anche nelle sessioni SSH da telefono. Controlla dimensioni e modalità con `/matrix mobile status`. Desktop conserva il menu completo. Mobile lascia più spazio alla chat nascondendo la barra laterale e sospendendo la lista dei nick di Screen e le animazioni.

Tocca **[#]** per aprire le conversazioni raggruppate per rete. **PM** e **@** mostrano gli avvisi. **R** indica i promemoria scaduti. Il terminale deve trasmettere gli eventi del mouse. Per selezionare il testo, chiudi il pannello e prova `/matrix mobile touch off`. Il mouse su Desktop ha impostazioni indipendenti.

La scorciatoia `/mm` funziona solo in Mobile, se libera. Se un altro script la usa, digita `/matrix mobile menu` o sostituisci `/mm` con `/matrix mobile` negli esempi. La modalità vale per la sessione dello script. Al successivo caricamento si riparte da Auto.

| Comando | Azione |
| --- | --- |
| `/matrix mobile status` | Controlla dimensioni, modalità e stato del tocco |
| `/matrix mobile auto` · `/matrix mobile on` · `/matrix mobile off` | Adatta automaticamente, forza Mobile o resta in Desktop |
| `/matrix mobile touch on` · `/matrix mobile touch off` · `/matrix mobile touch status` | Attiva, disattiva o controlla il tocco |
| `/mm` · `/mm menu` · `/mm x` | Apri o chiudi il pannello mobile |
| `/mm c` · `/mm n` · `/mm a` | Elenca conversazioni, nick o avvisi |
| `/mm +` · `/mm -` | Pagina successiva o precedente |
| `/mm go 2` · `/mm go 2.1` | Seleziona la finestra o una voce nella finestra condivisa |
| `/mm net` · `/mm next` | Rete successiva o prossima conversazione non letta |
| `/mm up` · `/mm down` · `/mm live` | Torna indietro di dieci righe, avanza di dieci o torna alla chat in diretta |
| `/mm notes` · `/mm read 1` | Elenca le note o leggine una per ID |
| `/mm new` · `/mm remind 30` | Scrivi una nota o imposta un promemoria in minuti |
| `/mm r` · `/mm ack 1` | Mostra i promemoria scaduti o conferma l’ID indicato |
| `/matrix cursor status` · `/matrix cursor block` · `/matrix cursor underscore` | Controlla o cambia la forma del cursore |
