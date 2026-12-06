# 桌面配置

[项目首页](../README.md) · [English](desktop.en.md)

| Profile | 会话 | 登录方式 |
| --- | --- | --- |
| `tty` | 控制台 | SysVinit getty |
| `kde` | Plasma Wayland | SDDM、runlevel 4 |
| `gnome` | GNOME Wayland | GDM、runlevel 4 |
| `niri` | Niri + Noctalia | greetd、runlevel 3 |
| `umbriel` | Umbriel + Noctalia | greetd、runlevel 3 |

KDE 使用 Slackware 官方软件包；GNOME、Niri、Umbriel 使用 lngn 第三方 AArch64 软件包，构建时校验仓库签名。桌面尚需逐个构建及实机验证。Plasma Mobile 尚无可用配方，未加入 profile。

## Niri 与 Umbriel

配置从 `profiles/` 安装到新用户的 `~/.config`。以下是镜像预设键位：

| 键位 | 功能 |
| --- | --- |
| `Mod+Return` | Kitty 终端 |
| `Mod+D` | Fuzzel 启动器 |
| `Mod+Q` | 关闭窗口 |
| `Mod+方向键` | 切换焦点 |
| Niri `Mod+Shift+E` / Umbriel `Mod+Escape` | 退出会话 |

`Mod` 默认对应 Super 键。Niri 另提供 `Mod+Space` 打开 Noctalia 启动器。

## 输入法与音频

图形镜像包含 Fcitx5、Rime 和朙月拼音词库。KDE 由 KWin 管理 Fcitx5；其他桌面在会话启动时加载。输入法配置可用 `fcitx5-configtool` 修改。音频使用 PipeWire/WirePlumber，先检查 `wpctl status`，再测试扬声器、耳机及麦克风。

## 旋转和显示

KDE/GNOME 通过 SensorProxy 使用桌面内建旋转；Niri/Umbriel 由 `sheng-rotate` 根据传感器方向选择内屏变换。运行 `monitor-sensor` 检查方向事件，再确认触控坐标与屏幕方向一致。笔、键盘和其他设备见[硬件指南](hardware.md)。
