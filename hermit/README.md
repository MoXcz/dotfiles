# Hermit Setup

Hermit is a minimal Arch Linux Hyprland profile built from plain, separate
programs rather than one desktop shell. It is Solitude without Quickshell:
the same Hyprland configuration, scripts, themes and backgrounds, with the
bar, launcher, notifications, OSD, clipboard history and lock screen each
handled by a small tool that does only that.

| Role             | Program                                                              |
| ---------------- | -------------------------------------------------------------------- |
| Compositor       | Hyprland (Lua config in `.config/hypr`)                              |
| Bar              | [Waybar](https://github.com/Alexays/Waybar)                          |
| Launcher, menus  | [rofi](https://github.com/davatorium/rofi) through the `menu` script |
| Notifications    | [mako](https://github.com/emersion/mako)                             |
| Volume, bright.  | [swayosd](https://github.com/ErikReider/SwayOSD)                     |
| Clipboard        | [cliphist](https://github.com/sentriz/cliphist) + rofi (`clipboard`) |
| Lock, idle       | hyprlock, hypridle                                                   |
| Wallpaper        | swaybg (`background`)                                                |
| Wi-Fi            | NetworkManager, `nmtui` in a floating terminal                       |
| Bluetooth        | bluez, `bluetui` in a floating terminal                              |
| Audio            | PipeWire, `wiremix` in a floating terminal                           |
| Screen sharing   | xdg-desktop-portal-hyprland, picker from hyprland-guiutils           |
| File pickers     | xdg-desktop-portal-gtk                                               |
| File manager     | nemo                                                                 |
| Removable drives | udiskie                                                              |
| Monitors         | `hypr/monitors.lua` with per-host layouts                            |
| Auth prompts     | polkit-gnome                                                         |

## Install

Install Arch the same way as [Solitude](../solitude/README.md#install-arch),
then:

```bash
curl -fsSL https://raw.githubusercontent.com/MoXcz/dotfiles/main/hermit/bootstrap.sh | bash
```

`bootstrap.sh` enables multilib, installs the packages above, builds `yay`,
installs Maple Mono, LocalSend and Zen from their GitHub releases with
`shared/scripts/github-apps.sh` (run it again to update them; Zen updates
itself), asks about the NVIDIA drivers and tty1 autologin, enables NetworkManager,
bluetooth and PipeWire, backs up any existing config and stows `shared` plus
`hermit`.

Environment overrides for a non-interactive run:

- `HERMIT_NVIDIA=y|n`
- `HERMIT_AUTOLOGIN=y|n`
- `DOTFILES_DIR=/path/to/checkout`

## Keys

`Super + Ctrl + K` opens a searchable list of every binding. The ones worth
knowing on day one:

| Keys                           | Action                                    |
| ------------------------------ | ----------------------------------------- |
| `Super + Return`               | Terminal                                  |
| `Super + D`                    | Application launcher                      |
| `Super + Shift + D`            | Command menu (capture, toggles, theme, …) |
| `Super + Shift + Q`            | Power menu                                |
| `Super + C`                    | Clipboard history                         |
| `Super + E`                    | Emoji picker                              |
| `Super + A` / `B` / `W`        | Audio / Bluetooth / Wi-Fi                 |
| `Super + S`                    | System monitor                            |
| `Super + Ctrl + L`             | Lock                                      |
| `Super + Shift + Space`        | Hide or show the bar                      |
| `Super + Ctrl + Space`         | Background switcher                       |
| `Super + Shift + Ctrl + Space` | Theme switcher                            |
| `Print` / `Super + Shift + S`  | Screenshot region                         |
| `Alt + Print`                  | Screen recording (again to stop)          |
| `Super + Ctrl + Print`         | OCR a region to the clipboard             |
| `Super + V`                    | Dictate (again to transcribe and type)    |
| `Super + Shift + V`            | Cancel dictation                          |
| `Super + ,`                    | Dismiss notification                      |
| `Super + Ctrl + ,`             | Do not disturb                            |
| `Super + Alt + ,`              | Open the last notification's action       |

## Themes

A theme is a folder under the shared `.config/themes/<name>` with:

- `colors.json` – name, mode (`dark` or `light`) and ten colors
- `hyprland.lua` – optional window border colors
- `kitty.conf`, `ghostty`, `btop.theme`, `claude.json`, `pi.json`,
  `opencode.json`, `sioyek.config`, `helium.json`, `zen.css`, `obsidian.css`, `gtk-3.css`,
  `gtk-4.css` – optional app colors. A missing
  file falls back to Solitude's, dark or light by the theme's mode

`Super + Shift + Ctrl + Space` picks one: `solitude-dark-sea`,
`solitude-dark-forest`, `solitude-light-sun` or `kanagawa`. Dark Forest is the
low-glare one: a lighter background with dimmer, warmer text. The Solitude folders are generated by
solitude.nvim; change its palette and run `shared/scripts/solitude-sync.sh`,
then `theme apply`.

Wallpapers live independently under `~/backgrounds`, stowed from the shared
dotfiles package.

`theme set <name>` renders `colors.json` into a `theme.*` file next to the
config of waybar, mako, rofi and hyprlock (those files are generated, not
stowed), copies `hyprland.lua` into `~/.local/state/hermit`, and reloads
what is running. `theme apply` runs at every session start so the includes
exist before waybar and mako read them.

Both also run the shared `theme-apps`, which covers the apps themselves:

| App                                           | On a theme change                                                                                                     |
| --------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| Kitty, Ghostty, btop, Neovim, Claude Code, Pi | Recolors while running                                                                                                |
| Obsidian                                      | Recolors while running                                                                                                |
| VSCodium                                      | Recolors between dark themes; restart it to go to or from light                                                       |
| Zen                                           | Follows the system light/dark setting; restart it between Dark Sea and Dark Forest                                    |
| Nemo, OpenCode, Helium                        | Next launch. Helium shows the theme only if no `BrowserThemeColor` policy exists in `/etc/chromium/policies/managed/` |
| Sioyek                                        | Recolors through its config file                                                                                      |

## Font

`font` shows the active fonts. It switches three groups:

| Command            | Changes                                       | Choices                                                    |
| ------------------ | --------------------------------------------- | ---------------------------------------------------------- |
| `font <name>`      | Kitty, Ghostty, VSCodium, Waybar, lock screen | `maple`, `iosevka`, `lilex`, `mplus`, `commit`             |
| `font ui <name>`   | rofi, mako, GTK apps, sans-serif web pages    | `adwaita`, `aile`, `etoile`, `atkinson`, `inter`, `sarasa` |
| `font read <name>` | serif web pages                               | `literata`, `libron`, `lora`, `noto`                       |

The configs name `monospace`, `sans-serif` and `serif`; `font` writes which font
each one is to `~/.config/fontconfig/conf.d/10-font.conf`, so switching leaves no
git diff. If a font is missing, it prints the package to install. Kitty, Ghostty,
Waybar, mako and rofi change at once; restart other apps.

## Lock screen

Run `lock` (or `Super + Ctrl + L`) to lock the screen. Colors come from the
active theme and the font from `font`; edit
`.config/hypr/hyprlock.conf` to customize it.

## Dictation

`Super + V` starts listening on the default PipeWire source; press it again
and whisper.cpp transcribes the clip locally. The text is copied to the
clipboard and typed into the focused window with `wtype` (newlines are folded
into spaces so an agent prompt is not submitted half-way). With nothing
focused it only stays in the clipboard. `Super + Shift + V` discards the clip.

The bar shows a red mic while listening and a yellow icon while transcribing;
click it to toggle, right-click to cancel. The first run downloads the model
to `~/.local/share/whisper` (or run `dictate model` ahead of time).

- `HERMIT_DICTATE_MODEL` – whisper.cpp ggml model, default `large-v3-turbo-q5_0`
- `HERMIT_DICTATE_LANG` – default `en`, `auto` to detect

`ggml-vulkan` runs it on the GPU; without it whisper.cpp falls back to the CPU.

## Scripts

Everything lives in `.local/bin`:

| Script         | Purpose                                                   |
| -------------- | --------------------------------------------------------- |
| `menu`         | rofi menus: launcher, capture, toggle, theme, power, …    |
| `clipboard`    | cliphist picker (`clipboard wipe` clears the history)     |
| `emoji`        | emoji picker, copies and types the selection              |
| `keybindings`  | searchable list of Hyprland bindings                      |
| `tui <cmd>`    | run a TUI in a floating terminal, or focus the open one   |
| `lock`         | hyprlock, no-op while already locked                      |
| `toggle`       | `idle`, `nightlight`, `dnd`, `bar`                        |
| `theme-apps`   | Colors for the apps every profile shares; `theme` runs it |
| `theme`        | `current`, `list`, `set`, `next`, `apply`                 |
| `background`   | `current`, `list`, `set`, `next`, `restore`               |
| `keyboard`     | layout list, switch, add, remove                          |
| `screenshot`   | region or full screen; click the toast to edit in satty   |
| `screenrecord` | wf-recorder toggle                                        |
| `ocr`          | tesseract on a region                                     |
| `dictate`      | local speech-to-text, see [Dictation](#dictation)         |
| `transcode`    | resize and re-encode pictures and videos                  |
| `share`        | LocalSend for the clipboard, files or a folder            |
| `vpn`          | strongSwan helper (`vpn setup` once)                      |
| `windows-vm`   | dockur/windows VM helper                                  |
