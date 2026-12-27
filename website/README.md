# MATRIX website · 5.4.0

The static site is ready to copy to a web root. Open `index.html` locally or serve this directory from a staging location. No package install, build, server-side code, video or external font request is required.

- Home pages are `index.html`, `pl.html`, `it.html` and `de.html`.
- Each language includes a searchable guide, menu map and command reference.
- `#demo` opens the guided tour. `#interactive` opens the local sandbox.
- `site.js` handles language selection, code copying and documentation search.
- `demo.js` handles playback, simulated conversations and temporary UI state. The browser does not connect to IRC.
- Keep the font licences and checksums in `assets/`. The download link uses the project's latest-release redirect.

Before deployment, back up the old site. Copy the HTML, CSS, JS and assets, preserving their relative paths. Serve UTF-8 text with the correct MIME types. Check the language switcher, hash links, both simulations and the GitHub download target. This repository does not deploy to the web server.
