# MATRIX 5.9.0 FINAL for Irssi

[Website](https://matrixirc.org) · [Guides](https://docs.matrixirc.org) · [GitHub](https://github.matrixirc.org) · [Downloads](https://download.matrixirc.org) · [Roadmap](https://roadmap.matrixirc.org) · [Issues](https://issues.matrixirc.org)

## English

Press **Ctrl+R** in a channel or private conversation to use the full width of Irssi. Messages keep arriving while you read, select text or type. **Ctrl+B** or **Ctrl+R** brings the panels back.

**Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings.

Back up the active profile with **Save As**. **Menu → Manage profiles → Factory reset → Reset default** replaces `default` in both palettes, turns off Auto Save and both Privacy timers, and resets note options. Other named profiles, notes, reminder times and Irssi autolog stay intact. `/matrix profile reset` applies immediately.

**Mobile Auto · Touch On** · MATRIX adapts to a narrow terminal, including an SSH session on a phone. Check the current size and layout with `/matrix mobile status`. Desktop keeps the full settings menu. Mobile gives the chat more room by hiding the sidebar, pausing the Screen nicklist and stopping decorative motion.

[Mobile · SSH](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/user-guide.md#mobile) · [Menu](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/menu-map.md)

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use a UTF-8 terminal and Irssi with Perl support. GNU Screen adds the right-hand nicklist. Back up your Irssi configuration, scripts and `~/.irssi/matrix/` before updating. Check `/script list` and unload the old script by name. Remove only its old autorun link. Run block 1 in a fresh directory and continue only if the checksum matches. Use block 2 in Irssi. After a successful manual start, block 3 optionally enables autorun. Adjust paths if you use `--home`.

## Polski

Naciśnij **Ctrl+R** na kanale lub w rozmowie prywatnej, aby otworzyć Irssi na całą szerokość okna. Nadal odbierasz wiadomości, możesz pisać i zaznaczać tekst. **Ctrl+B** lub **Ctrl+R** przywraca panele MATRIX.

**Aktualizacja z 5.7.0** · Sprawdź `/matrix logs status`. MATRIX korzysta teraz z globalnego ustawienia `autolog` w Irssi. Jeśli rozmowy zapisywał dotąd tylko MATRIX, sprawdź zakres zapisu i włącz `/matrix logs on`, żeby kontynuować logowanie. Polecenie `/save` zapisuje ustawienia Irssi.

Zachowaj kopię aktywnego profilu przez **Save As**. **Menu → Manage profiles → Factory reset → Reset default** zastępuje `default` dla obu palet, wyłącza Auto Save i oba timery Privacy oraz resetuje opcje notatnika. Pozostałe profile, notatki, terminy przypomnień i autolog Irssi pozostają bez zmian. Polecenie `/matrix profile reset` działa od razu.

**Mobile Auto · Touch On** · MATRIX dostosowuje widok do wąskiego terminala, także w sesji SSH na telefonie. Wpisz `/matrix mobile status`, aby sprawdzić wymiary i układ. Desktop zachowuje pełne menu ustawień. W trybie Mobile rozmowa zajmuje więcej miejsca, bo znikają lewy panel i nicklista Screen, a animacje zostają wstrzymane.

[Mobile · SSH](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/user-guide-pl.md#mobile) · [Menu](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/menu-map-pl.md)

Domyślny tryb to **Auto**, chyba że profil ma zapisany inny wybór. Auto włącza **256 Colours**, gdy `TERM` zawiera `256`, `direct` lub `truecolor`. W pozostałych przypadkach wybiera **ANSI 16**. Jeśli odcienie w PuTTY lub KiTTY wyglądają nieprawidłowo, wybierz **Menu → Personalisation → Appearance → Colour mode → ANSI 16** albo wpisz `/matrix colours 16`. Zmiana działa od razu, bez restartu Irssi i ponownego łączenia z IRC.

Użyj terminala UTF-8 oraz Irssi z obsługą Perla. GNU Screen pozwala wyświetlić nicklistę po prawej. Przed aktualizacją zrób kopię konfiguracji, skryptów i `~/.irssi/matrix/`. Sprawdź `/script list` i wyładuj poprzedni skrypt po nazwie. Usuń tylko jego stary link z autorun. W pustym katalogu wykonaj blok 1, po zgodnej sumie kontrolnej wykonaj blok 2 w Irssi. Po poprawnym uruchomieniu możesz włączyć autostart blokiem 3. Jeśli korzystasz z `--home`, dostosuj ścieżki.

## Italiano

Premi **Ctrl+R** in un canale o in una conversazione privata per usare Irssi a tutta larghezza. Puoi leggere, selezionare testo e scrivere mentre arrivano nuovi messaggi. Con **Ctrl+B** o **Ctrl+R** ripristini i pannelli di MATRIX.

**Aggiornamento dalla 5.7.0** · Controlla `/matrix logs status`. MATRIX usa ora l’impostazione globale `autolog` di Irssi. Se prima solo MATRIX registrava le chat, controlla quali conversazioni includere e usa `/matrix logs on` per continuare la registrazione. Con `/save` salvi le impostazioni di Irssi.

Prima salva una copia del profilo attivo con **Save As**. **Menu → Manage profiles → Factory reset → Reset default** sostituisce `default` in entrambe le tavolozze, disattiva Auto Save e i due timer Privacy e ripristina le opzioni delle note. Gli altri profili, le note, gli orari dei promemoria e autolog di Irssi restano invariati. Il comando `/matrix profile reset` ha effetto immediato.

**Mobile Auto · Touch On** · MATRIX adatta la vista ai terminali stretti, anche nelle sessioni SSH da telefono. Controlla dimensioni e modalità con `/matrix mobile status`. Desktop conserva il menu completo. Mobile lascia più spazio alla chat nascondendo la barra laterale e sospendendo la lista dei nick di Screen e le animazioni.

[Mobile · SSH](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/user-guide-it.md#mobile) · [Menu](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/menu-map-it.md)

La modalità iniziale è **Auto**, salvo una diversa scelta nel profilo. Se `TERM` contiene `256`, `direct` o `truecolor`, Auto seleziona **256 Colours**. Negli altri casi seleziona **ANSI 16**. Se i colori in PuTTY o KiTTY appaiono diversi da quelli attesi, scegli **Menu → Personalisation → Appearance → Colour mode → ANSI 16** o digita `/matrix colours 16`. La modifica è immediata, senza riavviare Irssi o riconnettersi a IRC.

Usa un terminale UTF-8 e Irssi con il supporto Perl. GNU Screen consente di visualizzare l’elenco dei nick a destra. Prima di aggiornare, salva una copia della configurazione, degli script e di `~/.irssi/matrix/`. Controlla `/script list`, scarica il vecchio script dalla memoria e rimuovi il suo collegamento da autorun. Esegui il blocco 1 in una directory vuota. Se la verifica riesce, esegui il blocco 2 in Irssi. Dopo l’avvio manuale puoi abilitare l’avvio automatico con il blocco 3. Adatta i percorsi per `--home`.

## Deutsch

Mit **Strg+R** nutzt du in einem Kanal oder privaten Gespräch die volle Breite von Irssi. Während du liest, Text markierst oder schreibst, kommen weiterhin Nachrichten an. **Strg+B** oder **Strg+R** bringt die MATRIX-Seitenleisten zurück.

**Umstieg von 5.7.0** · Prüfe `/matrix logs status`. MATRIX verwendet jetzt die globale Irssi-Einstellung `autolog`. Falls bisher nur MATRIX deine Gespräche protokolliert hat, prüfe die Auswahl der Gespräche und aktiviere die Aufzeichnung mit `/matrix logs on`. Mit `/save` speicherst du deine Irssi-Einstellungen.

Sichere das aktive Profil mit **Save As**. **Menu → Manage profiles → Factory reset → Reset default** ersetzt `default` in beiden Paletten, deaktiviert Auto Save sowie beide Privacy-Timer und setzt die Notizoptionen zurück. Andere Profile, Notizen, Erinnerungszeiten und Irssi-Autolog bleiben erhalten. `/matrix profile reset` wirkt sofort.

**Mobile Auto · Touch On** · MATRIX passt sich an schmale Terminals an, auch bei SSH auf dem Smartphone. Mit `/matrix mobile status` prüfst du Größe und Ansicht. Desktop bietet das vollständige Menü. Mobile schafft mehr Platz für den Chat, blendet die Seitenleiste aus und pausiert die Screen-Nickliste und die Animationen.

[Mobile · SSH](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/user-guide-de.md#mobile) · [Menu](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/menu-map-de.md)

Die Voreinstellung ist **Auto**, sofern das Profil keinen anderen Modus vorgibt. Enthält `TERM` den Wert `256`, `direct` oder `truecolor`, wählt Auto **256 Colours**. Andernfalls gilt **ANSI 16**. Falls die Farben in PuTTY oder KiTTY anders als erwartet aussehen, wähle **Menu → Personalisation → Appearance → Colour mode → ANSI 16** oder gib `/matrix colours 16` ein. Die Änderung wirkt sofort, ohne Irssi neu zu starten oder die IRC-Verbindung zu trennen.

Nutze ein UTF-8-Terminal und Irssi mit Perl-Unterstützung. GNU Screen ermöglicht die rechte Nickliste. Sichere vor dem Update die Konfiguration, die Skripte und `~/.irssi/matrix/`. Prüfe `/script list`, entlade das alte Skript anhand seines Namens und entferne nur seinen alten Autostart-Link. Führe Block 1 in einem leeren Verzeichnis aus. Bei korrekter Prüfsumme folgt Block 2 in Irssi. Nach erfolgreichem Start kannst du mit Block 3 den Autostart einrichten. Passe die Pfade bei `--home` an.

## 1 · Shell

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.9.0/matrix-5.9.0.pl &&
printf '%s\n' 'bbe8a077b87ab60ecaca55ceba2ebb593c9635a5c4c905e290d282bf82256e9a  matrix-5.9.0.pl' | sha256sum -c - &&
install -Dm644 matrix-5.9.0.pl "$HOME/.irssi/scripts/matrix-5.9.0.pl"
```

## 2 · Irssi

```text
/script load matrix-5.9.0.pl
/matrix doctor
/matrix logs status
/matrixhelp
```

## 3 · Shell · autorun

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.9.0.pl "$HOME/.irssi/scripts/autorun/matrix-5.9.0.pl"
```

MATRIX by [mxl](https://github.com/emiksel). GNU GPL v2. See LICENSE.
