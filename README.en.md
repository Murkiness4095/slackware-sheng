# slackware-sheng

English · [简体中文](README.md)

Slackware AArch64 `-current` with U-Boot for the Xiaomi Pad 6S Pro (`sheng`). The system uses SysVinit, pkgtools and extlinux, with separate single-boot and Android / Slackware dual-boot images.

Single boot uses `userdata`. Dual boot preserves Android in slot A and its user data; Slackware uses slot B and a dedicated `linux` partition. The build recipes are available, but this revision has not yet passed a complete ARM64 image build or on-device validation.

| What you want to do | Start here |
| --- | --- |
| Download, flash, or return to Android | [Installation](docs/install.en.md) |
| Choose a desktop, set up input and rotation | [Desktop configuration](docs/desktop.en.md) |
| Check hardware integration and validation | [Sheng hardware](docs/hardware.en.md) |
| Rolling updates and kernel rollback | [Rolling updates and kernel rollback](docs/updates.en.md) |
| Customize the build and understand CI | [Build guide](docs/build.en.md) |

[Single-boot builds](https://github.com/Murkiness4095/slackware-sheng/actions/workflows/single-boot.yml) · [Dual-boot builds](https://github.com/Murkiness4095/slackware-sheng/actions/workflows/dual-boot.yml)

Board support follows [debian-sheng](https://github.com/ianchb/debian-sheng), with U-Boot from [nixos-sheng](https://github.com/Murkiness4095/nixos-sheng) and hardware and desktop integration informed by [void-sheng](https://github.com/Murkiness4095/void-sheng), [gentoo-sheng](https://github.com/Murkiness4095/gentoo-sheng), [Guix-sheng](https://github.com/Murkiness4095/Guix-sheng) and [arch-sheng](https://github.com/Murkiness4095/arch-sheng). Images are available through Actions; device packages are distributed through the signed [Sheng repository](https://murkiness4095.github.io/slackware-sheng/aarch64/). No automatic source updates or Releases.

See [LICENSE](LICENSE). Third-party components and vendor firmware are subject to their respective licenses.
