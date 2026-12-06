# Installation

[Project home](../README.en.md) · [简体中文](install.md)

Download `flash-linux-<profile>` (dual boot) or `flash-userdata-<profile>` (single boot) from one successful GitHub Actions run. Extract the artifact and verify it with `sha256sum -c SHA256SUMS`. The examples use TTY; substitute the selected profile in the rootfs filename for graphical images.

## Before flashing

Use a Xiaomi Pad 6S Pro with an unlocked bootloader, Android platform-tools and a backup of important data. Check that `fastboot getvar product` reports `sheng` and that the target partition is large enough for the expanded sparse filesystem.

## Dual boot

Android must boot from slot A and a separate disposable `linux` partition must already exist. Do not erase Android's `userdata`, `metadata` or slot A partitions.

```sh
fastboot erase dtbo_b
fastboot flash boot_b uboot-linux.img
fastboot erase linux
fastboot flash linux rootfs-linux-tty.img
fastboot set_active b
fastboot reboot
```

To return to Android, enter fastboot and run `fastboot set_active a` and `fastboot reboot`.

## Single boot

These commands overwrite both boot slots and erase Android user data.

```sh
fastboot erase dtbo_a
fastboot flash boot_a uboot-userdata.img
fastboot erase dtbo_b
fastboot flash boot_b uboot-userdata.img
fastboot erase userdata
fastboot flash userdata rootfs-userdata-tty.img
fastboot reboot
```

## First boot

- The default account and password are both `sheng`. Change the password with `passwd` immediately. Root is locked; use `sudo` for administration.
- Check the root device and filesystem expansion with `findmnt /` and `df -h /`.
- Configure Wi-Fi using `nmtui`. SSH is disabled by default. Change the initial password and configure a public key before enabling `rc.sshd`.
- Use `sudo reboot bootloader` for fastboot or `sudo reboot recovery` for recovery. Recovery requires a working recovery environment in the selected slot.

Targeted reboot follows the normal SysVinit shutdown sequence. A guarded hook in the final reboot branch supplies the target to the kernel after filesystem teardown; it does not replace `/sbin/reboot`.

## Custom images

Manual builds support desktop, autologin, username, hostname and locale inputs. Set an optional disposable initial password in the `SHENG_PASSWORD` repository secret. Images still contain the password hash. If Slackware's package manifest changes mid-build, rerun the entire workflow.

See [hardware validation](hardware.en.md) for remaining device checks.
