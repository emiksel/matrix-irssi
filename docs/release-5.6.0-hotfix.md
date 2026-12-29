# MATRIX 5.6.0 HOTFIX · Release notes

[English](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix.md) · [Polski](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-pl.md) · [Italiano](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-it.md) · [Deutsch](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/release-5.6.0-hotfix-de.md)

## Changes since 5.6.0 FINAL

**Windows Terminal** · Windows Terminal could underline empty space after a URL or report “Invalid URI” when a shorter link replaced a longer one. When a visible link appears, moves or disappears, MATRIX briefly pauses Rain and Stars for 200 ms so the terminal can refresh its links. Normal and Fast keep their original speeds. Chat and typing continue during the pause.

**Privacy** · The Privacy screen no longer shows the unlock command or the Ctrl+U hint. Type `/matrix privacy off` and press Enter to return. If you mistype, press Ctrl+U to clear the pending command and start again. Your saved settings stay intact.

If you switched to Slow as a workaround, run `/rain speed normal` or `/rain speed fast`. No colour, profile or menu defaults have changed.

## Install or upgrade

Back up your Irssi directory. Use `/script list` and unload the active MATRIX script by name. Replace its old autorun link if needed. Install only one copy.

[Perl](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl) · [ZIP](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/MATRIX-5.6.0-HOTFIX.zip) · [SHA256SUMS](https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/SHA256SUMS)

**Linux**

```sh
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.6.0-hotfix/matrix-5.6.0-hotfix.pl &&
printf '%s\n' 'dd40aec6f7d3f200b2b89ddca5980720f1a10cc5f378173f463b1f1118a846b9  matrix-5.6.0-hotfix.pl' | sha256sum -c - &&
install -Dm644 matrix-5.6.0-hotfix.pl "$HOME/.irssi/scripts/matrix-5.6.0-hotfix.pl"
```

**Irssi**

```text
/script load matrix-5.6.0-hotfix.pl
/matrix doctor
```

[Guide](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/user-guide.md) · [Menu map](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/menu-map.md) · [Commands](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/commands.md) · [Roadmap](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/roadmap.md) · [Tests (EN)](https://github.com/emiksel/matrix-irssi/blob/v5.6.0-hotfix/docs/testing-5.6.0-hotfix.md) · [5.6.0 FINAL](https://github.com/emiksel/matrix-irssi/blob/v5.6.0/docs/release-5.6.0.md)
