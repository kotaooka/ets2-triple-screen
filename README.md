# ETS2 Triple Screen

English | [日本語](README.ja.md)

**Starts Euro Truck Simulator 2 stretched across all of your monitors.** For Windows.

It moves the borderless ETS2 window so that it runs exactly from your leftmost screen to your rightmost one. It does not change any game settings, and there is nothing else to install.

## Install

1. Download `ETS2-Triple-Screen-<version>.zip` from the [latest release](https://github.com/kotaooka/ets2-triple-screen/releases/latest)
2. Extract it anywhere you like, and keep the two files in the same folder

If Windows shows a warning the first time you open it, choose "More info", then "Run anyway".

## Set up ETS2

Use these settings in the game:

- Resolution: the total size of all your screens (5760x1080 for three 1920x1080 monitors)
- Fullscreen: off
- Multi-monitor: the option that matches your layout

If the resolution is not in the list, edit these values in `Euro Truck Simulator 2\config.cfg` in your Documents folder:

```
uset r_mode_width "5760"
uset r_mode_height "1080"
uset r_fullscreen "0"
uset r_windowed_borderless "1"
uset r_multimon_mode "2"
```

## Use

Double-click `ETS2 Triple Screen.cmd`. It starts ETS2 through Steam and spreads the window across all screens. The black window closes by itself about 30 seconds after the game is in place, or when you quit ETS2.

If ETS2 is already running, it only moves the window.

### Starting ETS2 from another tool

Drop that tool's file onto `ETS2 Triple Screen.cmd`, or pass it as an argument. It is started instead of Steam, and ETS2 Triple Screen waits for the game to appear.

```powershell
& ".\ETS2 Triple Screen.cmd" "C:\path\to\launcher.cmd"
```

## Limitations

- Your screens must sit side by side in one row and have the same height
- It always uses all screens; covering only some of them is not supported

## License

[MIT License](LICENSE). This is an unofficial tool and is not affiliated with SCS Software.
