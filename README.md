# Caelestia Wallpaper Rotator

Just a simple wallpaper rotator for Caelestia. Supports distros running either
**systemd** or **OpenRC** (user services).

## Installation

### systemd

Install the [AUR package], or install the user units from this repository:

```sh
sudo make install-systemd
```

### OpenRC

Requires OpenRC with user services enabled (`rc-service --user` / `rc-update --user`).

Install for the current user (no root required — installs to `~/.local/bin` and `~/.config/rc`):

```sh
make install-openrc-user
```

Or install system-wide (installs to `/usr/bin` and `/etc/user`):

```sh
sudo make install-openrc
```

## Usage

### systemd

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

### OpenRC

Enable and start the user service:

```sh
rc-update --user add caelestia-wallpaper-rotator default
rc-service --user caelestia-wallpaper-rotator start
```

You can also trigger an immediate wallpaper rotation at any time:

```sh
rc-service --user caelestia-wallpaper-rotator rotate
```

By default, the service waits `15s` after startup and then rotates your
wallpaper every `1h`. To customize the timing, edit
`~/.config/rc/conf.d/caelestia-wallpaper-rotator` (or
`/etc/user/conf.d/caelestia-wallpaper-rotator` for system-wide defaults). Time
units are specified with `s` for seconds, `m` for minutes, `h` for hours, and
`d` for days.

For example, to rotate every five minutes:

```sh
startup_delay="15s"
interval="5m"
```

After changing the configuration, restart the service:

```sh
rc-service --user caelestia-wallpaper-rotator restart
```

[AUR package]: https://aur.archlinux.org/packages/arch-update
