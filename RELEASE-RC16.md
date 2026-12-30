**Pre-release for testing.** [MATRIX 5.6.0 HOTFIX](https://github.com/emiksel/matrix-irssi/releases/tag/v5.6.0-hotfix) remains the stable release.

[Download the script](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0-rc16/matrix-5.7.0-rc16.pl) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0-rc16/SHA256SUMS) · [Polski](#polski)

## What changed since RC10

- **Take the Blue Pill [Ctrl+B]** appears at the right of the TOPIC bar in Red Pill. Press **Ctrl+B** or **Ctrl+R** to return. In Desktop mode the hint shrinks to the shortcut at 20–39 columns and disappears below 20 or when TOPIC is off. Only the displayed topic is shortened. The server topic stays intact.
- Pasted formatting no longer triggers view changes during normal bracketed paste. Irssi keeps control of its confirmation prompt. **Save As** and **Rename** validate the pasted name as a whole and require a separate confirmation.
- Check the hint while resizing, switching channels and PMs, and reattaching GNU Screen. Verify that your draft and cursor stay in place.

## Take the Red Pill

Press **Ctrl+R** in a channel or private conversation, or choose **Menu → System → Take the Red Pill** below Help. On a narrow sidebar the label may read **Red Pill**.

The channel sidebar and the GNU Screen nicklist disappear. Your conversation fills the window with your original Irssi theme, clock and status bars. New messages keep arriving. You can scroll back, type, send messages and select just the lines you want with the mouse.

Press **Ctrl+B** or **Ctrl+R** to bring back your MATRIX panels, colours and mouse controls. The switch is available in Desktop mode. Mobile is unchanged.

## Copy chat without the side panels

Enter Red Pill first. Drag with the **left mouse button** and release. Use a normal text selection without Shift or Alt. Leave the input and status bars outside the selection.

| Terminal | How to copy |
| --- | --- |
| **Windows Terminal** (manual) | In **Settings → Interaction**, turn **Automatically copy selection to clipboard** off. With text still highlighted, **right-click once** without Shift. If a menu appears, choose **Copy**. |
| **Windows Terminal** (automatic) | Turn the same option on (`"copyOnSelect": true`). Release the left button to copy. **Stop there** — a right-click can paste into Irssi. |
| **PuTTY** | Drag and release to copy. If the clipboard stays empty, enable **Window → Selection → Auto-copy selected text to system clipboard** and save the session. By default, right-click pastes. |
| **KiTTY for Windows** | Use the same **Window → Selection** option in your KiTTY session. Release the left button to copy. With the default mouse settings, right-click pastes. |

**Two columns after pasting?** In Windows Terminal, Shift + right-click can join rows into one long line with spaces. Copy again with a plain right-click while the selection is active, or use automatic copying. Alt + drag makes a rectangular selection.

Test with three short messages in Notepad using **Ctrl+V**. With word wrap off, each timestamp should start a new line. Red Pill hands selection to the terminal. The terminal and GNU Screen can still affect where long lines wrap. MATRIX does not reconstruct the original IRC messages from screen rows.

To paste back into Irssi, check the destination first. Use **Ctrl+Shift+V** in Windows Terminal or **Shift+Insert** in PuTTY and KiTTY with their default bindings. If you see the multiline prompt, **Ctrl+P** previews the paste, **Ctrl+C** cancels and **Ctrl+K** sends. Keep paste confirmation enabled. If only Irssi joins indented lines, check `/set paste_join_multiline`.

## Shortcuts and commands

| Key or command | MATRIX | Red Pill |
| --- | --- | --- |
| **Ctrl+R** or **Ctrl+B** | Show classic Irssi | Restore MATRIX |
| **Alt+← / Alt+→** | Previous / next private conversation | Previous / next joined channel in window order |
| `/matrixnavleft` / `/matrixnavright` | Same as Alt+← / → | Same as Alt+← / → if the terminal intercepts the keys |
| **Ctrl+← / Ctrl+→** | Irssi word movement | Irssi word movement |

Channel navigation wraps around, skipping Status and PMs. Drafts and cursor positions stay with their conversations, including channels with the same name on different networks. Use `/matrix menu` to open the menu. RC16 uses the existing commands and adds no separate copy command.

## Other changes since 5.6.0 HOTFIX

- **Automatic window numbering.** On Desktop, MATRIX groups real Irssi window numbers by network and closes gaps after joins and parts. For example, if the first network uses 2–18 and the second starts at 19, a new channel on the first network takes 19 and the second network starts at 20. PM-only windows follow channels. Empty buffers are preserved. Reserved or fixed windows can still leave gaps. Check `/window list` before using a number.
- **Pinned channels.** Use `/pin` on the current channel to move it to the front of its network. Use `/unpin` to return it to its previous position where possible. Drag to reorder within the same network and pin group.
- **Restoring Irssi.** Unloading MATRIX restores the native clock and theme and redraws existing history. RC16 also restores mouse handling after leaving Red Pill and releases the mouse again after a GNU Screen reattach in Red Pill.

## Polski

**Wersja testowa. Stabilną wersją pozostaje 5.6.0 HOTFIX.**

Od RC10 poprawiliśmy obsługę wklejania tekstu z kodami formatowania i okien potwierdzenia Irssi. Pola **Save As** i **Rename** sprawdzają całą wklejoną nazwę i wymagają osobnego zatwierdzenia.

W RC16 po prawej stronie paska TOPIC w Red Pill pojawia się **Take the Blue Pill [Ctrl+B]**. Przy szerokości 20–39 kolumn w trybie Desktop zostaje sam skrót. Poniżej 20 kolumn lub przy wyłączonym pasku podpowiedź znika. Temat kanału na serwerze pozostaje bez zmian.

**Ctrl+R** lub **Menu → System → Take the Red Pill** przełącza kanał albo rozmowę prywatną na klasyczny widok Irssi. Znikają oba panele, wracają oryginalne kolory, zegar i paski stanu. Możesz dalej pisać i czytać nowe wiadomości. **Ctrl+B** lub ponowne **Ctrl+R** przywraca MATRIX. Funkcja działa w trybie Desktop.

- **Windows Terminal** — w **Ustawienia → Interakcja** wybierz, czy zaznaczenie ma się kopiować automatycznie. Jeśli opcja jest wyłączona, zaznacz lewym przyciskiem, puść i kliknij raz prawym bez Shift. Jeśli pojawi się menu, wybierz **Kopiuj**. Przy włączonej opcji wystarczy puścić lewy przycisk. Prawy może wtedy wkleić tekst do Irssi.
- **PuTTY i KiTTY** — zaznacz lewym przyciskiem i puść. Jeżeli schowek pozostaje pusty, włącz **Window → Selection → Auto-copy selected text to system clipboard** i zapisz sesję. Prawy przycisk domyślnie wkleja.
- **Tekst w dwóch kolumnach** — unikaj Shift + prawy przycisk w Windows Terminal. Może połączyć wiersze spacjami. Alt podczas zaznaczania tworzy prostokąt. Sprawdź trzy krótkie wiadomości w Notatniku z wyłączonym zawijaniem. Podział długich wiadomości zależy od terminala i GNU Screen.
- **Wklejanie do Irssi** — sprawdź aktywny kanał lub PM. Domyślnie użyj **Ctrl+Shift+V** w Windows Terminal lub **Shift+Insert** w PuTTY i KiTTY. Gdy Irssi pyta o potwierdzenie, **Ctrl+P** pokazuje podgląd, **Ctrl+C** anuluje, a **Ctrl+K** wysyła. Jeśli tylko Irssi łączy wcięte wiersze, sprawdź `/set paste_join_multiline`.
- **Alt+← / →** lub `/matrixnavleft` i `/matrixnavright` w Red Pill przełączają kanały po kolei, z pominięciem Statusu i PM-ów. Po powrocie do MATRIX znów przełączają PM-y. Szkic i pozycja kursora zostają w danej rozmowie. **Ctrl+← / →** przesuwa kursor po słowach.
- **Numeracja** — po wejściu na kanał lub wyjściu z niego MATRIX porządkuje rzeczywiste numery okien według sieci. Jeżeli pierwsza sieć zajmuje okna 2–18, a druga zaczyna się od 19, nowy kanał w pierwszej sieci dostanie 19 i przesunie początek drugiej na 20. PM-y trafiają za kanały, a okna z zarezerwowanymi numerami zachowują swoje miejsca. Sprawdź `/window list`. Polecenia `/pin` i `/unpin` przypinają kanał na początku jego sieci i cofają przypięcie.
- Po rozładowaniu skryptu Irssi odświeża historię z własnym zegarem i motywem. Po ponownym podłączeniu przez `screen -r` w Red Pill zaznaczaniem znów zajmuje się terminal.

**Znane ograniczenia** — po pustym wklejeniu skróty mogą przez około 5 sekund działać inaczej. Wymuszenie Privacy przez inny skrypt w Red Pill może usunąć niewysłany szkic. Spóźniona odpowiedź na `/map` po 30 sekundach może się nie wyświetlić.

## Try RC16

Back up your Irssi settings. Run this in a fresh directory on the machine running Irssi. Keep your stable autorun entry unchanged for this test.

```sh
base=https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0-rc16
curl -fLO "$base/matrix-5.7.0-rc16.pl" &&
curl -fLO "$base/SHA256SUMS" &&
sha256sum -c SHA256SUMS &&
install -Dm644 matrix-5.7.0-rc16.pl "$HOME/.irssi/scripts/matrix-5.7.0-rc16.pl"
```

In Irssi, run `/script list`. Unload the previous MATRIX copy with `/script unload` followed by its listed name. Load only one version at a time.

```text
/script load matrix-5.7.0-rc16.pl
/matrix doctor
```

To go back, unload RC16 using the name shown by `/script list` and load your previous script again.

**Known limitations** — an empty bracketed paste can affect shortcuts for about five seconds. Forcing Privacy from another script in Red Pill can discard an unsent draft. A late `/map` reply after 30 seconds may be missing from the display.

**RC16 tests** — two one-hour runs, direct and under GNU Screen. Each received 400/400 messages and passed 305 TOPIC checks without script errors or restarts. PuTTY on Linux was tested over SSH. Native Windows clients and physical phones were not tested.

**Test coverage** — Irssi 1.4.5 and GNU Screen, including PMs, reconnecting to Screen, switching across 26 channels on two test networks, drafts, reload and unload. Native Windows clipboard behaviour still needs testing across terminal versions. [Report an issue](https://github.com/emiksel/matrix-irssi/issues) with your client version, Screen usage and copy settings.

[Windows Terminal selection](https://learn.microsoft.com/en-us/windows/terminal/selection) · [Interaction settings](https://learn.microsoft.com/en-us/windows/terminal/customize-settings/interaction) · [PuTTY settings](https://the.earth.li/~sgtatham/putty/latest/htmldoc/Chapter4.html#config-selection) · [KiTTY](https://github.com/cyd01/KiTTY)