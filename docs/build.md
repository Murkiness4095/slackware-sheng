# 构建指南

[项目首页](../README.md) · [English](build.en.md)

## GitHub Actions

| 工作流 | 根分区 | 镜像产物 |
| --- | --- | --- |
| `single-boot.yml` | `userdata` | `flash-userdata-<profile>` |
| `dual-boot.yml` | `linux` | `flash-linux-<profile>` |

push / PR 默认构建 TTY。双系统主分支 push 另发布签名软件包仓库；手动运行可选择 `publish_repository`。不进行定时依赖更新或 Release 发布。

| 参数 | 默认值 | 说明 |
| --- | --- | --- |
| `profile` | `tty` | `tty`、`kde`、`gnome`、`niri`、`umbriel` |
| `username` | `sheng` | 初始普通用户 |
| `autologin` | `true` | 图形登录管理器自动登录，TTY 不受影响 |
| `hostname` | `slackware-sheng` | 主机名 |
| `locale` | `en_US.UTF-8` | 系统 locale，例如 `zh_CN.UTF-8` |

手动运行可使用仓库 secret `SHENG_PASSWORD` 设置初始密码；未设置时为 `sheng`。镜像包含密码哈希，请使用一次性密码。

## 构建链路

1. 轻量检查：Shell 语法及包管理回归测试。
2. 获取官方包清单摘要；每个构建任务验证清单签名并绑定同一摘要。
3. ARM64 runner 编译板级内核，使用原生 Slackware chroot 编译设备用户态包。图形 profile 或软件源发布任务另建 Rime 软件包。
4. 构建对应布局的 U-Boot，使用 pkgtools 安装基础系统和设备包，生成 extlinux 配置。
5. 检查文件系统、生成 sparse 镜像并上传 artifacts。

`sheng-packages` 和 `sheng-desktop-packages` 各含 `.txz`、`PACKAGES.TXT` 及相对路径 `SHA256SUMS`。设备软件包缓存按源码、配方及官方清单摘要区分。若镜像站在构建期间变化导致摘要不匹配，重新运行整个工作流。

软件源发布使用 `SHENG_REPO_SIGNING_KEY` secret 与 `keys/sheng.asc` 公钥，验证全部包的签名与清单，再部署到 GitHub Pages。单系统不重复发布。

## 本地构建

使用具备 root 权限、足够磁盘空间和 loop 设备的 AArch64 Linux 主机。宿主需要 Bash、GNU coreutils/tar、curl、GnuPG、xz、util-linux、e2fsprogs、img2simg 以及内核和 U-Boot 工具链。依赖清单以 [CI](../.github/workflows/build.yml) 为准。

```sh
sudo bash scripts/build-packages dist/packages
bash scripts/build-uboot dist/uboot linux
sudo bash scripts/build-rootfs dist/image linux sheng sheng tty
```

构建图形镜像前执行 `sudo bash scripts/build-desktop-packages dist/packages-desktop`，并传入相应 profile。源码版本锁定位于 `board/` 和 `scripts/desktop-sources`。可用 `SHENG_PACKAGE_CACHE` 指定下载缓存目录。运行 `bash scripts/test-package-artifacts` 与 `bash scripts/test-slackware-bootstrap` 检查包格式和下载行为。

构建成功不等于设备启动成功，实机检查见[硬件指南](hardware.md)。
