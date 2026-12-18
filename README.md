# My Awesome Configuration

AwesomeWM configuration for **Fedora** (X11), used next to GNOME.
Log in by choosing **awesome** on the GDM login screen (gear icon at the bottom right).

Theme: `powerarrow` (set `chosen_theme` in `rc.lua` to switch). Widgets come from [lain](https://github.com/lcpz/lain), the application menu from [awesome-freedesktop](https://github.com/lcpz/awesome-freedesktop).

## Keybindings

`Super` is the Windows key. Press `Super + S` for an overview of all keybindings.

### Basic

| Keybinding | Action |
| :--- | :--- |
| `Super + Enter` | Terminal (Alacritty) |
| `Alt + Enter` | Run launcher (dmenu) |
| `Super + S` | Show all keybindings |
| `Super + W` | Main menu |
| `Super + Q` | Close window |
| `Super + F` | Toggle fullscreen |
| `Super + M` | Toggle maximize |
| `Super + Space` | Toggle floating |
| `Super + B` | Show/hide the bar |
| `Super + Escape` | Kill a window by clicking it (xkill) |
| `Super + Shift + R` | Reload awesome |
| `Super + X` | Log out |
| `Super + Shift + X` | Shut down |

### Applications (`Super + Alt + key`)

| Keybinding | Application |
| :--- | :--- |
| `Super + Alt + B` | Firefox |
| `Super + Alt + E` | Geary (email) |
| `Super + Alt + V` | Visual Studio Code |
| `Super + Alt + C` | Claude (desktop app) |
| `Super + Alt + T` | Claude Code (in Alacritty) |
| `Super + Alt + K` | KeePassXC |
| `Super + Alt + O` | Obsidian |
| `Super + Alt + S` | Spotify |
| `Super + Alt + F` | PCManFM (files) |
| `Super + Alt + 1` | htop |
| `Super + Alt + 2` | ranger |
| `Super + Alt + 3` | pulsemixer |

### Windows and tags

| Keybinding | Action |
| :--- | :--- |
| `Super + 1..7` | Go to tag |
| `Super + Ctrl + 1..7` | Move window to tag |
| `Super + Left/Right`, `Super + Tab` | Previous/next tag |
| `Super + Shift + Left/Right` | Move window to previous/next tag |
| `Super + H/J/K/L` | Focus left/down/up/right |
| `Super + Shift + J/K` | Swap window with next/previous |
| `Super + Ctrl + H/L` | Shrink/grow master area |
| `Super + Ctrl + Space` | Next layout |

### Hardware keys

Volume up/down/mute (amixer), brightness up/down (`brightnessctl`), play/pause/next/previous (`playerctl`).

## Installation

```bash
sudo dnf install awesome alacritty dmenu picom pcmanfm network-manager-applet xfce4-power-manager \
    mate-polkit numlockx unclutter-xfixes alsa-utils arandr terminus-fonts xkill brightnessctl playerctl
mv ~/.config/awesome ~/.config/awesome.old 2>/dev/null
git clone https://github.com/wietsedejong/awesome ~/.config/awesome
```

Then log out, pick **awesome** on the login screen and press `Super + S`.

## Dependencies on Fedora

Besides the packages above, the config uses:

- **Mononoki Nerd Font** (dmenu, calendar), from [Nerd Fonts](https://www.nerdfonts.com/)
- **Flatpaks:** Geary (`org.gnome.Geary`), Spotify (`com.spotify.Client`), SyncThingy (`com.github.zocker_160.SyncThingy`), Nextcloud (`com.nextcloud.desktopclient.nextcloud`)
- **Other apps:** Firefox, Visual Studio Code, Claude Desktop (`claude-desktop-unofficial`), Claude Code (`claude`), KeePassXC, htop, ranger, pulsemixer

Startup programs are in `autostart.sh`; the picom compositor can be toggled with `scripts/picom-toggle.sh`.

## License

[GNU General Public License v2.0 or later](LICENSE), the same license as the included
[lain](https://github.com/lcpz/lain) and [awesome-freedesktop](https://github.com/lcpz/awesome-freedesktop) libraries.
