# MATRIX 5.7.1 FINAL · Verification report

31 December 2026 · [Release notes](release-5.7.1.md) · [Upgrade guide](setup.md) · [Source map](source-map.md)

## 30-minute comparison with 5.7.0 FINAL

Two independent test drivers each ran the old release and 5.7.1 RC7 side by side. Four Irssi 1.4.5 processes used separate home directories on Debian 13.7 x86-64. One pair ran in pseudoterminals and one pair ran under GNU Screen 4.9.1. All four clients stayed connected throughout the test. No crash, script error, unexpected outgoing command, duplicate, missing numbered message, incorrect destination or out-of-order entry was found.

| Session | Build | Elapsed | Logged IDs | PMs included | Reloads | Red Pill retained | Mean CPU | Final RSS in MiB |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Direct | 5.7.0 FINAL | 1800.0 s | 900/900 | 60/60 | 18 | 0/6 | 8.50% | 44.6 |
| Direct | 5.7.1 RC7 | 1800.0 s | 900/900 | 60/60 | 18 | 6/6 | 8.52% | 43.8 |
| Screen | 5.7.0 FINAL | 1800.0 s | 900/900 | 60/60 | 18 | 0/6 | 8.16% | 44.3 |
| Screen | 5.7.1 RC7 | 1800.0 s | 900/900 | 60/60 | 18 | 6/6 | 8.25% | 44.3 |

Each client used two simulated local IRC networks with 17 and 9 channels and 150 simulated users per channel at startup. The drivers sent one numbered message every two seconds, covering UTF-8, 60 PMs, 90 actions and 90 mentions. Each session also included 60 joins, 60 parts and 24 additional text probes. All 24 probes per session were present. PMs, actions and mentions count towards the 900 IDs. The two versions received the same scenario. Irssi autolog was enabled in both builds so the comparison used the same recorder across 28 log files per session. A separate comparison below tests the old MATRIX recorder.

Each of the six five-minute cycles included three reloads, one while in Red Pill, a return to the panels, Privacy on and off, and terminal resizing. The new build kept Red Pill through all six relevant reloads per environment. The previous build left Red Pill on each of them. Privacy hid the conversation in the sampled frames and the panels returned on exit.

CPU is the Irssi process time divided by elapsed time, expressed as a percentage of one core. RSS is the last resident memory reading. Screen, the test drivers and the local servers are outside these numbers. Only RC7 detected the nonstandard Screen path and enabled the right nicklist in that pair. These single runs on a shared test machine cannot establish a performance advantage or rule out long-term leaks.

## Regression checks on the final script

- **Reload and formatting** · Two additional sessions ran 100 consecutive reloads each with incoming traffic, alternating between the panels and Red Pill. The checked window numbers, message IDs and saved files stayed consistent. With an unchanged configuration, 17 of 17 sampled history rows kept their text and colour attributes both immediately and after redraw. The previous release kept 3 of 17 in the same fixture. Checks included event formats, timestamps, alignment, unread markers, scrolled history and multiple windows.
- **Divider** · At 173 × 51, checks during and after ten reloads in each environment found no blue strip beside the divider. This particular symptom also did not reproduce on 5.7.0 in the control run.
- **Upgrade and rollback** · Compared 164 profile fields and saved JSON files when switching from 5.7.0 to 5.7.1, after 12 reloads and after switching back. Checked a nonconsecutive window number, a valid undo across reload, rejection of stale undo, UTF-8 drafts, cursor position, notes and reminders, factory reset, compact menu pages, switching networks and returning to Desktop.
- **Input** · 95 checks passed with the xterm-256color profile and 107 with screen-256color. Scenarios included Esc followed by a click, split reports, missing bindings and reload. The putty and putty-256color terminal descriptions were also exercised.
- **Incomplete input** · An artificial test stopped an SGR report immediately after the prefix, delayed, then typed digits and Enter. Direct Irssi delivered 12 of 12 expected lines without stray characters. With two or four preceding Esc keys under GNU Screen, the test probe saw only Esc keys in six of the twelve cases. Those six lines were not sent in either build. This applies to deliberately incomplete input. The normal complete click tests passed.
- **GNU Screen** · The test used Screen from a nonstandard directory on the search path. The right nicklist was available with the new build. Two detach and reattach cycles, resizes, scrolling by ten names, clicks and view switches retained the draft. Checked search paths, symlink resolution and permissions. Compared terminal request values against 34 platform and architecture definitions, checked five unknown cases and verified PTY width restoration and pixel fields locally. Unknown mappings skip the size write.

## Native logging and upgrade impact

The original 57-message example set used 29 channel entries and 28 PM entries, including outgoing messages, actions and reload. The old MATRIX recorder preserved 16 of 57 without redaction. With the new script, all 57 matched a clean Irssi control. Another 90 entries also matched in each environment. These comparisons normalized timestamp and nick padding. Examples included `pass me the link`, `secret recipe`, `token of appreciation`, `oper is online` and actions by users with those first words as nicknames.

The menu and `/matrix logs on|off` operated Irssi’s global `autolog` setting. Checks covered changes via `/set`, exclusions, `/save`, `/reload`, reset, script unload and reload, a manual log and untouched legacy files. A separate `/log` continued independently. Review `/matrix logs status` after upgrading. The old MATRIX logging preference is not imported. Autolog can record sensitive text, hidden conversations and messages received during Privacy. Review targets and retention separately.

With the tested path ending in `$0.log`, targets of 250 and 251 bytes, a dotted name of 141 bytes and a UTF-8 name of 111 bytes each produced all three expected entries. A deliberately oversized 261-byte target exceeded the filesystem’s 255-byte component limit. Its three entries were absent both with MATRIX and in clean Irssi. Autolog remained on and all 40 control entries in two other channels and a PM were recorded. The 5.7.0 custom recorder shortened the oversized path and recorded those three entries as well. This is a trade-off of native file naming.

## Build identity and scope

The 30-minute runs used RC7. The final script differs only in the four lines identifying the release. Its executable behaviour is unchanged. The separate regression checks above loaded the final script. Compared with 5.7.0, RC7 has 72 diff hunks, 378 added lines and 847 removed lines. The script now has 1,314 named subroutines in 149 sections.

| Script | SHA-256 |
| --- | --- |
| 5.7.0 FINAL | `29474e98463eedc9b03f65b09d7f4e8d2fa8211bf66ca0ccc20a62e36db78f1e` |
| 5.7.1 RC7 | `29d54b80d514d5fcff554abbf6b847fed0f41f524297cac9edcd0133a84a27ed` |
| [5.7.1 FINAL](../matrix-5.7.1.pl) | `800028aa2db154b1c2cd0e75a7e3405c647bb69f31824cbdf5d468f7427db2c9` |

Live testing covered Linux x86-64 on local IRC servers. macOS, BSD, other processors, physical phones, Windows Terminal, PuTTY and KiTTY were outside the live test. The tests did not use public IRC traffic or a real user's configuration.
