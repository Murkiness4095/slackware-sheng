# Sheng 设备功能

[项目首页](../README.md) · [English](hardware.en.md)

设备支持以 [debian-sheng](https://github.com/ianchb/debian-sheng) 为参考，使用 Slackware 原生软件包和 SysVinit 服务。以下为接入状态，不代表实机测试已通过。

| 功能 | 实现 | 验收方式 |
| --- | --- | --- |
| 启动与根分区 | U-Boot、extlinux、板级内核、dracut 固件 initramfs，首次启动扩容 | `uname -r`、`findmnt /`、`df -h /` |
| 触摸、笔输入 | libssc、xiaomi-sheng-thp | 多指操作、笔压及坐标 |
| 笔状态 | xiaomi-pen-status（图形镜像） | 配对、连接和电量 |
| 传感器 | FastRPC、SSC、iio-sensor-proxy | `monitor-sensor`、旋转和环境光 |
| 键盘 | QTEE、设备认证、keyboard-helper | 按键、麦克风指示灯、折叠检测 |
| 指纹 | QTEE、私有 FPC libfprint、原生 fprintd | `fprintd-enroll`、`fprintd-verify` |
| 音频 | Sheng ALSA UCM、桌面 PipeWire | 扬声器、耳机、麦克风 |
| WLAN / 蓝牙 | 厂商固件、蓝牙服务、NetworkManager | `nmcli device status`、实际联网、蓝牙配对 |
| 快充 | Xiaomi MiPPS 认证 | 连接兼容充电器，检查协商结果 |
| 关机充电 | xiaomi-charger-mode；依赖启动链传递 charger 模式 | 关机插电、显示、电源键、拔线 |
| A/B 槽 | qbootctl 工具 | 只读检查槽位状态 |
| USB 维护控制台 | SysVinit 管理 CDC ACM 串口登录 | 主机端连接 `/dev/ttyACM*`，普通账号登录 |

## 服务与诊断

板级服务由 `/etc/rc.d/rc.sheng-services` 和 `/etc/rc.d/rc.sheng-hardware` 管理，WLAN 在 `rc.modules.local` 中初始化，早于 NetworkManager。WLAN MAC 从只读挂载的厂商 persist 分区读取。

日志包括 `/var/log/sheng-thp.log`、`/var/log/sheng-qtee.log`、`/var/log/sheng-devauth.log` 及 `/var/log/sheng-sensorspd.log`、`/var/log/sheng-sensor-proxy.log`。具体依赖和运行路径见 [DEPENDENCIES](../packages/sheng-hardware/DEPENDENCIES)。

键盘折叠禁用需手动创建 `/etc/sheng/enable-keyboard-fold-disable`；移除文件并重启硬件服务可恢复默认行为。指纹目前不自动修改 PAM 登录策略。

启动项包含 `video=DSI-1:3048x2032@120`，并在 initramfs 中携带键盘、GPU 和 DSP 所需早期固件。USB 控制台使用 115200 波特率，不绕过系统登录认证。

## 尚需验收

本轮尚未完成 AArch64 整镜像构建、真机启动或上述外设测试。关机充电模式传递、休眠唤醒、功耗、GPU 加速及指纹实际录入均需单独验证。Plymouth 启动画面未接入；可选 quiet 仅减少内核输出。桌面范围固定为 TTY、GNOME、KDE、Niri、Umbriel。

记录测试时应包含镜像对应的 Actions run、根分区布局、内核版本、桌面 profile、测试步骤和实际结果。
