# MATRIX · Piano di sviluppo

[EN](roadmap.md) · [PL](roadmap-pl.md) · **IT** · [DE](roadmap-de.md)

[Note di rilascio](release-5.5.0-it.md) · [Mappa dei menu](menu-map-it.md) · [Mappa dello script](source-map-it.md) · [CHANGELOG](../CHANGELOG.md)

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

Il supporto per i client SSH mobili è in esame. Prima di scegliere una vista compatta occorre provare schermi stretti, rotazione, comandi tattili, tastiera virtuale, selezione e incolla su iOS e Android. Nessuna data è stata fissata.

- [ ] Mantenere la disposizione desktop e i profili esistenti.

[GitHub Issues](https://github.com/emiksel/matrix-irssi/issues/new/choose) · Indica terminale, sistema, dimensioni e passaggi per riprodurre il problema. Rimuovi i dati privati.
