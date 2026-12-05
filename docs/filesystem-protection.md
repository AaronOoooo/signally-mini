# Filesystem protection

Back up the working installation first. Shut down gracefully and make a complete offline SD image on another computer. Store privately, not in Git. Verify that the backup exists and has the expected size; a restore test on a spare card is preferable.

Run `swapon --show` to identify storage-backed swap; the prototype used zram before overlay activation and no swap after activation. Run `sudo raspi-config`, choose Performance Options → Overlay File System, enable overlay and write-protect the boot partition, then reboot.

Verify:

```sh
findmnt /media/root-ro
findmnt /media/root-rw
findmnt /boot/firmware
systemctl is-active signally-mini.service
free -h
```

Expected: underlying ext4 root `ro`, RAM tmpfs overlay `rw`, boot vfat `ro`, service `active`. The visible `/` overlay may report `rw` by design. Listen for NPR.

Normal root changes disappear on reboot. For maintenance, disable overlay and boot write protection via raspi-config and reboot; verify both are writable before changing anything. Re-enable protection afterward and retest. Monitor available memory because temporary writes consume RAM. Protection reduces corruption risk, but does not make abrupt power loss universally safe. Prefer graceful shutdown when possible.
