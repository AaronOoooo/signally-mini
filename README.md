# Signally Mini — The Weak Masterpiece

*Small device. A world of radio.*

A dedicated, headless internet radio built with a Raspberry Pi and Pimoroni Speaker pHAT. Power on and listen to NPR without a browser, screen or keyboard.

## v0.0.1

The manually configured prototype runs on a Raspberry Pi Zero W Rev 1.1 with Raspberry Pi OS Lite 32-bit (Trixie), ALSA HiFiBerry DAC overlay, MPV 0.40.0 (observed on initial build), and systemd. NPR plays directly from its public stream at 100% software volume. Native integration with Signally Radio is future work; this is not an official NPR device.

- Automatic playback and player restart (10 seconds after exit).
- Read-only underlying root and boot partitions; writable RAM overlay.
- Observed MPV average CPU usage around 20–22%, temperature 43–48°C, startup approximately three minutes.
- User-confirmed graceful reboot, cold boot, abrupt power interruption and internet interruption recovery. These are individual observed tests, not guarantees of reliability.

## Getting started

See [installation](docs/installation.md), [filesystem protection](docs/filesystem-protection.md), and [recovery](docs/recovery.md). The new installer is a convenience script, not yet tested on a physical Pi. Do not run it on the working protected installation just to publish this repository.

## Controls

```sh
sudo systemctl start signally-mini
sudo systemctl stop signally-mini
sudo systemctl restart signally-mini
systemctl status signally-mini --no-pager
journalctl -b -u signally-mini --no-pager
```

## Roadmap

See [TODO.md](TODO.md) and [CHANGELOG.md](CHANGELOG.md).

Future signature announcement: “The Weak Masterpiece presents... Signally Mini. Now connecting to NPR.”

Related project: https://signallyradio.com/
