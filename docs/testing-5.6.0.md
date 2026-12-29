# MATRIX 5.6.0 FINAL · Test report

[Release notes](release-5.6.0.md) · [Menu map](menu-map.md) · [User guide](user-guide.md)

## Scope

RC13 was the reference for expected behaviour. Comparisons with 5.5.0 covered older features. The two regression runs and the one-hour test used RC14. Only four version lines changed for FINAL. The published script was also loaded and checked under its final filename.

The lab used Irssi 1.4.5, Perl 5.40.1, GNU Screen 4.9.1, pseudo-terminals and two local IRC servers with six channels. Screen and controlled FIFO tests covered the nicklist. Terminal profiles and simulated mouse reports do not establish compatibility with every physical client.

## Regression results

| Check | Observation |
|---|---|
| Two regression runs | 4,034 counted checks per run, including repeated palette cases. The second run resumed at the Screen stage after a timing-sensitive Back action at 405 ms. The repeat used 650 ms. |
| Script loading | 100 unload and load pairs and 200 loads over the active script completed. |
| Irssi configuration reload | No blue strip in 300 reloads. RC13 showed the strip in all 300 samples, with 200 persisting. |
| Short traffic checks | 5,184 of 5,184 messages accounted for. |
| Published script | Rechecked loading, 3,036 palette and action checks, 24 compact menu paths, 33 editor checks, 137 Screen checks, 36 functional checks, 17 Mobile checks and nine theme checks. |

## One-hour run on 29 December 2026

From 14:41:28 to 15:41:28 UTC, a single process received all 17,102 expected messages, including 16,550 channel messages and 552 private messages. The test included 12 Privacy markers, 12 reminders, 24 size changes, six configuration reloads and three script reloads. No unintended outgoing message or visible marker was observed during the masked intervals. One earlier Privacy alert could not be reproduced and remains inconclusive.

The run averaged 9.47% CPU on this host. Resident memory rose from 41,032 to 52,832 KiB at 30 minutes and 58,308 KiB at the end. Scrollback and reloads contributed to the workload. These measurements alone cannot establish or exclude a memory leak. Registered handlers and commands stayed at 281 and 44 respectively. Timer counts varied from four to twelve and returned to zero on unload.

In a separate comparison at ten messages per second, the coloured nicklist divider increased terminal output by 15.48% relative to RC13. With the divider off the difference was −0.02%. These figures describe output volume on the test terminal.

## Limits and follow-up

- An additional startup probe injected entire commands at once. Six of 30 RC14 attempts did not reach the server. With tracing, 62 of 62 RC14 attempts and 60 of 62 RC13 attempts arrived. Irssi's paste guard intervened twice on RC13. Character-by-character entry succeeded in all 24 attempts on each version. The original cause remains open.
- In extreme resize tests both versions recovered in 120 of 120 trials. A manually split window and a horizontally scrolled draft still warrant visual checks. Draft contents were preserved in the tested case.
- Physical iOS and Android keyboards, touch selection, rotation, PuTTY, KiTTY and tmux need separate hands-on checks. Privacy masks the screen while IRC traffic and enabled logging can continue.
