# 手动升级和内核回退

[项目首页](../README.md) · [English](updates.en.md)

本项目不提供自动更新、设备软件源或 GitHub Releases。基础系统仍使用 Slackware 原生 pkgtools；镜像中配置了官方 `-current` 镜像，官方包签名检查未关闭。上游 `-current` 没有依赖解析，升级前请先读 [ChangeLog](https://slackware.uk/slackwarearm/slackwareaarch64-current/ChangeLog.txt) 并备份。

## 内核升级

从与当前系统兼容的 Actions 构建中下载设备软件包。在解包目录校验并安装指定版本的包：

```sh
sha256sum -c SHA256SUMS
sudo upgradepkg ./linux-sheng-<版本>-aarch64-<构建号>_sheng.txz
sudo sheng-boot install
```

`sheng-boot install` 更新 `/boot/extlinux/extlinux.conf` 和 U-Boot 菜单，并保留旧内核、DTB 和模块。先确认命令成功，再重启；用 `uname -r` 核对新内核成功启动后运行 `sudo sheng-boot confirm`。

如果新内核无法启动，在 U-Boot 菜单选择 `Slackware Sheng fallback`。进入系统后用 `sudo sheng-boot rollback` 将旧内核设为默认；准备再试新内核时可执行 `sudo sheng-boot retry`。初始镜像只有一代内核，首次更换内核后才有回退项。
