#!/usr/bin/env bash
# Run only on a writable Raspberry Pi OS Lite installation with Speaker pHAT attached.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if [[ $EUID -ne 0 ]]; then echo 'Run: sudo bash install.sh' >&2; exit 1; fi
if [[ $(findmnt -n -o FSTYPE /) == overlay || -d /media/root-ro ]]; then echo 'Disable overlay protection and reboot before installing.' >&2; exit 1; fi
for mount in / /boot/firmware; do
  if ! findmnt -n -o OPTIONS --target "$mount" | grep -Eq '(^|,)rw(,|$)'; then echo "$mount is not writable" >&2; exit 1; fi
done
if ! id pi >/dev/null 2>&1; then echo 'This release requires the pi user.' >&2; exit 1; fi
if ! tr -d '\000' </proc/device-tree/model | grep -q 'Raspberry Pi'; then echo 'Raspberry Pi required.' >&2; exit 1; fi
cfg=/boot/firmware/config.txt
[[ -f "$cfg" && -f /boot/firmware/overlays/hifiberry-dac.dtbo ]] || { echo 'Required firmware files missing.' >&2; exit 1; }
if grep -Eq '^[[:space:]]*dtoverlay=hifiberry-(dac|dacplus|amp|digi)' "$cfg" && ! grep -Eq '^[[:space:]]*dtoverlay=hifiberry-dac[[:space:]]*$' "$cfg"; then echo 'Conflicting audio overlay; review config manually.' >&2; exit 1; fi
apt-get update
apt-get install -y --no-install-recommends mpv alsa-utils
cp -an "$cfg" "$cfg.signally-mini-original"
# Preserve existing firmware settings and avoid duplicating the managed block.
python3 - "$cfg" <<'PY'
import pathlib, re, sys
p = pathlib.Path(sys.argv[1]); s = p.read_text()
s = re.sub(r'(?m)^\s*# BEGIN SIGNALLY MINI\n.*?^# END SIGNALLY MINI\n?', '', s, flags=re.S|re.M)
s = re.sub(r'(?m)^([ \t]*)dtparam=audio=on[ \t]*$', r'\1dtparam=audio=off', s)
# Remove only exact standalone lines; re-add under the global section.
s = re.sub(r'(?m)^[ \t]*(?:dtoverlay=hifiberry-dac|dtparam=i2s=on)[ \t]*\n?', '', s)
s = s.rstrip() + '\n\n# BEGIN SIGNALLY MINI\n[all]\ndtparam=audio=off\ndtparam=i2s=on\ndtoverlay=hifiberry-dac\n# END SIGNALLY MINI\n'
p.write_text(s)
PY
if [[ -f /etc/systemd/system/signally-mini.service ]]; then cp -an /etc/systemd/system/signally-mini.service /etc/systemd/system/signally-mini.service.original; fi
install -m 0644 systemd/signally-mini.service /etc/systemd/system/signally-mini.service
systemctl daemon-reload
systemctl enable signally-mini.service
printf '\nInstalled. Reboot manually, then verify sound and service. Overlay protection is a separate manual step.\n'
