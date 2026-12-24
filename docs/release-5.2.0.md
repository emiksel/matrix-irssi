## MATRIX 5.2.0 FINAL for Irssi

Keep several IRC networks open in a single terminal. Drag channels into place, fold quiet networks, then jump back to an unread mention or private message from one inbox.

[**Watch the walkthrough**](https://matrix.ipv4.pl/#video) · [Try the interactive demo](https://matrix.ipv4.pl/#demo) · [Read the setup guide](https://github.com/emiksel/matrix-irssi/blob/v5.2.0/docs/setup.md) · [Command reference](https://github.com/emiksel/matrix-irssi/blob/v5.2.0/docs/commands.md)

### In this release

- Switch between networks, pin favourite channels, mute alerts and mask channel names.
- Double-click a nickname for a private chat or right-click for WHOIS and other actions.
- Manage incoming queries with Msg Guard. Save your preferred colours, effects and controls in a profile.
- Pause motion, switch to a minimal style or mask conversations with Privacy Mode. Input stays visible and logging can continue.

### Choose a download

| File | Purpose |
| --- | --- |
| `matrix-5.2.0.pl` | The complete script. This is the only project file needed to run MATRIX in Perl-enabled Irssi. |
| `MATRIX-5.2.0-FINAL-Official-Demo.mp4` | Chaptered, silent walkthrough with simulated IRC traffic. 7:17 at 1440p60. |
| `SHA256SUMS` | Checksums for both files. |

To verify the script on Linux, put it and `SHA256SUMS` in a fresh directory and run `sha256sum --check --ignore-missing SHA256SUMS`. Confirm that `matrix-5.2.0.pl: OK` appears. The same command checks the MP4 if present.

Install the verified script in `~/.irssi/scripts/`. Unload any older MATRIX script first. In Irssi, run `/script load matrix-5.2.0.pl`, then `/matrix doctor`. Use GNU Screen for the integrated right-hand nicklist.

**Script SHA-256**

`b4a76215949c90e23f09e450cf757a9c6579e36c259405f4aafaf026f905c0e7`

Developed by **mxl** · GNU GPL v2 · Embedded nicklist based on Wouter Coekaerts’ work.
