# Changelog

## v0.0.2 — The Speedy Masterpiece (2026-12-05)

- Disabled cloud-init after provisioning; replaced active NetworkManager with standalone WPA Supplicant and systemd-networkd DHCP.
- Configured static DNS; disabled redundant wait-online services and Bluetooth startup.
- Updated MPV network timeout to 10 seconds and restart delay to 5 seconds.
- Restored read-only root and boot protection.
- Protected system startup: 63.6 seconds versus 171.04 seconds; audible NPR approximately 85 versus 180 seconds.
- User confirmed power-loss and internet-loss recovery and full private NAS image backup.

Known limitations: static DNS is home-network-specific; automatic installer remains hardware-untested and does not migrate networking.

## v0.0.1 — The Weak Masterpiece (release candidate, 2026-12-05)

- Verified manual Speaker pHAT configuration with native HiFiBerry DAC overlay.
- Dedicated NPR stream through MPV and ALSA, volume 100% on the replacement Zero W.
- Enabled automatic startup and restart through systemd.
- Verified read-only root and boot partitions with RAM overlay.
- Observed successful reboot, cold boot, abrupt power-loss and internet interruption recovery.
- Created private full SD image backup and configuration backup.
- Added repository documentation and a draft installer (hardware testing pending).

Known limitation: approximately three minutes to audio after boot. Original Zero 2 W failure remains undiagnosed.
