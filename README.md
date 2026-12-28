# Kali Work terminal profile

This folder configures the real GNOME Terminal with the requested `#101722` background, `#C8D5E2` text, 18% transparency (82% opacity), `#36D6C5` cursor, and white bold text. It also sets a coordinated terminal palette, readable JetBrains Mono text, no scrollbar clutter, unlimited scrollback, and a hidden menu bar. It creates a separate `Kali Work` profile and makes it the default; existing profiles are kept.

## Install

On the Kali GNOME desktop, run:

```bash
cd ~/personal/kali-terminal-studio
chmod +x install.sh
./install.sh
```

## Use the assistant

Start the interactive helper from this folder:

```bash
./kali-assist
```

Then type requests such as `find ranjit image`, `tell me all video files`, `find file with .mp4`, `find folder projects`, or `connect to wifi`. File searches look under your home folder and support video, image, audio, document, and archive filters. For Wi-Fi, the helper connects to the strongest visible open network automatically; if none is open, it lists secured networks for you to choose and lets NetworkManager prompt for the password. Open networks are unencrypted, so avoid using them for private activity. The helper runs locally and supports these actions; it is not a general-purpose AI model.

After the installer finishes, close **all** GNOME Terminal windows and open Terminal again. GNOME Terminal caches its headerbar preference in its server process, so a window already open cannot pick up that setting. `headerbar false` switches away from the GNOME Terminal headerbar and leaves the minimal desktop title bar shown in your reference. Press `F11` to hide that final title bar and use the full display, then press it again to return. The 18% transparency needs desktop compositing enabled.

The profile installer does not replace `.bashrc`, `.zshrc`, or any existing extension. It only updates GNOME Terminal's per-user profile preferences. The font falls back to the system monospace font if JetBrains Mono is not installed. GNOME Terminal calls the scrollbar options `always` and `never`; the earlier installer used the unsupported value `automatic`, which caused the error you saw. That value is corrected here.

## Use a wallpaper through the terminal

GNOME Terminal cannot play a video behind its own text. With no extra wallpaper app, use a static desktop image and let the terminal's 18% transparent background reveal it. I included [kali-glass-wallpaper.svg](kali-glass-wallpaper.svg), a subdued dark navy and teal background designed to stay quiet behind terminal text. In GNOME, open **Settings → Background → Add Picture**, select this SVG, then open a new `Kali Work` terminal. The wallpaper stays behind the terminal while your shell remains fully interactive.


## Undo

Open GNOME Terminal → Preferences → Kali Work and choose another profile as default, or delete `Kali Work`. Turn the menu bar back on with:

```bash
gsettings set org.gnome.Terminal.Legacy.Settings default-show-menubar true
```
