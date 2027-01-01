# MATRIX 5.9.0 FINAL · 2027-01-01

[matrix-5.9.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.9.0/matrix-5.9.0.pl) · [Menu](menu-map.md) · [Tests](testing-5.9.0.md)

## Split View and Sticky channels

Keep one channel in view while you browse another network. Right-click a joined channel in the desktop sidebar and choose **Sticky Vertical** to pin it on the left or **Sticky Horizontal** to pin it above the other conversation. Select another channel to change the free pane.

**Alt+S** or a click in the conversation moves the input field. Check the network and channel beside it before sending. Each conversation keeps its own draft and cursor position. **Tab** stays with Irssi for nickname completion. Existing custom Meta+S bindings take priority.

**Unstick** leaves two independent panes open. **Remove Split** returns to a single view without leaving either channel. **Remember Sticky** saves the pin preference. Use **Stick Here** or **Replace Sticky** to choose a different anchor.

The **[x]** beside **[i]** acts on the active conversation. **Leave channel** sends PART after confirmation with default settings. **Close PM** closes the query. Inside a menu, **[x]** closes the menu.

**Effects** now has separate channel and sidebar settings. Choose Fireflies, Cyber Dust, Embers, Meteors, DNA, Glitch, Rain, Stars or Random.

## Display and navigation fixes

- Vertical pane changes no longer request a second full-screen redraw. A horizontal divider separates stacked conversations.
- Long channel names now leave space for `[STICKY]`. The full send target stays unchanged.
- Red Pill, Blue Pill and `/reload` preserve the split in the tested layouts. Unloading restores the native Irssi layout.

## Install or upgrade

Download [matrix-5.9.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.9.0/matrix-5.9.0.pl). Back up your settings, finish drafts, check `/script list` and unload the previous copy by its actual name. Replace its autorun link if needed. Install the file under `~/.irssi/scripts/` and run `/script load matrix-5.9.0.pl` followed by `/matrix doctor`.

SHA-256 `bbe8a077b87ab60ecaca55ceba2ebb593c9635a5c4c905e290d282bf82256e9a`

## Verification

The release candidate completed 20 minutes in each of Irssi 1.4.5 and GNU Screen 4.9.1 on two simulated networks per session. All 96,000 test messages arrived. The header may briefly redraw during a pane change. On busy terminals, returning with Ctrl+B can take around two seconds. [Results and limitations](https://github.com/emiksel/matrix-irssi/blob/v5.9.0/docs/testing-5.9.0.md).

```text
/matrix split vertical
/matrix split horizontal
/matrix split sticky vertical 3
/matrix split sticky horizontal 3
/matrix split next
/matrix split unstick
/matrix split remember on
/matrix split remember off
/matrix split off
```

