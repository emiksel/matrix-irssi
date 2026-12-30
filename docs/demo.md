# Explore MATRIX 5.7.0 FINAL

The browser demo and older screenshots illustrate the desktop workflow. For the current controls use the [5.7.0 FINAL menu map](menu-map.md) and [Mobile guide](user-guide.md#mobile).

[Documentation](README.md) · [Setup](setup.md) · [Menu map](menu-map.md)

[Download the website](https://github.com/emiksel/matrix-irssi/releases/download/v5.7.0/MATRIX-5.7.0-Website.zip), extract it and open `index.html`. The project copy is in `website/index.html`. The simulator uses fictional networks and keeps changes in the current tab.

## Guided tour

Explore the desktop with the 256-colour factory settings. Try changing channels, opening a private conversation and viewing the sidebar and nicklist. No IRC connection is required.

## Interactive demo

[Open the sandbox](https://matrixirc.org/#interactive). The simulation covers selected controls. It keeps temporary state in this tab. Reloading the page clears that state.

1. Choose a channel. On a small screen, use the Menu button to reveal the sidebar.
2. Open `[i]` for channel settings, then return to Menu → Nicklist and try a different sort order.
3. Open a private conversation. Send a local test message. Try `/inbox`.
4. Select Menu → System → Take the Red Pill. Use the Blue Pill hint to return.
5. Compare ANSI 16 and 256 Colours under Appearance. Reload to restore the initial simulation.

## Real Irssi panels from 5.4.0

These images render terminal cells captured from Irssi in an isolated test session. The messages and identities are synthetic. Font metrics, colours and the visible area depend on your terminal.

![Channel controls, modes, settings, access lists and channel overview in Irssi](media/5.4.0-channel.png)

![Sidebar, event colours, Notes and an open reminder in Irssi](media/5.4.0-panels.png)
