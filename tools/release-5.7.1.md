**Stable release for Irssi** · [English](https://github.com/emiksel/matrix-irssi/blob/v5.7.1/docs/release-5.7.1.md) · [Polski](https://github.com/emiksel/matrix-irssi/blob/v5.7.1/docs/release-5.7.1-pl.md) · [Italiano](https://github.com/emiksel/matrix-irssi/blob/v5.7.1/docs/release-5.7.1-it.md) · [Deutsch](https://github.com/emiksel/matrix-irssi/blob/v5.7.1/docs/release-5.7.1-de.md)

**Upgrading from 5.7.0?** Run `/matrix logs status`. MATRIX now uses Irssi’s global `autolog` setting. If you previously used only the MATRIX logger, review `/set autolog_path`, `/set autolog_level` and `/set autolog_ignore_targets` before switching it on. Use `/matrix logs on` or `/set autolog ON`, then `/save` to persist your settings. Your existing MATRIX logs stay untouched.

### Changes since 5.7.0

- **Native logging** · Menu → System → Logs → Logging controls Irssi directly. Ordinary phrases such as “secret recipe” and actions such as `* oper waves` stay readable. A file name that exceeds the filesystem limit can still prevent that conversation from being logged. Other conversations continue. MATRIX no longer masks sensitive text or manages retention. Hidden conversations and messages received during Privacy can be logged. [#1](https://github.com/emiksel/matrix-irssi/issues/1)
- **GNU Screen** · The right nicklist now finds Screen in additional installation directories and trusted absolute entries in `PATH`. Terminal size requests account for the operating system and Perl architecture. [#2](https://github.com/emiksel/matrix-irssi/issues/2)
- **Reload** · With the same configuration, `/reload` preserves colours, alignment, Red Pill, drafts, window numbers, the last valid `/matrixundo` operation and the current compact menu page. The divider stayed clear during testing.
- **Mouse** · Fixed coordinates appearing in the input line after Esc and a click, including when a mouse binding is missing.

Thanks to @y-o-o-z for reporting the logging and GNU Screen issues.

### Installation

Back up your Irssi configuration and `~/.irssi/matrix/`. Unload the previous copy and remove its autorun link. Download **matrix-5.7.1.pl** and **SHA256SUMS** or extract **MATRIX-5.7.1-FINAL.zip**. Run `sha256sum -c SHA256SUMS` in the download folder before following the [installation guide](https://github.com/emiksel/matrix-irssi/blob/v5.7.1/docs/setup.md).

### Verification

A 30-minute comparison ran on local IRC servers with Irssi 1.4.5, directly and under GNU Screen 4.9.1. The final script also passed 100 consecutive reloads in each environment. [Test results and limitations](https://github.com/emiksel/matrix-irssi/blob/v5.7.1/docs/testing-5.7.1.md)
