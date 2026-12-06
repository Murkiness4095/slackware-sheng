# 刷机指南

镜像来自 GitHub Actions 的构建产物（workflow 手动触发时勾选
`publish_release` 会发布到 Releases；push/schedule 构建产出的
artifact 需要 GitHub 账号登录后下载）。

每个布局两个文件：

| 文件 | 说明 |
|---|---|
| `uboot-linux.img` / `uboot-userdata.img` | U-Boot `boot.img`（本仓库自建） |
| `rootfs-linux-tty.img` / `rootfs-userdata-tty.img` | Slackware rootfs（Android sparse 格式） |

`linux` = 双系统（Android 留在 A 槽，Slackware 用 B 槽 + `linux` 分区）；
`userdata` = 单系统（会清空 Android 的 `userdata` 分区）。

## 前置

- 解锁 bootloader 的平板，进入 fastboot（音量减 + 电源）。
- 刷机前先备份 Android 数据。

## 双系统（推荐）

```sh
fastboot erase dtbo_b
fastboot flash boot_b uboot-linux.img
fastboot erase userdata          # 必须先擦 userdata 再刷 rootfs
fastboot flash linux rootfs-linux-tty.img
fastboot set_active b
fastboot reboot
```

注意：

- `erase dtbo_b` 不能省，否则可能花屏或不启动。
- **先 `erase userdata` 再 flash rootfs**：不擦直接刷，ext4 的未初始化
  块组可能损坏（nixos-sheng 记录过的坑）。
- 首次启动：U-Boot → extlinux → 内核 → `rc.local` 自动 `resize2fs` 把
  rootfs 扩到整个分区，然后起 `rc.sheng-services`（触控/充电认证/QTEE）
  和 `sshd`。
- 默认用户 `sheng`，密码 `sheng`（构建时可指定）。root 登录已锁定，
  需要 root 用 `su`。

回到 Android：

```sh
fastboot set_active a && fastboot reboot
```

系统内进 fastboot / recovery：

```sh
sudo sheng-reboot bootloader   # 重启进 fastboot（相当于 fastboot reboot bootloader）
sudo sheng-reboot recovery     # 重启进 recovery/bootmenu
```
走的是 SysVinit 正常关机路径（rc.local_shutdown 钩子），不是硬切电源。

## 单系统

```sh
fastboot erase dtbo_ab
fastboot flash boot_ab uboot-userdata.img
fastboot erase userdata
fastboot flash userdata rootfs-userdata-tty.img
fastboot reboot
```

## 首次登录后的网络

USB 键盘 + 屏上控制台直接登录即可。Wi-Fi 手动配置：

```sh
# /etc/rc.d/rc.inet1.conf
IFNAME[0]="wlan0"
USE_DHCP[0]="yes"
WLAN_WPA[0]="on"
```

```sh
wpa_passphrase "你的SSID" "密码" > /etc/wpa_supplicant.conf
/etc/rc.d/rc.inet1 restart
```

ssh 需要把公钥放进 `~/.ssh/authorized_keys`（root 默认禁止密码登录）。
