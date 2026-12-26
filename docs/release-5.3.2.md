# MATRIX 5.3.2 FINAL

MATRIX now lets GNU Screen manage mouse reporting. After **Ctrl+A, D**, right-click paste works again at the shell prompt. Run `screen -r` to return to Irssi. MATRIX respects your existing mouse setting.

If you disabled the mouse as a workaround, run `/matrixmouse on` once in Irssi. Use `/matrixmouse status` to check the setting or `/matrixmouse off` to disable it.

## Upgrade

Download `matrix-5.3.2.pl` and `SHA256SUMS` from the release. Run `sha256sum -c SHA256SUMS` in the download directory. Unload the previous copy before loading the new script. No profile migration or Screen configuration changes are required.

[Setup](setup.md) · [Commands](commands.md) · [Compare with 5.3.1](https://github.com/emiksel/matrix-irssi/compare/v5.3.1...v5.3.2)
