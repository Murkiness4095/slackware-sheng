# Build guide

[Project home](../README.en.md) · [简体中文](build.md)

## GitHub Actions

| Workflow | Root partition | Flash artifact |
| --- | --- | --- |
| `single-boot.yml` | `userdata` | `flash-userdata-<profile>` |
| `dual-boot.yml` | `linux` | `flash-linux-<profile>` |

Pushes and PRs build TTY by default. Main-branch dual-boot pushes also publish the signed package repository. There are no scheduled source updates or Releases.

| Input | Default | Description |
| --- | --- | --- |
| `profile` | `tty` | `tty`, `kde`, `gnome`, `niri`, `umbriel` |
| `username` | `sheng` | Initial regular user |
| `password` | `sheng` | Initial login password, visible in run metadata |
| `use_custom_password` | `false` | Use the repository secret instead |

Form passwords are stored in plaintext in run metadata. Use a disposable password. Selecting `use_custom_password` uses the `SHENG_IMAGE_PASSWORD` repository secret and fails if it is missing. Images contain the password hash.

## Build pipeline

1. Check shell syntax and package management regression tests.
2. Obtain the official package manifest digest. Each build verifies the manifest signature and uses the same digest.
3. Compile the kernel on an ARM64 runner and device and input-method packages in Slackware chroots; subsequent jobs reuse the official package downloads.
4. Build U-Boot for the selected layout, install the base and device packages with pkgtools, and generate extlinux entries.
5. Check the filesystem, convert to Android sparse format, and upload artifacts.

`sheng-packages` and `sheng-desktop-packages` contain `.txz` archives, `PACKAGES.TXT` and relative-path `SHA256SUMS`. Binary package caches are keyed by sources, recipes and the official manifest digest. If the mirror changes during a run and its digest no longer matches, rerun the entire workflow.

Repository publishing uses the `SHENG_REPO_SIGNING_KEY` secret and `keys/sheng.asc` public key, verifies package and index signatures, then deploys to GitHub Pages. The single-boot workflow does not publish a duplicate repository.

## Local builds

Use an AArch64 Linux host with root access, sufficient disk space and loop devices. Host dependencies include Bash, GNU coreutils/tar, curl, GnuPG, xz, util-linux, e2fsprogs, img2simg and the kernel/U-Boot toolchain. See [CI](../.github/workflows/build.yml) for the dependency list.

```sh
sudo bash scripts/build-packages dist/packages
sudo bash scripts/build-desktop-packages dist/packages-desktop
bash scripts/build-uboot dist/uboot linux
sudo bash scripts/build-rootfs dist/image linux sheng sheng tty
```

All images include Fastfetch, Firefox, Chinese fonts and Rime; TTY does not launch a graphical session. Source pins live in `board/` and `scripts/desktop-sources`. Set `SHENG_PACKAGE_CACHE` to reuse downloads.

Successful builds are not proof of device functionality. See [hardware validation](hardware.en.md).
