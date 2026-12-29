# MATRIX 5.6.0 HOTFIX · Note di rilascio

[English](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix.md) · [Polski](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-pl.md) · [Italiano](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-it.md) · [Deutsch](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-de.md)

## Modifiche rispetto alla 5.6.0 FINAL

**Windows Terminal** · Quando un link breve sostituiva uno più lungo, Windows Terminal poteva sottolineare gli spazi successivi o mostrare “Invalid URI”. Quando un link appare, si sposta o scompare, MATRIX sospende per 200 ms il disegno di Rain e Stars per consentire al terminale di riconoscere i link. Normal e Fast mantengono le velocità originali. Puoi continuare a scrivere e ricevere messaggi.

**Privacy** · La schermata Privacy non mostra più il comando di sblocco e il suggerimento Ctrl+U. Digita `/matrix privacy off` e premi Invio per tornare alla chat. Se sbagli, Ctrl+U cancella il comando in corso. Le impostazioni salvate restano invariate.

Se avevi scelto Slow per il problema dei link, puoi tornare a `/rain speed normal` o `/rain speed fast`. Colori predefiniti, profili e menu restano invariati.

## Installazione e aggiornamento

Fai una copia della cartella di Irssi. Usa `/script list` e scarica dalla memoria lo script MATRIX attivo usando il suo nome. Se necessario, sostituisci il vecchio collegamento in autorun. Carica una sola copia.

[Perl](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/MATRIX-5.6.0-HOTFIX.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/SHA256SUMS)

**Linux**

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl &&
printf '%s\n' 'dd40aec6f7d3f200b2b89ddca5980720f1a10cc5f378173f463b1f1118a846b9  matrix-5.6.0-hotfix.pl' | sha256sum -c - &&
install -Dm644 matrix-5.6.0-hotfix.pl "$HOME/.irssi/scripts/matrix-5.6.0-hotfix.pl"
```

**Irssi**

```text
/script load matrix-5.6.0-hotfix.pl
/matrix doctor
```

[Guida](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/user-guide-it.md) · [Mappa dei menu](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/menu-map-it.md) · [Comandi](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/commands-it.md) · [Piano di sviluppo](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/roadmap-it.md) · [Tests (EN)](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/testing-5.6.0-hotfix.md) · [5.6.0 FINAL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0-it.md)
