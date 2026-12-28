# MATRIX development roadmap

[5.5.0 FINAL](docs/release-5.5.0.md) · [Changelog](CHANGELOG.md) · [Documentation](docs/README.md) · Updated 28 December 2026

[EN](docs/roadmap.md) · [PL](docs/roadmap-pl.md) · [IT](docs/roadmap-it.md) · [DE](docs/roadmap-de.md)

## Released in 5.5.0

- [x] **Two colour palettes.** Auto selects 256 Colours when the terminal entry advertises 256, direct or truecolor support. Otherwise it selects ANSI 16. Switch to ANSI 16 for a terminal’s basic and bright colours. Each palette keeps its own style, nickname colours and reminder colour. Saved profiles keep their mode, including Auto.
- [x] **Menu and sidebar.** Set network brackets, Status brackets, the channel separator and selection lines separately. The six Personalisation entries now group related controls. Back remembers the parent page. Activity options appear when that sort order is selected.
- [x] **Privacy.** Set Rain, Stars and the clock independently of the conversation. Restore the reading position after wrapping, resizing or `/clear`. Selecting a channel just after unlocking starts its Window transition in the same redraw.
- [x] **Notes.** New notebooks follow the Irssi process time zone. Switching between Local, UTC and Europe/London preserves reminder deadlines. Alert colours are shared across profiles within each palette.
- [x] **Message protection.** Recognised server NOTICE messages, including connection messages and server CTCP replies, no longer count towards user flood limits. User limits and Irssi ignore rules remain in effect. Log filtering also recognises sensitive commands separated by tabs.
- [x] **Navigation and display.** A channel drag or undo schedules a single save after 1.1 seconds of inactivity. The GNU Screen nicklist recovers faster after resizing. Switching palettes cancels incomplete clicks and refreshes the colours of existing Status lines.

[Menu map](docs/menu-map.md) · [Source map](docs/source-map.md) · [Regression report](docs/testing-5.5.0.md)

## Released in 5.4.0

The five phases below describe the shipped interface. During testing, reminders moved into Notes and Privacy settings moved under Automation.

### 1. Channel controls

- [x] Add an independent colour for the active-channel arrow.
- [x] Put Hide, Park, Mute, modes, topic, key, limit and access lists under `[i]`.
- [x] Review one to three pending modes. Include Information, People and Statistics in Channel Overview.

### 2. Mouse and operator status

- [x] Use `[i]` as the dedicated channel entry point. Keep left-click selection and close confirmation separate. Repeated left clicks have no extra channel action.
- [x] Show IRC operators separately where the server supplies the status. Distinguish IRC@ from channel privileges.

### 3. Events

- [x] Add global and per-channel visibility for JOIN, PART, QUIT and netsplits.
- [x] Add shared event details and individual JOIN, PART and QUIT Ident@Host colours.

### 4. Notes and reminders

- [x] Store notes locally across networks, independent of nicknames and hosts.
- [x] Create, edit and delete notes with optional local reminders. Support time zones, alert colour, acknowledgement and overdue reminders.

### 5. Privacy and stability

- [x] Add a one-shot Privacy Timer and optional Auto Privacy on local inactivity.
- [x] Handle reminders during Privacy and restore interaction after exit.
- [x] Check small views, scrolling panels, sidebar recovery, network changes and saved profiles.

## Under consideration

### Mobile SSH terminals

- [ ] Reproduce reports on iOS and Android using narrow terminals, orientation changes and on-screen keyboards.
- [ ] Test touch, scrolling, selection and paste when mouse reporting differs across terminals.
- [ ] Evaluate an opt-in compact layout and keyboard alternatives. Keep desktop behaviour and existing profiles intact.

This is an investigation. Scope, version and release date remain open. [Share a reproducible example](https://issues.matrixirc.org) with the terminal name, operating system, dimensions and steps. Remove private data first.
