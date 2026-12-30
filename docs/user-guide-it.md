# MATRIX 5.7.0 FINAL · Guida utente

[EN](user-guide.md) · [PL](user-guide-pl.md) · **IT** · [DE](user-guide-de.md)

[Mappa dei menu](menu-map-it.md) · [Comandi](commands-it.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Piano di sviluppo](roadmap-it.md) · [Mappa dello script](source-map-it.md) · [Note di rilascio](release-5.7.0-it.md)

**[5.7.0 FINAL](release-5.7.0-it.md)** · Premi **Ctrl+R** in un canale o in una conversazione privata per usare Irssi a tutta larghezza. Puoi leggere, selezionare testo e scrivere mentre arrivano nuovi messaggi. Con **Ctrl+B** o **Ctrl+R** ripristini i pannelli di MATRIX.

[Copia e incolla in Red Pill](#red-pill) · [Impostazioni di fabbrica](#factory57)

Indice

1. [Introduzione](#ch-01)
2. [Requisiti](#ch-02)
3. [Installazione](#ch-03)
4. [Aggiornamento](#ch-04)
5. [Prima sessione](#ch-05)
6. [Interfaccia](#ch-06)
7. [Mouse](#ch-07)
8. [Scorciatoie](#ch-08)
9. [Reti e canali](#ch-09)
10. [Pannello del canale [i]](#ch-10)
11. [Modalità e impostazioni](#ch-11)
12. [Liste di accesso](#ch-12)
13. [People e Statistics](#ch-13)
14. [Lista utenti](#ch-14)
15. [Messaggi privati](#ch-15)
16. [Inbox e notifiche](#ch-16)
17. [Hide, Park, Mute](#ch-17)
18. [Impostazioni dei colori](#ch-18)
19. [Eventi della chat](#ch-19)
20. [Visibilità degli eventi](#ch-20)
21. [Stili ed effetti](#ch-21)
22. [Note e promemoria](#ch-22)
23. [Privacy](#ch-23)
24. [Automazione](#ch-24)
25. [Protezione messaggi](#ch-25)
26. [Registrazione](#ch-26)
27. [Profili e impostazioni](#ch-27)
28. [GNU Screen](#ch-28)
29. [Comandi](#ch-29)
30. [Risoluzione dei problemi](#ch-30)
31. [Domande frequenti](#ch-31)
32. [Novità](#ch-32)

[Indice delle opzioni](#menu-home) · [Interfaccia mobile e SSH](#mobile) · [Typing Effects](#menu-typing-options) · [Divider](#menu-nicklist-divider)

<a name="ch-01"></a>

## 1. Introduzione

MATRIX raggruppa le reti di Irssi a sinistra. La chat occupa il centro e l’elenco facoltativo degli utenti appare a destra. Per rispondere a una menzione apri Inbox, seleziona la riga e verifica il destinatario accanto al cursore.

<a name="ch-02"></a>

## 2. Requisiti

Usa Irssi con Perl e un terminale UTF-8 che trasmetta gli eventi del mouse. GNU Screen permette di integrare la lista a destra. Il pannello sinistro funziona anche senza Screen. Prove su Debian 13, Irssi 1.4.5 e Perl 5.40.

<a name="ch-03"></a>

## 3. Installazione

Esegui i comandi della shell in una cartella vuota. Verifica la somma prima di installare. Carica lo script in Irssi e controlla la diagnostica. Attiva l’avvio automatico dopo una prova manuale riuscita.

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

## 4. Aggiornamento

Crea una copia privata della configurazione, degli script e di `~/.irssi/matrix/`. Identifica la versione con `/script list`, scaricala con `/script unload NOME` e togli il vecchio collegamento da autorun. Lascia attiva una sola copia. Ripeti l’installazione, carica il profilo e verifica freccia e avvisi. Se ripristini la vecchia versione evita di sovrascrivere il profilo nuovo.

Salva tutta la directory `~/.irssi/matrix/`, inclusi `profile-ansi16.json` e `notes-ansi16.json` se presenti. Le modalità colore salvate restano attive. I profili precedenti ereditano le impostazioni Privacy mancanti dagli effetti esistenti. Prova un nuovo profilo prima di sostituire quello abituale.

I vecchi profili conservano i colori. Se Divider è assente, usa Follow Sidebar. Crea un profilo con Save As. Mantieni attiva una sola copia di MATRIX.

<a name="ch-05"></a>

## 5. Prima sessione

**Mobile Auto · Touch On** · MATRIX adatta la vista ai terminali stretti, anche nelle sessioni SSH da telefono. Controlla dimensioni e modalità con `/matrix mobile status`. Desktop conserva il menu completo. Mobile lascia più spazio alla chat nascondendo la barra laterale e sospendendo la lista dei nick di Screen e le animazioni. [Mobile](#mobile)

**Desktop** · Connettiti come al solito, entra in un canale di prova e apri Menu o digita `/matrix menu`. Scegli Appearance → Style, salva con Save As e chiudi con [x] o `/matrix menu off`.

La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

<a name="ch-06"></a>

## 6. Interfaccia

La freccia indica la finestra attiva. [i] riguarda il canale, Menu le preferenze generali. In basso nella barra trovi REMINDER a sinistra e Privacy a destra. Usa Prev e Next negli spazi ridotti. Allarga il terminale se il pannello scompare.

<a name="ch-07"></a>

## 7. Mouse

Il clic sinistro seleziona il canale. Il doppio e il triplo clic sul canale non hanno azioni aggiuntive. Il destro può chiudere canali o chat private. Controlla Sidebar → Confirm close. Il vecchio profilo Manage mostra un suggerimento. Trascina canali della stessa rete e dello stesso gruppo. Per selezionare testo tieni premuto Shift o usa `/matrixmouse off`.

<a name="ch-08"></a>

## 8. Scorciatoie

Alt+↑ e Alt+↓ cambiano canale, **MATRIX** · Alt+← e Alt+→ scorrono le chat private. Se il terminale intercetta i tasti, usa i quattro comandi matrixnav. Ctrl+G annulla la modifica in Notes e ripristina la bozza della chat.

<a name="red-pill"></a>

## Copia e incolla in Red Pill

Premi **Ctrl+R** in un canale o in una conversazione privata per usare Irssi a tutta larghezza. Puoi leggere, selezionare testo e scrivere mentre arrivano nuovi messaggi. Con **Ctrl+B** o **Ctrl+R** ripristini i pannelli di MATRIX.

Su desktop **Profiles** precede **System**. L’ultima voce è **Menu → System → Take the Red Pill** (Ctrl+R), subito sotto Help. Con poco spazio può apparire **Red Pill**. La voce GNU Screen compare solo dentro Screen. Mobile conserva l’ordine precedente senza Red Pill.

Red Pill nasconde entrambi i pannelli e ripristina tema, orologio, barre di stato di Irssi e selezione del terminale. A destra del topic appare **Take the Blue Pill [Ctrl+B]**. Con 20–39 colonne resta solo la scorciatoia. Sotto le 20 colonne o con la barra disattivata il suggerimento scompare. Il topic sul server resta intatto. Entrambe le scorciatoie funzionano nei due sensi su desktop. Chiudi prima eventuali editor e finestre di conferma.

**Alt+← / Alt+→** scorre le conversazioni private in MATRIX. In Red Pill passa ciclicamente tra i canali a cui partecipi in ordine di numero, saltando Status e messaggi privati. Se il terminale intercetta i tasti, usa `/matrixnavleft` e `/matrixnavright`. Bozza e posizione del cursore restano associate alla conversazione anche per canali omonimi su reti diverse.

Seleziona la conversazione col tasto sinistro senza Maiusc o Alt. Lascia fuori le barre di stato.

- **Windows Terminal, manuale** · Con la selezione attiva fai un solo clic destro in uno spazio vuoto. Se compare un menu, scegli Copia. **Maiusc + clic destro** può unire le righe con spazi, creando l’effetto di due colonne.
- **Windows Terminal, automatico** · Abilita la copia automatica in Impostazioni → Interazione (`"copyOnSelect": true`). Rilascia il tasto sinistro. Un altro clic destro può incollare il testo.
- **PuTTY e KiTTY per Windows** · Seleziona e rilascia. Se necessario, controlla Window → Selection → Auto-copy selected text to system clipboard. Di solito il tasto destro incolla.
- **Verifica** · Incolla tre messaggi brevi in un editor senza ritorno a capo automatico. Le interruzioni dipendono dal terminale e da GNU Screen. MATRIX non ricostruisce i messaggi dalle righe visualizzate.
- **In Irssi** · Controlla la destinazione. Normalmente si usa Ctrl+Maiusc+V in Windows Terminal o Maiusc+Ins in PuTTY/KiTTY. Alla conferma per più righe, Ctrl+P mostra l’anteprima, Ctrl+C annulla e Ctrl+K invia.

<a name="ch-09"></a>

## 9. Reti e canali

Usa [−] per comprimere una rete. [+] segnala menzioni e messaggi privati in attesa. Espandere la rete conserva lo stato di lettura. Distingui i nomi uguali con `/matrixfind IRCnet/#linux`.

Con `matrix_order_autosave` attivo, un trascinamento o un annullamento pianifica il salvataggio 1,1 secondi dopo l’ultima modifica. Privacy e gli editor dei canali o delle note lo rimandano. Lo script tenta il salvataggio quando esci o lo scarichi dalla memoria. Una chiusura forzata può perdere l’ultima modifica.

In modalità Desktop, MATRIX raggruppa le finestre dei canali per rete e mette quelle private in coda. Entrare in un canale o uscirne può spostare i numeri delle reti successive. Le finestre vuote conservano la cronologia. Park (`/pin`) sposta il canale nel gruppo dei canali fissati in cima alla propria rete. `/unpin` ripristina la posizione precedente quando possibile. Le finestre con nome, bloccate o speciali possono riservare numeri. Controlla con `/window list`.

<a name="ch-10"></a>

## 10. Pannello del canale [i]

Seleziona un canale a cui partecipi e poi [i] in alto a sinistra. Trovi interruttori locali, modalità, impostazioni, liste, riepilogo e filtri. Scorri per le sezioni inferiori. Controlla rete e canale prima di confermare.

Inizia su un canale di prova. Controlla rete e canale nell’intestazione. Scorri fino a Channel Overview ed Event Visibility. Usa Back per tornare e fai clic sul nome di un altro canale per cambiare conversazione. Su un’altra rete lo stesso nome può indicare una stanza diversa.

[Mappa dei menu](menu-map-it.md)

<a name="ch-11"></a>

## 11. Modalità e impostazioni

Leggi Current, seleziona da una a tre modifiche e controlla Pending. Il server può imporre un limite inferiore. Passare fra +p e +s può usare due posti. Clicca di nuovo per deselezionare o usa Reset. Confirm invia subito MODE con le modifiche indicate da Pending. Edit topic, Channel key e User limit hanno riepiloghi separati. Le opzioni grigie indicano limiti o permessi insufficienti.

Prova senza inviare comandi. Partendo da `+nt`, scegli `+i` e poi `+m`. Verifica le due modifiche in Pending. Seleziona di nuovo `+m` per lasciare soltanto `+i`, quindi premi Reset. Per una modifica reale premi Confirm e verifica in Current i modi comunicati dal server.

<a name="ch-12"></a>

## 12. Liste di accesso

Bans +b mostra i ban, Exceptions +e le eccezioni ai ban, Invites +I le eccezioni all’invito. Apri una voce per verificare la maschera prima di rimuoverla. Controllala anche prima di aggiungerla. Se la risposta non termina, attendi 12 secondi e usa Refresh. Le liste non supportate mostrano n/a.

<a name="ch-13"></a>

## 13. People e Statistics

Apri Channel Overview → Information per argomento e conteggi. People distingue operatori del canale, utenti con voice e operatori IRC confermati dal server. I ruoli possono sovrapporsi. I dati IRC@ dipendono dalle regole WHO della rete. Statistics mostra l’attività osservata.

<a name="ch-14"></a>

## 14. Lista utenti

Nicklist → Nick order → Activity mostra gli utenti attivi di recente. Regola Activity limit e Activity timeout. Ripeti `/findnick ali` per scorrere i risultati. Doppio clic su un autore o nick in Screen per il privato, clic destro per le azioni.

Nicklist riunisce visualizzazione, ordine, larghezza e colori dei ruoli. Scegli Activity in Nick order per vedere Activity limit e Activity timeout. Needs Screen indica che la lista integrata richiede GNU Screen. FIFO ha comandi separati. Nicknames contiene My nick colour, allineamento e destinazione WHOIS.

<a name="ch-15"></a>

## 15. Messaggi privati

Apri un privato dalla riga. Close read PMs conserva le conversazioni non lette. Close all PMs include anche quelle non lette in tutte le reti. Verifica la scelta prima di confermare.

<a name="ch-16"></a>

## 16. Inbox e notifiche

Apri Menu → Messages → Inbox o `/inbox`. Seleziona un’anteprima per aprire la chat. `/matrix next` passa al prossimo avviso. `/matrix unread` comprende i canali con messaggi non letti.

<a name="ch-17"></a>

## 17. Hide, Park, Mute

In [i] Hide nasconde nome e argomento, Park fissa il canale e Mute silenzia gli avvisi. I messaggi arrivano comunque. Ripristina la finestra 24 con `/unhide 24`. `/mute 24 30m` la silenzia per mezz’ora.

<a name="ch-18"></a>

## 18. Impostazioni dei colori

**Menu → Sidebar → Channels** · Con **Active indicator** imposti insieme **Active arrow** e **Selection lines**. Entrambe restano regolabili separatamente. **Mixed** segnala scelte diverse e non è selezionabile. **Default** ripristina i due valori iniziali, **Style** segue il colore del tema. Active channel ha un colore proprio.

Controlla la modalità con `/matrix colours`. `/matrix colours 256` ripristina la tavolozza estesa. `/matrix colours auto` si basa sul valore di `TERM` visto da Irssi, anche in GNU Screen. La scelta vale per tutta la sessione. ANSI 16 usa i colori del terminale, quindi le tonalità dipendono dalla sua configurazione.

Al primo avvio Auto legge `TERM` dentro Irssi. Se contiene `256`, `direct` o `truecolor` seleziona il profilo a 256 colori, altrimenti ANSI 16. Il nome del terminale, ad esempio PuTTY, non basta. Controlla `/matrix colours`. Usa `/matrix colours 16`, `/matrix colours 256` o `/matrix colours auto` per cambiare subito. Le preferenze salvate hanno la precedenza. Save As crea un profilo con nome. Il solo `/save` di Irssi non lo salva.

Selection lines si sposta da Panel a Channels e continua a valere per i messaggi privati. Il divisore verticale, la barra del canale e le parentesi della rete hanno controlli separati. Nei pannelli stretti puoi vedere Indicator, Selection e Typing FX.

L’indice mostra le scelte di 256 Colours. ANSI 16 usa i colori del terminale e le opzioni di ereditarietà disponibili. CLOCK → Colour modifica il colore degli orari in chat. Orologio, barra informativa, messaggi ed eventi. Prompt e Input text si trovano in Effects → Typing Effects.

<a name="ch-19"></a>

## 19. Eventi della chat

In Colour settings → Events, Join, Part e Quit definiscono i colori principali. In Event details regola Nickname, Ident@Host, Brackets e Reason. Scegli per esempio Ice per Ident@Host e Amber per PART Ident@Host. JOIN e QUIT mantengono Ice salvo eccezioni. Default sull’evento ripristina la scelta comune.

<a name="ch-20"></a>

## 20. Visibilità degli eventi

Menu → Messages → Event Visibility gestisce JOIN, PART, QUIT e Netsplit su tutte le reti. Cambiare un interruttore globale sostituisce le eccezioni per quell’evento. [i] → Event Visibility riguarda solo il canale attuale. Show all events abilita qui tutti e quattro. Reset to global nel Menu chiede conferma e rimuove tutte le eccezioni, mantenendo le scelte globali.

Per nascondere JOIN ovunque tranne in una stanza, disattiva Show JOIN a livello globale. Apri `[i]` sul canale scelto e attiva Show JOIN. Reset to global nel Menu cancellerà questa eccezione insieme a tutte le altre eccezioni locali. JOIN resterà disattivato a livello globale.

<a name="ch-21"></a>

## 21. Stili ed effetti

Scegli fra Classic, Neon, Ice, Amber, Pink, Violet, White, Dark e Minimal. Riselezionare uno stile azzera i colori personalizzati della tavolozza. Effects → CHANNEL EFFECTS → Mode offre Rain, Stars e Off. Minimal sospende le animazioni. `/matrix motion off` ferma il movimento e mantiene l’interfaccia.

[Effects → Typing Effects](#menu-typing-options) · **Typing Effects** riunisce Enabled, Colour e Flash time con **Cursor** (Shape, Colour) e **Input** (Prompt, Input text). Anche con i lampi disattivati puoi impostare cursore e testo. Le voci spostate da Appearance e Colour settings mantengono i valori salvati.

<a name="ch-22"></a>

## 22. Note e promemoria

Apri Menu → Messages → Notes → + Add note. Scrivi in basso dopo Note >. Lascia Reminder OFF per il solo testo o attivalo, controlla Zone e imposta Date (GG/MM/AAAA) e Time (OO:MM). Scegli Save note. Clicca la riga salvata per vedere Edit e Delete. Delete note conferma la rimozione. Alert colour cambia il colore in basso a sinistra. Clicca REMINDER e OK per conservare la nota e fermare l’avviso. Le note sono locali e condivise dalle reti nella stessa cartella Irssi. Un avviso scaduto durante l’assenza appare al prossimo avvio.

Inserisci una riga di testo semplice, fino a 510 byte UTF-8. Ctrl+G annulla la modifica. Cancella un campo data o ora errato con Ctrl+U. Scegli un orario futuro. Se con il cambio dell’ora un orario si ripete o non esiste, scegli un’altra ora oppure usa UTC.

I nuovi blocchi note usano **Local**, il fuso orario del processo Irssi. Zone scorre Local → UTC → Europe/London. I fusi salvati e le scadenze restano invariati. Il colore dell’avviso viene salvato subito per ciascuna tavolozza e condiviso tra i profili.

`Menu → Messages → Notes → + Add note → Note > → Reminder ON → Date → Time → Save note`

<a name="ch-23"></a>

## 23. Privacy

La schermata Privacy non mostra più il comando di sblocco e il suggerimento Ctrl+U. Digita `/matrix privacy off` e premi Invio per tornare alla chat. Se sbagli, Ctrl+U cancella il comando in corso. Le impostazioni salvate restano invariate.

**Desktop** · Clicca Privacy OFF per coprire lo schermo e Privacy ON per tornare. L’invio è bloccato. Orologio e totali di rete possono restare visibili. I log attivi continuano. Gli avvisi attendono lo sblocco. Blocca anche la sessione quando lasci il dispositivo.

**Mobile** · Auto Privacy si sospende in Mobile. Restano disponibili il timer singolo e la maschera manuale. Un cambio di dimensioni non sblocca lo schermo. Per sbloccarlo usa `/matrix privacy off`. Privacy nasconde la vista mentre traffico IRC e registrazione attiva possono proseguire.

**Menu → Automation → Privacy** offre impostazioni separate per Rain, Stars e Clock. Velocità, densità, luminosità e frequenza dei bagliori sono indipendenti dagli effetti della chat. Scegli il formato dell’ora e colori distinti per ora e data. Con Effect Off la conversazione resta coperta.

All’uscita da Privacy ritrovi i messaggi più recenti o il punto di lettura, anche nelle righe a capo e dopo `/clear`. Se scegli un canale entro due secondi, il cambio di finestra e l’inizio di Window avvengono nello stesso aggiornamento. Una menzione non letta ha priorità. La durata impostata rimane invariata.

<a name="ch-24"></a>

## 24. Automazione

Menu → Automation → Privacy offre 5, 10, 15, 30 o 60 minuti. Privacy Timer vale una volta e va riattivato. Auto Privacy rileva l’inattività locale di mouse e tastiera, resta dopo il riavvio e riparte allo sblocco. Il traffico IRC non azzera il timer. Away gestisce gli avvisi di assenza e Auto cycle il rientro. Controlla la rete prima di attivare i messaggi automatici.

Per una sola pausa usa `/matrix privacy timer 10`. Annulla il conto alla rovescia con `/matrix privacy timer off`. Per l’attivazione ricorrente usa `/matrix privacy auto 15`. Disattivala con `/matrix privacy auto off`. Prova le due opzioni separatamente per riconoscere quella attiva.

<a name="ch-25"></a>

## 25. Protezione messaggi

Prima di modificare la protezione controlla Messages → Msg Guard → Status. Unlock rimuove i blocchi temporanei. CTCP offre Off, Limit, Strict e Block. Purge PMs chiude anche le chat private non lette su tutte le reti.

I NOTICE riconosciuti come provenienti da un server passano a Irssi prima dell’aggiornamento dei contatori PRV-GUARD. Restano attivi i limiti PM, NOTICE e CTCP per gli utenti e le regole di esclusione di Irssi. Status seleziona il server della rete nella finestra condivisa 1.

<a name="ch-26"></a>

## 26. Registrazione

**Menu → System → Logs → Log details** mostra lo stato, i contatori e lo spazio occupato. I log si trovano in `matrix/logs/` nella cartella di configurazione di Irssi, di solito `~/.irssi/matrix/logs/`. La registrazione è disattivata all’inizio. Verifica separatamente privati e canali nascosti prima di attivarla. Scegli Rotation e Retention con attenzione. Ridurre la durata può cancellare i vecchi log.

Un nome di rete o di conversazione molto lungo non interrompe più la registrazione di MATRIX e non cancella le righe in attesa delle altre conversazioni. Le azioni come `* oper waves` conservano il nick del mittente. MATRIX continua a oscurare i dati sensibili e le frasi ambigue come `secret recipe`.

Il limite di 250 byte vale per ogni nome di cartella dopo la codifica. I nomi più lunghi diventano `long.` seguito da un hash SHA-256. Se Digest::SHA non è disponibile, MATRIX avvisa una volta per caricamento dello script e salta solo le righe che richiedono un nome abbreviato. I percorsi esistenti restano invariati.

Controlla lo stato con `/matrix logs status`. Dopo aver risolto il problema, riprendi la registrazione con `/matrix logs on`. Le righe già perse non sono recuperabili.

<a name="ch-27"></a>

## 27. Profili e impostazioni

Save As crea un profilo, Save Matrix aggiorna quello attivo. Controlla Load Matrix prima di sostituirlo. Auto Save riguarda il profilo attivo. Notes e Auto Privacy usano file indipendenti in matrix/notes.json e matrix/privacy.json. Il timer singolo si annulla al riavvio.

<a name="factory57"></a>

### Impostazioni di fabbrica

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
| Logging / Privacy Timer / Auto Privacy / Auto Save | Off | Off |

Prima salva una copia con **Save As**. **Menu → Manage profiles → Factory reset → Reset default** sostituisce `default` per entrambe le tavolozze. Disattiva Auto Save, la registrazione di MATRIX, Privacy Timer e Auto Privacy. Ripristina i filtri dei log e le opzioni delle note. Conserva gli altri profili, i log esistenti, le note e gli orari dei promemoria. I log di Irssi sono indipendenti. **`/matrix profile reset` agisce subito.**

<a name="ch-28"></a>

## 28. GNU Screen

Avvia Irssi in GNU Screen ed esegui `/nicklist screen`. Dopo un ridimensionamento prova `/nicklist screensize`. Le opzioni Screen dipendono dall’ambiente. Con un lettore FIFO separato usa `/nicklist fifo`. Disattiva la lista con `/nicklist off`.

La lista dei nick si ripristina più rapidamente dopo un ridimensionamento in GNU Screen. Le aree cliccabili restano allineate anche in elenchi di canali larghi. Il cambio di tavolozza annulla un gesto del mouse incompleto. Il filtro dei log riconosce anche comandi sensibili separati da tabulazioni.

<a name="ch-29"></a>

## 29. Comandi

Esegui i comandi in Irssi sostituendo le destinazioni di esempio. `/matrixhelp`, `/matrix help` e Menu → System → Help stampano sei link. Controlla Status se non li vedi nella finestra attiva.

| Comando | Azione |
| --- | --- |
| `/matrixhelp` · `/matrix help` | Solo link del progetto |
| `/matrix` · `/matrix doctor` | Stato e diagnostica |
| `/matrix menu` · `/matrix menu off` | Apri o chiudi Menu |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Cerca per rete, numero o testo |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Rete successiva e navigazione canali |
| `/matrixnavleft` · `/matrixnavright` | Messaggi privati in MATRIX, canali in Red Pill |
| `/collapse IRCnet` · `/expand IRCnet` | Comprimi o espandi la rete |
| `/matrix controls full` · `/matrix controls off` | Mostra o nascondi P/M/H |
| `/pin 24` · `/unpin 24` | Fissa o libera un canale |
| `/mute 24 30m` · `/mute #linux` · `/unmute 24` | Silenzia avvisi. Unità s, m, h e d |
| `/hide 24 26` · `/unhide 24` · `/unhide all` | Nascondi o ripristina nomi e argomenti |
| `/matrixundo` | Annulla l’ultimo scambio |
| `/netbars refresh` · `/netbars rebuild` | Aggiorna o ricrea la barra |
| `/clientsmap` · `/clientsmap all` | Richiedi statistiche di rete |
| `/clientsreset` · `/clientsreset all` | Azzera i contatori qui o ovunque |
| `/inbox` · `/inbox more` · `/inbox prev` · `/inbox off` | Inbox e pagine |
| `/inbox 24` · `/matrix next` · `/matrix unread` | Apri voce, prossimo avviso o non letti |
| `/pmunread` · `/pmclear alice` · `/pmclear all` | Elenca o azzera avvisi senza chiudere chat |
| `/pmtest alice` | Genera una notifica di prova |
| `/prvguard status` · `/prvguard on` · `/prvguard off` · `/prvguard unlock` | Protezione privati e blocchi temporanei |
| `/prvguard ctcp limit` · `/prvguard ctcp strict` · `/prvguard ctcp block` · `/prvguard ctcp off` | Scegli politica CTCP |
| `/prvguard purge` | Chiude tutti i privati, anche non letti |
| `/nickmenu alice` · `/matrix whois active` · `/matrix whois status` | Menu del nick e destinazione WHOIS |
| `/nicklist` · `/nicklist help` · `/nicklist screen` · `/nicklist fifo` · `/nicklist off` | Comandi, modalità e aiuto lista utenti |
| `/nicklist sort rank` · `/nicklist sort activity` · `/findnick ali` · `/findnick` | Ordina, trova il prossimo, azzera |
| `/nicklist scroll 10` · `/nicklist screensize` · `/nicklist update` | Scorri, ricalcola, aggiorna |
| `/nickalign left` · `/nickalign right` · `/matrix nickcolors mixed` · `/matrix nickcolors style` | Allineamento nick e tavolozza |
| `/matrixmouse status` · `/matrixmouse on` · `/matrixmouse off` · `/matrixmouse precise` · `/matrixmouse offset 0` | Mouse e calibrazione |
| `/matrixmousexterm` · `/matrixmousesgr` | Gestori interni del mouse. Non associare a mano |
| `/matrixformats` | Riapplica orologio, prompt e formati |
| `/matrix style dark` · `/matrix colours` · `/matrix colours auto` · `/matrix colours 16` · `/matrix colours 256` | Stile e tavolozza terminale |
| `/matrix on` · `/matrix off` · `/matrix join` · `/matrix window` · `/matrix duration 400` | Transizioni e durata in ms (180–900) |
| `/matrix screen on` · `/matrix screen off` · `/matrix screen input on` | Effetti e digitazione in Screen |
| `/matrix motion on` · `/matrix motion off` · `/matrix input on` · `/matrix input off` · `/matrix input test` · `/matrix input duration 60` | Animazioni e lampo di digitazione in ms (20–120) |
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect off` · `/matrix effect on` | Sfondo del canale |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Opzioni Rain |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Opzioni Stars |
| `/gaway Back in 10 minutes` · `/gaway off` | Attiva o disattiva Away su tutte le reti |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Soglia di inattività, motivo e avviso |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Copri, sblocca o scegli effetto |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | Timer singolo e inattività in minuti |
| `/matrix logs status` · `/matrix logs on` | Verifica o attiva. Disattiva da Menu → System → Logs → Logging |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | Elenca, salva e carica profili |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Rinomina e imposta Auto Save |
| `/matrix profile import` · `/matrix profile reset` | Importa i colori o ripristina subito. Prima usa Save As |

<a name="mobile"></a>

### Interfaccia mobile e SSH

**Mobile Auto · Touch On** · MATRIX adatta la vista ai terminali stretti, anche nelle sessioni SSH da telefono. Controlla dimensioni e modalità con `/matrix mobile status`. Desktop conserva il menu completo. Mobile lascia più spazio alla chat nascondendo la barra laterale e sospendendo la lista dei nick di Screen e le animazioni.

Auto esce da Desktop sotto le 90 colonne o le 21 righe. Per tornare servono 100 colonne **e** 24 righe. Mobile usa Compact a partire da 40 × 14 e Safe al di sotto di una delle due soglie. Le soglie distinte evitano continui cambi di vista quando appare la tastiera. Concludi la modifica locale o conferma o annulla le modifiche al canale prima di cambiare vista.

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

Dopo `/mm remind 30` scrivi la nota, premi Invio per rileggerla e premi di nuovo Invio alla richiesta di conferma. I 30 minuti decorrono dal salvataggio. Esc o `/cancel` annulla la modifica. La conferma di un promemoria conserva la nota.

Auto Privacy si sospende in Mobile. Restano disponibili il timer singolo e la maschera manuale. Un cambio di dimensioni non sblocca lo schermo. Per sbloccarlo usa `/matrix privacy off`. Privacy nasconde la vista mentre traffico IRC e registrazione attiva possono proseguire.

<a name="ch-30"></a>

## 30. Risoluzione dei problemi

Dopo molti ridimensionamenti estremi la barra può scomparire brevemente. Carica MATRIX prima di dividere manualmente la finestra a destra. Se vedi solo una parte di una bozza lunga, Ctrl+A e Ctrl+E portano il cursore alle estremità. Verifica il destinatario prima di inviare.

Pannello assente? Allarga il terminale ed esegui `/matrix doctor` e `/netbars refresh`. Escludi script doppi prima di `/netbars rebuild`. Per clic imprecisi verifica `/matrixmouse status`. Indica versioni, dimensioni e passaggi. Elimina messaggi, indirizzi e chiavi.

Se una conversazione sostituisce la barra laterale, annota rete, canale, numeri delle finestre e dimensioni del terminale prima e dopo. Registra eventuali WHOIS, PART, disconnessioni o ridimensionamenti. Oscura i dati privati nelle immagini. Controlla le finestre prima di chiuderle.

<a name="ch-31"></a>

## 31. Domande frequenti

**Hide ferma la chat?** I messaggi continuano ad arrivare.

**La nota richiede una data?** Lascia Reminder OFF.

**Perché i modi sono grigi?** Verifica permessi, supporto del server e conteggio.

**[Copia e incolla in Red Pill](#red-pill)** · Premi **Ctrl+R** in un canale o in una conversazione privata per usare Irssi a tutta larghezza. Puoi leggere, selezionare testo e scrivere mentre arrivano nuovi messaggi. Con **Ctrl+B** o **Ctrl+R** ripristini i pannelli di MATRIX.

<a name="ch-32"></a>

## 32. Novità

Premi **Ctrl+R** in un canale o in una conversazione privata per usare Irssi a tutta larghezza. Puoi leggere, selezionare testo e scrivere mentre arrivano nuovi messaggi. Con **Ctrl+B** o **Ctrl+R** ripristini i pannelli di MATRIX.

Su desktop **Profiles** precede **System**. L’ultima voce è **Menu → System → Take the Red Pill** (Ctrl+R), subito sotto Help. Con poco spazio può apparire **Red Pill**. La voce GNU Screen compare solo dentro Screen. Mobile conserva l’ordine precedente senza Red Pill.

Red Pill nasconde entrambi i pannelli e ripristina tema, orologio, barre di stato di Irssi e selezione del terminale. A destra del topic appare **Take the Blue Pill [Ctrl+B]**. Con 20–39 colonne resta solo la scorciatoia. Sotto le 20 colonne o con la barra disattivata il suggerimento scompare. Il topic sul server resta intatto. Entrambe le scorciatoie funzionano nei due sensi su desktop. Chiudi prima eventuali editor e finestre di conferma.

**Alt+← / Alt+→** scorre le conversazioni private in MATRIX. In Red Pill passa ciclicamente tra i canali a cui partecipi in ordine di numero, saltando Status e messaggi privati. Se il terminale intercetta i tasti, usa `/matrixnavleft` e `/matrixnavright`. Bozza e posizione del cursore restano associate alla conversazione anche per canali omonimi su reti diverse.

In modalità Desktop, MATRIX raggruppa le finestre dei canali per rete e mette quelle private in coda. Entrare in un canale o uscirne può spostare i numeri delle reti successive. Le finestre vuote conservano la cronologia. Park (`/pin`) sposta il canale nel gruppo dei canali fissati in cima alla propria rete. `/unpin` ripristina la posizione precedente quando possibile. Le finestre con nome, bloccate o speciali possono riservare numeri. Controlla con `/window list`.

Dopo **Esc** e un clic poteva comparire una sequenza SGR nella riga di input. MATRIX ora riconosce il rapporto del mouse anche in frammenti. Con Bracketed Paste i caratteri di controllo incollati non cambiano vista. Irssi gestisce ancora la conferma su più righe. Save As e Rename verificano il nome incollato per intero e chiedono una conferma separata. Dopo lo scaricamento tornano le barre, l’orologio e il tema di Irssi.
[CHANGELOG](../CHANGELOG.md) · [5.7.0 FINAL](release-5.7.0-it.md)

## Indice delle opzioni

<a name="menu-home"></a>

### MATRIX MENU

- **Percorso:** Menu

#### PERSONALISATION

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Appearance](#menu-appearance) | Apre il sottomenu | Stile e modalità colore. |
| [Sidebar](#menu-sidebar) | Apre il sottomenu | Configura a sinistra l'elenco delle conversazioni. |
| [Nicklist](#menu-list-options) | Apre il sottomenu | Configura a destra l'elenco dei membri del canale. |
| [Nicknames](#menu-nicknames) | Apre il sottomenu | Modifica i colori dei nick in chat, l'allineamento e la destinazione di WHOIS. |
| [Effects](#menu-effects) | Apre il sottomenu | Motion · Channel Effects · Window Transitions · [Typing Effects](#menu-typing-options) · GNU Screen |
| [Colour settings](#menu-colour-settings) | Apre il sottomenu | Orologio, barra informativa, messaggi ed eventi. Prompt e Input text si trovano in Effects → Typing Effects. |

#### MESSAGES

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Inbox | Azione | Apri l'elenco dei messaggi privati non letti e delle menzioni. |
| [Notes](#ch-22) | Guida utente | Apri Menu → Messages → Notes → + Add note |
| [Event Visibility](#ch-20) | Guida utente | Menu → Messages → Event Visibility gestisce JOIN, PART, QUIT e Netsplit su tutte le reti |
| [Msg Guard](#menu-guard) | Apre il sottomenu | Controlla la protezione contro il flood di messaggi privati e CTCP. |
| [Close read PMs](#menu-close-read) | Apre il sottomenu | Chiudi le conversazioni private già lette su tutte le reti. |
| [Close all PMs](#menu-close-all) | Apre il sottomenu | Chiudi tutte le conversazioni private, comprese quelle non lette. |

#### AUTOMATION

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Privacy](#ch-23) | Guida utente | Menu → Automation → Privacy offre 5, 10, 15, 30 o 60 minuti |
| [Away](#menu-away-options) | Apre il sottomenu | Imposta automaticamente lo stato Away e gestisci le risposte automatiche. |
| [Auto cycle](#menu-cycle-options) | Apre il sottomenu | Rientra o esegui automaticamente il ciclo dei canali in determinate situazioni. |

#### PROFILES

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Save Matrix | Azione | Salva le impostazioni correnti nel profilo attivo. Il primo salvataggio crea default. impostazioni non associate possono richiedere Save As. |
| [Save As](#menu-profile-new) | Apre il sottomenu | Crea un profilo con nome dalle impostazioni correnti. |
| [Load Matrix](#menu-profile-load) | Apre il sottomenu | Seleziona un profilo salvato da ripristinare. |
| Auto Save | On / Off · **Off** | Salva automaticamente le modifiche nel profilo attivo. Attivandolo su una configurazione nuova viene creato default. |
| [Manage profiles](#menu-profiles) | Apre il sottomenu | Rinomina, elimina, importa vecchi colori o reimposta il profilo default. |

#### SYSTEM

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [GNU Screen](#menu-screen-settings) | Apre il sottomenu | Configura le funzioni specifiche di Screen (visibili solo in GNU Screen). |
| [Logs](#menu-logs) | Apre il sottomenu | Registra le chat e gestisci lo spazio dei log. |
| Help | Azione | Sei link del progetto |
| [Take the Red Pill](#red-pill) | Ctrl+R | Irssi a tutta larghezza |

<a name="menu-appearance"></a>

### Appearance

La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Style | Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal · **Classic** | Scegli lo stile visivo principale. Selezionare o riselezionare uno stile ripristina i colori manuali dei ruoli e sospende le personalizzazioni individuali dei nick. Minimal sospende le animazioni. |
| Colour mode | **Auto** / ANSI 16 / 256 Colours | `/matrix colours` · `/matrix colours 16` · `/matrix colours 256` · `/matrix colours auto` |

<a name="menu-sidebar"></a>
<a name="menu-side-colours"></a>

### Sidebar

Selection lines si sposta da Panel a Channels e continua a valere per i messaggi privati. Il divisore verticale, la barra del canale e le parentesi della rete hanno controlli separati. Nei pannelli stretti puoi vedere Indicator, Selection e Typing FX.

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Controls | Full / Off · **Off** | Full mostra i controlli P, M e H nelle righe dei canali. Off li nasconde mantenendo i canali accessibili. |
| Accents | On / Off · **On** | Attiva gli accenti decorativi dei pannelli. |
| Blink numbers | On / Off · **On** | Permetti ai numeri delle notifiche di lampeggiare per le attività non lette. Disattivando il lampeggio, gli indicatori delle conversazioni restano disponibili. |
| Confirm close | On / Off · **On** | Richiedi un secondo clic destro entro 1,5 secondi per chiudere la conversazione selezionata. |

#### NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Intestazioni delle reti. |
| Network brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `[network]` → `[ ]` |
| Status | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Etichette delle finestre Status. |
| Status brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `[nick]` → `[ ]` |
| Channel separator | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `2/#channel` → `/` |

#### CHANNELS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Active channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Canale attualmente selezionato. |
| [Active indicator](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Mixed** | Imposta entrambi gli indicatori. Mixed segnala scelte diverse. |
| [Active arrow](#ch-18) | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Solo freccia |
| Selection lines | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Linee di selezione per canali e messaggi privati. |
| Channel names | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Nomi degli altri canali. |
| Channel numbers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Numeri delle finestre accanto ai canali. |

#### ACTIVITY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Unread | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Indicatori di attività ordinaria non letta. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Indicatori dei messaggi che ti menzionano. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Indicatori dei messaggi privati. |
| Blink colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colore usato durante il lampeggio delle notifiche. |

#### PANEL

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Controls colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Simboli di controllo della barra laterale. |
| Dividers | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | `│` |
| Menu | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Pulsante di apertura del menu. |
| Privacy | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Pulsante Privacy. |

<a name="menu-list-options"></a>
<a name="menu-list-tints"></a>
<a name="menu-list-ranks"></a>

### Nicklist

Nicklist riunisce visualizzazione, ordine, larghezza e colori dei ruoli. Scegli Activity in Nick order per vedere Activity limit e Activity timeout. Needs Screen indica che la lista integrata richiede GNU Screen. FIFO ha comandi separati. Nicknames contiene My nick colour, allineamento e destinazione WHOIS.

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Display | Screen / Off · Needs Screen / FIFO | `/nicklist screen` · `/nicklist off` · `/nicklist fifo` |
| Nick order | Rank / Activity · **Activity** | Rank ordina per ruolo e poi nick. Activity mostra un gruppo separato di partecipanti recenti sopra la lista completa ordinata per ruolo. |

#### ACTIVITY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Activity limit | 5 / 10 / 15 / 20 · **20** | Numero massimo di partecipanti recenti nel gruppo Activity, ordinati per attività. I pannelli corti ne mostrano meno per mantenere accessibile la lista completa. |
| Activity timeout | 5 / 10 / 15 / 30 / 60 min · **10 min** | Ogni partecipante recente scade individualmente dopo questo intervallo senza nuovi messaggi. L'utente resta nella lista completa. |

#### WIDTH

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Auto width | On / Off · **Off** | Adatta automaticamente la larghezza del pannello destro tra minimo e massimo configurati. |
| Minimum / Fixed width | 8 / 10 / 11 / 12 / 14 / 16 / 18 / 20 / 24 / 28 / 32 · **16 colonne** | Larghezza fissa con Auto width disattivato. larghezza minima se attivo. Aumentandola oltre Maximum viene aumentato anche Maximum. |
| Maximum | 11 / 14 / 16 / 18 / 20 / 24 / 28 / 32 / 40 / 48 / 64 / 80 · **24 colonne** | Limite superiore della larghezza in modalità automatica. Riducendolo sotto Minimum viene ridotto anche Minimum. |

#### COLOURS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nick colours | Follow chat, Default, Mixed, By rank, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Scegli i colori della nicklist a destra. Follow chat segue i colori dei nick in chat (usa il tema se sono disattivati senza eccezioni). Default usa le tonalità dei ruoli predefinite. Mixed assegna colori ai nick. By rank usa Rank colours. una palette con nome o numero assegna a tutti la tonalità scelta. |
| Activity | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Lime / ANSI 16 → Bright Cyan** | Colore dei nick nel gruppo dei partecipanti recenti. La lista completa mantiene i colori normali. il tuo nick usa My nick se configurato. |
| My nick | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colore del tuo nick nella lista. |
| [Divider](#menu-nicklist-divider) | Follow Sidebar / **Default** / Style / Off / ANSI 16 / 256 Colours | Separatore destro della lista dei nick in GNU Screen. |

<a name="menu-nicklist-divider"></a>

##### Nicklist → Colours → Divider

**Follow Sidebar** usa il colore di Panel → Dividers anche con la barra sinistra nascosta. **Default** ripristina il prefisso precedente, **Style** segue il tema e **Off** nasconde la linea aggiunta. Il colore scelto nella tavolozza è indipendente. La linea occupa la colonna del prefisso fino all’ultima riga disponibile. Il testo di un prefisso personalizzato ha la precedenza.

Una linea nera su sfondo nero è invisibile. Prova Style o un colore chiaro. In GNU Screen con molto traffico la colonna aggiuntiva può aumentare i dati inviati al terminale. Scegli Off per ridurli.

#### RANK COLOURS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| @ Operator | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Red / ANSI 16 → Bright Red** | Colore degli operatori del canale. |
| % Halfop | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Yellow / ANSI 16 → Bright Yellow** | Colore degli half-op, dove supportati. |
| + Voice | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Green / ANSI 16 → Bright Green** | Colore dei membri con voice. |
| Normal | Red, Green, Yellow, Cyan, Blue, Pink, White, Grey, Dim, Style, Classic, Neon, Ice, Amber, Violet, Dark, Minimal, Orange, Gold, Lime, Purple, Rose, Silver, 256 colours · **256 → Grey / ANSI 16 → White** | Colore dei membri senza questi ruoli. |

<a name="menu-nicknames"></a>

### Nicknames

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nick colours | Mixed, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, Off, 256 colours · **256 → White / ANSI 16 → Bright White** | Scegli la palette dei nick in chat. Mixed assegna colori diversi. Style segue il tema. un colore con nome o numero uniforma i nick. Off rimuove la palette generale. I colori individuali espliciti possono essere impostati anche con Off. Selezionare Off cancella le eccezioni individuali attive. L'evidenziazione nativa delle menzioni resta attiva. |
| My nick colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Il tuo nick in chat. |
| Nick align | Left / Right · **Right** | Allinea le colonne dei nick in chat a sinistra o a destra. |
| WHOIS | Status / Active window · **Active window** | Invia l'output WHOIS a Status o alla finestra da cui lo hai richiesto. Vale per i menu dei nick e i comandi WHOIS supportati. |

<a name="menu-effects"></a>
<a name="menu-channel-fx"></a>

### Effects

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Motion | On / Off · **On** | Interruttore generale delle animazioni MATRIX. Off le sospende. anche Minimal sospende le animazioni normali. |

#### CHANNEL EFFECTS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mode | Rain / Stars / Off · **Rain** | Scegli l'effetto decorativo del canale. Si applica alle viste dei canali attivi. modificare solo le impostazioni Rain o Stars non cambia l'effetto scelto. |
| [Rain](#menu-rain-options) | Apre il sottomenu | Regola colore, velocità e densità della pioggia. |
| [Stars](#menu-star-options) | Apre il sottomenu | Regola aspetto e animazione delle stelle. |

#### WINDOW TRANSITIONS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mode | Window / Join / Off · **Window** | Window anima i cambi di canale tramite mouse. Join anima l'ingresso in un canale. Off disabilita le transizioni. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Colore dell'animazione di transizione tra finestre. |
| Duration | 180 / 250 / 360 / 500 / 700 / 900 ms · **360 ms** | Durata della transizione tra finestre. Può apparire anche una durata personalizzata esistente valida nell'intervallo. |

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Typing Effects](#menu-typing-options) | Apre il sottomenu | Enabled · Colour · Flash time · Cursor · Input |
| [GNU Screen](#menu-screen-settings) | Apre il sottomenu | Configura le funzioni specifiche di Screen (visibili solo in GNU Screen). |

<a name="menu-typing-options"></a>

### Effects → Typing Effects

**Typing Effects** riunisce Enabled, Colour e Flash time con **Cursor** (Shape, Colour) e **Input** (Prompt, Input text). Anche con i lampi disattivati puoi impostare cursore e testo. Le voci spostate da Appearance e Colour settings mantengono i valori salvati.

#### TYPING EFFECTS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Enabled | On / Off · **On** | Attiva il lampeggio visivo durante la digitazione. |
| Colour | Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Colore del lampeggio durante la digitazione. |
| Flash time | 20 / 35 / 50 / 80 / 100 / 120 ms · **256 → 35 ms / ANSI 16 → 80 ms** | Durata del lampeggio di digitazione. Può apparire anche una durata personalizzata valida nell'intervallo. |

#### CURSOR

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Shape | Block / Underscore · **Underscore** | Scegli un blocco pieno o un trattino basso come cursore di input. L'aspetto effettivo dipende dal terminale. |
| Colour | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Imposta il colore del cursore se il terminale lo supporta. |

#### INPUT

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Prompt | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colore del prompt di input. |
| Input text | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Colore del testo digitato. |

<a name="menu-rain-options"></a>

### Effects → Rain

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Rain · CHANNEL EFFECTS |
| Speed | Slow / Normal / Fast · **Normal** | Velocità di movimento delle colonne di pioggia. |
| Density | Light / Normal / Heavy · **Normal** | Numero di colonne di pioggia visualizzate. |

<a name="menu-star-options"></a>

### Effects → Stars

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Style** | Stars · CHANNEL EFFECTS |
| Brightness | Normal / Soft / Bright · **Normal** | Intensità massima del bagliore delle stelle. |
| Frequency | Normal / Rare / Often · **Normal** | Frequenza con cui appaiono nuovi bagliori. |
| Twinkle speed | Normal / Slow / Fast · **Normal** | Velocità con cui le stelle si illuminano e svaniscono. |
| Star density | Normal / Light / Heavy · **Normal** | Numero di stelle visualizzate. |

<a name="menu-colour-settings"></a>
<a name="menu-info-colours"></a>
<a name="menu-entry-colours"></a>

### Colour settings

L’indice mostra le scelte di 256 Colours. ANSI 16 usa i colori del terminale e le opzioni di ereditarietà disponibili. CLOCK → Colour modifica il colore degli orari in chat. Orologio, barra informativa, messaggi ed eventi. Prompt e Input text si trovano in Effects → Typing Effects.

#### CLOCK

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Format | HH:MM:SS / HH:MM · **HH:MM:SS** | Mostra l'orologio con o senza secondi. |
| Colour | Style, Green, Neon, Ice, Amber, Pink, Violet, White, Dark, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Imposta il colore dell'orologio e degli orari della chat. Style segue il tema scelto. |

#### INFO BAR

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Bar colour | Follow clock, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Silver / ANSI 16 → White** | Imposta il colore generale della barra informazioni. Follow clock usa il colore dell'orologio. |
| Network | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Campo rete nella barra informazioni. |
| Channel | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Campo canale nella barra informazioni. |
| PM | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Campo messaggi privati. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Green** | Campo menzioni. |
| Last | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Campo ultima attività. |

#### CHAT

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Messages](#menu-chat-colours) | Apre il sottomenu | Scegli i colori per i diversi tipi di testo in chat. |
| [Events](#menu-chat-events) | Apre il sottomenu | Scegli i colori per gli eventi della chat. |
| [Event details](#menu-chat-details) | Apre il sottomenu | Nickname · Ident@Host · Brackets · Reason |

<a name="menu-chat-colours"></a>

### Colour settings → Messages

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| My messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Testo dei tuoi messaggi nei canali. |
| Messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Testo dei normali messaggi in arrivo nei canali. |
| Mentions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Testo dei messaggi evidenziati nei canali. |
| Private messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Testo dei messaggi nelle conversazioni private. |
| Actions | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Righe di azione come /me waves. |

<a name="menu-chat-events"></a>

### Colour settings → Events

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Join | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Quando qualcuno entra in un canale. |
| Part | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Quando qualcuno esce da un canale. |
| Quit | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Neon / ANSI 16 → Bright Green** | Quando qualcuno si disconnette da IRC. |
| Nick changes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Quando qualcuno cambia nick. |
| Topic | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Informazioni e modifiche del topic. |
| Modes | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Modifiche delle modalità del canale. |
| Kick / Ban | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Testo degli eventi kick e ban. |
| New messages | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Separatore visivo che indica i messaggi non letti. |

<a name="menu-chat-details"></a>

### Colour settings → Event details

In Colour settings → Events, Join, Part e Quit definiscono i colori principali. In Event details regola Nickname, Ident@Host, Brackets e Reason. Scegli per esempio Ice per Ident@Host e Amber per PART Ident@Host. JOIN e QUIT mantengono Ice salvo eccezioni. Default sull’evento ripristina la scelta comune.

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nickname | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Nickname |
| Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **Default** | Ident@Host |
| JOIN Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → White / ANSI 16 → Bright White** | Ident@Host |
| PART Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Minimal / ANSI 16 → White** | Ident@Host |
| QUIT Ident@Host | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Dark / ANSI 16 → White** | Ident@Host |
| Brackets | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → Classic / ANSI 16 → Bright Green** | Brackets |
| Reason | Default, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours · **256 → #40 / ANSI 16 → Bright Green** | Reason |

<a name="menu-privacy-options"></a>

### Automation → Privacy

**Menu → Automation → Privacy** offre impostazioni separate per Rain, Stars e Clock. Velocità, densità, luminosità e frequenza dei bagliori sono indipendenti dagli effetti della chat. Scegli il formato dell’ora e colori distinti per ora e data. Con Effect Off la conversazione resta coperta.

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Effect | Rain / Stars / Off · **Rain** | `/matrix privacy effect stars` |
| Rain | Privacy | Colour / Speed / Density |
| Stars | Privacy | Colour / Brightness / Frequency / Twinkle speed / Star density |
| Clock | **HH:MM:SS** / HH:MM | Ora e data in Privacy · Colour / Date colour |

<a name="menu-close-read"></a>

### Close read PMs

- **Percorso:** Menu → Messages → Close read PMs

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Torna indietro senza chiudere i PM. |
| Close read PMs | Azione | Mantieni aperti i PM non letti e chiudi quelli letti su tutte le reti. |

<a name="menu-close-all"></a>

### Close all PMs

- **Percorso:** Menu → Messages → Close all PMs

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Torna indietro senza chiudere i PM. |
| Close all PMs | Azione | Chiudi ogni PM aperto su tutte le reti, compresi quelli non letti. |

<a name="menu-guard"></a>

### Msg Guard

- **Percorso:** Menu → Messages → Msg Guard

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

- **Percorso:** Menu → Messages → Msg Guard → Protection

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| On | Azione | Attiva la protezione (impostazione di fabbrica). |
| [Off](#menu-guard-off) | Apre il sottomenu | Disattiva la protezione solo dopo conferma. azzera i blocchi e i contatori correnti. |

<a name="menu-guard-off"></a>

### Off

- **Percorso:** Menu → Messages → Msg Guard → Protection → Off

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Lascia invariata la protezione. |
| Disable guard | Azione | Disattiva la protezione e azzera i blocchi. |

<a name="menu-guard-ctcp"></a>

### CTCP mode / CTCP paused

- **Percorso:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Strict](#menu-ctcp-strict) | Apre il sottomenu | Impostazione predefinita. Limita le richieste tecniche e rifiuta quelle non attendibili, salvo diagnostica sicura come PING e VERSION. |
| [Limit](#menu-ctcp-limit) | Apre il sottomenu | Limita il tasso delle richieste CTCP tecniche. Le nuove richieste DCC non attendibili possono comunque essere bloccate. |
| [Block](#menu-ctcp-block) | Apre il sottomenu | Blocca le richieste CTCP tecniche in ingresso gestite dal guard, nel rispetto dei percorsi di risposta consentiti o tracciati. |
| [Off](#menu-ctcp-off) | Apre il sottomenu | Disabilita il filtro CTCP tecnico. La protezione ordinaria dei PM rimane indipendente. |

<a name="menu-ctcp-strict"></a>

### Strict

- **Percorso:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Strict

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Strict | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-ctcp-limit"></a>

### Limit

- **Percorso:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Limit

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Limit | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-ctcp-block"></a>

### Block

- **Percorso:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Block

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Block | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-ctcp-off"></a>

### Off

- **Percorso:** Menu → Messages → Msg Guard → CTCP mode / CTCP paused → Off

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la modalità precedente. |
| Set CTCP Off | Azione | Applica la modalità e azzera i blocchi CTCP. Selezionare la modalità già attiva chiude il menu senza azzerare i contatori. |

<a name="menu-guard-status"></a>

### Status

- **Percorso:** Menu → Messages → Msg Guard → Status

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Protection | Sola lettura · **On** | Stato corrente della protezione. |

#### PM / NOTICE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| New senders | Sola lettura · **4/1s** | Soglia di massa per nuovi mittenti. |
| Per sender | Sola lettura · **8/3s** | Soglia dei messaggi per mittente. |
| Mass block | Sola lettura · **60s** | Durata del blocco di massa. |
| Max PMs | Sola lettura · **40** | Soglia del numero massimo di query. |
| Flood cleanup | Sola lettura · **On** | Chiudi automaticamente le query create dal flood. |

#### CTCP

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Mode / Paused | Sola lettura · **Strict** | Modalità CTCP corrente. |
| Senders | Sola lettura · **4/1s** | Soglia CTCP per nuovi mittenti. |
| Per sender | Sola lettura · **3/10s** | Soglia CTCP per mittente. |
| Mass block | Sola lettura · **60s** | Durata del blocco CTCP di massa. |
| PING/VER | Sola lettura · **On** | Consenti richieste diagnostiche sicure entro i limiti del guard. |

#### NETWORK LOCKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| PM | Sola lettura | Riepilogo corrente dei blocchi PM. |
| CTCP | Sola lettura | Riepilogo corrente dei blocchi CTCP. |
| < Back | Azione | Torna a Msg Guard. |

<a name="menu-guard-unlock"></a>

### Unlock

- **Percorso:** Menu → Messages → Msg Guard → Unlock

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni i blocchi esistenti. |
| Clear all blocks | Azione | Azzera tutti i contatori e i blocchi del guard. |

<a name="menu-guard-purge"></a>

### Purge PMs

- **Percorso:** Menu → Messages → Msg Guard → Purge PMs

#### ALL NETWORKS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni aperti i PM. |
| Close all PMs | Azione | Chiudi tutte le conversazioni PM aperte. |

<a name="menu-away-options"></a>

### Away

- **Percorso:** Menu → Automation → Away

#### AUTOMATIC

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Auto Away | On / Off · **Off** | Segnala lo stato Away dopo il periodo di inattività. Inviare un messaggio al canale o /me termina l'Away automatico. |
| Idle time | 5 / 10 / 15 / 30 / 60 / 120 / 240 / 480 min · **60 min** | Tempo di inattività prima di Auto Away. Può essere offerto anche un valore personalizzato positivo esistente. |
| Away reason | Editor testo (vedi editor del testo Away) · **Away (testo personalizzato vuoto)** | Imposta il motivo Away inviato a IRC. L'[editor del testo Away](#menu-away-edit) offre Save, Use default e Cancel. Usa testo semplice su una sola riga, massimo 220 byte UTF-8. |

#### NOTIFICATIONS

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Auto NOTICE | On / Off · **On** | Invia automaticamente un NOTICE privato a chi ti menziona mentre sei assente. I limiti di frequenza riducono lo spam. |
| Reply to PM | On / Off · **Off** | Rispondi automaticamente anche ai messaggi privati durante l'assenza, in base ad Auto NOTICE e alla protezione flood. |
| NOTICE text | Editor testo (vedi editor del testo Away) · **I'm currently away. (testo personalizzato vuoto)** | Scegli il testo della risposta Away automatica. Usa l'[editor del testo Away](#menu-away-edit). Stesso limite di una riga e 220 byte. |
| Include reason | On / Off · **Off** | Aggiungi il motivo Away ai NOTICE automatici quando opportuno. Questo può rivelare il motivo ad altre persone. |

#### REPORT

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Unread PMs | On / Off · **On** | Includi i messaggi privati non letti nel rapporto al tuo ritorno. |
| Message text | On / Off · **On** | Conserva il testo dei messaggi per il rapporto Away anziché solo il riepilogo. |

<a name="menu-cycle-options"></a>

### Auto cycle

- **Percorso:** Menu → Automation → Auto cycle

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Rejoin on kick | On / Off · **Off** | Tenta di rientrare nel canale dopo un kick, con protezione contro tentativi ripetuti. Ban e permessi IRC possono impedirlo. |
| Alone, no op | On / Off · **Off** | Tenta di uscire e rientrare in un canale quando sei l'unico membro e non sei operatore. Salta canali protetti con invito o chiave. Ottenere op non è garantito. |
| Delay | 2 / 3 / 5 / 10 / 15 / 30 / 60 s · **5 s** | Tempo di attesa prima del ciclo o rientro automatico. Controlli aggiuntivi possono ritardare o annullare l'operazione. |

<a name="menu-logs"></a>

### Logs

- **Percorso:** Menu → System → Logs

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Logging | On / Off · **Off** | Attiva i log testuali locali di MATRIX. Se il logging segnala Error, controlla spazio e permessi. |

#### RECORD

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Channels | On / Off · **On** | Registra le conversazioni dei canali. |
| Private messages | On / Off · **On** | Registra le normali conversazioni private. MATRIX salta i target di servizi IRC conosciuti e i prefissi di autenticazione riconosciuti. Evita di condividere testo sensibile: il filtro non garantisce la riservatezza. |
| Channel events | On / Off · **On** | Registra gli eventi dei canali. |
| Network status | On / Off · **On** | Registra i messaggi di stato. |

#### PRIVACY

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Hidden channels | On / Off · **Off** | Includi i canali mascherati con Hide. Privacy da sola non sospende il logging. |

#### STORAGE

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Rotation](#menu-rotation) | Apre il sottomenu | Scegli come suddividere i file per data. |
| [Retention](#menu-retention) | Apre il sottomenu | Scegli per quanto tempo MATRIX conserva i log. |
| [Log details](#menu-details) | Apre il sottomenu | Mostra informazioni correnti su logging e spazio. |

<a name="menu-rotation"></a>

### Rotation

- **Percorso:** Menu → System → Logs → Rotation

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Daily | Select · **Default** | Separa i file per giorno. |
| Monthly | Azione | Separa i file per mese. |
| Single | Azione | Usa un unico log continuo per destinazione. |

<a name="menu-retention"></a>

### Retention

- **Percorso:** Menu → System → Logs → Retention

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Forever | Select · **Default** | Non eliminare automaticamente i vecchi log. |
| [7 days](#menu-keep-7) | Apre il sottomenu | Conserva i log per questo numero di giorni. una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [30 days](#menu-keep-30) | Apre il sottomenu | Conserva i log per questo numero di giorni. una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [90 days](#menu-keep-90) | Apre il sottomenu | Conserva i log per questo numero di giorni. una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [180 days](#menu-keep-180) | Apre il sottomenu | Conserva i log per questo numero di giorni. una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |
| [365 days](#menu-keep-365) | Apre il sottomenu | Conserva i log per questo numero di giorni. una durata inferiore può rimuovere vecchie voci MATRIX dopo approvazione. |

<a name="menu-keep-7"></a>

### 7 days

- **Percorso:** Menu → System → Logs → Retention → 7 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 7 giorni. le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-30"></a>

### 30 days

- **Percorso:** Menu → System → Logs → Retention → 30 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 30 giorni. le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-90"></a>

### 90 days

- **Percorso:** Menu → System → Logs → Retention → 90 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 90 giorni. le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-180"></a>

### 180 days

- **Percorso:** Menu → System → Logs → Retention → 180 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 180 giorni. le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-keep-365"></a>

### 365 days

- **Percorso:** Menu → System → Logs → Retention → 365 days

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Mantieni la durata di conservazione esistente. |
| Apply | Azione | Applica una conservazione di 365 giorni. le voci MATRIX più vecchie possono essere eliminate. |

<a name="menu-details"></a>

### Log details

- **Percorso:** Menu → System → Logs → Log details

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

- **Percorso:** Menu → System → GNU Screen · Menu → Effects → GNU Screen

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Transitions | On / Off · **On** | Consenti transizioni tra finestre in GNU Screen, purché le impostazioni generali lo permettano. |
| Typing FX | On / Off · **On** | Consenti gli effetti di digitazione in GNU Screen se gli effetti globali e le animazioni sono attivi. |

<a name="menu-profile-new"></a>

### Save As

- **Percorso:** Menu → Save As

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Type profile name | 1–16 caratteri: a–z, 0–9, _ o -. primo carattere alfanumerico | Inserisci un nome univoco. L'input viene convertito in minuscolo. |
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

### Rename profile · editor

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
| Yes, delete | Azione | Elimina definitivamente il profilo selezionato. Se è attivo, carica o crea default. se era selezionato all'avvio, il prossimo avvio userà default. |

<a name="menu-profile-legacy"></a>

### Import colours

- **Percorso:** Menu → Manage profiles → Import colours

#### OLD THEMES

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| [Saved theme name](#menu-profile-legacy-apply) | Apre il sottomenu | Seleziona un vecchio tema. |
| No saved colours | Sola lettura | Mostrato se non ce ne sono. |

<a name="menu-profile-legacy-apply"></a>

### Import colours · confirmation

- **Percorso:** Menu → Manage profiles → Import colours → Saved theme name

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Lascia invariati i colori. |
| Apply colours | Azione | Applica soltanto le impostazioni dei colori del vecchio tema. Usa Save Matrix per conservarle nel profilo completo. |

<a name="menu-profile-reset"></a>

### Factory reset

- **Percorso:** Menu → Manage profiles → Factory reset

Prima salva una copia con **Save As**. **Menu → Manage profiles → Factory reset → Reset default** sostituisce `default` per entrambe le tavolozze. Disattiva Auto Save, la registrazione di MATRIX, Privacy Timer e Auto Privacy. Ripristina i filtri dei log e le opzioni delle note. Conserva gli altri profili, i log esistenti, le note e gli orari dei promemoria. I log di Irssi sono indipendenti. **`/matrix profile reset` agisce subito.**

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Lascia invariate le preferenze correnti. |
| Reset default | Azione | [Impostazioni di fabbrica](#factory57) · Auto Save, Logging, Privacy Timer, Auto Privacy → Off |

<a name="menu-nick-menu"></a>

### Nickname context menu

- **Percorso:** [i] → Channel Overview → People → @nickname
- **Percorso:** [i] → Channel Overview → People → +nickname
- **Percorso:** Nickname context menu

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Query | Azione | Apri una chat privata con il nick selezionato. |
| WHOIS | Azione | Richiedi informazioni sull'utente. l'output segue Menu → Nicknames → WHOIS. |
| Ping | Azione | Invia una richiesta CTCP PING per misurare il tempo di risposta. |
| Version | Azione | Richiedi la versione del client IRC dell'utente. |
| [Nick colour >](#menu-nick-colour) | Apre il sottomenu | Assegna o rimuovi un colore solo per questo nick su questa connessione. |
| Copy nick | Azione | Richiedi la copia del nick negli appunti del terminale. Il terminale può rifiutare scritture OSC 52. la selezione con Shift è un'alternativa. |
| [Ignore >](#menu-ignore) | Apre il sottomenu | Scegli i tipi di messaggio da ignorare per questo nick su questa connessione. |
| [Kick...](#menu-kick) | Apre il sottomenu | Rimuovi il nick dal canale dopo conferma. richiede permessi da operatore. |
| [Op... / Deop...](#menu-nick-op) | Apre il sottomenu | Concedi o rimuovi lo stato operatore del membro selezionato. L'opzione visibile dipende dal ruolo corrente. |
| [Voice... / Devoice...](#menu-nick-voice) | Apre il sottomenu | Concedi o rimuovi voice al membro selezionato. |
| Close | Azione | Chiudi il menu nick. Anche [x] nel titolo lo chiude. |

<a name="menu-nick-colour"></a>

### Individual nick colour

- **Percorso:** [i] → Channel Overview → People → @nickname → Nick colour >
- **Percorso:** [i] → Channel Overview → People → +nickname → Nick colour >
- **Percorso:** Nickname context menu → Nick colour >

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Nick colour | Auto, Style, Classic, Neon, Ice, Amber, Pink, Violet, White, Dark, Minimal, Red, Orange, Gold, Lime, Blue, Cyan, Purple, Rose, Silver, 256 colours, Green · **Auto** | Auto rimuove la personalizzazione. Style segue il tema. un colore con nome o numero imposta questo nick individualmente. Il menu resta aperto durante l'anteprima. Il titolo [List] indica colore solo per la lista. Selezionare un colore riattiva quel nick dopo un cambio di stile. |

<a name="menu-ignore"></a>

### Ignore >

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore >
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore >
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

### Ignore · Private messages

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore > → Private messages
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore > → Private messages
- **Percorso:** Nickname context menu → Ignore > → Private messages

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-public"></a>

### Ignore · Channel text

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore > → Channel text
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore > → Channel text
- **Percorso:** Nickname context menu → Ignore > → Channel text

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-notices"></a>

### Ignore · Notices

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore > → Notices
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore > → Notices
- **Percorso:** Nickname context menu → Ignore > → Notices

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-ctcps"></a>

### Ignore · CTCP

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore > → CTCP
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore > → CTCP
- **Percorso:** Nickname context menu → Ignore > → CTCP

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-actions"></a>

### Ignore · Actions

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore > → Actions (/me)
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore > → Actions (/me)
- **Percorso:** Nickname context menu → Ignore > → Actions (/me)

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-all"></a>

### Ignore · Ignore all

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore > → Ignore all...
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore > → Ignore all...
- **Percorso:** Nickname context menu → Ignore > → Ignore all...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-ig-clear"></a>

### Ignore · Clear filters

- **Percorso:** [i] → Channel Overview → People → @nickname → Ignore > → Clear filters...
- **Percorso:** [i] → Channel Overview → People → +nickname → Ignore > → Clear filters...
- **Percorso:** Nickname context menu → Ignore > → Clear filters...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Ignore | Azione | Torna indietro senza applicare. |
| On network | Sola lettura | Mostra la connessione interessata. |
| Filter type | Sola lettura | Mostra quale filtro viene modificato. |
| Confirm ignore / Confirm removal | Azione | Applica il filtro o la rimozione proposta. Ricontrolla prima la regola corrente. |

<a name="menu-kick"></a>

### Kick...

- **Percorso:** [i] → Channel Overview → People → @nickname → Kick...
- **Percorso:** [i] → Channel Overview → People → +nickname → Kick...
- **Percorso:** Nickname context menu → Kick...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Cancel | Azione | Non fare nulla. |
| From channel | Sola lettura | Conferma il canale selezionato. |
| Confirm kick | Azione | Espelli il membro selezionato attuale se il permesso è ancora valido. |

<a name="menu-nick-op"></a>

### Op / Deop confirmation

- **Percorso:** [i] → Channel Overview → People → @nickname → Op... / Deop...
- **Percorso:** [i] → Channel Overview → People → +nickname → Op... / Deop...
- **Percorso:** Nickname context menu → Op... / Deop...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Back | Azione | Torna senza cambiare ruolo. |
| On channel | Sola lettura | Canale di destinazione. |
| Confirm Op | Azione | Invia +o per questo membro se ancora consentito. |
| Confirm Deop | Azione | Invia -o per questo membro se ancora consentito. |

<a name="menu-nick-voice"></a>

### Voice / Devoice confirmation

- **Percorso:** [i] → Channel Overview → People → @nickname → Voice... / Devoice...
- **Percorso:** [i] → Channel Overview → People → +nickname → Voice... / Devoice...
- **Percorso:** Nickname context menu → Voice... / Devoice...

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| < Back | Azione | Torna senza cambiare ruolo. |
| On channel | Sola lettura | Canale di destinazione. |
| Confirm Voice | Azione | Invia +v per questo membro se ancora consentito. |
| Confirm Devoice | Azione | Invia -v per questo membro se ancora consentito. |

<a name="menu-cm-stats"></a>

### Statistics

- **Percorso:** [i] → Channel Overview → Statistics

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
| Nickname and count | Sola lettura | Fino ai tre partecipanti più attivi per numero di messaggi. No messages se vuoto. |

<a name="menu-inbox-panel"></a>

### Inbox panel

- **Percorso:** Inbox panel

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| INBOX (count) | Sola lettura | Mostra PM e menzioni non letti, prima le notifiche urgenti più vecchie. [x] chiude il pannello. |
| UNREAD (count) | Sola lettura | Vista alternativa da /inbox all o /matrix unread. include anche i normali canali non letti. |
| Message preview | Azione | Fai clic su una voce per aprire la conversazione e mostrare il primo PM non letto, ove disponibile. Mostra ora, rete, tipo, conteggio, numero finestra e nick/canale. I canali nascosti hanno il nome mascherato e nessuna anteprima. quelli silenziati sono omessi. |
| Page [>] | Azione | Pagina successiva. Funzionano anche la rotellina o /inbox prev e /inbox more. |
| All caught up | Sola lettura | Nessuna conversazione non letta corrispondente. |

<a name="menu-privacy-panel"></a>

### Privacy button / Notifications

- **Percorso:** Privacy button / Notifications

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Privacy OFF / Privacy ON | Azione | Fai clic sul pulsante in basso per mascherare o ripristinare la chat. Quando attivo, il contenuto è nascosto e gli invii normali sono bloccati. i totali delle notifiche per rete rimangono visibili. Unlock azzera questi contatori. Il logging continua se attivato. |
| Notifications | Sola lettura | Nuovi messaggi privati accettati per rete dall'inizio di Privacy. Questo pannello non mostra nick né anteprime. |

<a name="menu-away-edit"></a>

### Away text editor (Away reason / NOTICE text)

- **Percorso:** Away text editor (Away reason / NOTICE text)

| Opzione | Valori / predefinito | Descrizione |
| --- | --- | --- |
| Save | Azione | Salva il testo modificato (Enter). |
| Use default | Azione | Cancella il testo personalizzato e ripristina il messaggio integrato. |
| Cancel | Azione | Ripristina la bozza di input precedente senza cambiare l'impostazione. |
