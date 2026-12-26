# MATRIX 5.3.2 FINAL — Guida utente

[Mappa rapida dei menu](menu-map-it.md) · [Progetto su GitHub](https://github.com/emiksel/matrix-irssi)

[EN](user-guide.md) · [PL](user-guide-pl.md) · **IT** · [DE](user-guide-de.md)

MATRIX è un'interfaccia per Irssi. Aggiunge a sinistra una barra per reti e conversazioni, a destra una nicklist opzionale, colori, controlli del mouse, gestione dei canali e altro. Questa guida spiega ogni opzione e dove trovarla. Le etichette dei menu, i valori e i comandi rimangono in inglese come in MATRIX.

## Per iniziare

1. Carica MATRIX in Irssi. Se usi GNU Screen, puoi attivare la nicklist a destra con `/nicklist screen`.
2. Fai clic su **Menu** in alto nella barra laterale sinistra (oppure digita `/matrix menu`).
3. Fai clic sull'opzione desiderata. Usa **Back** o il clic destro per tornare. Usa **Prev / Next** o la rotellina per vedere altre pagine.
4. Scegli uno Style principale prima di regolare i singoli colori. Salva quindi il risultato con **Save Matrix** o **Save As**.

I pannelli stretti possono abbreviare le etichette: Nick sort = Nick order; Nick hues = Nick colours; Blink = Blink numbers; Switch = Transitions; Active for = Activity timeout; Twinkle = Twinkle speed; Star count = Star density; Keep = Retention.

Le impostazioni mostrate sono quelle di fabbrica e non necessariamente quelle della tua configurazione. Alcune funzioni sono disponibili solo in GNU Screen o se supportate dal server. Per le normali impostazioni del menu non devi digitare comandi IRC.

**Importante.** La maggior parte delle impostazioni si applica subito. I selettori dei colori restano aperti per l'anteprima. Back serve solo a navigare. Le azioni distruttive e le modifiche dei canali hanno conferme proprie. Usa un profilo con nome per conservare una configurazione funzionante.

## Riferimento del menu principale

Vai a [Menu principale](#menu-home), [Channel Management](#menu-channel-manage), [Menu contestuale del nick](#menu-nick-menu), [Inbox](#menu-inbox-panel), [Privacy](#menu-privacy-panel) o [Editor del testo Away](#menu-away-edit).

La tabella di primo livello segue l'ordine del menu nell'interfaccia reale. Non è necessario fare clic sulle intestazioni. Ogni sottomenu rimanda al suo riferimento. Le impostazioni condivise sono descritte sia nei punti di accesso, sia nel sottomenu comune.

<a name="menu-home"></a>

### MATRIX MENU

- **Percorso:** Menu

#### PERSONALISATION

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Apre il sottomenu | Scegli l'aspetto generale, gli orologi e il cursore. |
| [Colour settings](#menu-colour-settings) | Apre il sottomenu | Tutti i controlli dei colori in un unico posto. |
| [Sidebar](#menu-sidebar) | Apre il sottomenu | Configura a sinistra l'elenco delle conversazioni. |
| [Nicknames](#menu-nicknames) | Apre il sottomenu | Modifica i colori dei nick in chat, l'allineamento e la destinazione di WHOIS. |
| [Nicklist](#menu-list-options) | Apre il sottomenu | Configura a destra l'elenco dei membri del canale. |
| [Effects](#menu-effects) | Apre il sottomenu | Controlla le animazioni nei canali, in Privacy e durante la digitazione. |

#### MESSAGES

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Inbox | Azione | Apri l'elenco dei messaggi privati non letti e delle menzioni. |
| [Close read PMs](#menu-close-read) | Apre il sottomenu | Chiudi le conversazioni private già lette su tutte le reti. |
| [Close all PMs](#menu-close-all) | Apre il sottomenu | Chiudi tutte le conversazioni private, comprese quelle non lette. |
| [Msg Guard](#menu-guard) | Apre il sottomenu | Controlla la protezione contro il flood di messaggi privati e CTCP. |

#### AUTOMATION

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Away](#menu-away-options) | Apre il sottomenu | Imposta automaticamente lo stato Away e gestisci le risposte automatiche. |
| [Auto cycle](#menu-cycle-options) | Apre il sottomenu | Rientra o esegui automaticamente il ciclo dei canali in determinate situazioni. |

#### SYSTEM

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Logs](#menu-logs) | Apre il sottomenu | Registra le chat e gestisci lo spazio dei log. |
| [GNU Screen](#menu-screen-settings) | Apre il sottomenu | Configura le funzioni specifiche di Screen (visibili solo in GNU Screen). |
| Help | Azione | Mostra i comandi e i suggerimenti MATRIX in Irssi. |

#### PROFILES

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Save Matrix | Azione | Salva le impostazioni correnti nel profilo attivo. Il primo salvataggio crea default; impostazioni non associate possono richiedere Save As. |
| [Save As](#menu-profile-new) | Apre il sottomenu | Crea un profilo con nome dalle impostazioni correnti. |
| [Load Matrix](#menu-profile-load) | Apre il sottomenu | Seleziona un profilo salvato da ripristinare. |
| Auto Save | On / Off; **Off** | Salva automaticamente le modifiche nel profilo attivo. Attivandolo su una configurazione nuova viene creato default. |
| [Manage profiles](#menu-profiles) | Apre il sottomenu | Rinomina, elimina, importa vecchi colori o reimposta il profilo default. |

<a name="menu-appearance"></a>

### Appearance

- **Percorso:** Menu → Appearance

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal; **Classic** | Scegli lo stile visivo principale. Selezionare o riselezionare uno stile ripristina i colori manuali dei ruoli e sospende le personalizzazioni individuali dei nick. Minimal sospende le animazioni. |
| Colours | Auto / 16 / 256; **Auto** | Auto rileva il supporto colori del terminale tramite TERM. Usa 16 per terminali di base o 256 per un terminale compatibile e Screen. |

#### CLOCK

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM; **HH:MM:SS** | Mostra l'orologio con o senza secondi. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Imposta il colore dell'orologio e degli orari della chat. Style segue il tema scelto. |

#### INFO BAR

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow clock** | Imposta il colore generale della barra informazioni. Follow clock usa il colore dell'orologio. |

#### CURSOR

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Shape | Block / Underscore; **Underscore** | Scegli un blocco pieno o un trattino basso come cursore di input. L'aspetto effettivo dipende dal terminale. |

<a name="menu-colour-settings"></a>

### Colour settings

- **Percorso:** Menu → Colour settings

#### THEME

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal; **Classic** | Scegli lo stile visivo principale. Selezionare o riselezionare uno stile ripristina i colori manuali dei ruoli e sospende le personalizzazioni individuali dei nick. Minimal sospende le animazioni. |
| Colour mode | Auto / 16 / 256; **Auto** | Auto rileva il supporto colori del terminale tramite TERM. Usa 16 per terminali di base o 256 per un terminale compatibile e Screen. |

#### CHAT

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Apre il sottomenu | Scegli i colori per i diversi tipi di testo in chat. |
| [Events](#menu-chat-events) | Apre il sottomenu | Scegli i colori per gli eventi della chat. |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours; **Off** | Scegli la palette dei nick in chat. Mixed assegna colori diversi; Style segue il tema; un colore con nome o numero uniforma i nick; Off rimuove la palette generale. I colori individuali espliciti possono essere impostati anche con Off. Selezionare Off cancella le eccezioni individuali attive. L'evidenziazione nativa delle menzioni resta attiva. |
| Clock | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Imposta il colore dell'orologio e degli orari della chat. Style segue il tema scelto. |

#### PANELS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Sidebar](#menu-side-colours) | Apre il sottomenu | Scegli i colori della barra laterale. |
| [Nicklist](#menu-list-tints) | Apre il sottomenu | Imposta palette del pannello destro, colori dei ruoli, attività e proprio nick. |
| [Info bar](#menu-info-colours) | Apre il sottomenu | Scegli il colore generale della barra e dei singoli campi. |
| [Cursor & Input](#menu-entry-colours) | Apre il sottomenu | Seleziona i colori di input, prompt, cursore ed effetto di digitazione. |

#### EFFECTS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Rain | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Scegli il colore della pioggia animata. Condiviso tra Channel FX e Privacy FX. |
| Stars | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Scegli il colore delle stelle animate. Condiviso tra Channel FX e Privacy FX. |
| Windows | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colore dell'animazione di transizione tra finestre. |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colore del lampeggio durante la digitazione. |

<a name="menu-chat-colours"></a>

### Messages

- **Percorso:** Menu → Colour settings → Messages

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Il tuo nick in chat. |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Testo dei tuoi messaggi nei canali. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Testo dei normali messaggi in arrivo nei canali. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Testo dei messaggi evidenziati nei canali. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Testo dei messaggi nelle conversazioni private. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Righe di azione come /me waves. |

<a name="menu-chat-events"></a>

### Events

- **Percorso:** Menu → Colour settings → Events

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Quando qualcuno entra in un canale. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Quando qualcuno esce da un canale. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Quando qualcuno si disconnette da IRC. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Quando qualcuno cambia nick. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Informazioni e modifiche del topic. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Modifiche delle modalità del canale. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Testo degli eventi kick e ban. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Separatore visivo che indica i messaggi non letti. |

<a name="menu-side-colours"></a>

### Colours

- **Percorso:** Menu → Colour settings → Sidebar
- **Percorso:** Menu → Sidebar → Colours

#### NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Intestazioni delle reti. |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Etichette delle finestre Status. |

#### CHANNELS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Canale attualmente selezionato. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Nomi degli altri canali. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Numeri delle finestre accanto ai canali. |

#### ACTIVITY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Indicatori di attività ordinaria non letta. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Indicatori dei messaggi che ti menzionano. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Indicatori dei messaggi privati. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colore usato durante il lampeggio delle notifiche. |

#### PANEL

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Controls | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Simboli di controllo della barra laterale. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Linee di separazione dei pannelli. |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Pulsante di apertura del menu. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Pulsante Privacy. |

<a name="menu-list-tints"></a>

### Nicklist

- **Percorso:** Menu → Colour settings → Nicklist

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow chat** | Scegli i colori della nicklist a destra. Follow chat segue i colori dei nick in chat (usa il tema se sono disattivati senza eccezioni); Default usa le tonalità dei ruoli predefinite; Mixed assegna colori ai nick; By rank usa Rank colours; una palette con nome o numero assegna a tutti la tonalità scelta. |
| [Rank colours](#menu-list-ranks) | Apre il sottomenu | Scegli un colore diverso per ogni ruolo. Selezionando un colore del ruolo, la lista passa a By rank. |

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colore dei nick nel gruppo dei partecipanti recenti. La lista completa mantiene i colori normali; il tuo nick usa My nick se configurato. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colore del tuo nick nella lista. |

<a name="menu-list-ranks"></a>

### Rank colours

- **Percorso:** Menu → Colour settings → Nicklist → Rank colours
- **Percorso:** Menu → Nicklist → Rank colours

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Red** | Colore degli operatori del canale. |
| Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Yellow** | Colore degli half-op, dove supportati. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Green** | Colore dei membri con voice. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours; **Grey** | Colore dei membri senza questi ruoli. |

<a name="menu-info-colours"></a>

### Info bar

- **Percorso:** Menu → Colour settings → Info bar

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow clock** | Imposta il colore generale della barra informazioni. Follow clock usa il colore dell'orologio. |

#### DETAILS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Campo rete nella barra informazioni. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Campo canale nella barra informazioni. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Campo messaggi privati. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Campo menzioni. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Campo ultima attività. |

<a name="menu-entry-colours"></a>

### Cursor & Input

- **Percorso:** Menu → Colour settings → Cursor & Input

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cursor | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Imposta il colore del cursore se il terminale lo supporta. |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colore del prompt di input. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Default** | Colore del testo digitato. |

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Typing FX | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colore del lampeggio durante la digitazione. |

<a name="menu-sidebar"></a>

### Sidebar

- **Percorso:** Menu → Sidebar

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Colours](#menu-side-colours) | Apre il sottomenu | Apri i singoli colori della barra laterale. |
| Controls | Full / Off; **Off** | Full mostra i controlli P, M e H nelle righe dei canali. Off li nasconde mantenendo i canali accessibili. |
| Accents | On / Off; **On** | Attiva gli accenti decorativi dei pannelli. |
| Blink numbers | On / Off; **On** | Permetti ai numeri delle notifiche di lampeggiare per le attività non lette. Disattivando il lampeggio, gli indicatori delle conversazioni restano disponibili. |
| Right click | Close / Manage; **Close** | Fai clic destro su un canale per chiuderlo o aprire Channel Management. Il clic destro su un PM lo chiude comunque. |
| Confirm close | On / Off; **On** | Richiedi un secondo clic destro entro 1,5 secondi per chiudere la conversazione selezionata. |

<a name="menu-nicknames"></a>

### Nicknames

- **Percorso:** Menu → Nicknames

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours; **Off** | Scegli la palette dei nick in chat. Mixed assegna colori diversi; Style segue il tema; un colore con nome o numero uniforma i nick; Off rimuove la palette generale. I colori individuali espliciti possono essere impostati anche con Off. Selezionare Off cancella le eccezioni individuali attive. L'evidenziazione nativa delle menzioni resta attiva. |
| Nick align | Left / Right; **Right** | Allinea le colonne dei nick in chat a sinistra o a destra. |
| WHOIS | Status / Active window; **Status** | Invia l'output WHOIS a Status o alla finestra da cui lo hai richiesto. Vale per i menu dei nick e i comandi WHOIS supportati. |

<a name="menu-list-options"></a>

### Nicklist

- **Percorso:** Menu → Nicklist

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Follow chat** | Scegli i colori della nicklist a destra. Follow chat segue i colori dei nick in chat (usa il tema se sono disattivati senza eccezioni); Default usa le tonalità dei ruoli predefinite; Mixed assegna colori ai nick; By rank usa Rank colours; una palette con nome o numero assegna a tutti la tonalità scelta. |
| [Rank colours](#menu-list-ranks) | Apre il sottomenu | Scegli un colore diverso per ogni ruolo. Selezionando un colore del ruolo, la lista passa a By rank. |
| Nick order | Rank / Activity; **Rank** | Rank ordina per ruolo e poi nick. Activity mostra un gruppo separato di partecipanti recenti sopra la lista completa ordinata per ruolo. |
| Activity limit | 5 / 10 / 15 / 20; **5** | Numero massimo di partecipanti recenti nel gruppo Activity, ordinati per attività. I pannelli corti ne mostrano meno per mantenere accessibile la lista completa. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min; **15 min** | Ogni partecipante recente scade individualmente dopo questo intervallo senza nuovi messaggi. L'utente resta nella lista completa. |

#### WIDTH

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Auto width | On / Off; **Off** | Adatta automaticamente la larghezza del pannello destro tra minimo e massimo configurati. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32; **16 colonne** | Larghezza fissa con Auto width disattivato; larghezza minima se attivo. Aumentandola oltre Maximum viene aumentato anche Maximum. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80; **24 colonne** | Limite superiore della larghezza in modalità automatica. Riducendolo sotto Minimum viene ridotto anche Minimum. |

<a name="menu-effects"></a>

### Effects

- **Percorso:** Menu → Effects

#### ANIMATION

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Motion | On / Off; **On** | Interruttore generale delle animazioni MATRIX. Off le sospende; anche Minimal sospende le animazioni normali. |
| [Channel FX](#menu-channel-fx) | Apre il sottomenu | Scegli e regola l'effetto nei canali attivi. |
| Privacy FX | Rain / Stars / Off; **Rain** | Scegli la sovrapposizione Privacy. Off nasconde comunque la chat e mantiene orologio e data. |

#### WINDOWS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Transitions | Window / Join / Off; **Window** | Window anima i cambi di canale tramite mouse; Join anima l'ingresso in un canale; Off disabilita le transizioni. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colore dell'animazione di transizione tra finestre. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms; **360 ms** | Durata della transizione tra finestre. Può apparire anche una durata personalizzata esistente valida nell'intervallo. |

#### KEYBOARD

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Typing FX | On / Off; **On** | Attiva il lampeggio visivo durante la digitazione. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Colore del lampeggio durante la digitazione. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms; **35 ms** | Durata del lampeggio di digitazione. Può apparire anche una durata personalizzata valida nell'intervallo. |

<a name="menu-channel-fx"></a>

### Channel FX

- **Percorso:** Menu → Effects → Channel FX

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mode | Rain / Stars / Off; **Rain** | Scegli l'effetto decorativo del canale. Si applica alle viste dei canali attivi; modificare solo le impostazioni Rain o Stars non cambia l'effetto scelto. |
| [Rain](#menu-rain-options) | Apre il sottomenu | Regola colore, velocità e densità della pioggia. |
| [Stars](#menu-star-options) | Apre il sottomenu | Regola aspetto e animazione delle stelle. |

<a name="menu-rain-options"></a>

### Rain

- **Percorso:** Menu → Effects → Channel FX → Rain

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Scegli il colore della pioggia animata. Condiviso tra Channel FX e Privacy FX. |
| Speed | Slow / Normal / Fast; **Normal** | Velocità di movimento delle colonne di pioggia. |
| Density | Light / Normal / Heavy; **Normal** | Numero di colonne di pioggia visualizzate. |

<a name="menu-star-options"></a>

### Stars

- **Percorso:** Menu → Effects → Channel FX → Stars

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours; **Style** | Scegli il colore delle stelle animate. Condiviso tra Channel FX e Privacy FX. |
| Brightness | Normal / Soft / Bright; **Normal** | Intensità massima del bagliore delle stelle. |
| Frequency | Normal / Rare / Often; **Normal** | Frequenza con cui appaiono nuovi bagliori. |
| Twinkle speed | Normal / Slow / Fast; **Normal** | Velocità con cui le stelle si illuminano e svaniscono. |
| Star density | Normal / Light / Heavy; **Normal** | Numero di stelle visualizzate. |

<a name="menu-close-read"></a>

### Close read PMs

- **Percorso:** Menu → Close read PMs

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Torna indietro senza chiudere i PM. |
| Close read PMs | Azione | Mantieni aperti i PM non letti e chiudi quelli letti su tutte le reti. |

<a name="menu-close-all"></a>

### Close all PMs

- **Percorso:** Menu → Close all PMs

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Torna indietro senza chiudere i PM. |
| Close all PMs | Azione | Chiudi ogni PM aperto su tutte le reti, compresi quelli non letti. |

<a name="menu-guard"></a>

### Msg Guard

- **Percorso:** Menu → Msg Guard

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Protection](#menu-guard-power) | Apre il sottomenu | Scegli se Msg Guard è attivo. |
| [CTCP mode / CTCP paused](#menu-guard-ctcp) | Apre il sottomenu | Scegli il filtro delle richieste tra client. La modalità CTCP salvata è sospesa quando Protection è disattivato. |
| [Status](#menu-guard-status) | Apre il sottomenu | Leggi le soglie correnti e i blocchi attivi. |

#### ACTIONS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Unlock](#menu-guard-unlock) | Apre il sottomenu | Azzera blocchi e contatori del guard su tutte le reti. |
| [Purge PMs](#menu-guard-purge) | Apre il sottomenu | Chiudi tutte le chat private su tutte le reti. |

<a name="menu-guard-power"></a>

### Protection

- **Percorso:** Menu → Msg Guard → Protection

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| On | Azione | Attiva la protezione (impostazione di fabbrica). |
| [Off](#menu-guard-off) | Apre il sottomenu | Disattiva la protezione solo dopo conferma; azzera i blocchi e i contatori correnti. |

<a name="menu-guard-off"></a>

### Off

- **Percorso:** Menu → Msg Guard → Protection → Off

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Lascia invariata la protezione. |
| Disable guard | Azione | Disattiva la protezione e azzera i blocchi. |

<a name="menu-guard-ctcp"></a>

### CTCP mode / CTCP paused

- **Percorso:** Menu → Msg Guard → CTCP mode / CTCP paused

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Apre il sottomenu | Impostazione predefinita. Limita le richieste tecniche e rifiuta quelle non attendibili, salvo diagnostica sicura come PING e VERSION. |
| [Limit](#menu-ctcp-limit) | Apre il sottomenu | Limita il tasso delle richieste CTCP tecniche. Le nuove richieste DCC non attendibili possono comunque essere bloccate. |
| [Block](#menu-ctcp-block) | Apre il sottomenu | Blocca le richieste CTCP tecniche in ingresso gestite dal guard, nel rispetto dei percorsi di risposta consentiti o tracciati. |
| [Off](#menu-ctcp-off) | Apre il sottomenu | Disabilita il filtro CTCP tecnico. La protezione ordinaria dei PM rimane indipendente. |

<a name="menu-ctcp-strict"></a>

### Strict

- **Percorso:** Menu → Msg Guard → CTCP mode / CTCP paused → Strict

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Strict | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-ctcp-limit"></a>

### Limit

- **Percorso:** Menu → Msg Guard → CTCP mode / CTCP paused → Limit

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Limit | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-ctcp-block"></a>

### Block

- **Percorso:** Menu → Msg Guard → CTCP mode / CTCP paused → Block

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Block | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-ctcp-off"></a>

### Off

- **Percorso:** Menu → Msg Guard → CTCP mode / CTCP paused → Off

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Off | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-guard-status"></a>

### Status

- **Percorso:** Menu → Msg Guard → Status

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Protection | Sola lettura; **On** | Stato corrente della protezione. |

#### PM / NOTICE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| New senders | Sola lettura; **4/1s** | Soglia di massa per nuovi mittenti. |
| Per sender | Sola lettura; **8/3s** | Soglia dei messaggi per mittente. |
| Mass block | Sola lettura; **60s** | Durata del blocco di massa. |
| Max PMs | Sola lettura; **40** | Soglia del numero massimo di query. |
| Flood cleanup | Sola lettura; **On** | Chiudi automaticamente le query create dal flood. |

#### CTCP

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mode / Paused | Sola lettura; **Strict** | Modalità CTCP corrente. |
| Senders | Sola lettura; **4/1s** | Soglia CTCP per nuovi mittenti. |
| Per sender | Sola lettura; **3/10s** | Soglia CTCP per mittente. |
| Mass block | Sola lettura; **60s** | Durata del blocco CTCP di massa. |
| PING/VER | Sola lettura; **On** | Consenti richieste diagnostiche sicure entro i limiti del guard. |

#### NETWORK LOCKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| PM | Sola lettura | Riepilogo corrente dei blocchi PM. |
| CTCP | Sola lettura | Riepilogo corrente dei blocchi CTCP. |
| < Back | Azione | Torna a Msg Guard. |

<a name="menu-guard-unlock"></a>

### Unlock

- **Percorso:** Menu → Msg Guard → Unlock

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni i blocchi esistenti. |
| Clear all blocks | Azione | Azzera tutti i contatori e i blocchi del guard. |

<a name="menu-guard-purge"></a>

### Purge PMs

- **Percorso:** Menu → Msg Guard → Purge PMs

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni aperti i PM. |
| Close all PMs | Azione | Chiudi tutte le conversazioni PM aperte. |

<a name="menu-away-options"></a>

### Away

- **Percorso:** Menu → Away

#### AUTOMATIC

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Auto Away | On / Off; **Off** | Segnala lo stato Away dopo il periodo di inattività. Inviare un messaggio al canale o /me termina l'Away automatico. |
| Idle time | 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480 min; **60 min** | Tempo di inattività prima di Auto Away. Può essere offerto anche un valore personalizzato positivo esistente. |
| Away reason | Editor testo (vedi editor del testo Away); **Away (testo personalizzato vuoto)** | Imposta il motivo Away inviato a IRC. L'[editor del testo Away](#menu-away-edit) offre Save, Use default e Cancel. Usa testo semplice su una sola riga, massimo 220 byte UTF-8. |

#### NOTIFICATIONS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Auto NOTICE | On / Off; **On** | Invia automaticamente un NOTICE privato a chi ti menziona mentre sei assente. I limiti di frequenza riducono lo spam. |
| Reply to PM | On / Off; **Off** | Rispondi automaticamente anche ai messaggi privati durante l'assenza, in base ad Auto NOTICE e alla protezione flood. |
| NOTICE text | Editor testo (vedi editor del testo Away); **I'm currently away. (testo personalizzato vuoto)** | Scegli il testo della risposta Away automatica. Usa l'[editor del testo Away](#menu-away-edit). Stesso limite di una riga e 220 byte. |
| Include reason | On / Off; **Off** | Aggiungi il motivo Away ai NOTICE automatici quando opportuno. Questo può rivelare il motivo ad altre persone. |

#### REPORT

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Unread PMs | On / Off; **On** | Includi i messaggi privati non letti nel rapporto al tuo ritorno. |
| Message text | On / Off; **On** | Conserva il testo dei messaggi per il rapporto Away anziché solo il riepilogo. |

<a name="menu-cycle-options"></a>

### Auto cycle

- **Percorso:** Menu → Auto cycle

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Rejoin on kick | On / Off; **Off** | Tenta di rientrare nel canale dopo un kick, con protezione contro tentativi ripetuti. Ban e permessi IRC possono impedirlo. |
| Alone, no op | On / Off; **Off** | Tenta di uscire e rientrare in un canale quando sei l'unico membro e non sei operatore. Salta canali protetti con invito o chiave. Ottenere op non è garantito. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s; **5 s** | Tempo di attesa prima del ciclo o rientro automatico. Controlli aggiuntivi possono ritardare o annullare l'operazione. |

<a name="menu-logs"></a>

### Logs

- **Percorso:** Menu → Logs

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Logging | On / Off; **Off** | Attiva i log testuali locali di MATRIX. Se il logging segnala Error, controlla spazio e permessi. |

#### RECORD

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Channels | On / Off; **On** | Registra le conversazioni dei canali. |
| Private messages | On / Off; **On** | Registra le normali conversazioni private. MATRIX salta i target di servizi IRC conosciuti e i prefissi di autenticazione riconosciuti. Evita di condividere testo sensibile: il filtro non garantisce la riservatezza. |
| Channel events | On / Off; **On** | Registra gli eventi dei canali. |
| Network status | On / Off; **On** | Registra i messaggi di stato. |

#### PRIVACY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Hidden channels | On / Off; **Off** | Includi i canali mascherati con Hide. Privacy da sola non sospende il logging. |

#### STORAGE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Rotation](#menu-rotation) | Apre il sottomenu | Scegli come suddividere i file per data. |
| [Retention](#menu-retention) | Apre il sottomenu | Scegli per quanto tempo MATRIX conserva i log. |
| [Log details](#menu-details) | Apre il sottomenu | Mostra informazioni correnti su logging e spazio. |

<a name="menu-rotation"></a>

### Rotation

- **Percorso:** Menu → Logs → Rotation

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Daily | Select; **Default** | Separa i file per giorno. |
| Monthly | Azione | Separa i file per mese. |
| Single | Azione | Usa un unico log continuo per destinazione. |

<a name="menu-retention"></a>

### Retention

- **Percorso:** Menu → Logs → Retention

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Forever | Select; **Default** | Non eliminare automaticamente i vecchi log. |
| [7 days](#menu-keep-7) | Apre il sottomenu | Conserva i log per questo numero di giorni; una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [30 days](#menu-keep-30) | Apre il sottomenu | Conserva i log per questo numero di giorni; una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [90 days](#menu-keep-90) | Apre il sottomenu | Conserva i log per questo numero di giorni; una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [180 days](#menu-keep-180) | Apre il sottomenu | Conserva i log per questo numero di giorni; una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [365 days](#menu-keep-365) | Apre il sottomenu | Conserva i log per questo numero di giorni; una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |

<a name="menu-keep-7"></a>

### 7 days

- **Percorso:** Menu → Logs → Retention → 7 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 7 giorni; le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-30"></a>

### 30 days

- **Percorso:** Menu → Logs → Retention → 30 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 30 giorni; le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-90"></a>

### 90 days

- **Percorso:** Menu → Logs → Retention → 90 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 90 giorni; le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-180"></a>

### 180 days

- **Percorso:** Menu → Logs → Retention → 180 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 180 giorni; le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-365"></a>

### 365 days

- **Percorso:** Menu → Logs → Retention → 365 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 365 giorni; le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-details"></a>

### Log details

- **Percorso:** Menu → Logs → Log details

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Logging | Sola lettura | Stato corrente: On, Off o Error. |
| Networks | Sola lettura | Numero di reti registrate nei log. |
| Channels | Sola lettura | Numero di canali registrati nei log. |
| PM | Sola lettura | Numero di conversazioni private registrate nei log. |
| Today (session) | Sola lettura | Byte scritti oggi in questa sessione. |
| Total | Sola lettura | Spazio totale conteggiato dei log. |
| Rotation | Sola lettura | Rotazione corrente dei file. |
| Keep | Sola lettura | Durata di conservazione corrente. |
| Errors | Sola lettura | Numero di errori del logging. |
| Skipped | Sola lettura | Voci o file saltati durante la scansione. |
| Refresh | Azione | Scrivi i log ancora in attesa e riesamina lo spazio. Le directory grandi possono richiedere tempo. |

<a name="menu-screen-settings"></a>

### GNU Screen

- **Percorso:** Menu → GNU Screen

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nicklist | Screen / Off; **Screen** | Mostra o nascondi la nicklist a destra di GNU Screen. Questa riga è omessa se è attiva la nicklist FIFO separata. |
| Transitions | On / Off; **On** | Consenti transizioni tra finestre in GNU Screen, purché le impostazioni generali lo permettano. |
| Typing FX | On / Off; **On** | Consenti gli effetti di digitazione in GNU Screen se gli effetti globali e le animazioni sono attivi. |

<a name="menu-profile-new"></a>

### Save As

- **Percorso:** Menu → Save As

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Type profile name | 1–16 caratteri: a–z, 0–9, _ o -; primo carattere alfanumerico | Inserisci un nome univoco. L'input viene convertito in minuscolo. |
| Save | Azione | Salva le impostazioni correnti con questo nome. |
| Cancel | Azione | Esci dall'editor senza salvare. |

<a name="menu-profile-load"></a>

### Load Matrix

- **Percorso:** Menu → Load Matrix

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Saved profile name | Azione | Ripristina il profilo salvato selezionato. Il profilo attivo è indicato da *. All'avvio viene caricato l'ultimo profilo selezionato. |
| No profiles yet | Sola lettura | Mostrato quando l'elenco è vuoto. |

<a name="menu-profiles"></a>

### Manage profiles

- **Percorso:** Menu → Manage profiles

#### ACTIVE PROFILE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Active profile name | Sola lettura | Mostra il profilo attivo o lo stato di fabbrica/non associato. |
| [Rename profile](#menu-profile-rename) | Apre il sottomenu | Seleziona un profilo con nome da rinominare. |
| [Delete profile](#menu-profile-delete) | Apre il sottomenu | Seleziona un profilo con nome da eliminare. |
| [Import colours](#menu-profile-legacy) | Apre il sottomenu | Appare solo se sono disponibili vecchi temi salvati. Importa i colori senza sostituire le altre preferenze. |
| [Factory reset](#menu-profile-reset) | Apre il sottomenu | Ripristina default alle impostazioni iniziali di MATRIX. Gli altri profili rimangono salvati. |

<a name="menu-profile-rename"></a>

### Rename profile

- **Percorso:** Menu → Manage profiles → Rename profile

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| default (locked) | Sola lettura | Non è possibile rinominare default. |
| [Saved profile name](#menu-profile-rename-edit) | Apre il sottomenu | Scegli un profilo diverso da default. |

<a name="menu-profile-rename-edit"></a>

### Rename profile — editor

- **Percorso:** Menu → Manage profiles → Rename profile → Saved profile name

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Profile name | Stesse regole dei nomi di Save As | Inserisci il nuovo nome. |
| Rename | Azione | Rinomina il profilo selezionato. |
| Cancel | Azione | Mantieni il nome originale. |

<a name="menu-profile-delete"></a>

### Delete profile

- **Percorso:** Menu → Manage profiles → Delete profile

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| default (locked) | Sola lettura | Non è possibile eliminare default. |
| [Saved profile name](#menu-profile-delete-confirm) | Apre il sottomenu | Seleziona il profilo da eliminare. |

<a name="menu-profile-delete-confirm"></a>

### Delete profile?

- **Percorso:** Menu → Manage profiles → Delete profile → Saved profile name

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni il profilo. |
| Yes, delete | Azione | Elimina definitivamente il profilo selezionato. Se è attivo, carica o crea default; se era selezionato all'avvio, il prossimo avvio userà default. |

<a name="menu-profile-legacy"></a>

### Import colours

- **Percorso:** Menu → Manage profiles → Import colours

#### OLD THEMES

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Saved theme name](#menu-profile-legacy-apply) | Apre il sottomenu | Seleziona un vecchio tema. |
| No saved colours | Sola lettura | Mostrato se non ce ne sono. |

<a name="menu-profile-legacy-apply"></a>

### Import colours — confirmation

- **Percorso:** Menu → Manage profiles → Import colours → Saved theme name

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Lascia invariati i colori. |
| Apply colours | Azione | Applica soltanto le impostazioni dei colori del vecchio tema. Usa Save Matrix per conservarle nel profilo completo. |

<a name="menu-profile-reset"></a>

### Factory reset

- **Percorso:** Menu → Manage profiles → Factory reset

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Lascia invariate le preferenze correnti. |
| Reset default | Azione | Ripristina default alle impostazioni di fabbrica e disattiva Auto Save. Gli altri profili salvati sono mantenuti. |

<a name="menu-channel-manage"></a>

### Channel Management ([i])

- **Percorso:** Channel Management ([i])

#### CHANNEL

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Information](#menu-cm-info) | Apre il sottomenu | Mostra dettagli del canale e topic. |
| [Modes](#menu-cm-modes) | Apre il sottomenu | Visualizza o modifica le modalità del canale supportate. |
| [Edit topic](#menu-cm-topic) | Apre il sottomenu | Modifica il topic del canale se consentito. Altrimenti appare Locked. |

#### ACCESS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Ban list](#menu-cm-b) | Apre il sottomenu | Visualizza o gestisci le maschere +b. |
| [Exceptions +e](#menu-cm-e) | Apre il sottomenu | Visualizza o gestisci le eccezioni ai ban se supportate. |
| [Invite except. +I](#menu-cm-i) | Apre il sottomenu | Visualizza o gestisci le eccezioni agli inviti se supportate. |

#### PEOPLE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Operators](#menu-cm-ops) | Apre il sottomenu | Mostra operatori e utenti con voice; fai clic su un nick per le sue azioni. |
| [Statistics](#menu-cm-stats) | Apre il sottomenu | Mostra l'attività del canale nella sessione locale. |

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| View only | Sola lettura | Mostrato quando non hai il permesso di modificare topic o modalità. |

<a name="menu-cm-info"></a>

### Channel information

- **Percorso:** Channel Management ([i]) → Information

#### CHANNEL

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Network / channel | Sola lettura | Identità del canale selezionato. |
| Access | Sola lettura | Il tuo ruolo, Operator o Member. |
| Users | Sola lettura | Numero di utenti. |
| Operators | Sola lettura | Numero di operatori. |
| Voiced | Sola lettura | Numero di utenti con voice. |
| Modes | Sola lettura | Modalità correnti del canale. |
| Key | Sola lettura | Mascherata come ****** se impostata, altrimenti Off. |
| Limit | Sola lettura | Limite corrente di utenti o Off. |

#### TOPIC

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Topic text | Sola lettura | Topic corrente o (empty). |
| Set by | Sola lettura | Autore del topic, se noto. |
| [Edit topic](#menu-cm-topic) | Apre il sottomenu | Apri l'editor del topic se hai il permesso di modificarlo. |

<a name="menu-cm-topic"></a>

### Edit topic

- **Percorso:** Channel Management ([i]) → Information → Edit topic
- **Percorso:** Channel Management ([i]) → Edit topic

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| TYPE HERE | Testo semplice; **Topic corrente** | Modifica il topic corrente. Usa Clear per rimuoverlo intenzionalmente. La formattazione IRC esistente viene rimossa se il topic cambia. Si applicano TOPICLEN e i limiti di lunghezza delle righe del server. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Convalida la modifica e mostra esattamente il canale e l'azione proposta. Anche Enter apre Review. |
| [ Clear ] | Azione | Svuota l'editor (Ctrl+U). |
| [ Cancel ] | Azione | Annulla la modifica (Ctrl+G). |

<a name="menu-cm-review"></a>

### Review channel changes

- **Percorso:** Channel Management ([i]) → Information → Edit topic → [ Review ]
- **Percorso:** Channel Management ([i]) → Modes → [ Review ]
- **Percorso:** Channel Management ([i]) → Modes → Set key → [ Review ]
- **Percorso:** Channel Management ([i]) → Modes → Remove key → [ Review ]
- **Percorso:** Channel Management ([i]) → Modes → Set limit → [ Review ]
- **Percorso:** Channel Management ([i]) → Modes → Remove limit → Review (opens directly)
- **Percorso:** Channel Management ([i]) → Edit topic → [ Review ]
- **Percorso:** Channel Management ([i]) → Ban list → Add ban → [ Review ]
- **Percorso:** Channel Management ([i]) → Ban list → Mask → Remove ban → Review
- **Percorso:** Channel Management ([i]) → Exceptions +e → Add exception → [ Review ]
- **Percorso:** Channel Management ([i]) → Exceptions +e → Mask → Remove exception → Review
- **Percorso:** Channel Management ([i]) → Invite except. +I → Add exception → [ Review ]
- **Percorso:** Channel Management ([i]) → Invite except. +I → Mask → Remove exception → Review

#### TARGET

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Network / channel | Sola lettura | Verifica che l'operazione proposta riguardi il canale desiderato. |

#### CURRENT (topic edits only)

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Topic corrente | Sola lettura | Topic esistente e avviso sulla formattazione quando applicabile. |

#### PROPOSED CHANGE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Action and detail | Sola lettura | Mostra il topic, la stringa di modalità, la maschera, il limite o la chiave nascosta previsti. |
| [ Cancel ] | Azione | Torna senza inviare la modifica. |
| [ Confirm ] | Azione | Invia soltanto dopo aver visualizzato l'ultima pagina di Review e quelle precedenti. Non disponibile se la convalida fallisce. Attendi la risposta del server IRC. |

<a name="menu-cm-modes"></a>

### Channel modes

- **Percorso:** Channel Management ([i]) → Modes

#### CHANNEL MODES

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Confirm changes | On / Off; **On** | On prepara le modifiche ordinarie dei flag, contrassegnate da *, per Review. Off invia direttamente al clic le modifiche dei flag supportati. Disabilitato quando esiste una modifica in sospeso. Chiave, limite, topic ed elenchi di accesso richiedono comunque Review. |
| +i Invite only | On / Off | Richiedi un invito o un'eccezione agli inviti valida per entrare. |
| +m Moderated | On / Off | Solo gli utenti autorizzati a parlare (normalmente op e utenti con voice) possono scrivere. |
| +n No external | On / Off | Impedisci a chi è fuori dal canale di inviarvi messaggi. |
| +p Private | On / Off | Limita la visibilità pubblica del canale secondo le regole del server. MATRIX tratta +p e +s come mutuamente esclusivi. |
| +s Secret | On / Off | Nascondi il canale dagli elenchi pubblici ordinari, secondo le regole del server. MATRIX rimuove +p se necessario. |
| +t Topic lock | On / Off | Limita la modifica del topic agli operatori del canale. |

#### PENDING (when staged changes exist)

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Pending mode string | Sola lettura | Mostra ciò che verrà inviato, ad esempio +im o -p+s. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Controlla la stringa di modalità proposta e la destinazione prima di applicarla. |
| [ Reset ] | Azione | Scarta le modifiche in sospeso e aggiorna lo stato originale delle modalità. |

#### ACCESS (when no staged changes exist)

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Channel key | Sola lettura | Mostra la chiave mascherata o Off. |
| [Set key](#menu-cm-key) | Apre il sottomenu | Imposta una nuova chiave del canale quando +k non è presente. |
| [Remove key](#menu-cm-remove-key) | Apre il sottomenu | Rimuovi la chiave esistente; apre direttamente Review se nota, altrimenti l'editor Current key. |
| User limit | Sola lettura | Mostra il limite o Off. |
| [Set limit](#menu-cm-limit) | Apre il sottomenu | Imposta un limite positivo di utenti del canale. |
| [Remove limit](#menu-cm-unlimit) | Apre il sottomenu | Rimuovi +l quando è impostato; apre direttamente Review. |

<a name="menu-cm-key"></a>

### New key

- **Percorso:** Channel Management ([i]) → Modes → Set key

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| TYPE HERE | Testo semplice; **Vuoto** | Digita una chiave. Spazi, virgole, due punti e un singolo * non sono validi. Si applicano KEYLEN del server e i limiti di lunghezza IRC. È mascherata sullo schermo. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Convalida la modifica e mostra esattamente il canale e l'azione proposta. Anche Enter apre Review. |
| [ Clear ] | Azione | Svuota l'editor (Ctrl+U). |
| [ Cancel ] | Azione | Annulla la modifica (Ctrl+G). |

<a name="menu-cm-remove-key"></a>

### Current key / Review

- **Percorso:** Channel Management ([i]) → Modes → Remove key

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| TYPE HERE | Testo semplice; **Chiave corrente se nota** | Rimuovi la chiave corrente; se nota, MATRIX può passare direttamente a Review con la chiave già fornita. Rimane mascherata. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Convalida la modifica e mostra esattamente il canale e l'azione proposta. Anche Enter apre Review. |
| [ Clear ] | Azione | Svuota l'editor (Ctrl+U). |
| [ Cancel ] | Azione | Annulla la modifica (Ctrl+G). |

<a name="menu-cm-limit"></a>

### User limit

- **Percorso:** Channel Management ([i]) → Modes → Set limit

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| TYPE HERE | Intero 1–2147483647; **Limite corrente o vuoto** | Digita il numero massimo di membri consentiti. Il server può imporre un limite minore. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Convalida la modifica e mostra esattamente il canale e l'azione proposta. Anche Enter apre Review. |
| [ Clear ] | Azione | Svuota l'editor (Ctrl+U). |
| [ Cancel ] | Azione | Annulla la modifica (Ctrl+G). |

<a name="menu-cm-unlimit"></a>

### Remove limit — Review

- **Percorso:** Channel Management ([i]) → Modes → Remove limit

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Review (opens directly)](#menu-cm-review) | Apre il sottomenu | Controlla la rimozione del limite utenti esistente (-l). |

<a name="menu-cm-b"></a>

### Ban list

- **Percorso:** Channel Management ([i]) → Ban list

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Loading... | Sola lettura | Mostrato mentre viene recuperato l'elenco dal server. |
| Refresh | Azione | Recupera l'elenco corrente dal server. |
| [Add ban](#menu-cm-add-b) | Apre il sottomenu | Apri l'editor della maschera (solo operatori, lista pronta). |

#### MASKS +b

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| No entries | Sola lettura | Mostrato quando l'elenco corrente è vuoto. |
| [Mask](#menu-cm-entry-b) | Apre il sottomenu | Fai clic su una maschera esistente per mostrarne autore e orario. |

<a name="menu-cm-add-b"></a>

### Add ban

- **Percorso:** Channel Management ([i]) → Ban list → Add ban

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Vuoto** | Inserisci una maschera nel formato nick!user@host, ad esempio SomeNick!*@*. L'elenco deve essere aggiornato e le maschere duplicate vengono rifiutate. Con wildcard ampie, considera chi ne sarà interessato. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Convalida la modifica e mostra esattamente il canale e l'azione proposta. Anche Enter apre Review. |
| [ Clear ] | Azione | Svuota l'editor (Ctrl+U). |
| [ Cancel ] | Azione | Annulla la modifica (Ctrl+G). |

<a name="menu-cm-entry-b"></a>

### Selected ban

- **Percorso:** Channel Management ([i]) → Ban list → Mask

#### MASK +b

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mask | Sola lettura | Maschera selezionata del server. |

#### SET BY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Setter | Sola lettura | Chi ha aggiunto la maschera, se noto. |
| Date and time | Sola lettura | Quando è stata aggiunta, se il server lo indica. |
| [Remove ban](#menu-cm-remove-b) | Apre il sottomenu | Apri direttamente Review per rimuovere questa maschera; disponibile agli operatori se la voce è ancora attuale. |

<a name="menu-cm-remove-b"></a>

### Remove ban — Review

- **Percorso:** Channel Management ([i]) → Ban list → Mask → Remove ban

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Review](#menu-cm-review) | Apre il sottomenu | Controlla la rimozione della maschera esatta selezionata. |

<a name="menu-cm-e"></a>

### Exceptions

- **Percorso:** Channel Management ([i]) → Exceptions +e

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Loading... | Sola lettura | Mostrato mentre viene recuperato l'elenco dal server. |
| Refresh | Azione | Recupera l'elenco corrente dal server. |
| [Add exception](#menu-cm-add-e) | Apre il sottomenu | Apri l'editor della maschera (solo operatori, lista pronta). |

#### MASKS +e

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| No entries | Sola lettura | Mostrato quando l'elenco corrente è vuoto. |
| [Mask](#menu-cm-entry-e) | Apre il sottomenu | Fai clic su una maschera esistente per mostrarne autore e orario. |

<a name="menu-cm-add-e"></a>

### Add ban exception

- **Percorso:** Channel Management ([i]) → Exceptions +e → Add exception

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Vuoto** | Inserisci una maschera nel formato nick!user@host, ad esempio SomeNick!*@*. L'elenco deve essere aggiornato e le maschere duplicate vengono rifiutate. Con wildcard ampie, considera chi ne sarà interessato. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Convalida la modifica e mostra esattamente il canale e l'azione proposta. Anche Enter apre Review. |
| [ Clear ] | Azione | Svuota l'editor (Ctrl+U). |
| [ Cancel ] | Azione | Annulla la modifica (Ctrl+G). |

<a name="menu-cm-entry-e"></a>

### Selected ban exception

- **Percorso:** Channel Management ([i]) → Exceptions +e → Mask

#### MASK +e

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mask | Sola lettura | Maschera selezionata del server. |

#### SET BY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Setter | Sola lettura | Chi ha aggiunto la maschera, se noto. |
| Date and time | Sola lettura | Quando è stata aggiunta, se il server lo indica. |
| [Remove exception](#menu-cm-remove-e) | Apre il sottomenu | Apri direttamente Review per rimuovere questa maschera; disponibile agli operatori se la voce è ancora attuale. |

<a name="menu-cm-remove-e"></a>

### Remove ban exception — Review

- **Percorso:** Channel Management ([i]) → Exceptions +e → Mask → Remove exception

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Review](#menu-cm-review) | Apre il sottomenu | Controlla la rimozione della maschera esatta selezionata. |

<a name="menu-cm-i"></a>

### Invite exceptions

- **Percorso:** Channel Management ([i]) → Invite except. +I

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Loading... | Sola lettura | Mostrato mentre viene recuperato l'elenco dal server. |
| Refresh | Azione | Recupera l'elenco corrente dal server. |
| [Add exception](#menu-cm-add-i) | Apre il sottomenu | Apri l'editor della maschera (solo operatori, lista pronta). |

#### MASKS +I

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| No entries | Sola lettura | Mostrato quando l'elenco corrente è vuoto. |
| [Mask](#menu-cm-entry-i) | Apre il sottomenu | Fai clic su una maschera esistente per mostrarne autore e orario. |

<a name="menu-cm-add-i"></a>

### Add invite exception

- **Percorso:** Channel Management ([i]) → Invite except. +I → Add exception

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| TYPE HERE | nick!user@host; **Vuoto** | Inserisci una maschera nel formato nick!user@host, ad esempio SomeNick!*@*. L'elenco deve essere aggiornato e le maschere duplicate vengono rifiutate. Con wildcard ampie, considera chi ne sarà interessato. |
| [\[ Review \]](#menu-cm-review) | Apre il sottomenu | Convalida la modifica e mostra esattamente il canale e l'azione proposta. Anche Enter apre Review. |
| [ Clear ] | Azione | Svuota l'editor (Ctrl+U). |
| [ Cancel ] | Azione | Annulla la modifica (Ctrl+G). |

<a name="menu-cm-entry-i"></a>

### Selected invite exception

- **Percorso:** Channel Management ([i]) → Invite except. +I → Mask

#### MASK +I

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mask | Sola lettura | Maschera selezionata del server. |

#### SET BY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Setter | Sola lettura | Chi ha aggiunto la maschera, se noto. |
| Date and time | Sola lettura | Quando è stata aggiunta, se il server lo indica. |
| [Remove exception](#menu-cm-remove-i) | Apre il sottomenu | Apri direttamente Review per rimuovere questa maschera; disponibile agli operatori se la voce è ancora attuale. |

<a name="menu-cm-remove-i"></a>

### Remove invite exception — Review

- **Percorso:** Channel Management ([i]) → Invite except. +I → Mask → Remove exception

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Review](#menu-cm-review) | Apre il sottomenu | Controlla la rimozione della maschera esatta selezionata. |

<a name="menu-cm-ops"></a>

### Operators and voiced users

- **Percorso:** Channel Management ([i]) → Operators

#### OPERATORS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [@nickname](#menu-nick-menu) | Apre il sottomenu | Seleziona un operatore attuale per aprire il suo menu nick. |

#### VOICED

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [+nickname](#menu-nick-menu) | Apre il sottomenu | Seleziona un membro con voice per aprire il suo menu nick. |

<a name="menu-nick-menu"></a>

### Nickname context menu

- **Percorso:** Channel Management ([i]) → Operators → @nickname
- **Percorso:** Channel Management ([i]) → Operators → +nickname
- **Percorso:** Nickname context menu

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Query | Azione | Apri una chat privata con il nick selezionato. |
| WHOIS | Azione | Richiedi informazioni sull'utente; l'output segue Menu → Nicknames → WHOIS. |
| Ping | Azione | Invia una richiesta CTCP PING per misurare il tempo di risposta. |
| Version | Azione | Richiedi la versione del client IRC dell'utente. |
| [Nick colour >](#menu-nick-colour) | Apre il sottomenu | Assegna o rimuovi un colore solo per questo nick su questa connessione. |
| Copy nick | Azione | Richiedi la copia del nick negli appunti del terminale. Il terminale può rifiutare scritture OSC 52; la selezione con Shift è un'alternativa. |
| [Ignore >](#menu-ignore) | Apre il sottomenu | Scegli i tipi di messaggio da ignorare per questo nick su questa connessione. |
| [Kick...](#menu-kick) | Apre il sottomenu | Rimuovi il nick dal canale dopo conferma; richiede permessi da operatore. |
| [Op... / Deop...](#menu-nick-op) | Apre il sottomenu | Concedi o rimuovi lo stato operatore del membro selezionato. L'opzione visibile dipende dal ruolo corrente. |
| [Voice... / Devoice...](#menu-nick-voice) | Apre il sottomenu | Concedi o rimuovi voice al membro selezionato. |
| Close | Azione | Chiudi il menu nick. Anche [x] nel titolo lo chiude. |

<a name="menu-nick-colour"></a>

### Individual nick colour

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Nick colour >
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Nick colour >
- **Percorso:** Nickname context menu → Nick colour >

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green; **Auto** | Auto rimuove la personalizzazione. Style segue il tema; un colore con nome o numero imposta questo nick individualmente. Il menu resta aperto durante l'anteprima. Il titolo [List] indica colore solo per la lista. Selezionare un colore riattiva quel nick dopo un cambio di stile. |

<a name="menu-ignore"></a>

### Ignore >

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore >
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore >
- **Percorso:** Nickname context menu → Ignore >

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Back | Azione | Torna al menu nick. |
| On network | Sola lettura | La connessione esatta a cui si applica il filtro. |
| [Private messages](#menu-ig-msgs) | Apre il sottomenu | Attiva o disattiva il filtro per questo tipo di messaggio. [x] significa attualmente ignorato. |
| [Channel text](#menu-ig-public) | Apre il sottomenu | Attiva o disattiva il filtro per questo tipo di messaggio. [x] significa attualmente ignorato. |
| [Notices](#menu-ig-notices) | Apre il sottomenu | Attiva o disattiva il filtro per questo tipo di messaggio. [x] significa attualmente ignorato. |
| [CTCP](#menu-ig-ctcps) | Apre il sottomenu | Attiva o disattiva il filtro per questo tipo di messaggio. [x] significa attualmente ignorato. |
| [Actions (/me)](#menu-ig-actions) | Apre il sottomenu | Attiva o disattiva il filtro per questo tipo di messaggio. [x] significa attualmente ignorato. |
| [Ignore all...](#menu-ig-all) | Apre il sottomenu | Ignora tutti i livelli dei messaggi per questo nick, se disponibili. |
| [Clear filters...](#menu-ig-clear) | Apre il sottomenu | Rimuovi tutti i filtri dalla regola semplice corrispondente, se esiste. |

<a name="menu-ig-msgs"></a>

### Ignore — Private messages

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore > → Private messages
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore > → Private messages
- **Percorso:** Nickname context menu → Ignore > → Private messages

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-public"></a>

### Ignore — Channel text

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore > → Channel text
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore > → Channel text
- **Percorso:** Nickname context menu → Ignore > → Channel text

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-notices"></a>

### Ignore — Notices

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore > → Notices
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore > → Notices
- **Percorso:** Nickname context menu → Ignore > → Notices

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-ctcps"></a>

### Ignore — CTCP

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore > → CTCP
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore > → CTCP
- **Percorso:** Nickname context menu → Ignore > → CTCP

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-actions"></a>

### Ignore — Actions

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore > → Actions (/me)
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore > → Actions (/me)
- **Percorso:** Nickname context menu → Ignore > → Actions (/me)

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-all"></a>

### Ignore — Ignore all

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore > → Ignore all...
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore > → Ignore all...
- **Percorso:** Nickname context menu → Ignore > → Ignore all...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-clear"></a>

### Ignore — Clear filters

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Ignore > → Clear filters...
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Ignore > → Clear filters...
- **Percorso:** Nickname context menu → Ignore > → Clear filters...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-kick"></a>

### Kick...

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Kick...
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Kick...
- **Percorso:** Nickname context menu → Kick...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Non fare nulla. |
| From channel | Sola lettura | Conferma il canale selezionato. |
| Confirm kick | Azione | Espelli il membro selezionato attuale se il permesso è ancora valido. |

<a name="menu-nick-op"></a>

### Op / Deop confirmation

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Op... / Deop...
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Op... / Deop...
- **Percorso:** Nickname context menu → Op... / Deop...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Back | Azione | Torna senza cambiare ruolo. |
| On channel | Sola lettura | Canale di destinazione. |
| Confirm Op | Azione | Invia +o per questo membro se ancora consentito. |
| Confirm Deop | Azione | Invia -o per questo membro se ancora consentito. |

<a name="menu-nick-voice"></a>

### Voice / Devoice confirmation

- **Percorso:** Channel Management ([i]) → Operators → @nickname → Voice... / Devoice...
- **Percorso:** Channel Management ([i]) → Operators → +nickname → Voice... / Devoice...
- **Percorso:** Nickname context menu → Voice... / Devoice...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Back | Azione | Torna senza cambiare ruolo. |
| On channel | Sola lettura | Canale di destinazione. |
| Confirm Voice | Azione | Invia +v per questo membro se ancora consentito. |
| Confirm Devoice | Azione | Invia -v per questo membro se ancora consentito. |

<a name="menu-cm-stats"></a>

### Statistics

- **Percorso:** Channel Management ([i]) → Statistics

#### LOCAL SESSION

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Since | Sola lettura | Ora di inizio delle statistiche locali. |
| Messages | Sola lettura | Messaggi contati nella sessione locale. |
| Joins | Sola lettura | Ingressi contati localmente. |
| Departures | Sola lettura | Uscite contate localmente. |
| Peak users | Sola lettura | Numero massimo locale di utenti. |

#### MOST ACTIVE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nickname and count | Sola lettura | Fino ai tre partecipanti più attivi per numero di messaggi; No messages se vuoto. |

<a name="menu-inbox-panel"></a>

### Inbox panel

- **Percorso:** Inbox panel

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| INBOX (count) | Sola lettura | Mostra PM e menzioni non letti, prima le notifiche urgenti più vecchie. [x] chiude il pannello. |
| UNREAD (count) | Sola lettura | Vista alternativa da /inbox all o /matrix unread; include anche i normali canali non letti. |
| Message preview | Azione | Fai clic su una voce per aprire la conversazione e mostrare il primo PM non letto, ove disponibile. Mostra ora, rete, tipo, conteggio, numero finestra e nick/canale. I canali nascosti hanno il nome mascherato e nessuna anteprima; quelli silenziati sono omessi. |
| Page [>] | Azione | Pagina successiva. Funzionano anche la rotellina o /inbox prev e /inbox more. |
| All caught up | Sola lettura | Nessuna conversazione non letta corrispondente. |

<a name="menu-privacy-panel"></a>

### Privacy button / Notifications

- **Percorso:** Privacy button / Notifications

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Privacy OFF / Privacy ON | Azione | Fai clic sul pulsante in basso per mascherare o ripristinare la chat. Quando attivo, il contenuto è nascosto e gli invii normali sono bloccati; i totali delle notifiche per rete rimangono visibili. Unlock azzera questi contatori. Il logging continua se attivato. |
| Notifications | Sola lettura | Nuovi messaggi privati accettati per rete dall'inizio di Privacy. Questo pannello non mostra nick né anteprime. |

<a name="menu-away-edit"></a>

### Away text editor (Away reason / NOTICE text)

- **Percorso:** Away text editor (Away reason / NOTICE text)

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Save | Azione | Salva il testo modificato (Enter). |
| Use default | Azione | Cancella il testo personalizzato e ripristina il messaggio integrato. |
| Cancel | Azione | Ripristina la bozza di input precedente senza cambiare l'impostazione. |

## Come usare le impostazioni dei colori

- **Default** conserva il colore integrato per il ruolo specifico. **Style** usa l'accento del tema corrente. Un colore con nome è indipendente dal tema corrente.
- **256 colours** apre 16 intervalli di 16 colori indicizzati. Seleziona un intervallo e un singolo campione. In modalità 16 colori MATRIX usa approssimazioni; la palette del terminale può cambiare l'aspetto effettivo.
- Cambiare o riselezionare Style ripristina le principali personalizzazioni dei colori allo stile o ai valori integrati, imposta Nick colours su Style e Nicklist colours su Follow chat e sospende le personalizzazioni dei singoli nick. I valori dei colori dei ruoli sono conservati, ma la modalità per ruolo non è più selezionata. Salva un profilo prima di cambiare Style per conservare l'aspetto personalizzato.
- Fai clic destro su un nick nella colonna degli autori o nella nicklist Screen, scegli **Nick colour** e poi un colore. **Auto** rimuove la personalizzazione del nick. Una modifica manuale dopo il cambio di Style la riattiva. Con Nick colours Off, un colore individuale esplicito può comunque applicarsi. Mixed e Follow chat supportano colori specifici dei nick; le palette fisse e By rank usano invece i propri colori della lista.
- Il menu **Colour settings** offre scorciatoie alle stesse preferenze di Appearance, Nicknames, Sidebar, Nicklist ed Effects. Una modifica nella scorciatoia cambia anche l'impostazione originale. I colori di pioggia e stelle influenzano gli effetti normali dei canali e di Privacy.

**Esempio.** Seleziona Violet in Appearance → Style. In Colour settings → Events, imposta Join su Green e Quit su Red. In Colour settings → Sidebar, imposta Blink colour su Gold. Fai clic destro su un amico e seleziona Cyan per il suo nick. Usa Save Matrix quando sei soddisfatto.

## Uso della nicklist e della barra laterale

La nicklist a destra richiede GNU Screen per la vista Screen integrata. In GNU Screen → Nicklist scegli Screen oppure Off. Una modalità FIFO separata è configurabile tramite comando; la riga Screen/Off è nascosta quando FIFO è attivo. Un terminale troppo stretto può impedire temporaneamente la visualizzazione della lista.

**Esempio.** Apri Menu → Nicklist. Imposta Nick order su Activity, Activity limit su 20 e Activity timeout su 5 minuti. Fino a 20 partecipanti recenti idonei compaiono sopra la lista completa (meno se il terminale è basso). Il timer di ogni membro si azzera quando scrive; dopo cinque minuti di silenzio esce dal gruppo Activity, ma resta nella lista ordinaria.

| Controllo | Funzione |
| --- | --- |
| Riga del canale o PM, clic sinistro | Apri la conversazione. |
| Riga del canale, clic destro | Chiudi/esci dal canale o apri Channel Management secondo Sidebar → Right click. |
| Riga PM, clic destro | Chiudi il PM, con un secondo clic entro 1,5 secondi se Confirm close è attivo. |
| Trascina un canale su un altro | Scambia le posizioni dei canali. Solo canali sulla stessa connessione e nello stesso gruppo fissato o non fissato possono essere scambiati. Usa /matrixundo per annullare uno scambio recente valido. |
| P / p | Fissa o sgancia il canale. Attiva Sidebar → Controls → Full per vedere P/M/H. |
| M / m | Silenzia o riattiva le notifiche del canale. I messaggi restano in chat. Per silenziare a tempo usa `/mute #channel 30m` o il numero finestra. |
| H / h | Maschera o ripristina nome e topic del canale. Resti nel canale e chat/nick rimangono visibili; utile per screenshot. Usa Privacy per nascondere il contenuto della chat. |
| [-] / [+] | Comprimi o espandi una rete. Il + lampeggiante segnala menzioni o PM non letti. |
| Riga rete/Status | Seleziona la rete o apri il relativo Status. |
| Rotellina sul pannello sinistro | Naviga tra conversazioni, scorri le righe in eccesso o cambia pagina di menu/inbox/PM in base alla posizione del puntatore. |
| Controlli di scorrimento della nicklist | Esplora il pannello destro. |
| Doppio clic sinistro su autore/utente nicklist | Apri un PM. |
| Clic destro su autore/utente nicklist | Apri il menu delle azioni del nick per un membro attuale del canale. |
| Shift durante selezione/incolla | Usa la selezione e l'incolla ordinarie del terminale, se supportate. |

MATRIX 5.3.2 consente a GNU Screen di gestire il mouse reporting. Dopo il detach con Ctrl+A, D, l'incolla con clic destro dovrebbe essere nuovamente disponibile al prompt della shell. Ricollegati con `screen -r`. Se avevi disattivato il supporto mouse MATRIX, usa `/matrixmouse on` in Irssi.

## Gestione dei canali con Channel Management

Apri prima un canale a cui sei connesso, poi fai clic su **[i]** accanto a Menu o digita `/matrix channel`. I membri possono leggere informazioni e liste di accesso supportate. Gestire modalità, chiavi, limiti e maschere richiede permessi di operatore. I membri possono modificare il topic se +t non è impostato. Le opzioni non supportate sono nascoste o indicate come n/a. Un canale nascosto può impedire l'apertura del pannello.

**Esempio.** Per moderare un canale scegli Modes → +m Moderated. Con Confirm changes On, la modalità proposta è marcata con * ed elencata in Pending. Fai clic su Review, verifica canale e modifica, poi Confirm. Usa Reset per annullare una modifica non inviata. Confirm changes Off invia direttamente i cambi di flag supportati; le altre modifiche richiedono ancora Review. Il risultato effettivo dipende dalla risposta del server.

**Esempio.** Per aggiungere un ban scegli Ban list, attendi l'elenco, seleziona Add ban, inserisci la maschera (es. ExampleNick!*@*), fai clic su Review e Confirm. Per rimuoverlo seleziona l'esatta maschera esistente e usa Remove ban. Esegui Refresh se l'elenco è cambiato. Si applicano le regole e i permessi del server IRC.

La pagina delle statistiche mostra conteggi locali, non analisi globali o storiche del server. Le conferme del server possono richiedere tempo. Se MATRIX mostra State changed, Refresh list, Awaiting IRC o Verify before retry, verifica lo stato corrente prima di inviare un altro comando.

## Messaggi, privacy e sicurezza

- Inbox combina PM e menzioni su tutte le reti. Omette i canali silenziati e maschera le anteprime di quelli nascosti. `/inbox all` include le attività ordinarie non lette. Selezionare una voce la apre. Usa `/pmclear nick` o `/pmclear all` per cancellare gli avvisi PM senza chiudere le chat.
- Msg Guard limita il flood di PM, NOTICE e richieste CTCP tecniche. La pagina Status è informativa; i limiti di frequenza sono impostazioni Irssi e non si modificano da quella pagina. I valori predefiniti includono 4 nuovi mittenti al secondo, 8 messaggi per mittente ogni 3 secondi, blocchi di massa di 60 secondi e soglia di 40 query. CTCP ha soglie indipendenti. Traffico attendibile/consentito e risposte valide possono avere eccezioni. Protegge il client locale e non esclude utenti da IRC.
- Il menu Ignore del nick modifica un semplice filtro per il nick esatto sulla connessione corrente. Preserva maschere globali, specifiche di canali o complesse non correlate. Se non riesce a trovare una regola in modo sicuro, mostra Check /ignore. Scegli il tipo di messaggio e conferma. Clear filters rimuove i livelli della regola semplice corrispondente, non tutte le regole ignore di Irssi.
- Privacy nasconde la vista delle conversazioni e blocca gli invii normali. Non cancella la cronologia, non disconnette e non ferma i log. I conteggi delle notifiche sono anonimi per rete. Disattivare Privacy ripristina la vista.
- Il logging è separato dai profili. MATRIX scrive file di testo privati nella cartella `matrix/logs` di Irssi, normalmente `~/.irssi/matrix/logs`. Disattivare i log MATRIX non disattiva quelli nativi di Irssi. Retention può eliminare vecchie voci dei log MATRIX, quindi controlla la conferma. Fai attenzione quando conservi conversazioni private.
- Gli editor Away reason e NOTICE text sono locali. Save non invia messaggi in chat; i messaggi Away/NOTICE effettivi sono inviati solo dal relativo comportamento Away. Auto NOTICE può rivelare il motivo dell'assenza se abilitato.

## Salvare la configurazione

Usa Save As per creare profili distinti, per esempio `violet` o `minimal`. I nomi dei profili hanno 1–16 caratteri, iniziano con una lettera o cifra e usano minuscole, cifre, trattino basso e trattino. Save Matrix aggiorna il profilo attivo; Auto Save lo aggiorna automaticamente. Load Matrix ripristina il profilo selezionato. Il profilo integrato default non può essere rinominato o eliminato. Factory reset ripristina default e disattiva Auto Save; gli altri profili restano. I log sono globali e separati dai profili. Le personalizzazioni dei singoli nick sono incluse nei profili salvati.

## Verifica e ambito

Questo riferimento è specifico per la versione. È una traduzione della documentazione preparata dal codice sorgente MATRIX 5.3.2 FINAL (incluso il corpo Perl incorporato). Il sorgente è stato letto senza modificarlo. I menu sono stati confrontati con i costruttori, i gestori dei clic, il selettore colori, i gestori dei comandi e le definizioni delle preferenze. Le liste dinamiche e le righe dipendenti dai permessi sono indicate come tali. La revisione della documentazione non ha eseguito connessioni IRC reali o interazioni nel terminale; l'aspetto e i risultati dipendenti dal server possono variare.

SHA-256 del sorgente: `d6e21e43bf9d0a281f5295a0b98d505223e677068eef60372812d85e8dd924ef`.
