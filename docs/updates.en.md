# Manual upgrades and kernel rollback

[Project home](../README.en.md) · [简体中文](updates.md)

The base system uses official `-current`, device packages use the [Sheng repository](https://murkiness4095.github.io/slackware-sheng/aarch64/), and graphical profiles enable their corresponding lngn repositories. `slackpkg+` manages these sources with per-repository signature verification. The repository becomes usable after its first successful deployment. Review the [ChangeLog](https://slackware.uk/slackwarearm/slackwareaarch64-current/ChangeLog.txt) and back up the system first; Slackware does not resolve dependencies automatically.

```sh
sudo slackpkg update
sudo slackpkg upgrade-all
```

Review the upgrade list and install new dependencies as needed. Do not blindly run `clean-system` or install all third-party packages. There are no unattended upgrades, automatic source commits or Releases.

## Upgrade the kernel

Download the device package artifact from an Actions run compatible with the installed system. Verify `SHA256SUMS` and install the selected `linux-sheng` package with `upgradepkg`. Run `sudo sheng-boot install` afterward to verify that the boot files and menu were installed. Reboot only after success.

The boot manager retains the previous kernel, device tree and modules independently of the package payload. After booting the new kernel, check `uname -r` and run `sudo sheng-boot confirm`.

If the new kernel fails, choose the Slackware Sheng fallback entry in the U-Boot menu. Run `sudo sheng-boot rollback` in the working system to select it by default. To try the new kernel again, run `sudo sheng-boot retry`. A fresh image contains only one kernel generation; the fallback becomes available after the first kernel replacement.
