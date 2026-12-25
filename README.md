# [CN] Arch Linux 安装向导

**简体中文** | [English](README.en.md)

> [!] 警告：本工具涉及磁盘分区和系统安装操作，请谨慎使用！
> 
> 请在 Arch Linux Live CD 环境中运行本向导。

---

## 特性

### 无需 Python，纯 Bash + Dialog

Arch Live CD 默认没有 Python、tkinter 和 git，本向导使用 **Bash + dialog** 编写，
Live CD 中一行命令装好依赖即可运行：

```bash
pacman -Sy --noconfirm dialog git
```

界面提供 **拼音 / 英文 / 中式英语** 三种纯 ASCII 语言，适配没有中文字体的 Arch ISO。

### 硬件全面检测

| 检测项 | 说明 |
|---|---|
| [CPU] | 型号、核心数、线程数 |
| [GPU] | NVIDIA / AMD / Intel 自动识别 |
| [SND] | ALSA 设备检测 |
| [NET] | 有线网卡接口检测 |
| [WIFI] | 无线网卡检测 |
| [BT] | USB 蓝牙设备检测 |
| [TPAD] | 触摸板检测 |
| [Laptop] | 自动判断台式机/笔记本 |
| [RAM] | 容量检测 |

### 驱动全面覆盖

| 驱动类型 | 安装包 |
|---|---|
| NVIDIA | nvidia nvidia-utils nvidia-settings nvidia-prime |
| AMD | mesa vulkan-radeon xf86-video-amdgpu libva-mesa-driver |
| Intel | mesa vulkan-intel xf86-video-intel intel-media-driver |
| 声卡 | alsa-utils pipewire wireplumber pavucontrol |
| 无线 | wireless_tools wpa_supplicant iwd linux-firmware broadcom-wl-dkms |
| 蓝牙 | bluez bluez-utils |
| 触摸板 | xf86-input-libinput xf86-input-synaptics |
| 笔记本 | tlp tlp-rdw acpi_call |
| 打印机 | cups cups-pdf hplip system-config-printer |
| 摄像头 | v4l-utils cheese |
| Wine | wine wine-mono wine-gecko winetricks lutris gamemode lib32-gamemode |

### 系统级优化

| 优化项 | 说明 |
|---|---|
| zram | 内存压缩，提升性能 |
| swap | 自动配置 swap 分区 |
| fstab | noatime 挂载优化 |
| 防火墙 | firewalld + SSH 规则 |
| 镜像源 | 清华/中科大/阿里/腾讯 |
| multilib | 32位支持（Wine 必需） |
| GRUB | EFI 引导 + os-prober |
| reflector | 自动镜像排序 |

### 安全机制

| 机制 | 说明 |
|---|---|
| [SCAN] 双系统检测 | 扫描 EFI/NTFS/ext，发现即停 |
| [BEEP] 蜂鸣器警报 | 发现双系统响 3 声 |
| [LOCK] 密码确认 | 必须输入两次，不一致拒绝 |
| [DISK] 格式化确认 | 二次确认 + 配置摘要 |
| [VIEW] 脚本预览 | 生成后不直接执行，先审查 |

---

## 使用方式

### 在 Arch Live CD 中运行

```bash
# 1. 启动 Arch ISO，进入 Live 环境
# 2. 连接网络
# 3. 安装 dialog 和 git（ISO 默认没有 git，不装无法 clone）
pacman -Sy --noconfirm dialog git

# 4. 克隆并运行
git clone https://github.com/PAleimiao/Arch-Install-Wizard.git
cd Arch-Install-Wizard
bash arch-install-wizard.sh
```

---

## [AUTO] 自动安装模式

**默认配置：**

- 桌面环境：GNOME Wayland
- 系统语言：英文或简体中文（向导内可选，选中文会同时装 Noto CJK 字体和 Fcitx5 拼音输入法）
- 默认密码：arch（用户名: user）
- 分区方案：自动（EFI 512M + Swap 8G + Root 剩余）
- 镜像源：中国镜像
- 显卡驱动：自动检测安装
- 声卡驱动：ALSA + PipeWire
- 网卡驱动：有线 + 无线 + 固件
- 蓝牙驱动：自动检测安装
- 触摸板驱动：自动检测安装
- Wine：自动安装 + 配置
- 打印机：CUPS + HPLIP
- 摄像头：V4L
- 笔记本电源：TLP（如为笔记本）
- 系统优化：zram + swap + fstab + 防火墙
- 预装软件：Firefox（含中文语言包）、nano/vim/neovim，其余软件进系统后自行安装
- 装完：显示完成点阵图，3 秒倒计时自动重启（倒计时中按任意键可取消，改为手动 `reboot`）

---

## [LITE] 精简安装模式

只装 GNOME + 简体中文或英文（向导内可选）+ Noto CJK 字体 +（选中文时）Fcitx5 拼音输入法 + 基础联网 + WorkBuddy AppImage，默认账号 `user` / 密码 `arch`，其余软件进系统后自行按需安装。

---

## [CFG] 手动安装模式

**可自定义项：**

- 磁盘分区（自动/手动，支持 512M 8G 100G 格式）
- 文件系统（ext4 / btrfs / xfs）
- 用户名/密码/主机名
- 时区/语言
- 桌面环境（Hyprland / GNOME / KDE / XFCE）
- 显卡驱动（自动/NVIDIA/AMD/Intel/不装）
- 声卡/无线/蓝牙/触摸板/打印机/摄像头（自选）
- Wine（自选）
- 笔记本电源管理（自选）
- 额外软件包
- 网络管理器/镜像源

---

## [!!!] 双系统检测机制

向导会扫描：
- EFI 分区中的 Windows/Ubuntu/Debian/Fedora/openSUSE/Manjaro/Arch 引导
- NTFS 分区（Windows）
- 多个 ext 分区（其他 Linux）

**若检测到：**
1. 蜂鸣器响 3 声
2. 显示检测到的系统列表
3. 询问**是否覆盖安装**（选「否」直接取消安装，保留现有系统和数据）
4. 选「是」后还必须输入 "I KNOW"（全大写）才能继续
5. 建议使用手动模式自定义分区，避免破坏其他系统

---

## 注意事项

1. 本向导生成脚本后不直接执行，需用户审查后手动运行
2. 建议在虚拟机中先行测试
3. 安装前请备份重要数据
4. 需要网络连接以下载软件包
5. AUR 软件需要安装 yay
6. Wine 需要启用 multilib 仓库（脚本自动处理）
7. NVIDIA 显卡会额外配置 mkinitcpio hook

---

## 致谢

- Arch Linux (https://archlinux.org/)
- Arch Wiki (https://wiki.archlinux.org/)

---

## 协议

GPL-3.0 License

Made with <3 by PAleimiao
