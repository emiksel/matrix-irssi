# MATRIX development roadmap

[5.4.0 FINAL](docs/release-5.4.0.md) · [Changelog](CHANGELOG.md) · [Documentation](docs/README.md) · Updated 27 December 2026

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
