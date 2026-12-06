# Sheng hardware

[Project home](../README.en.md) · [简体中文](hardware.md)

Device support follows [debian-sheng](https://github.com/ianchb/debian-sheng), using native Slackware packages and SysVinit services. The table describes integration, not verified device functionality.

| Feature | Implementation | Validation |
| --- | --- | --- |
| Boot and root filesystem | U-Boot, extlinux, board kernel, dracut firmware initramfs, first-boot expansion | `uname -r`, `findmnt /`, `df -h /` |
| Touch and stylus | libssc, xiaomi-sheng-thp | Multi-touch, pressure, coordinates |
| Pen status | xiaomi-pen-status (graphical images) | Pairing, connection, battery |
| Sensors | FastRPC, SSC, iio-sensor-proxy | `monitor-sensor`, rotation and ambient light |
| Keyboard | QTEE, device authentication, keyboard-helper | Keys, microphone LED, hinge detection |
| Fingerprint | QTEE, private FPC libfprint, native fprintd | `fprintd-enroll`, `fprintd-verify` |
| Audio | Sheng ALSA UCM, desktop PipeWire | Speakers, headphones, microphone |
| WLAN / Bluetooth | Vendor firmware, Bluetooth service, NetworkManager | `nmcli device status`, connectivity, pairing |
| Fast charging | Xiaomi MiPPS authentication | Connect a compatible charger and inspect negotiation |
| Charging while off | xiaomi-charger-mode; requires boot chain to pass charger mode | Connect power while off, display, power key, unplug |
| A/B slots | qbootctl utility | Read-only slot status inspection |
| USB maintenance console | SysVinit-managed CDC ACM serial login | Connect to `/dev/ttyACM*` on host, log in as regular user |

## Services and diagnostics

Board services are managed by `/etc/rc.d/rc.sheng-services` and `/etc/rc.d/rc.sheng-hardware`. WLAN initialization runs through `rc.modules.local` before NetworkManager. The factory MAC is obtained from the read-only persist partition.

Logs include `/var/log/sheng-thp.log`, `/var/log/sheng-qtee.log`, `/var/log/sheng-devauth.log`, `/var/log/sheng-sensorspd.log` and `/var/log/sheng-sensor-proxy.log`. See [DEPENDENCIES](../packages/sheng-hardware/DEPENDENCIES) for paths and dependencies.

Keyboard fold disabling is opt-in: create `/etc/sheng/enable-keyboard-fold-disable`. Remove it and restart the hardware services to restore the default. Fingerprint support does not automatically change PAM login policy.

Boot entries include `video=DSI-1:3048x2032@120`. The initramfs carries early firmware for the keyboard, GPU and DSP. The USB console uses 115200 baud and requires normal system login authentication.

## Validation remaining

This revision has not completed an AArch64 image build, device boot or peripheral validation. Charger-mode propagation, suspend/resume, power consumption, GPU acceleration and fingerprint enrollment require separate tests. Plymouth is not integrated; optional quiet boot only reduces kernel output. The desktop set is fixed to TTY, GNOME, KDE, Niri and Umbriel.

Record the Actions run, partition layout, kernel version, desktop profile, test steps and observed results when validating a device.
