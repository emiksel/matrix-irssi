# MATRIX 5.7.1 FINAL · Note di rilascio

[EN](release-5.7.1.md) · [PL](release-5.7.1-pl.md) · [DE](release-5.7.1-de.md) · **IT**

[Guida](user-guide-it.md) · [Mappa dei menu](menu-map-it.md) · [Comandi](commands-it.md) · [Test](testing-5.7.1.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1)

## Log di Irssi · [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Aggiornamento dalla 5.7.0** · Controlla `/matrix logs status`. MATRIX usa ora l’impostazione globale `autolog` di Irssi. Se prima solo MATRIX registrava le chat, controlla quali conversazioni includere e usa `/matrix logs on` per continuare la registrazione. Con `/save` salvi le impostazioni di Irssi.

**Menu → System → Logs → Logging** controlla la registrazione automatica di Irssi. Il menu riflette subito le modifiche apportate con `/set autolog`. Lo stato indica l’impostazione e non verifica i permessi di scrittura dei singoli file.

| MATRIX | Irssi |
| --- | --- |
| `/matrix logs on` | `/set autolog ON` |
| `/matrix logs off` | `/set autolog OFF` |
| `/matrix logs status` | `/set autolog` |

Prima di attivare i log, controlla i percorsi con `/set autolog_path`, i tipi di messaggi con `/set autolog_level` e le esclusioni con `/set autolog_ignore_targets`. Irssi può registrare anche i canali nascosti, i messaggi privati e le conversazioni durante Privacy. MATRIX non oscura più parole o credenziali nei messaggi. Controlla con `/log` i log aperti separatamente. Possono restare attivi anche con autolog disattivato.

L’archivio `matrix/logs/` e il file `matrix/logging.json` restano intatti. MATRIX non esegue più la rotazione o la cancellazione dei file. Le impostazioni precedenti delle categorie e della conservazione non vengono trasferite. I limiti dei nomi dipendono da Irssi e dal file system. Se un file non si apre, verifica percorso e permessi. Con `/reload` ripristini il valore salvato di autolog.

## MATRIX 5.7.0 → 5.7.1

**Ricaricamento** · A parità di configurazione, `/reload` conserva Red Pill, bozze, numeri delle finestre, l’ultima operazione valida di `/matrixundo`, colori e allineamento. I menu compatti mantengono la pagina corrente. Nei test di ricaricamento non è comparsa la striscia blu accanto al divisore. Le modifiche salvate su disco restano valide.

**Mouse** · Nei casi verificati, un clic dopo Esc non inserisce più coordinate come `0;126;28M` nella riga di testo, anche con associazioni mancanti o sequenze ricevute in più parti. La conferma di Irssi per il testo incollato rimane attiva.

**GNU Screen** · MATRIX cerca l’eseguibile anche in altre directory di installazione e nei percorsi assoluti attendibili di `PATH`. Le dimensioni del terminale vengono lette in base al sistema e all’architettura di Perl. Dopo il ridimensionamento o il rientro con `screen -r`, verifica la lista dei nick a destra e il mouse con `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

## Aggiornamento

Fai una copia della configurazione e di `~/.irssi/matrix/`. Tieni attiva una sola copia. Rimuovi il vecchio collegamento da autorun. Con `/script list` identifica lo script precedente e scaricalo dalla memoria usando il nome mostrato, ad esempio `/script unload matrix_5_7_0`. Scarica e verifica il nuovo file in una directory vuota.

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl &&
printf '%s\n' '800028aa2db154b1c2cd0e75a7e3405c647bb69f31824cbdf5d468f7427db2c9  matrix-5.7.1.pl' | sha256sum -c - &&
install -Dm644 matrix-5.7.1.pl "$HOME/.irssi/scripts/matrix-5.7.1.pl"
```

**Irssi**

```text
/script load matrix-5.7.1.pl
/matrix doctor
/matrix logs status
```

## [Verifica](testing-5.7.1.md)

Il confronto è durato 30 minuti su Debian 13 con Irssi 1.4.5, direttamente e in GNU Screen 4.9.1. Il traffico proveniva da server IRC locali. Per gli altri sistemi sono stati confrontati i valori ioctl con le definizioni. Le prove dal vivo non hanno incluso macOS, BSD o terminali Windows nativi.

[matrix-5.7.1.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl) · [MATRIX-5.7.1-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/MATRIX-5.7.1-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/SHA256SUMS)
