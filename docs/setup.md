# Setting up MATRIX

[Overview](../README.md) · [Commands](commands.md) · [Demo](demo.md)

## First launch

1. Install Irssi with Perl support and a terminal that supports mouse reporting. GNU Screen provides the embedded right-hand nicklist. The sidebar works independently.
2. Follow the [verified installation steps](../README.md#install). If you already have this repository, you can instead install the root script directly using the commands below.
3. Start Irssi in GNU Screen, run `/script load matrix-5.5.0.pl`, then `/matrix doctor`. Check the detected terminal, colours, mouse and Screen status.
4. Connect to a network using your usual Irssi setup, then join a channel. Open `/matrix menu` or select **Menu** at the top of the sidebar.

From the repository root, for a new installation with Irssi's default configuration directory, run the following in a shell.

```sh
sha256sum -c website/assets/matrix-5.5.0.pl.sha256 &&
install -Dm644 matrix-5.5.0.pl "$HOME/.irssi/scripts/matrix-5.5.0.pl"
```

If you use Irssi's `--home` option, substitute your scripts directory throughout. Keep the script on disk. Its loader reopens the same file to compile the embedded Perl code.

## Terminal colours

MATRIX starts in **Auto** unless a profile specifies a mode. Auto selects **256 Colours** when `TERM` contains `256`, `direct` or `truecolor`. Otherwise it selects **ANSI 16**. If shades look wrong in PuTTY or KiTTY, choose **Menu → Personalisation → Appearance → Colour mode → ANSI 16** or type `/matrix colours 16`. The change takes effect immediately, without restarting Irssi or reconnecting to IRC.

Use `/matrix colours` to check the current mode. `/matrix colours 256` restores the extended palette. `/matrix colours auto` follows `TERM` as seen by Irssi, including inside GNU Screen. The setting affects the whole Irssi session. ANSI 16 uses the terminal’s own palette, so exact shades depend on the terminal settings.

The first switch to ANSI 16 maps existing colours to their closest basic or bright equivalents. Each palette keeps its own style and colour choices. On a narrow sidebar look for Mode. The mark `[x]` shows the active choice. Select **Save As** for a new profile, then **Save Matrix** or **Auto Save** to keep changes. Irssi’s `/save` alone does not save a MATRIX profile.

## Detaching from GNU Screen

MATRIX now lets GNU Screen manage mouse reporting. After **Ctrl+A, D**, right-click paste works again at the shell prompt. Run `screen -r` to return to Irssi. MATRIX respects your existing mouse setting.

If you disabled the mouse as a workaround, run `/matrixmouse on` once in Irssi. Use `/matrixmouse status` to check the setting or `/matrixmouse off` to disable it.

## Upgrading

Stop other sessions that share your configuration and back up the entire `~/.irssi/matrix/` directory before upgrading. Load only one copy of MATRIX. Run `/matrix doctor` and `/matrix profile list`, then check your active profile and nickname colours.

If MATRIX reports a conflict, reload the newer profile or save your changes under a new name. If a colour record is missing, stop saving and restore the matching files from the same backup. Keep `profiles.json`, `profile-colours.json`, `profile-ansi16.json`, `notes-ansi16.json`, `channel-confirm.json`, `notes.json` and `privacy.json` together when present. Keep a second private copy of any newer notes when rolling back.

Run `/script list` and unload the previous MATRIX script by its displayed name. For a 5.4.0 script listed as `matrix_5_4_0`, use `/script unload matrix_5_4_0`. Remove any older MATRIX autorun link before adding a new one. Check for a separate nicklist script or other scripts that also control the sidebar, mouse or status bars.

Install the verified file, load it once, and check `/matrix doctor`. Test resizing the terminal, switching channels and opening a private chat before enabling autorun.

When replacing a script, exit Privacy and select a channel first. If Status stays in History after the upgrade, use `/scrollback end` in that window.

## Start automatically

Once the manual load works, run this once in your shell.

```sh
mkdir -p "$HOME/.irssi/scripts/autorun"
ln -s ../matrix-5.5.0.pl "$HOME/.irssi/scripts/autorun/matrix-5.5.0.pl"
```

To stop automatic loading, remove only that link. To unload the running copy, use `/script list` and `/script unload matrix_5_5_0`. Your saved profiles remain on disk.

## Try a profile

Run these in Irssi, one line at a time. The first line is an Irssi setting. MATRIX profiles store the script's preferences separately.

```text
/set scrollback_format ON
/matrix style ice
/matrix nickcolors mixed
/matrix whois active
/matrix controls full
/nicklist screen
/matrix profile save night
```

Use `/matrix profile list` to check the selected profile. To reduce distractions, run `/matrix motion off`. For a minimal style, try `/matrix style minimal`.

### Personalise the interface

Choose a global **Style** first. Then open **Menu → Personalisation**. Choose Sidebar, Nicklist, Nicknames, Effects or Colour settings to change individual items. Use **Back** to leave a palette. Choosing another style replaces manual colour choices. To keep the current combination, use **Save Matrix** or **Save As** before switching styles.

Set **Nicklist → Nick order → Activity**, then select the number of names and the expiry time. For channel details, join a channel and click **[i]** beside Menu. Review the network, channel and change before confirming any action.

## Five checks after upgrading

1. Run `/matrixhelp`. Six links should appear. Use the site or the [documentation index](README.md) to choose a language.
2. Open `[i]` in a test channel. Check the target. Click one mode and then Reset without sending a change.
3. Set a local JOIN preference. Check a second network. Remember that changing a global switch replaces local choices for that event.
4. Add a plain note, then a short reminder. Click REMINDER and OK. Check the note after restarting.
5. Test Privacy OFF and Privacy ON. Verify that clicks return to the correct channel and the prompt restores your draft.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| Irssi does not recognise `/script` | Check that your Irssi installation includes the Perl module. Try `/load perl` and then `/script list`. |
| No right-hand list | Run Irssi inside GNU Screen, join a channel and enter `/nicklist screen`. MATRIX looks for Screen in `/usr/bin/screen` or `/bin/screen`. |
| Columns are displaced after resizing | Check `/matrix doctor`, then try `/nicklist screensize` and `/nicklist update` inside Screen. |
| Selection or paste triggers a click | Hold **Left Shift** for native terminal selection. Use `/matrixmouse off` to pause mouse handling and `/matrixmouse on` to restore it. |
| Right-click selects a PM without closing it | With **Confirm close** enabled, right-click the same PM twice within 1.5 seconds. Check `/alias WC` in custom setups. |
| WHOIS replies appear in Status | Status is the default. Run `/matrix whois active` to route local replies to the requesting window. |
| The terminal shows the wrong colours | Try `/matrix colours 16`. Use `/matrix colours auto` to return to terminal detection. |

For a reproducible problem, [open an issue](https://github.com/emiksel/matrix-irssi/issues/new/choose). Include your Irssi version, terminal, Screen usage and sanitised diagnostic output. Remove real messages, credentials, hostnames and personal details before posting.
