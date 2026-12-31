# MATRIX 5.7.1 FINAL · Release notes

**EN** · [PL](release-5.7.1-pl.md) · [DE](release-5.7.1-de.md) · [IT](release-5.7.1-it.md)

[Guide](user-guide.md) · [Menu map](menu-map.md) · [Commands](commands.md) · [Tests](testing-5.7.1.md) · [GitHub](https://github.com/emiksel/matrix-irssi/releases/tag/v5.7.1)

## Irssi logging · [#1](https://github.com/emiksel/matrix-irssi/issues/1)

**Upgrading from 5.7.0** · Check `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If only MATRIX used to record your chats, review the targets and enable `/matrix logs on` to continue recording. Use `/save` to persist your Irssi settings.

**Menu → System → Logs → Logging** controls automatic logging in Irssi. The menu follows changes made with `/set autolog` immediately. The status shows the current setting. Check file permissions separately.

| MATRIX | Irssi |
| --- | --- |
| `/matrix logs on` | `/set autolog ON` |
| `/matrix logs off` | `/set autolog OFF` |
| `/matrix logs status` | `/set autolog` |

Check `/set autolog_path` for the file names, `/set autolog_level` for message types and `/set autolog_ignore_targets` for exclusions. Review these settings before enabling logging. Hidden channels, PMs and messages received during Privacy may be recorded. MATRIX no longer masks words or credentials in message text. Review separately opened logs with `/log`. They can continue when autolog is off.

The old `matrix/logs/` archive and `matrix/logging.json` stay untouched. MATRIX no longer rotates or deletes old files. Previous category and retention settings do not transfer. Irssi and the filesystem determine file naming limits. If Irssi cannot open one log, check the path and permissions. Running `/reload` restores the saved autolog setting.

## MATRIX 5.7.0 → 5.7.1

**Reload** · With unchanged settings, `/reload` preserves Red Pill, drafts, window numbers, the last valid `/matrixundo` operation, colours and alignment. Compact menus keep the current page. The divider stayed clear in the reload tests. Changes saved on disk still apply.

**Mouse input** · Clicking after Esc no longer leaves coordinates such as `0;126;28M` in the input line in the tested cases, including missing bindings and split reports. Irssi keeps its paste confirmation.

**GNU Screen** · MATRIX checks additional installation directories and trusted absolute entries in `PATH`. Terminal sizing uses the operating system and Perl architecture. After resizing or reattaching with `screen -r`, check the right nicklist and mouse with `/matrix doctor`. [#2](https://github.com/emiksel/matrix-irssi/issues/2)

## Upgrade

Back up your configuration and `~/.irssi/matrix/`. Use one active copy. Remove the old autorun link. Check `/script list` and unload the previous script by its actual name. For example, use `/script unload matrix_5_7_0` for the standard 5.7.0 script. In a fresh directory, download and verify the new script.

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

## [Verification](testing-5.7.1.md)

The 30-minute comparison ran on Debian 13 with Irssi 1.4.5, directly and in GNU Screen 4.9.1. The input used local IRC servers. The terminal request values for other systems were checked against definitions. macOS, BSD and native Windows terminals were outside the live test.

[matrix-5.7.1.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/matrix-5.7.1.pl) · [MATRIX-5.7.1-FINAL.zip](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/MATRIX-5.7.1-FINAL.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.1/SHA256SUMS)
