# 滚动更新

Slackware Sheng 的“滚动”和 Arch/Void 手机移植同构：设备专属仓库是
slackpkg 的一个**第三方源**，所有升级走同一条 `slackpkg` 通道。

1. **基础系统**：Slackware AArch64 官方 `-current` 树。
   `/etc/slackpkg/mirrors` 已指向镜像，`/etc/slackpkg/blacklist` 拉黑了
   `kernel_armv8`、`kernel-firmware`、`kernel-headers`、`kernel-source`
   ——这四个由本仓库的 `linux-sheng` / `sheng-firmware` 包接管，
   `slackpkg` 永远不会碰它们。
2. **设备包**：本仓库的 `*_sheng.txz`，由 `slackpkg+`
   （`/etc/slackpkg/slackpkgplus.conf`）挂进 slackpkg：
   源名 `sheng`，镜像 `https://murkiness4095.github.io/slackware-sheng/`
   （GitHub Pages，CI 自动发布），`PKGS_PRIORITY=( sheng )` 保证
   设备包永远优先于同名基础包。

## 日常更新

root 执行：

```sh
sheng-update
```

等价于批处理模式的 `slackpkg update && install-new && upgrade-all`，
两条源一起滚，不需要手工再跑 upgradepkg。


## 内核更新与回退

`linux-sheng` 的 `doinst.sh` 调用 `sheng-boot install`，它：

- 把新内核的 `Image`/`sheng.dtb` 放进 `/boot/sheng/<release>/`
  （旧版本原样保留）；
- 模块装进 `/lib/modules/<release>/`；
- 重写 `/boot/extlinux/extlinux.conf`：`current` 指向新内核，
  `previous` 保留上一代。

所以新内核启动失败时：

1. 开机时长按音量键进入 U-Boot bootmenu，选
   `Slackware Sheng fallback <版本>`；
2. 进系统后：

```sh
sheng-boot rollback    # 把 previous 设为默认
sheng-boot confirm     # （新内核正常时）确认当前默认内核
```

`confirm` 之后，下一次内核更新才会把当前内核挪进 `previous`；
未确认的内核不会被自动清理出 boot 菜单，避免“升级→自动删旧→起不来”。

## CI 侧的滚动

- 仓库每周三自动全量重建（schedule 触发），rootfs 直接吃 Slackware
  `-current` 的最新包；
- 设备包只在 `board/kernel-sources` / `board/device-sources` 的版本锁定
  变化时重建（CI cache 按这两个文件哈希），保证复现性；
- 设备源由两条流水线的 `mirror` job 自动发布到 GitHub Pages
  （`https://murkiness4095.github.io/slackware-sheng/`），Release 只承担
  可刷镜像和离线包备份，不再作为更新源；
- 需要发布可刷镜像时：手动触发 `Build Slackware Sheng (dual boot)` 或
  `Build Slackware Sheng (single boot)` 并勾选 `publish_release`，

## 风险须知

Slackware `-current` 没有依赖解析，glibc/gcc 级别的大更新偶发破坏。
建议：

- 升级前看一眼[上游 ChangeLog](http://ftp.arm.slackware.com/slackwarearm/slackwareaarch64-current/ChangeLog.txt)；
- 重要节点先备份 rootfs（`dd` 出 `linux` 分区即可）；
- `-current` 出问题时，rootfs 镜像永远可以从 Releases 重新刷回。
