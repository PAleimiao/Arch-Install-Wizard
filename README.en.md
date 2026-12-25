# [EN] Arch Linux Install Wizard

> [!] Warning: This tool partitions disks and installs a system. Use with care!
>
> Run it inside the Arch Linux Live CD environment.

[简体中文](README.md) | **English**

---

## Features

### No Python, pure Bash + Dialog

The Arch Live CD ships without Python, tkinter or git. This wizard is written in
**Bash + dialog**, so you only need one command to install the dependencies:

```bash
pacman -Sy --noconfirm dialog git
```

The interface offers three pure-ASCII languages — **Pinyin / English / Chinglish** —
so it renders correctly on the Arch ISO without CJK fonts.

### Hardware Detection

Scans CPU, GPU (NVIDIA / AMD / Intel), audio, wired/wireless NIC, Bluetooth,
touchpad, laptop detection and RAM, then recommends the matching driver set.

### System Setup

- Automatic partitioning for UEFI (ESP) and Legacy BIOS + GPT (BIOS Boot partition)
- GRUB bootloader with os-prober for dual-boot setups
- zram, swap, `noatime` fstab, firewalld firewall
- China mirror presets (Tsinghua / USTC / Alibaba / Tencent)
- Multilib enabled for Wine, NVIDIA mkinitcpio hook handled automatically

---

## Quick Start

```bash
# 1. Boot the Arch ISO and connect to the network
# 2. Install dependencies (git is not included in the ISO)
pacman -Sy --noconfirm dialog git

# 3. Clone and run
git clone https://github.com/PAleimiao/Arch-Install-Wizard.git
cd Arch-Install-Wizard
bash arch-install-wizard.sh
```

The wizard **never executes anything directly**: it writes the install script to
`/tmp/arch-install.sh`, so you can review it before running `bash /tmp/arch-install.sh`.

---

## Install Modes

### [AUTO] Fully Automatic

One-click install with sensible defaults:

- Desktop: GNOME (Wayland)
- System language: **English or Simplified Chinese** (you choose)
- Default account: user `user`, password `arch`
- Partitioning: automatic (ESP 512M + swap 8G + root = rest)
- Mirrors: China mirrors
- Drivers: auto-detected GPU / audio / network / Bluetooth / touchpad / printer / camera
- Extras: Wine, zram, firewall, common apps
- Chinese selection also installs Noto CJK fonts and the Fcitx5 Pinyin input method

### [LITE] Minimal

GNOME + **Simplified Chinese or English** (you choose) + Noto CJK + Fcitx5 Pinyin
(on Chinese) + networking + WorkBuddy AppImage. Default account `user` / `arch`.
Install anything else after boot.

### [CFG] Manual

Step-by-step customisation: partitioning (automatic or manual with `512M` / `8G` /
`max` sizes), filesystem (ext4 / btrfs / xfs), username / password / hostname,
timezone, language, desktop (Hyprland / GNOME / KDE / XFCE), drivers, extra packages,
network manager and mirrors.

---

## Dual-Boot Protection

The wizard scans for other operating systems (Windows / other Linux on EFI, NTFS
partitions, extra ext partitions). If detected:

1. The PC speaker beeps three times and the detected systems are listed
2. You must **confirm overwriting** them (choosing *No* cancels the installation and
   keeps your existing system and data)
3. You must type **`I KNOW`** (uppercase) to continue

For dual-boot machines, prefer the `[CFG]` manual mode to keep your other system intact.

---

## Notes

1. The wizard only generates `/tmp/arch-install.sh`; review it before running.
2. Test in a virtual machine first.
3. Back up important data before installing.
4. A network connection is required during installation.
5. AUR packages (if any) require `yay`.
6. After installation the script prints a completion banner, waits 3 seconds and
   reboots — press any key during the countdown to cancel the automatic reboot.

---

## Credits & License

- [Arch Linux](https://archlinux.org/) / [Arch Wiki](https://wiki.archlinux.org/)
- GPL-3.0 License

Made with <3 by PAleimiao

For detailed driver lists and Chinese documentation, see [README.md](README.md).
