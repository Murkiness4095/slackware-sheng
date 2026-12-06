# 手动升级和内核回退

[项目首页](../README.md) · [English](updates.en.md)

基础系统使用官方 `-current`，设备软件包使用 [Sheng 软件源](https://murkiness4095.github.io/slackware-sheng/aarch64/)，图形 profile 额外启用对应的 lngn 仓库。`slackpkg+` 统一管理这些源，保留逐仓库签名验证。首次发布成功后即可使用。上游没有依赖解析，升级前请阅读 [ChangeLog](https://slackware.uk/slackwarearm/slackwareaarch64-current/ChangeLog.txt) 并备份。

```sh
sudo slackpkg update
sudo slackpkg upgrade-all
```

检查升级列表，按需要手动安装新增依赖。不要直接运行 `clean-system` 删除设备包或盲目安装所有第三方包。不进行自动更新、自动提交或 Release 发布。

## 内核升级

从与当前系统兼容的 Actions 构建中下载设备软件包。在解包目录校验并安装指定版本的包：

```sh
sha256sum -c SHA256SUMS
sudo upgradepkg ./linux-sheng-<版本>-aarch64-<构建号>_sheng.txz
sudo sheng-boot install
```

`sheng-boot install` 更新 `/boot/extlinux/extlinux.conf` 和 U-Boot 菜单，并保留旧内核、DTB 和模块。先确认命令成功，再重启；用 `uname -r` 核对新内核成功启动后运行 `sudo sheng-boot confirm`。

如果新内核无法启动，在 U-Boot 菜单选择 `Slackware Sheng fallback`。进入系统后用 `sudo sheng-boot rollback` 将旧内核设为默认；准备再试新内核时可执行 `sudo sheng-boot retry`。初始镜像只有一代内核，首次更换内核后才有回退项。
