# Ruen Switcher

A simple layout switcher for Wayland (Linux) that fixes mistyped text by converting between Russian and English layouts (RU <-> EN).

## Features
- **Bi-directional conversion**: Transliterates text from EN to RU and RU to EN layout.
- **Wayland Integration**: Uses `wl-paste` to grab text from selection and `wl-copy` to put the result back.
- **System Notifications**: Shows the transformed text via `notify-send`.

## Prerequisites
Ensure the following packages are installed on your system:
- `wl-clipboard` (for `wl-paste` and `wl-copy`)
- `libnotify` (for `notify-send`)
- `g++` (supporting C++20)
- `make`

## Build and Installation
To build the converter, simply run:
```bash
make
```
This will produce the `ruen-switcher` binary in the local directory.

### System-wide Installation
You can install the binary to `/usr/local/bin` to make it accessible system-wide:
```bash
sudo make install
```

To remove it later:
```bash
sudo make uninstall
```

## Usage
The main entry point is the `ruen-entry.sh` script.

1. **Select** the mistyped text in any application.
2. **Run** the script (usually by binding it to a global hotkey).
3. **Paste** the result: The script will transform the selection and copy it to your clipboard. A notification will appear showing the result.

### Setting up a shortcut
In most Wayland compositors (like Sway, Hyprland, or KDE Plasma), you can bind the script to a key. Use the absolute path to where you placed `ruen-entry.sh`.

#### Hyprland
Add this to your `hyprland.conf`:
```
bind = $mainMod, F12, exec, /path/to/ruen_switcher/ruen-entry.sh
```

#### Niri
Add this to your `config.kdl`:
```kdl
binds {
    Mod+F12 { spawn "/path/to/ruen_switcher/ruen-entry.sh"; }
}
```

## How it works
The `ruen-switcher` tool reads text from stdin and maps characters:
- `ghbdtn` -> `привет`
- `руддщ` -> `hello`
- Supports both uppercase and lowercase, and common punctuation.
