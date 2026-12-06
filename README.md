# Slackware Sheng — 小米平板 6S Pro（sheng）的 Slackware 移植

给 **Xiaomi Pad 6S Pro 12.4（代号 sheng，Snapdragon 8 Gen 2 / SM8550）** 的
**Slackware AArch64 `-current`** 移植：SysVinit、extlinux + U-Boot 启动、
双系统刷写、可回退的内核更新、基于 `slackpkg` 的滚动更新。

全部构建在 GitHub Actions 上完成（ARM64 runner 原生编译），本地不需要任何
交叉工具链。同设备的其他移植可参考：[arch-sheng]、[nixos-sheng]、
[debian-sheng]、[guix-sheng]。

## 状态

- [x] U-Boot（本仓库从源码自建，配方同 nixos-sheng：源码 + 补丁 + mkbootimg 打 Android boot.img）
- [x] `linux-sheng` 内核包（ianchb/sm8550-mainline `sheng-7.3.x` + Sheng DTB）
- [x] Slackware AArch64 `-current` 基础系统（a ap d l n 系列，约 1000 包）
- [x] extlinux 双入口（current + previous），`sheng-boot` 管理内核代际与回退
- [x] 设备固件（sheng-firmware，装在 `/usr/lib/firmware/updates`）
- [x] 触控（xiaomi-sheng-thp + libssc）、充电认证（sheng-mipps-auth）、
      键盘/QTEE（sheng-devauth，厂商二进制）、ALSA UCM（sheng-audio）
- [x] SysVinit rc 脚本（`rc.sheng-services`，由 `rc.local` 调起）
- [x] 滚动更新：`slackpkg` 跟 Slackware 官方 `-current` +
      `sheng-update` 从 GitHub Release 更新设备包（内核保留上一代可回退）
- [ ] 桌面（Xfce/Wayland）与平板体验 —— 见下方路线

## 使用

构建、刷写、滚动更新的完整说明：

- [docs/install.md](docs/install.md) — 刷机（双系统 / 单系统）
- [docs/updates.md](docs/updates.md) — 滚动更新与内核回退

快速开始（双系统，Android 留在 A 槽）：

```sh
fastboot erase dtbo_b
fastboot flash boot_b uboot-linux.img
fastboot flash linux rootfs-linux-tty.img
fastboot set_active b
fastboot reboot
```

## 结构

```
board/                 内核与设备包的版本锁定（commit + sha256）
packages/*/            Slackware 包：payload root/ + install/{slack-desc,doinst.sh}
scripts/build-kernel   交叉/原生编译 Image、DTB、模块
scripts/build-packages 打全部 *_sheng.txz + PACKAGES.TXT
scripts/build-rootfs   组装 ext4 rootfs + extlinux + SysVinit 胶水
scripts/sparse-rootfs  压缩成 Android sparse 镜像（fastboot flash 用）
scripts/build-uboot   源码编 U-Boot 并打包 ABL 可加载的 Android boot.img
.github/workflows/     CI：build-dual.yml / build-single.yml 两条独立流水线，各自 packages → uboot → image → release
```

## 路线

1. **TTY 可用**（本次提交覆盖）：启动、串口/屏上控制台、USB 键盘、
   Wi-Fi（手动 `rc.inet1.conf` + wpa_supplicant）、ssh、滚动更新闭环。
2. **桌面**：Xfce（X11，freedreno 应可直接跑）或 Wayland 合成器；
   旋转、OSK、电源管理按 arch-sheng 的 profiles 思路加。
3. **指纹**：sheng-devauth 已带 QTEE 监听器；`fprintd` 打包后接上。

## 许可与分发

仓库内脚本与配置为 MIT（见 LICENSE）。构建产物包含 Xiaomi/Qualcomm 的
厂商固件与二进制，**镜像与 `sheng-firmware`/`sheng-devauth` 包不得再分发**；
本仓库只分发构建配方。

[arch-sheng]: https://github.com/Murkiness4095/arch-sheng
[nixos-sheng]: https://github.com/Murkiness4095/nixos-sheng
[debian-sheng]: https://github.com/ianchb/debian-sheng
[guix-sheng]: https://github.com/Murkiness4095/Guix-sheng
