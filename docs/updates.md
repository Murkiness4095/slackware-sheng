# 滚动更新与内核回退

[项目首页](../README.md) · [English](updates.en.md)

系统通过 `slackpkg+` 统一接入官方 `-current`、[Sheng 软件源](https://murkiness4095.github.io/slackware-sheng/aarch64/) 以及图形 profile 对应的 lngn 仓库，可直接滚动更新：

```sh
sudo slackpkg update
sudo slackpkg upgrade-all
```

如果本次更新包含 `linux-sheng` 内核包，重启前执行一次引导同步：

```sh
sudo sheng-boot install
```

`sheng-boot install` 会更新 `/boot/extlinux/extlinux.conf` 与 U-Boot 菜单，并保留上一代内核、DTB 和模块。重启后用 `uname -r` 确认新内核正常启动，再执行：

```sh
sudo sheng-boot confirm
```

## 内核回退

如果新内核无法启动，在 U-Boot 菜单选择 `Slackware Sheng fallback` 进入旧内核，然后将其设为默认：

```sh
sudo sheng-boot rollback
```

准备重新尝试新内核时执行：

```sh
sudo sheng-boot retry
```

初始镜像仅包含一代内核，首次升级或更换内核后才会生成回退项。
