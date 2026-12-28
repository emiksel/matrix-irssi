# MATRIX 5.5.0 FINAL · Test report

28 December 2026 · Debian 13 · Irssi 1.4.5 with Perl 5.40 · GNU Screen 4.9.1

Script SHA-256 · `371ac395b3483f121de9f19b8ee3f536d85c5d3b44352d5980da12a22051e10d`

## What was checked

The release script was compared with the public 5.4.0 script. The SHA-256 of that baseline matches its GitHub release asset. Tests ran against isolated Irssi home directories and loopback IRC fixtures, directly in a pseudoterminal and through GNU Screen. The tests used the installed script and instrumented copies for internal assertions and execution traces.

| Area | Result |
| --- | --- |
| Regression suites | 153 of 153 passed |
| Palette selections | 17,952 applied and visible across 66 paths |
| Menu navigation | 680 simulated clicks |
| Dark style | 72 cases |
| Terminal settings | 10 combinations, including `putty`, `putty-256color`, `screen`, `xterm` and GNU Screen |
| Colour changes | Auto, ANSI 16 and 256 Colours switched in place. The active profile, unsent input and unread counters were checked. |
| Upgrade | A 5.4.0 profile was loaded, saved as a separate two-palette profile, reopened, read in 5.4.0 and reopened in 5.5.0. An incomplete palette file blocked saving. |
| Server NOTICE per environment | 908 of 908 unique messages in the expected windows, 812 in Status and 96 in channels. 20 server CTCP replies checked separately. |
| Sustained NOTICE per environment | 4,096 of 4,096 in order across two networks, with sender limits still active |
| PRV-GUARD | 185 origin checks. Four user-traffic comparisons preserved the same accepted message IDs. |
| Screen resizing | 36 standard cases, longest measured recovery 0.326 s. 12 bandwidth-limited cases, longest 1.306 s. The test ceiling was 1.8 s. |
| Privacy | Checked masking during incoming traffic, live and scrolled views, wraps on resize, `/clear` and window transitions. |
| Website source | 16 local HTML pages checked in headless Chromium at 390 and 1,360 pixels, including documentation search, language selection and demo controls. |

## Coverage and limits

Perl tracing reached **1,217 of 1,217 named functions** and 15,681 of 15,832 line markers. The remaining 151 markers are `elsif` headers. A trace records execution, not every possible combination of inputs or timing.

No public IRC traffic or real Windows PuTTY, KiTTY or Windows Terminal sessions were used. The terminal checks exercise advertised capabilities and captured output. The terminal palette, fonts and Screen configuration can affect the result. ANSI 16 is available under **Menu → Personalisation → Appearance → Colour mode** without restarting Irssi. Auto is the default.

If Status remains in History after replacing a script, select Status and use `/scrollback end`. Keep a backup of the complete Irssi directory before upgrading.
