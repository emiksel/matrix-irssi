# MATRIX 5.3.1 FINAL

MATRIX 5.3.1 improves profile recovery, nickname colours and Channel Management.

- Choose individual nickname colours from the expanded picker and restore them with your profile.
- Keep Part and Quit colours when migrating older profiles. MATRIX checks for missing colour records and conflicting saves before replacing profile data.
- Review **Confirm changes** before editing channel modes. MATRIX restores confirmation when it cannot verify a saved decision to disable it.
- Cancelling a local edit now keeps pending text out of channel chat.

## Upgrade

Stop other sessions that share your configuration and back up the entire `~/.irssi/matrix/` directory before upgrading. Load only one copy of MATRIX. Run `/matrix doctor` and `/matrix profile list`, then check your active profile and nickname colours.

If MATRIX reports a conflict, reload the newer profile or save your changes under a new name. If a colour record is missing, stop saving and restore the matching files from the same backup. Keep `profiles.json`, `profile-colours.json` and `channel-confirm.json` together when present.

Download `matrix-5.3.1.pl` and `SHA256SUMS` into the same directory and run `sha256sum -c SHA256SUMS`. Install only the Perl script.

[Installation](https://github.com/emiksel/matrix-irssi/tree/v5.3.1#install) · [Commands](https://github.com/emiksel/matrix-irssi/blob/v5.3.1/docs/commands.md) · [Changes since 5.3.0](https://github.com/emiksel/matrix-irssi/compare/v5.3.0...v5.3.1)
