# MATRIX 5.9.0 FINAL · Verification

The 20-minute runs used RC14. Only the three version labels changed for FINAL. A separate FINAL smoke test covered load, /reload and unload in plain Irssi. This environment denied the socket needed for another GNU Screen launch.

The two sessions ran concurrently, each with two local IRC simulators and 17 + 9 joined channels. Traffic averaged 40 messages per second and peaked at 156. The test used a 184 × 44 pseudoterminal. Public IRC networks and SSH were outside the test.

| Per client | Irssi 1.4.5 | With GNU Screen 4.9.1 |
|---|---:|---:|
| Messages, including 480 private | 48,000/48,000 | 48,000/48,000 |
| Lost, merged or duplicate | 0 | 0 |
| UI checks | 300/300 | 300/300 |
| Alt+S and target checks | 80/80 | 80/80 |
| Reloads | 24/24 | 24/24 |
| Median receipt delay | 19 ms | 25 ms |
| Receipt delay over one second | 624 | 800 |
| Longest receipt delay | 2.33 s | 2.45 s |
| Longest Alt+S confirmation | 1.11 s | 1.89 s |
| Longest Ctrl+B restore | 2.19 s | 2.24 s |

Receipt delay runs from local batch dispatch to the Irssi PRIVMSG event. Of 1,424 delays over one second, 1,084 coincided with Ctrl+B. Alt+S timing includes two matching editor samples and prompt recognition.

## Separate layout checks

In two vertical runs at 175 × 38, all 1,152 changes reached the correct conversation. The channel list remained intact in 2,886 intermediate samples. The topic marker was absent in 17 of 1,451 intermediate sticky samples. The sidebar marker stayed visible and all settled views were correct. The 49-character name test passed all 12 checks. In horizontal mode the divider and channel rows stayed in position in 880 samples. Eight direct unload checks restored the native layout.

Allow at least 42 conversation columns for stacked panes and 81 for side-by-side panes. At 120 × 38 with a long name and a Screen nicklist, re-pinning was refused after the sidebar expanded. Both clients passed at 128 × 38 in the horizontal test.
