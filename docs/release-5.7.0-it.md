# MATRIX 5.7.0 FINAL · Note di rilascio

[EN](release-5.7.0.md) · [PL](release-5.7.0-pl.md) · [DE](release-5.7.0-de.md) · **IT**

[Guida](user-guide-it.md) · [Mappa dei menu](menu-map-it.md) · [Comandi](commands-it.md) · [Test](testing-5.7.0.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.0)

[matrix-5.7.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/matrix-5.7.0.pl) · [MATRIX-5.7.0-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-FINAL.zip) · [MATRIX-5.7.0-Website.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-Website.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/SHA256SUMS)

## Novità rispetto alla 5.6.0 HOTFIX

Premi **Ctrl+R** in un canale o in una conversazione privata per usare Irssi a tutta larghezza. Puoi leggere, selezionare testo e scrivere mentre arrivano nuovi messaggi. Con **Ctrl+B** o **Ctrl+R** ripristini i pannelli di MATRIX.

Su desktop **Profiles** precede **System**. L’ultima voce è **Menu → System → Take the Red Pill** (Ctrl+R), subito sotto Help. Con poco spazio può apparire **Red Pill**. La voce GNU Screen compare solo dentro Screen. Mobile conserva l’ordine precedente senza Red Pill.

Red Pill nasconde entrambi i pannelli e ripristina tema, orologio, barre di stato di Irssi e selezione del terminale. A destra del topic appare **Take the Blue Pill [Ctrl+B]**. Con 20–39 colonne resta solo la scorciatoia. Sotto le 20 colonne o con la barra disattivata il suggerimento scompare. Il topic sul server resta intatto. Entrambe le scorciatoie funzionano nei due sensi su desktop. Chiudi prima eventuali editor e finestre di conferma.

**Alt+← / Alt+→** scorre le conversazioni private in MATRIX. In Red Pill passa ciclicamente tra i canali a cui partecipi in ordine di numero, saltando Status e messaggi privati. Se il terminale intercetta i tasti, usa `/matrixnavleft` e `/matrixnavright`. Bozza e posizione del cursore restano associate alla conversazione anche per canali omonimi su reti diverse.

## Copia e incolla in Red Pill

Seleziona la conversazione col tasto sinistro senza Maiusc o Alt. Lascia fuori le barre di stato.

- **Windows Terminal, manuale** · Con la selezione attiva fai un solo clic destro in uno spazio vuoto. Se compare un menu, scegli Copia. **Maiusc + clic destro** può unire le righe con spazi, creando l’effetto di due colonne.
- **Windows Terminal, automatico** · Abilita la copia automatica in Impostazioni → Interazione (`"copyOnSelect": true`). Rilascia il tasto sinistro. Un altro clic destro può incollare il testo.
- **PuTTY e KiTTY per Windows** · Seleziona e rilascia. Se necessario, controlla Window → Selection → Auto-copy selected text to system clipboard. Di solito il tasto destro incolla.
- **Verifica** · Incolla tre messaggi brevi in un editor senza ritorno a capo automatico. Le interruzioni dipendono dal terminale e da GNU Screen. MATRIX non ricostruisce i messaggi dalle righe visualizzate.
- **In Irssi** · Controlla la destinazione. Normalmente si usa Ctrl+Maiusc+V in Windows Terminal o Maiusc+Ins in PuTTY/KiTTY. Alla conferma per più righe, Ctrl+P mostra l’anteprima, Ctrl+C annulla e Ctrl+K invia.

## Conversazioni e numerazione

In modalità Desktop, MATRIX raggruppa le finestre dei canali per rete e mette quelle private in coda. Entrare in un canale o uscirne può spostare i numeri delle reti successive. Le finestre vuote conservano la cronologia. Park (`/pin`) sposta il canale nel gruppo dei canali fissati in cima alla propria rete. `/unpin` ripristina la posizione precedente quando possibile. Le finestre con nome, bloccate o speciali possono riservare numeri. Controlla con `/window list`.

## Correzioni

**Log locali** · Un nome di rete o di conversazione molto lungo non interrompe più la registrazione di MATRIX e non cancella le righe in attesa delle altre conversazioni. Le azioni come `* oper waves` conservano il nick del mittente. MATRIX continua a oscurare i dati sensibili e le frasi ambigue come `secret recipe`. [#1](https://github.com/emiksel/matrix-irssi/issues/1)

Dopo **Esc** e un clic poteva comparire una sequenza SGR nella riga di input. MATRIX ora riconosce il rapporto del mouse anche in frammenti. Con Bracketed Paste i caratteri di controllo incollati non cambiano vista. Irssi gestisce ancora la conferma su più righe. Save As e Rename verificano il nome incollato per intero e chiedono una conferma separata. Dopo lo scaricamento tornano le barre, l’orologio e il tema di Irssi.

## Impostazioni di fabbrica

Al primo avvio Auto legge `TERM` dentro Irssi. Se contiene `256`, `direct` o `truecolor` seleziona il profilo a 256 colori, altrimenti ANSI 16. Il nome del terminale, ad esempio PuTTY, non basta. Controlla `/matrix colours`. Usa `/matrix colours 16`, `/matrix colours 256` o `/matrix colours auto` per cambiare subito. Le preferenze salvate hanno la precedenza. Save As crea un profilo con nome. Il solo `/save` di Irssi non lo salva.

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

## [Ambito dei test](testing-5.7.0.md)

Test eseguiti su Debian con Irssi, sia direttamente sia in GNU Screen. La versione precedente è stata provata anche con PuTTY GTK su Linux. In questa serie non sono state eseguite le applicazioni native PuTTY, KiTTY e Windows Terminal su Windows. macOS e BSD non sono stati verificati.

### SHA-256

```text
29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl
```
