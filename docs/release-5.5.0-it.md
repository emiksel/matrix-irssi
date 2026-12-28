# MATRIX 5.5.0 FINAL · Note di rilascio

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/release-5.5.0-de.md)

La chat e Privacy hanno effetti indipendenti. MATRIX conserva due tavolozze, ripristina la posizione nella cronologia dopo Privacy ed esclude i NOTICE riconosciuti del server dai contatori antispam.

## Colori del terminale

La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

Controlla la modalità con `/matrix colours`. `/matrix colours 256` ripristina la tavolozza estesa. `/matrix colours auto` si basa sul valore di `TERM` visto da Irssi, anche in GNU Screen. La scelta vale per tutta la sessione. ANSI 16 usa i colori del terminale, quindi le tonalità dipendono dalla sua configurazione.

Al primo passaggio ad ANSI 16, MATRIX sceglie i colori di base o luminosi più vicini. Ogni tavolozza conserva stile e colori propri. Nelle barre strette cerca Mode. Il segno `[x]` indica la scelta attiva. Usa **Save As** per creare un profilo, poi **Save Matrix** o **Auto Save** per le modifiche. Il solo `/save` di Irssi non salva il profilo MATRIX.

## Menu · Sidebar · Nicklist

Appearance riunisce stile, modalità colore e cursore. In Sidebar puoi regolare separatamente Network brackets, Status brackets, Channel separator e Selection lines. Dividers controlla la linea verticale. Nelle barre strette cerca Network [], Status [], Channel / e Selection. Back riapre la pagina precedente.

Nicklist riunisce visualizzazione, ordine, larghezza e colori dei ruoli. Scegli Activity in Nick order per vedere Activity limit e Activity timeout. Needs Screen indica che la lista integrata richiede GNU Screen. FIFO ha comandi separati. Nicknames contiene My nick colour, allineamento e destinazione WHOIS.

In Colour settings, CLOCK → Colour cambia il colore degli orari nei canali e nelle conversazioni private. INFO BAR, Messages, Events, Event details e INPUT hanno controlli dedicati. L’indice mostra le scelte per 256 colori. ANSI 16 offre da `c0` a `c15` e le opzioni automatiche o ereditate disponibili.

## Privacy

**Menu → Automation → Privacy** offre impostazioni separate per Rain, Stars e Clock. Velocità, densità, luminosità e frequenza dei bagliori sono indipendenti dagli effetti della chat. Scegli il formato dell’ora e colori distinti per ora e data. Con Effect Off la conversazione resta coperta.

All’uscita da Privacy ritrovi i messaggi più recenti o il punto di lettura, anche nelle righe a capo e dopo `/clear`. Se scegli un canale entro due secondi, il cambio di finestra e l’inizio di Window avvengono nello stesso aggiornamento. Una menzione non letta ha priorità. La durata impostata rimane invariata.

## Notes · REMINDER

I nuovi blocchi note usano **Local**, il fuso orario del processo Irssi. Zone scorre Local → UTC → Europe/London. I fusi salvati e le scadenze restano invariati. Il colore dell’avviso viene salvato subito per ciascuna tavolozza e condiviso tra i profili.

## PRV-GUARD · Avvisi del server

I NOTICE riconosciuti come provenienti da un server passano a Irssi prima dell’aggiornamento dei contatori PRV-GUARD. Restano attivi i limiti PM, NOTICE e CTCP per gli utenti e le regole di esclusione di Irssi. Status seleziona il server della rete nella finestra condivisa 1.

## Trascinamento e annullamento · GNU Screen · Logs

Con `matrix_order_autosave` attivo, un trascinamento o un annullamento pianifica il salvataggio 1,1 secondi dopo l’ultima modifica. Privacy e gli editor dei canali o delle note lo rimandano. Lo script tenta il salvataggio quando esci o lo scarichi dalla memoria. Una chiusura forzata può perdere l’ultima modifica.

La lista dei nick si ripristina più rapidamente dopo un ridimensionamento in GNU Screen. Le aree cliccabili restano allineate anche in elenchi di canali larghi. Il cambio di tavolozza annulla un gesto del mouse incompleto. Il filtro dei log riconosce anche comandi sensibili separati da tabulazioni.

## Installazione

Salva tutta la directory `~/.irssi/matrix/`, inclusi `profile-ansi16.json` e `notes-ansi16.json` se presenti. Le modalità colore salvate restano attive. I profili precedenti ereditano le impostazioni Privacy mancanti dagli effetti esistenti. Prova un nuovo profilo prima di sostituire quello abituale.

[matrix-5.5.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/matrix-5.5.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/MATRIX-5.5.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.5.0/SHA256SUMS)

```sh
sha256sum -c SHA256SUMS
```

```text
/script list
```

Prima di caricare 5.5.0 scarica dalla memoria lo script precedente usando il nome mostrato. Se Status resta in History, selezionalo e digita `/scrollback end`.

```text
/script load matrix-5.5.0.pl
/matrix doctor
/matrix colours
```

**SHA-256** · `371ac395b3483f121de9f19b8ee3f536d85c5d3b44352d5980da12a22051e10d`

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/user-guide-it.md#ch-03) · [Mappa dei menu](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/menu-map-it.md) · [Mappa dello script](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/source-map-it.md) · [Piano di sviluppo](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/roadmap-it.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.5.0/docs/testing-5.5.0.md) · [5.4.0 → 5.5.0](https://github.com/emiksel/matrix-irssi/compare/v5.4.0...v5.5.0)
