# MATRIX 5.9.0 FINAL · Comandi

[EN](commands.md) · [PL](commands-pl.md) · **IT** · [DE](commands-de.md)

[Guida utente](user-guide-it.md) · [Mappa dei menu](menu-map-it.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Piano di sviluppo](roadmap-it.md) · [Mappa dello script](source-map-it.md) · [Note di rilascio](release-5.9.0-it.md)

## [5.9.0 FINAL](release-5.9.0-it.md) · Split View

Fai clic destro su un canale nella barra laterale. **Sticky Vertical** lo fissa a sinistra e **Sticky Horizontal** in alto. Gli altri canali si aprono nel riquadro libero.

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

**Aggiornamento dalla 5.7.0** · Controlla `/matrix logs status`. MATRIX usa ora l’impostazione globale `autolog` di Irssi. Se prima solo MATRIX registrava le chat, controlla quali conversazioni includere e usa `/matrix logs on` per continuare la registrazione. Con `/save` salvi le impostazioni di Irssi.

**Alt+← / Alt+→** scorre le conversazioni private in MATRIX. In Red Pill passa ciclicamente tra i canali a cui partecipi in ordine di numero, saltando Status e messaggi privati. Se il terminale intercetta i tasti, usa `/matrixnavleft` e `/matrixnavright`. Bozza e posizione del cursore restano associate alla conversazione anche per canali omonimi su reti diverse.

La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

Controlla la modalità con `/matrix colours`. `/matrix colours 256` ripristina la tavolozza estesa. `/matrix colours auto` si basa sul valore di `TERM` visto da Irssi, anche in GNU Screen. La scelta vale per tutta la sessione. ANSI 16 usa i colori del terminale, quindi le tonalità dipendono dalla sua configurazione.

Prima salva una copia del profilo attivo con **Save As**. **Menu → Manage profiles → Factory reset → Reset default** sostituisce `default` in entrambe le tavolozze, disattiva Auto Save e i due timer Privacy e ripristina le opzioni delle note. Gli altri profili, le note, gli orari dei promemoria e autolog di Irssi restano invariati. Il comando `/matrix profile reset` ha effetto immediato.

Esegui i comandi in Irssi sostituendo le destinazioni di esempio. `/matrixhelp`, `/matrix help` e Menu → System → Help stampano sei link. Controlla Status se non li vedi nella finestra attiva.

| Comando | Azione |
| --- | --- |
| `Ctrl+R` · `Ctrl+B` | Irssi a tutta larghezza ↔ MATRIX (Desktop) |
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
| `/matrix effect rain` · `/matrix effect stars` · `/matrix effect random` · `/matrix effect off` · `/matrix effect on` | Sfondo del canale |
| `/rain status` · `/rain on` · `/rain off` · `/rain speed slow` · `/rain light` · `/rain colour ice` | Opzioni Rain |
| `/matrix stars status` · `/matrix stars speed slow` · `/matrix stars brightness bright` · `/matrix stars frequency rare` · `/matrix stars density light` · `/matrix stars colour pink` | Opzioni Stars |
| `/gaway Back in 10 minutes` · `/gaway off` | Attiva o disattiva Away su tutte le reti |
| `/autoaway status` · `/autoaway duration 30min` · `/autoaway on` · `/autoaway off` · `/autoaway reason Lunch` · `/autoaway notice default` | Soglia di inattività, motivo e avviso |
| `/matrix privacy on` · `/matrix privacy off` · `/matrix privacy effect stars` | Copri, sblocca o scegli effetto |
| `/matrix privacy timer 10` · `/matrix privacy timer off` · `/matrix privacy auto 15` · `/matrix privacy auto off` | Timer singolo e inattività in minuti |
| `/matrix logs on` · `/matrix logs off` · `/matrix logs status` | Controlla, attiva o disattiva autolog di Irssi. [Menu → System → Logs → Logging](user-guide-it.md#ch-26) |
| `/matrix profile list` · `/matrix profile save night` · `/matrix profile load night` | Elenca, salva e carica profili |
| `/matrix profile rename night dusk` · `/matrix profile autosave on` · `/matrix profile autosave off` | Rinomina e imposta Auto Save |
| `/matrix profile import` · `/matrix profile reset` | Importa i colori o ripristina subito. Prima usa Save As |

## Interfaccia mobile e SSH

**Mobile Auto · Touch On** · MATRIX adatta la vista ai terminali stretti, anche nelle sessioni SSH da telefono. Controlla dimensioni e modalità con `/matrix mobile status`. Desktop conserva il menu completo. Mobile lascia più spazio alla chat nascondendo la barra laterale e sospendendo la lista dei nick di Screen e le animazioni.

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

[Mobile · SSH](user-guide-it.md#mobile) · [Typing Effects](user-guide-it.md#menu-typing-options) · [Divider](user-guide-it.md#menu-nicklist-divider)
