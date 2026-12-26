# Project website

[Live site](https://matrix.ipv4.pl/) · [Interactive terminal](https://matrix.ipv4.pl/#demo) · [Official film](https://matrix.ipv4.pl/#video)

The browser demo runs locally with simulated conversations, colour palettes and channel management. All edits and profiles are confined to the tab. It does not open an IRC connection. The HTML, JavaScript, styles, fonts and graphics here are the sources for the 5.3.2 FINAL site.

The searchable user guide is available in English, Polish, Italian and German. Open `user-guide.html`, `user-guide-pl.html`, `user-guide-it.html` or `user-guide-de.html` in the staged site. All four guides share the same menu structure and language switcher.

## Preview the complete site

From the repository root, stage a local copy with the original script and the chaptered film. The MP4 lives in the [release](https://github.com/emiksel/matrix-irssi/releases/tag/v5.3.0) so a normal clone stays small. Use a fresh build directory.

```sh
set -e
mkdir -p build
cp -R website/assets website/*.html website/*.css website/*.js matrix-5.3.2.pl build/
cd build
curl -fLO https://github.com/emiksel/matrix-irssi/releases/download/v5.3.0/MATRIX-5.3.0-FINAL-Official-Demo.mp4
sha256sum -c ../SHA256SUMS
python3 -m http.server 8000 --bind 127.0.0.1
```

Open [localhost:8000](http://127.0.0.1:8000/). The two download buttons and video player resolve to files in the staged directory. Check both downloads and chapter navigation before deploying.

The bundled fonts retain their original [Inter](assets/Inter-LICENSE.txt) and [DM Mono](assets/DMMono-LICENSE.txt) licence notices.
