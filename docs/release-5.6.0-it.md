# MATRIX 5.6.0 FINAL · Note di rilascio

[EN](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0.md) · [PL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-pl.md) · [IT](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-it.md) · [DE](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-de.md)

## Novità rispetto alla versione 5.5.0

**Mobile Auto · Touch On** · MATRIX adatta la vista ai terminali stretti, anche nelle sessioni SSH da telefono. Controlla dimensioni e modalità con `/matrix mobile status`. Desktop conserva il menu completo. Mobile lascia più spazio alla chat nascondendo la barra laterale e sospendendo la lista dei nick di Screen e le animazioni.

Auto esce da Desktop sotto le 90 colonne o le 21 righe. Per tornare servono 100 colonne **e** 24 righe. Mobile usa Compact a partire da 40 × 14 e Safe al di sotto di una delle due soglie. Le soglie distinte evitano continui cambi di vista quando appare la tastiera. Concludi la modifica locale o conferma o annulla le modifiche al canale prima di cambiare vista.

Tocca **[#]** per aprire le conversazioni raggruppate per rete. **PM** e **@** mostrano gli avvisi. **R** indica i promemoria scaduti. Il terminale deve trasmettere gli eventi del mouse. Per selezionare il testo, chiudi il pannello e prova `/matrix mobile touch off`. Il mouse su Desktop ha impostazioni indipendenti.

La scorciatoia `/mm` funziona solo in Mobile, se libera. Se un altro script la usa, digita `/matrix mobile menu` o sostituisci `/mm` con `/matrix mobile` negli esempi. La modalità vale per la sessione dello script. Al successivo caricamento si riparte da Auto.

Dopo `/mm remind 30` scrivi la nota, premi Invio per rileggerla e premi di nuovo Invio alla richiesta di conferma. I 30 minuti decorrono dal salvataggio. Esc o `/cancel` annulla la modifica. La conferma di un promemoria conserva la nota.

Auto Privacy si sospende in Mobile. Restano disponibili il timer singolo e la maschera manuale. Un cambio di dimensioni non sblocca lo schermo. Per sbloccarlo usa `/matrix privacy off`. Privacy nasconde la vista mentre traffico IRC e registrazione attiva possono proseguire.

## Menu → Sidebar → Channels

Con **Active indicator** imposti insieme **Active arrow** e **Selection lines**. Entrambe restano regolabili separatamente. **Mixed** segnala scelte diverse e non è selezionabile. **Default** ripristina i due valori iniziali, **Style** segue il colore del tema. Active channel ha un colore proprio.

Selection lines si sposta da Panel a Channels e continua a valere per i messaggi privati. Il divisore verticale, la barra del canale e le parentesi della rete hanno controlli separati. Nei pannelli stretti puoi vedere Indicator, Selection e Typing FX.

## Menu → Effects → Typing Effects

**Typing Effects** riunisce Enabled, Colour e Flash time con **Cursor** (Shape, Colour) e **Input** (Prompt, Input text). Anche con i lampi disattivati puoi impostare cursore e testo. Le voci spostate da Appearance e Colour settings mantengono i valori salvati.

## Menu → Nicklist → Colours → Divider

**Follow Sidebar** usa il colore di Panel → Dividers anche con la barra sinistra nascosta. **Default** ripristina il prefisso precedente, **Style** segue il tema e **Off** nasconde la linea aggiunta. Il colore scelto nella tavolozza è indipendente. La linea occupa la colonna del prefisso fino all’ultima riga disponibile. Il testo di un prefisso personalizzato ha la precedenza.

Una linea nera su sfondo nero è invisibile. Prova Style o un colore chiaro. In GNU Screen con molto traffico la colonna aggiuntiva può aumentare i dati inviati al terminale. Scegli Off per ridurli.

## Irssi · Privacy · `/reload`

Con `/reload` il bordo predefinito delle finestre di Irssi rimane scuro. La barra blu accanto al pannello è stata eliminata. I temi personalizzati conservano i loro bordi. Quando scarichi lo script dalla memoria, Irssi ripristina il suo aspetto.

Durante i passaggi rapidi tra reti MATRIX controlla meglio la conversazione di destinazione. Il ridimensionamento conserva bozza e cursore. Dopo lo sblocco di Privacy vengono ripristinati la posizione nella cronologia, il funzionamento di PageUp e i pannelli. La protezione dell’incolla rimane attiva.

## Colori del terminale

La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

Controlla la modalità con `/matrix colours`. `/matrix colours 256` ripristina la tavolozza estesa. `/matrix colours auto` si basa sul valore di `TERM` visto da Irssi, anche in GNU Screen. La scelta vale per tutta la sessione. ANSI 16 usa i colori del terminale, quindi le tonalità dipendono dalla sua configurazione.

Al primo passaggio ad ANSI 16, MATRIX sceglie i colori di base o luminosi più vicini. Ogni tavolozza conserva stile e colori propri. Nelle barre strette cerca Mode. Il segno `[x]` indica la scelta attiva. Usa **Save As** per creare un profilo, poi **Save Matrix** o **Auto Save** per le modifiche. Il solo `/save` di Irssi non salva il profilo MATRIX.

## Prove e limiti

Il candidato finale ha funzionato per 60 minuti in Irssi su due reti IRC locali, ricevendo tutti i 17 102 messaggi. Tre serie separate hanno coperto 300 ricaricamenti dello script e 300 della configurazione. Le prove non comprendevano telefoni fisici o app SSH native.

Dopo molti ridimensionamenti estremi la barra può scomparire brevemente. Carica MATRIX prima di dividere manualmente la finestra a destra. Se vedi solo una parte di una bozza lunga, Ctrl+A e Ctrl+E portano il cursore alle estremità. Verifica il destinatario prima di inviare.

## Installazione e aggiornamento

I vecchi profili conservano i colori. Se Divider è assente, usa Follow Sidebar. Crea un profilo con Save As. Mantieni attiva una sola copia di MATRIX.

Salva tutta la directory `~/.irssi/matrix/`, inclusi `profile-ansi16.json` e `notes-ansi16.json` se presenti. Le modalità colore salvate restano attive. I profili precedenti ereditano le impostazioni Privacy mancanti dagli effetti esistenti. Prova un nuovo profilo prima di sostituire quello abituale.

[matrix-5.6.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/matrix-5.6.0.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/MATRIX-5.6.0-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/SHA256SUMS)

`/script list` · Prima di caricare 5.6.0 scarica dalla memoria lo script precedente usando il nome mostrato. Se Status resta in History, selezionalo e digita `/scrollback end`.

Esegui i comandi della shell in una cartella vuota. Verifica la somma prima di installare. Carica lo script in Irssi e controlla la diagnostica. Attiva l’avvio automatico dopo una prova manuale riuscita.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0/matrix-5.6.0.pl &&
printf '%s\n' '5ab365c10eae83ba3186a71980f36c5d15034611c18260d215af8c2810e3a5db  matrix-5.6.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.6.0.pl "$HOME/.irssi/scripts/matrix-5.6.0.pl"
```

**Irssi**

```text
/script load matrix-5.6.0.pl
/matrix doctor
/matrixhelp
```

**SHA-256** · `5ab365c10eae83ba3186a71980f36c5d15034611c18260d215af8c2810e3a5db`

[Irssi](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/user-guide-it.md#ch-03) · [Mappa dei menu](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/menu-map-it.md) · [Mappa dello script](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/source-map-it.md) · [Piano di sviluppo](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/roadmap-it.md) · [Tests](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/testing-5.6.0.md) · [5.5.0 → 5.6.0](https://github.com/emiksel/matrix-irssi/compare/v5.5.0...v5.6.0)
