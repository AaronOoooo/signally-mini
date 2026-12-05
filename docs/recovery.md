# Recovery and diagnostics

- If SSH host identity changes after reimaging, verify the new fingerprint locally (`ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub`) before removing the old Windows entry with `ssh-keygen -R signally-mini.local`.
- If the hostname cannot resolve, check the router for an IP address and try direct SSH. A steady LED alone does not prove successful boot.
- If no boot, disconnect power, check the power supply and SD seating, remove the pHAT while unpowered, and try a known-good spare card. Preserve the original card.
- If audio fails: `aplay -l`, `systemctl status signally-mini.service`, `journalctl -b -u signally-mini.service`, `vcgencmd get_throttled`.
- For performance: `ps -C mpv -o pid,%cpu,%mem,rss,etime`, `free -h`, `vcgencmd measure_temp`.
- For slow startup: `systemd-analyze time`, `systemd-analyze blame`, `systemd-analyze critical-chain signally-mini.service`. Initial logs show ~74 seconds NetworkManager initialization, with repeated Netplan generation warnings. Root cause not confirmed.
- For restoration, use the private SD image with an imaging utility to WRITE to a verified spare card of adequate capacity. This erases the target. Never publish the image or credentials.

The service restarts MPV after exit, not necessarily after every possible network stall. One router interruption test succeeded; future reliability testing remains useful.

## v0.0.2

Check `systemctl is-active systemd-networkd wpa_supplicant@wlan0`, `ip -4 route`, `getent hosts npr-ice.streamguys1.com`, and `cat /etc/resolv.conf` for connection problems. The private v0.0.2 SD image is the preferred recovery path. See [network optimization](network-optimization.md).
