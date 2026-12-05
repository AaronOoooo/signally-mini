# Installation

Use a spare card for installer validation. Raspberry Pi OS Lite (32-bit, Trixie) is the tested OS for the manual prototype. Configure hostname, Wi-Fi, a nonempty local password and SSH in Raspberry Pi Imager. The service assumes username `pi`. Never commit credentials. Shut down and disconnect power before attaching the Speaker pHAT to the aligned 40-pin header.

## Draft automated method

Copy this repository to a fresh writable Pi, then run `sudo bash install.sh`. It installs MPV and ALSA utilities, edits firmware configuration, backs up existing config and service, and enables the service. It does not start playback or reboot automatically. Review any existing audio overlays before running it. The script is not hardware-tested.

## Proven manual method

1. `sudo apt update && sudo apt upgrade -y`, then reboot.
2. Back up `/boot/firmware/config.txt` before editing. Change `dtparam=audio=on` to `dtparam=audio=off`, and add `dtparam=i2s=on` and `dtoverlay=hifiberry-dac` under `[all]`. Do not replace the entire config.
3. Reboot. Check `aplay -l` for `sndrpihifiberry`. Test `aplay -D plughw:CARD=sndrpihifiberry,DEV=0 /usr/share/sounds/alsa/Front_Center.wav` (may be loud).
4. `sudo apt install --no-install-recommends -y mpv alsa-utils`.
5. Test `mpv --no-video --ao=alsa --audio-device=alsa/plughw:CARD=sndrpihifiberry,DEV=0 --volume=100 https://npr-ice.streamguys1.com/live.mp3`. Press q to stop. Adjust volume for your environment.
6. From repository root: `sudo install -m 644 systemd/signally-mini.service /etc/systemd/system/signally-mini.service`, `sudo systemctl daemon-reload`, `sudo systemctl enable --now signally-mini.service`.
7. Verify actual sound and `systemctl status signally-mini.service --no-pager`.
8. Follow filesystem protection guide before deliberate power-loss testing.

## v0.0.2 networking

The installer installs the updated radio service but does not migrate networking. See [network optimization](network-optimization.md) for the tested prototype configuration and limitations. Do not perform remote network changes without a backup and local recovery access.
