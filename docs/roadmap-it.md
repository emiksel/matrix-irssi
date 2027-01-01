# MATRIX · Piano di sviluppo

[EN](roadmap.md) · [PL](roadmap-pl.md) · **IT** · [DE](roadmap-de.md)

[Note di rilascio](release-5.9.0-it.md) · [Mappa dei menu](menu-map-it.md) · [Mappa dello script](source-map-it.md) · [CHANGELOG](../CHANGELOG.md)

## [5.9.0 FINAL](release-5.9.0-it.md) · 2027-01-01

Fai clic destro su un canale nella barra laterale. **Sticky Vertical** lo fissa a sinistra e **Sticky Horizontal** in alto. Gli altri canali si aprono nel riquadro libero.

<a id="in-programma-per-la-571"></a>

## 5.7.1 FINAL · 2026-12-31

**Aggiornamento dalla 5.7.0** · Controlla `/matrix logs status`. MATRIX usa ora l’impostazione globale `autolog` di Irssi. Se prima solo MATRIX registrava le chat, controlla quali conversazioni includere e usa `/matrix logs on` per continuare la registrazione. Con `/save` salvi le impostazioni di Irssi. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Ricaricamento** · A parità di configurazione, `/reload` conserva Red Pill, bozze, numeri delle finestre, l’ultima operazione valida di `/matrixundo`, colori e allineamento. I menu compatti mantengono la pagina corrente. Nei test di ricaricamento non è comparsa la striscia blu accanto al divisore. Le modifiche salvate su disco restano valide.

**Mouse** · Nei casi verificati, un clic dopo Esc non inserisce più coordinate come `0;126;28M` nella riga di testo, anche con associazioni mancanti o sequenze ricevute in più parti. La conferma di Irssi per il testo incollato rimane attiva.

**GNU Screen** · MATRIX cerca l’eseguibile anche in altre directory di installazione e nei percorsi assoluti attendibili di `PATH`. Le dimensioni del terminale vengono lette in base al sistema e all’architettura di Perl. Dopo il ridimensionamento o il rientro con `screen -r`, verifica la lista dei nick a destra e il mouse con `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

[Note di rilascio](release-5.7.1-it.md) · [Test](testing-5.7.1.md)

## 5.7.0 FINAL · 2026-12-30

Premi **Ctrl+R** in un canale o in una conversazione privata per usare Irssi a tutta larghezza. Puoi leggere, selezionare testo e scrivere mentre arrivano nuovi messaggi. Con **Ctrl+B** o **Ctrl+R** ripristini i pannelli di MATRIX.

Su desktop **Profiles** precede **System**. L’ultima voce è **Menu → System → Take the Red Pill** (Ctrl+R), subito sotto Help. Con poco spazio può apparire **Red Pill**. La voce GNU Screen compare solo dentro Screen. Mobile conserva l’ordine precedente senza Red Pill.

Dopo **Esc** e un clic poteva comparire una sequenza SGR nella riga di input. MATRIX ora riconosce il rapporto del mouse anche in frammenti. Con Bracketed Paste i caratteri di controllo incollati non cambiano vista. Irssi gestisce ancora la conferma su più righe. Save As e Rename verificano il nome incollato per intero e chiedono una conferma separata. Dopo lo scaricamento tornano le barre, l’orologio e il tema di Irssi.

[Note di rilascio](release-5.7.0-it.md) · [Test](testing-5.7.0.md)

Un nome di rete o di conversazione molto lungo non interrompe più la registrazione di MATRIX e non cancella le righe in attesa delle altre conversazioni. Le azioni come `* oper waves` conservano il nick del mittente. MATRIX continua a oscurare i dati sensibili e le frasi ambigue come `secret recipe`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

## 5.6.0 HOTFIX · 2026-12-29

**Windows Terminal** · Quando un link breve sostituiva uno più lungo, Windows Terminal poteva sottolineare gli spazi successivi o mostrare “Invalid URI”. Quando un link appare, si sposta o scompare, MATRIX sospende per 200 ms il disegno di Rain e Stars per consentire al terminale di riconoscere i link. Normal e Fast mantengono le velocità originali. Puoi continuare a scrivere e ricevere messaggi.

**Privacy** · La schermata Privacy non mostra più il comando di sblocco e il suggerimento Ctrl+U. Digita `/matrix privacy off` e premi Invio per tornare alla chat. Se sbagli, Ctrl+U cancella il comando in corso. Le impostazioni salvate restano invariate.

## Pubblicato in 5.6.0 FINAL · 2026-12-29

- [x] **Mobile · SSH** MATRIX adatta la vista ai terminali stretti, anche nelle sessioni SSH da telefono. Controlla dimensioni e modalità con `/matrix mobile status`. Desktop conserva il menu completo. Mobile lascia più spazio alla chat nascondendo la barra laterale e sospendendo la lista dei nick di Screen e le animazioni.
- [x] **Touch · `/mm`** Tocca **[#]** per aprire le conversazioni raggruppate per rete. **PM** e **@** mostrano gli avvisi. **R** indica i promemoria scaduti. Il terminale deve trasmettere gli eventi del mouse. Per selezionare il testo, chiudi il pannello e prova `/matrix mobile touch off`. Il mouse su Desktop ha impostazioni indipendenti.
- [x] **Notes · Reminder** Dopo `/mm remind 30` scrivi la nota, premi Invio per rileggerla e premi di nuovo Invio alla richiesta di conferma. I 30 minuti decorrono dal salvataggio. Esc o `/cancel` annulla la modifica. La conferma di un promemoria conserva la nota.
- [x] **Privacy** Auto Privacy si sospende in Mobile. Restano disponibili il timer singolo e la maschera manuale. Un cambio di dimensioni non sblocca lo schermo. Per sbloccarlo usa `/matrix privacy off`. Privacy nasconde la vista mentre traffico IRC e registrazione attiva possono proseguire.
- [x] **Sidebar → Channels** Con **Active indicator** imposti insieme **Active arrow** e **Selection lines**. Entrambe restano regolabili separatamente. **Mixed** segnala scelte diverse e non è selezionabile. **Default** ripristina i due valori iniziali, **Style** segue il colore del tema. Active channel ha un colore proprio. Selection lines si sposta da Panel a Channels e continua a valere per i messaggi privati. Il divisore verticale, la barra del canale e le parentesi della rete hanno controlli separati. Nei pannelli stretti puoi vedere Indicator, Selection e Typing FX.
- [x] **Effects → Typing Effects** **Typing Effects** riunisce Enabled, Colour e Flash time con **Cursor** (Shape, Colour) e **Input** (Prompt, Input text). Anche con i lampi disattivati puoi impostare cursore e testo. Le voci spostate da Appearance e Colour settings mantengono i valori salvati.
- [x] **Nicklist → Colours → Divider** **Follow Sidebar** usa il colore di Panel → Dividers anche con la barra sinistra nascosta. **Default** ripristina il prefisso precedente, **Style** segue il tema e **Off** nasconde la linea aggiunta. Il colore scelto nella tavolozza è indipendente. La linea occupa la colonna del prefisso fino all’ultima riga disponibile. Il testo di un prefisso personalizzato ha la precedenza.
- [x] **Irssi · `/reload`** Con `/reload` il bordo predefinito delle finestre di Irssi rimane scuro. La barra blu accanto al pannello è stata eliminata. I temi personalizzati conservano i loro bordi. Quando scarichi lo script dalla memoria, Irssi ripristina il suo aspetto.
- [x] **IRC · PageUp** Durante i passaggi rapidi tra reti MATRIX controlla meglio la conversazione di destinazione. Il ridimensionamento conserva bozza e cursore. Dopo lo sblocco di Privacy vengono ripristinati la posizione nella cronologia, il funzionamento di PageUp e i pannelli. La protezione dell’incolla rimane attiva.

## Pubblicato in 5.5.0 FINAL · 2026-12-28

- [x] **Colori del terminale** · La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

- [x] **Menu · Sidebar · Nicklist** · Appearance riunisce stile, modalità colore e cursore. In Sidebar puoi regolare separatamente Network brackets, Status brackets, Channel separator e Selection lines. Dividers controlla la linea verticale. Nelle barre strette cerca Network [], Status [], Channel / e Selection. Back riapre la pagina precedente.

- [x] **Privacy** · **Menu → Automation → Privacy** offre impostazioni separate per Rain, Stars e Clock. Velocità, densità, luminosità e frequenza dei bagliori sono indipendenti dagli effetti della chat. Scegli il formato dell’ora e colori distinti per ora e data. Con Effect Off la conversazione resta coperta.

- [x] **Notes · REMINDER** · I nuovi blocchi note usano **Local**, il fuso orario del processo Irssi. Zone scorre Local → UTC → Europe/London. I fusi salvati e le scadenze restano invariati. Il colore dell’avviso viene salvato subito per ciascuna tavolozza e condiviso tra i profili.

- [x] **PRV-GUARD** · I NOTICE riconosciuti come provenienti da un server passano a Irssi prima dell’aggiornamento dei contatori PRV-GUARD. Restano attivi i limiti PM, NOTICE e CTCP per gli utenti e le regole di esclusione di Irssi. Status seleziona il server della rete nella finestra condivisa 1.

- [x] **Trascinamento e annullamento** · Con `matrix_order_autosave` attivo, un trascinamento o un annullamento pianifica il salvataggio 1,1 secondi dopo l’ultima modifica. Privacy e gli editor dei canali o delle note lo rimandano. Lo script tenta il salvataggio quando esci o lo scarichi dalla memoria. Una chiusura forzata può perdere l’ultima modifica.

- [x] **GNU Screen · Logs** · La lista dei nick si ripristina più rapidamente dopo un ridimensionamento in GNU Screen. Le aree cliccabili restano allineate anche in elenchi di canali larghi. Il cambio di tavolozza annulla un gesto del mouse incompleto. Il filtro dei log riconosce anche comandi sensibili separati da tabulazioni.

## Pubblicato in 5.4.0 FINAL · 2026-12-27

- [x] **Gestione del canale** · La freccia attiva ha un colore dedicato. Con `[i]` puoi nascondere, fissare o silenziare un canale, modificare argomento, chiave e limite e gestire le liste di accesso. Controlla da una a tre modifiche prima di confermare. Channel Overview comprende Information, People e Statistics.

- [x] **Mouse e operatori** · Un clic seleziona il canale. I clic sinistri ripetuti non nascondono o silenziano la chat. La chiusura ha una conferma separata. People distingue gli operatori IRC segnalati dalla rete dai privilegi del canale.

- [x] **Visibilità degli eventi** · Imposta la visibilità di JOIN, PART, QUIT e netsplit globalmente o per canale. Regola i dettagli condivisi e i colori Ident@Host separati per JOIN, PART e QUIT.

- [x] **Note e promemoria** · Le note sono locali e comuni alle reti. Puoi crearle, modificarle o eliminarle, scegliere fuso e colore, confermare i promemoria e consultare le scadenze passate.

- [x] **Privacy e ripristino** · Attiva Privacy con un timer singolo o dopo un periodo di inattività. Gli avvisi attendono lo sblocco. Migliorata la gestione di finestre piccole, scorrimento, cambio rete, barra laterale e profili salvati.

## Prossimi passi · SSH

- [ ] Restano da verificare rotazione, tastiera, tocco, scorrimento, selezione e incolla via SSH su dispositivi iOS e Android reali. Annota il client, le dimensioni del terminale e lo stato di Mobile.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Indica terminale, sistema, dimensioni e passaggi per riprodurre il problema. Rimuovi i dati privati.
