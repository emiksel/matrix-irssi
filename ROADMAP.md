# MATRIX Development Roadmap

This roadmap outlines the planned development of MATRIX for Irssi. It is a living document, not a release announcement.

- **Current stable release:** [MATRIX 5.3.2 FINAL](https://github.com/emiksel/matrix-irssi/releases/tag/v5.3.2)
- **Next development target:** MATRIX 5.4.0
- **Status:** Planned
- **Last updated:** 26 December 2026

The phases below are ordered from smaller improvements to more involved changes. Their scope and order may change as development and testing progress. No release date or fixed number of release candidates is being promised.

## Phase 1 - Interface and quick controls

- [ ] Add a configurable colour for the active-channel arrow, using the existing MATRIX colour picker.
- [ ] Bring channel mode controls directly into the Channel Information panel for faster access.
- [ ] Add Hide, Parking and Mute toggles to the Channel Information panel.

## Phase 2 - Mouse controls and IRC operators

- [ ] Open Channel Information with a single right-click on a channel while preserving the existing double-right-click action to leave it.
- [ ] Show global IRC operators separately from channel operators in the People and Information sections, including a list of the nicknames of IRC operators present on the channel, where the server provides reliable operator status.

## Phase 3 - Activity filtering and event colours

- [ ] Introduce per-channel and global controls to hide JOIN, PART, QUIT and netsplit notifications from the chat display, keeping conversations visible.
- [ ] Expand event colour customization with shared defaults and individual overrides for nicknames, ident prefixes, idents, separators, hosts and PART/QUIT reasons, while retaining the existing formatting and colour palette.

## Phase 4 - Persistent user notes

- [ ] Add a User Notes entry to the existing user action menu, accessible from public chat and the nicklist.
- [ ] Support multiple notes per user, including viewing, adding and deleting individual notes.
- [ ] Associate notes with ident@host rather than the nickname, so a nickname change does not lose the association.
- [ ] Store notes locally in a separate MATRIX data file, with automatic saving and restoration after reloads and restarts.

## Phase 5 - Privacy improvements and automation

- [ ] Improve exit responsiveness so mouse interaction and navigation are restored immediately after closing Privacy mode.
- [ ] Add a dedicated settings control beside the Privacy toggle.
- [ ] Introduce a one-shot Privacy Timer with configurable delays from 5 to 60 minutes, requiring manual rearming after exit.
- [ ] Introduce optional Auto Privacy after a configurable period of keyboard and mouse inactivity.

## Phase 6 - Built-in reminders

- [ ] Add quick access to a list of scheduled reminders from the main interface.
- [ ] Support creating, editing and deleting multiple reminders with a date, time and message.
- [ ] Display a dedicated reminder overlay with a clock and message when a reminder becomes due.
- [ ] Allow reminders to be acknowledged with a mouse click without repeated notifications.
- [ ] Persist reminders and their acknowledgement state locally in a separate MATRIX data file and restore them after reloads and restarts.

## Release readiness

- [ ] Validate each development phase independently before proceeding.
- [ ] Run regression tests covering existing functionality, mouse controls, profiles, colour settings, Privacy and display behaviour.
- [ ] Check resource usage and compatibility with existing user settings.
- [ ] Validate persistent data and interactions between timers, reminders and Privacy mode.
- [ ] Publish the final release only after successful validation.

## Progress and feedback

Unchecked items are planned, not yet implemented or verified. Completed items will be marked as such after validation. Released changes will be recorded in the [changelog](CHANGELOG.md).

Feature suggestions and bug reports are welcome through [GitHub Issues](https://github.com/emiksel/matrix-irssi/issues).
