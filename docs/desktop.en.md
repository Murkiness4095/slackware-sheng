# Desktop configuration

[Project home](../README.en.md) · [简体中文](desktop.md)

| Profile | Session | Login |
| --- | --- | --- |
| `tty` | Console | SysVinit getty |
| `kde` | Plasma Wayland | SDDM, runlevel 4 |
| `gnome` | GNOME Wayland | GDM, runlevel 4 |
| `niri` | Niri + Noctalia | greetd, runlevel 3 |
| `umbriel` | Umbriel + Noctalia | greetd, runlevel 3 |

KDE uses official Slackware packages. GNOME, Niri and Umbriel use signed third-party AArch64 packages from lngn. Each desktop still needs an image build and device validation. Plasma Mobile is not currently packaged and is not an available profile.

## Niri and Umbriel

Configuration from `profiles/` is installed under the new user's `~/.config`. Image defaults include:

| Shortcut | Action |
| --- | --- |
| `Mod+Return` | Kitty terminal |
| `Mod+D` | Fuzzel launcher |
| `Mod+Q` | Close window |
| `Mod+Arrow` | Move focus |
| Niri `Mod+Shift+E` / Umbriel `Mod+Escape` | Quit session |

`Mod` normally refers to Super. Niri also provides `Mod+Space` to open Noctalia's launcher.

## Input and audio

Graphical images include Fcitx5, Rime and Luna Pinyin dictionaries. KWin manages Fcitx5 in KDE; other desktops launch it with the session. Use `fcitx5-configtool` to configure input methods. Audio uses PipeWire/WirePlumber; inspect `wpctl status`, then test speakers, headphones and microphones.

## Rotation and display

KDE and GNOME use their built-in rotation via SensorProxy. Niri and Umbriel use `sheng-rotate` to transform the internal display based on sensor orientation. Run `monitor-sensor` to check orientation events and verify that touch coordinates follow the display. See [hardware](hardware.en.md) for the pen, keyboard and other peripherals.
