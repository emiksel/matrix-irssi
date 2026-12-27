## MATRIX 5.4.1 RC1

**[Download the script](https://github.com/emiksel/matrix-irssi/releases/download/v5.4.1-rc1/matrix-5.4.1-rc1.pl)** · [ZIP with installation guide](https://github.com/emiksel/matrix-irssi/releases/download/v5.4.1-rc1/MATRIX-5.4.1-RC1.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.4.1-rc1/SHA256SUMS)

This release candidate fixes a colour problem in MATRIX 5.4.0 when you switch SSH clients and return to the same GNU Screen session. It is the main download for testing. [5.4.0 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.4.0) remains available.

### What went wrong in 5.4.0

A profile saved in Windows Terminal could look different after reattaching from PuTTY or KiTTY. Pink and Amber could both turn red. Violet and Ice could both turn blue. This affected the colour picker, chat and nicklist even when `/matrix doctor` reported 256 colours.

The Irssi window inside Screen can keep the terminal type it started with. Screen may see the newly attached terminal as `xterm` and reduce several indexed colours to one ANSI colour. The saved profile still contains the original selections.

### How RC1 handles the switch

Leave **Colours** on **Auto**. MATRIX checks the attached display at startup, on reattachment and after a resize. For a compatible display where colours would be reduced, it sends indexed colours through Screen using DCS passthrough. It checks the layout before positioning any text. If detection or geometry checks fail, normal rendering remains in place.

No change to PuTTY, KiTTY or `.screenrc` is required. After installing RC1 once, switch clients without restarting Irssi or reloading MATRIX. Manual colour modes and saved profiles remain available.

### Check the fix

1. Open a GNU Screen session in Windows Terminal. Load RC1 in Irssi with **Colours** set to **Auto**.
2. Open **Menu → Nicklist → Colours**. Compare Pink with Amber, then Violet with Ice.
3. Detach from Screen and return to that same session from PuTTY or KiTTY. Check the same entries and the chat nicknames. Reattach from Windows Terminal to check the return trip.
4. Optionally run `/matrix doctor`. A typical corrected session shows `Outer TERM xterm, colour output 256, DCS`. A session already displaying the full palette may show `native`.

| Colour picker entry | 5.4.0 after reattachment in the test | RC1 | Reference |
| --- | ---: | ---: | ---: |
| Pink | 9 | 205 | 205 |
| Amber | 9 | 214 | 214 |
| Violet | 12 | 141 | 141 |
| Ice | 12 | 81 | 81 |

The table shows palette indices. All 18 named entries matched the `xterm-256color` reference in the test. Regression checks covered all nine styles, saved profiles, scrollback, mouse selection, resizing, drafts and Privacy during reattachment.

Tests used Irssi 1.4.5, a local GNU Screen 4.9.1 build using FIFO transport and the PuTTY 0.83 terminal engine. Visual confirmation in the Windows applications, including KiTTY, is still welcome. Terminal themes can affect the appearance of the basic ANSI colours.

### Install or update

Back up your configuration and `~/.irssi/matrix/`. Download the script and SHA256SUMS into one empty directory, or extract the ZIP. Run `sha256sum -c SHA256SUMS`. Follow the [setup guide](https://github.com/emiksel/matrix-irssi/blob/v5.4.1-rc1/docs/setup.md) to unload the previous script, replace its autorun link if needed and load one copy of RC1. Keep your existing profile.

```text
ae235347054a8f9649292a81a559637f05c2066a5aedaafd84eb294229170852  matrix-5.4.1-rc1.pl
```

[Report a colour issue](https://github.com/emiksel/matrix-irssi/issues/new/choose) with your client and version, Screen version, the two TERM lines from `/matrix doctor` and the affected colours. Remove private details from screenshots.
