# 安装指南

[项目首页](../README.md) · [English](install.en.md)

从同一次 GitHub Actions 成功运行下载 `flash-linux-<profile>`（双系统）或 `flash-userdata-<profile>`（单系统）。解包后执行 `sha256sum -c SHA256SUMS`。以下以 TTY 为例，其它桌面将文件名中的 `tty` 替换为对应 profile。

## 刷写前

使用已解锁 bootloader 的小米平板 6S Pro，准备 Android platform-tools，并备份设备数据。核对 `fastboot getvar product` 为 `sheng`，以及分区大小足够容纳 sparse 镜像展开后的文件系统。

## 双系统

要求 Android A 槽可正常启动，并已建立允许覆盖的独立 `linux` 分区。不要擦除 Android 的 `userdata`、`metadata` 或 A 槽分区。

```sh
fastboot erase dtbo_b
fastboot flash boot_b uboot-linux.img
fastboot erase linux
fastboot flash linux rootfs-linux-tty.img
fastboot set_active b
fastboot reboot
```

返回 Android 时，在 fastboot 下执行 `fastboot set_active a` 和 `fastboot reboot`。

## 单系统

以下操作会覆盖两个启动槽，并清空 Android 用户数据。

```sh
fastboot erase dtbo_a
fastboot flash boot_a uboot-userdata.img
fastboot erase dtbo_b
fastboot flash boot_b uboot-userdata.img
fastboot erase userdata
fastboot flash userdata rootfs-userdata-tty.img
fastboot reboot
```

## 首次启动

- 默认用户及密码均为 `sheng`，登录后立即用 `passwd` 修改密码。root 账号锁定，管理操作用 `sudo`。
- 运行 `findmnt /`、`df -h /` 检查根设备及自动扩容结果。
- 使用 `nmtui` 配置 Wi-Fi。SSH 默认不启用；需要远程登录时，修改初始密码、配置公钥后启用 `rc.sshd`。
- 定向重启：`sudo reboot bootloader` 或 `sudo reboot recovery`；后者要求对应槽已安装可启动的恢复环境。

定向重启走 SysVinit 正常关机流程。在文件系统卸载后的最终重启分支执行定向重启，不替换 `/sbin/reboot`。

## 自定义镜像

手动构建时可指定桌面、自动登录、用户名、主机名和 locale。自定义初始密码仅通过仓库 secret `SHENG_PASSWORD` 提供；镜像中仍包含密码哈希，不要使用其他服务的密码。若上游 `-current` 在构建期间发生变化，应重新运行整个工作流，以保持各任务使用的包清单一致。

其余设备验收项见[硬件指南](hardware.md)。
