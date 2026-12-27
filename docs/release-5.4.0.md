## MATRIX 5.4.0 FINAL

- **Channel controls.** Use `[i]` beside Menu for Hide, Park, Mute, topic, key, limit and the three access lists. Check Current, select one to three changes and review Pending before confirming. Information, People and Statistics follow the access lists.
- **Networks and people.** People separates channel privileges from IRC operators identified by the network. One left click selects a channel. Repeated left clicks add no Hide or Mute action. Check Confirm close before right-clicking.
- **Event visibility and colours.** Set JOIN, PART, QUIT and netsplit visibility across networks or per channel. Pick a colour for the active arrow and separate Ident@Host colours for JOIN, PART and QUIT.
- **Notes and reminders.** Keep plain notes or add a date and time. A bottom-left REMINDER stays active until handled. Click OK to keep the note and stop the alert.
- **Privacy.** Arm a one-shot timer or enable Auto Privacy after local inactivity. Both controls live under Automation. Pending reminders wait for unlock.
- **Window recovery.** Guard the sidebar when windows disappear, change networks or are renumbered. Preserve the active conversation when recovering the panel.

### Install or update

Download [matrix-5.4.0.pl](https://github.com/emiksel/matrix-irssi/releases/download/v5.4.0/matrix-5.4.0.pl) and [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.4.0/SHA256SUMS) into the same empty directory. Verify the file with `sha256sum -c SHA256SUMS`. The archive includes the same script and installation instructions.

```text
754ed257ad88fad132e0b17b1f685100147adcbbea5d2c850c9e8f292a5167f1  matrix-5.4.0.pl
```

Back up your Irssi settings, scripts and `~/.irssi/matrix/` before upgrading. Unload the previous MATRIX copy and remove its old autorun link. Keep the saved data. Follow the [setup guide](https://github.com/emiksel/matrix-irssi/blob/main/docs/setup.md), then run `/matrix doctor`. Open `/matrixhelp` or `/matrix help` for six project links.

### Documentation

[English](https://github.com/emiksel/matrix-irssi/blob/main/docs/user-guide.md) · [Polski](https://github.com/emiksel/matrix-irssi/blob/main/docs/user-guide-pl.md) · [Italiano](https://github.com/emiksel/matrix-irssi/blob/main/docs/user-guide-it.md) · [Deutsch](https://github.com/emiksel/matrix-irssi/blob/main/docs/user-guide-de.md)

[Website](https://matrixirc.org) · [Roadmap](https://roadmap.matrixirc.org) · [Report a problem](https://issues.matrixirc.org)
