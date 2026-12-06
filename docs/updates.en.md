# Rolling updates and kernel rollback

[Project home](../README.en.md) · [简体中文](updates.md)

The system uses `slackpkg+` with official `-current`, the [Sheng repository](https://murkiness4095.github.io/slackware-sheng/aarch64/), and the graphical profile's lngn repositories, so you can roll updates directly:

```sh
sudo slackpkg update
sudo slackpkg upgrade-all
```

If the update includes `linux-sheng`, sync the boot files before rebooting:

```sh
sudo sheng-boot install
```

`sheng-boot install` updates `/boot/extlinux/extlinux.conf` and the U-Boot menu while keeping the previous kernel, device tree, and modules. After rebooting, verify the running kernel with `uname -r` and confirm it:

```sh
sudo sheng-boot confirm
```

## Kernel rollback

If the new kernel fails to boot, choose `Slackware Sheng fallback` in the U-Boot menu, then set it as the default:

```sh
sudo sheng-boot rollback
```

To try the new kernel again later:

```sh
sudo sheng-boot retry
```

A fresh image contains only one kernel generation; the fallback entry becomes available after the first kernel update.
