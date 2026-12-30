# MATRIX 5.7.0 FINAL · What we tested

30 December 2026 · [Release notes](release-5.7.0.md) · [Guide](user-guide.md) · [Source map](source-map.md)

We tested the two logging fixes in Irssi 1.4.5 on Debian 13.7, Linux x86-64. A local IRC server supplied synthetic conversations. The 20-minute sessions ran in parallel on RC19. The final script changes four lines of release identification only. We repeated the logging tests, terminal profile checks and reload tests on the file distributed as 5.7.0 FINAL.

## Continuous logging on RC19

| Expected records in each session | Direct Irssi | Irssi in GNU Screen |
| --- | ---: | ---: |
| Ordinary channel messages | 1,200 | 1,200 |
| Actions from a user named `oper` | 172 | 172 |
| Private messages | 240 | 240 |
| Encoded target at the 250-byte limit | 120 | 120 |
| Encoded target above the limit | 400 | 400 |
| **Records verified in order within each conversation** | **2,132 / 2,132** | **2,132 / 2,132** |
| Additional test values masked | 60 / 60 | 60 / 60 |

Both sessions lasted 20 minutes, included terminal resizes and Privacy changes, and exited normally. The comparison checked the sequence of identifiers in each file. No test value appeared in plain text. The local server allowed channel names up to 128 bytes. The threshold applies to the encoded filename component. Many networks impose shorter channel limits.

## Targeted checks

| Scope | Result | Build |
| --- | --- | --- |
| Log paths, pending writes, reset, rotation, retention, permissions and missing Digest::SHA | 168 checks passed, including 10,000 events across 1,328 destinations | RC19 and FINAL |
| Filtering and action labels | 1,618 checks passed, plus 28 combined checks | RC19 and FINAL |
| Conversation view, drafts, paste, logging and colour selection under `xterm` and `xterm-256color` | 74 checks passed and 80 entries verified | RC19 and FINAL |
| Automatic colours, resize, logs and reload under `putty` and `putty-256color` | 20 checks passed per profile | RC19 and FINAL |
| Settings, mouse, resets, restart, disconnecting and resuming Screen, and five-minute Privacy timers | 604 checks passed across 13 runs | RC19 |
| Script load, queue, 250/251-byte names, masking, actions, reload and exit | Passed directly and in Screen with the right-hand nicklist enabled | FINAL |

The clean-install check ran the shell steps from START.md in two temporary home directories. The script checksum matched, the autorun link loaded one copy, and MATRIX logging was off on first launch both directly and in GNU Screen.

These counts describe assertions in completed runs. Some checks cover the same behaviour. The file-level tests used the actual Perl routines with simulated Irssi callbacks. In a comparison with the RC18 Auto build, 28 of 1,588 recorded events changed, all expected action labels. The other 1,560 matched. The interactive tests used real Irssi in local pseudo-terminals. A calibration run used a different TERM value than expected in Screen. The test environment was adjusted and the checks repeated.

## Scope and limitations

- **Logging** · Ordinary log paths are unchanged. Above 250 encoded bytes, MATRIX uses `long.` followed by a SHA-256 digest. If Digest::SHA is unavailable, MATRIX warns once and skips entries requiring a shortened name. Unrelated pending writes stay queued. An action such as `* oper waves` retains its author. Ambiguous message text such as `secret recipe` remains masked. Review [issue #1](https://github.com/emiksel/matrix-irssi/issues/1) for the remaining trade-off.
- **GNU Screen** · The tests used a local FIFO build of GNU Screen 4.09.01. The timed run covered logging inside Screen. Separate nicklist tests exposed the executable at the usual Linux path in an isolated environment. MATRIX still looks for `/usr/bin/screen` or `/bin/screen`. Additional paths and terminal-size handling are tracked in [issue #2](https://github.com/emiksel/matrix-irssi/issues/2).
- **PuTTY, KiTTY and Windows Terminal** · The Linux terminal profiles exercise colour selection and input handling. An earlier RC18 Auto run also exercised PuTTY GTK 0.83 on Linux/X11. The Windows versions of PuTTY and KiTTY and native Windows Terminal were outside this run. Clipboard behaviour and physical colours depend on the terminal and its settings.
- **Other environments** · We did not test macOS, BSD, other processor architectures, physical phones or public IRC networks in this run. No four-hour test was repeated on this build.

## Quick manual check

Use a temporary Irssi configuration. Turn on MATRIX logging, open a channel and a private conversation, and leave a draft in each. Press Ctrl+R, switch channels and return with Ctrl+B. Confirm the draft and cursor position. Send a harmless action, then check the local log. Preview and cancel a multiline paste. After a profile reset and restart, verify that logging and both Privacy timers are off and that the existing logs and notes remain.

## SHA-256

```text
29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e  matrix-5.7.0.pl
5e3acd0b88f3ffe3f315baeee285b2fbe1b85d5a17d8467bcc6c9aa9f66adc3f  matrix-5.7.0-rc19.pl
```
