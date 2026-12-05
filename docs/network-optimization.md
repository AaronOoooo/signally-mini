# Network optimization — v0.0.2

This records the manually tested prototype, not an unattended migration script. Work on a spare card or with local console access and a complete backup. Disable overlay protection before persistent edits and restore it after testing. Never publish credentials or full SD images.

## Final architecture

- Cloud-init disabled using `/etc/cloud/cloud-init.disabled` after initial provisioning.
- NetworkManager and global `wpa_supplicant.service` disabled and masked; packages retained for recovery.
- Interface-specific `wpa_supplicant@wlan0.service` and `systemd-networkd.service` enabled.
- Both general and wlan0-specific systemd-networkd wait-online units disabled; NetworkManager wait-online disabled.
- Bluetooth service disabled; Avahi retained for `.local` discovery.
- Static `/etc/resolv.conf` with the local router DNS and `1.1.1.1` fallback. This is not portable across networks; use appropriate DNS for the destination network.
- Rollback timer disabled after successful migration. A ten-minute boot timer was used during migration, but the revised rollback mechanism was not independently validated.

## Configuration reference

`/etc/systemd/network/25-wlan0.network`:

```ini
[Match]
Name=wlan0
[Network]
DHCP=ipv4
IPv6AcceptRA=no
[DHCPv4]
RouteMetric=600
```

`/etc/wpa_supplicant/wpa_supplicant-wlan0.conf` (root-owned mode 600; placeholders only):

```ini
ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=netdev
update_config=0
country=US
network={
    ssid="YOUR_SSID"
    psk="YOUR_PASSWORD"
    key_mgmt=WPA-PSK
}
```

The radio service in this repository uses `network.target` rather than `network-online.target`, a 10-second MPV network timeout, and a five-second restart delay. It can retry while the network is unavailable. The installer does not implement the network migration.

## Verification

Run `systemd-analyze time`, `systemctl is-active signally-mini.service`, `getent hosts npr-ice.streamguys1.com`, and `vcgencmd get_throttled`. Verify actual audio and the read-only mounts after restoring protection. The tested protected system booted in approximately 63.6 seconds, with audio at approximately 85 seconds. The user confirmed recovery after power and internet interruption and saved a full private v0.0.2 image to NAS. These are observed tests, not guarantees.
