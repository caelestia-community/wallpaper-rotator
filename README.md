# Caelestia Wallpaper Rotator

Just a simple wallpaper rotator for Caelestia. Only works if you're running
Caelestia on a distro that supports systemd.

## Installation

Install the [AUR package].

## Usage

Start the timer by running the following:
`systemctl --user enable caelestia-wallpaper-rotator.timer --now`.

By default, the timer changes your wallpaper hourly. If you want to change the
timer, run `systemctl --user edit --full caelestia-wallpaper-rotator.timer` and
change the `OnUnitActiveSec` value to your preference. Time units are specified
with `s` for seconds, `m` for minutes, `h` for hours, and `d` for days.

For example, if you want your wallpaper to rotate every five minutes, you would
set it like this:

```text
[...]
OnStartupSec=15
OnUnitActiveSec=5m
[...]
```

[AUR package]: https://aur.archlinux.org/packages/caelestia-wallpaper-rotator
