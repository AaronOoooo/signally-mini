# Signally Mini roadmap

## v0.0.1 — The Weak Masterpiece
- [x] Native Speaker pHAT audio, NPR playback, startup service
- [x] Read-only filesystem protection and backup image
- [x] Power and network interruption recovery observed
- [ ] Review repository and publish initial tag
- [ ] Validate installer on a spare SD card, not the working radio

## v0.0.2 — The Speedy Masterpiece
- [ ] Investigate cloud-init and repeated Netplan generation during NetworkManager startup
- [ ] Preserve Wi-Fi credentials and SSH access; prepare rollback before network changes
- [ ] Measure startup after each change; aspirational target 60–90 seconds
- [ ] Restore filesystem protection and repeat recovery tests

## v0.0.3 — The Talking Masterpiece
- [ ] Prerecorded British female voice announcement: “The Weak Masterpiece presents... Signally Mini. Now connecting to NPR.”
- [ ] Announce actual connection status; assess countdown only if timing is predictable
- [ ] Avoid overlapping announcements and live audio

## v0.0.4 — The Flashy Masterpiece
- [ ] Investigate ten-LED volume visualization and startup animation

## v0.0.5 — The Connected Masterpiece
- [ ] Remote station and volume controls with appropriate authentication
- [ ] Define persistent settings strategy compatible with read-only operation

## v0.1.0 — The Signally Masterpiece
- [ ] Native Signally Radio integration and station assignment
