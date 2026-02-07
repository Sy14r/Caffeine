# Caffeinate

A waybar applet for [Omarchy](https://omarchy.org) that lets you prevent your system from sleeping or locking with a single click.

When **decaffeinated** (default), your system behaves normally — the screen locks after idle, the display sleeps, and the system can suspend. When **caffeinated**, all of that is inhibited until you toggle it back.

The coffee cup icon in your waybar tells you the current state at a glance:

- Dimmed = decaffeinated (normal idle behavior)
- Bright = caffeinated (sleep/lock inhibited)

## Install

```sh
git clone <repo-url> ~/Projects/Caffeinate
cd ~/Projects/Caffeinate
./install.sh
```

## Uninstall

```sh
cd ~/Projects/Caffeinate
./uninstall.sh
```

## Usage

Click the coffee cup icon in your waybar to toggle. A notification confirms the state change.

## How it works

Caffeinate toggles Omarchy's `hypridle` daemon. Killing `hypridle` prevents the idle listeners (screensaver, lock, screen off) from firing. Restarting it restores normal behavior.
