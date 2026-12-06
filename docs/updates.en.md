# Manual upgrades and kernel rollback

[Project home](../README.en.md) · [简体中文](updates.md)

This project does not provide automatic updates, a device repository or GitHub Releases. The base system uses Slackware's native pkgtools with the official `-current` mirror and retains signature verification. Review the [ChangeLog](https://slackware.uk/slackwarearm/slackwareaarch64-current/ChangeLog.txt) and back up the system before changing packages. Slackware does not automatically resolve dependencies.

## Upgrade the kernel

Download the device package artifact from an Actions run compatible with the installed system. Verify `SHA256SUMS` and install the selected `linux-sheng` package with `upgradepkg`. Run `sudo sheng-boot install` afterward to verify that the boot files and menu were installed. Reboot only after success.

The boot manager retains the previous kernel, device tree and modules independently of the package payload. After booting the new kernel, check `uname -r` and run `sudo sheng-boot confirm`.

If the new kernel fails, choose the Slackware Sheng fallback entry in the U-Boot menu. Run `sudo sheng-boot rollback` in the working system to select it by default. To try the new kernel again, run `sudo sheng-boot retry`. A fresh image contains only one kernel generation; the fallback becomes available after the first kernel replacement.
