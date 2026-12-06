# slackware-sheng

[English](README.en.md) · 简体中文

小米平板 6S Pro（`sheng`）的 Slackware AArch64 `-current` + U-Boot 移植。系统使用 SysVinit、pkgtools 和 extlinux，提供单系统与 Android / Slackware 双系统镜像。

单系统使用 `userdata`；双系统保留 Android A 槽及其用户数据，Slackware 使用 B 槽和独立的 `linux` 分区。当前提供构建配方，尚未完成本轮 ARM64 镜像和实机验收。

| 你要做什么 | 从这里开始 |
| --- | --- |
| 下载镜像、刷机及切换 Android | [安装指南](docs/install.md) |
| 选择桌面、配置输入法和旋转 | [桌面配置](docs/desktop.md) |
| 查看外设接入和验收状态 | [Sheng 设备功能](docs/hardware.md) |
| 手动升级内核和回退 | [手动升级与内核回退](docs/updates.md) |
| 自定义构建、了解 CI 与包管理 | [构建指南](docs/build.md) |

[单系统构建](https://github.com/Murkiness4095/slackware-sheng/actions/workflows/single-boot.yml) · [双系统构建](https://github.com/Murkiness4095/slackware-sheng/actions/workflows/dual-boot.yml)

板级支持参考 [debian-sheng](https://github.com/ianchb/debian-sheng)，U-Boot 复用 [nixos-sheng](https://github.com/Murkiness4095/nixos-sheng)，参考 [void-sheng](https://github.com/Murkiness4095/void-sheng)、[gentoo-sheng](https://github.com/Murkiness4095/gentoo-sheng)、[Guix-sheng](https://github.com/Murkiness4095/Guix-sheng) 和 [arch-sheng](https://github.com/Murkiness4095/arch-sheng) 的设备及桌面集成。镜像通过 Actions 下载；设备软件包通过已签名的 [Sheng 软件源](https://murkiness4095.github.io/slackware-sheng/aarch64/) 分发。不自动更新仓库依赖或发布 Releases。

仓库代码许可见 [LICENSE](LICENSE)。第三方组件和厂商固件遵循各自的许可。
