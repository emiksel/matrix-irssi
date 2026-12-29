# MATRIX 5.6.0 HOTFIX · Test report

[Release notes](release-5.6.0-hotfix.md) · [5.6.0 FINAL tests](testing-5.6.0.md)

## Link recognition

The reported symptom was an underline extending past a short URL in Windows Terminal, sometimes followed by “Invalid URI”. The reporter confirmed that slowing Rain helped and that the fix1 build worked. This release keeps the same link handling as fix1.

The automated checks used Irssi with a local IRC server, a pseudo-terminal and a second run through GNU Screen. The script received a download URL, a menu map URL and a shorter home page URL. Other checks covered a new message moving the links, a wrapped link and several links arriving together. Each sequence ran with Rain Normal, Rain Fast and Stars Fast.

| Terminal path | Cases with an output gap over 100 ms | Smallest of the longest gaps measured per case |
|---|---:|---:|
| Irssi directly | 18 of 18 | 139.9 ms |
| Irssi through GNU Screen | 18 of 18 | 135.7 ms |

The 200 ms pause applies only to drawing effects. Other traffic, input, timers and SSH buffering can change the interval observed at the terminal. The test measured output timing. It did not automate Windows Terminal hover or Ctrl+Click.

## Privacy and other checks

Eight lock and unlock cycles covered widths of 182, 68, 36 and 152 columns with and without GNU Screen. An initial run stopped before locking at 36 columns because the new test marker was outside the scrolled view. The repeat started each case in a cleared test view. It included resizing while masked, receiving a new message, typing invalid input, clearing it with Ctrl+U and entering `/matrix privacy off`. No unlock hint, typed text or test marker appeared while masked. No test input reached the IRC server.

The script passed 36 functional and 17 mobile checks, plus loading, configuration reload, diagnostics and unloading under both the distribution name and `matrix.pl`. The previous one-hour test belongs to 5.6.0 FINAL's release candidate.

## Manual check

1. Set `/rain speed normal`. In a full conversation, hover over a short URL after a longer URL scrolls upward. Check that the underline ends at the URL. Repeat with `/rain speed fast`.
2. Run `/matrix privacy on`. Type a few incorrect letters, press Ctrl+U and type `/matrix privacy off` followed by Enter. The hint should stay hidden until the conversation returns.

**SHA-256** · `dd40aec6f7d3f200b2b89ddca5980720f1a10cc5f378173f463b1f1118a846b9`
