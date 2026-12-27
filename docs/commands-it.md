# MATRIX 5.4.0 FINAL · Comandi

[EN](commands.md) · [PL](commands-pl.md) · **IT** · [DE](commands-de.md)

[Guida utente](user-guide-it.md) · [Mappa dei menu](menu-map-it.md) · [MATRIX](https://matrixirc.org/) · [GitHub](https://github.com/emiksel/matrix-irssi) · [Roadmap](../ROADMAP.md)

Esegui i comandi in Irssi sostituendo le destinazioni di esempio. `/matrixhelp`, `/matrix help` e Menu → System → Help stampano sei link. Controlla Status se non li vedi nella finestra attiva.

| Comando | Azione |
| --- | --- |
| `/matrixhelp` · `/matrix help` | Solo link del progetto |
| `/matrix` · `/matrix doctor` | Stato e diagnostica |
| `/matrix menu` · `/matrix menu off` | Apri o chiudi Menu |
| `/matrixfind IRCnet/#linux` · `/matrixfind 24` · `/matrixfind ali` | Cerca per rete, numero o testo |
| `/matrixnetnext` · `/matrixnavup` · `/matrixnavdown` | Rete successiva e navigazione canali |
| `/matrixnavleft` · `/matrixnavright` | Scorri i privati |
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
| `/matrix style dark` · `/matrix colours auto` · `/matrix colours 16` · `/matrix colours 256` | Stile e tavolozza terminale |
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
| `/matrix profile import` · `/matrix profile reset` | Anteprima importazione o ripristino profilo predefinito. Salva prima una copia |
