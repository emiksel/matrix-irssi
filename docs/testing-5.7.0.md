# MATRIX 5.7.0 FINAL · Regression report

30 December 2026 · [Release notes](release-5.7.0.md) · [Menu map](menu-map.md) · [Source map](source-map.md)

The release script differs from the corrected 5.7.0-rc18 build only in its version strings, heading and source filename. The test runner checked the SHA-256 recorded for each assertion. Results below count individual assertions in completed runs. Several assertions can belong to one interaction.

| Coverage | Passed | Environment |
| --- | ---: | --- |
| Keyboard, native view, navigation, drafts and paste | 130 | 65 directly in Irssi, 65 inside GNU Screen |
| Esc and fragmented terminal sequences | 169 | 88 direct, 81 Screen |
| Mouse and panel interactions | 108 | 56 direct, 52 Screen |
| Factory reset and persistence | 242 | Menu and command, restart, repeated reset, invalid data and concurrent edits |
| Explicit typing duration | 36 | Saved values and palette changes |
| GUI checks | 42 | Linux PuTTY over local SSH, with and without Screen, including a reset using the mouse |
| Presets, profiles and terminal selection | 169 | FINAL, fresh and saved settings, automatic and forced modes |
| Reference checks | 17 | Earlier profile fixtures in the reference build |
| **Total** | **913** | **896 on FINAL, 17 reference assertions** |

## Repeat runs and limits

Two initial xterm startup runs did not reach the setup checkpoint when the command stream triggered Irssi’s paste protection. One PuTTY run sampled a blank frame while switching views with a draft. The two terminal cases were repeated with paced input. The GUI case was repeated with a longer redraw interval. All three completed with the same script. The partial attempts are excluded from the counts. The GUI timing observation does not establish a maximum redraw time.

These were targeted automated checks in isolated Linux sessions with Irssi 1.4.5, GNU Screen and Linux PuTTY. Traffic was synthetic. Native Windows Terminal, Windows builds of PuTTY and KiTTY, real phone clients and public networks were outside this run. No new four-hour soak test was performed on the release file. Clipboard steps describe terminal behaviour and should be checked against local bindings.

## Menu comparison

The same 26 menu views were exported from 5.6.0 HOTFIX and 5.7.0 FINAL in 256-colour mode, then from FINAL in ANSI 16. The export requested Screen-specific menu rows. Three views show different row labels on a fresh setup.

| View | Difference |
| --- | --- |
| Desktop home | Profiles moves ahead of System. Take the Red Pill appears after Help with Ctrl+R. |
| Nicklist | Activity limit and Activity timeout appear immediately because Nick order now starts in Activity. Both controls already existed in the earlier release. |
| Factory reset | The confirmation now spells out changes to logging, timers and note options and names the data retained. |

These comparisons cover labels and initial values. Context menus, network permissions, terminal width and custom profiles can change what appears. The mobile menu did not gain a Red Pill entry.

## Colour and storage checks

All 164 profile fields matched the reference 256-colour setup after first launch and after saving. Two prior saved profiles also matched field for field. Automatic selection used ANSI 16 for `xterm`, `screen`, `linux` and `vt100` and 256 colours for `xterm-256color`, `screen-256color`, `tmux-256color`, `xterm-direct` and `xterm-truecolor`. The last two used controlled terminfo aliases. These are TERM checks, not a guarantee of matching physical palettes.

For a manual retest, use a temporary Irssi configuration. Open a channel and a PM, leave a draft, press Esc and click the empty chat area. Confirm that no mouse sequence enters the draft. Toggle the view, change channels, return and check the draft and cursor. Preview and cancel a multiline paste. Enable MATRIX logs and both timers, reset the default profile, restart and verify that the switches remain off. Check that the existing logs and notes are still present.

## SHA-256

```text
cbe70f22899ae485c5bd8484f41d6d7886df055bb088e6535341094d2b33b0a5  matrix-5.7.0.pl
```
