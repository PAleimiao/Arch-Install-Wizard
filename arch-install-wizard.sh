#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
# Arch Linux 安装向导 (Bash + Dialog 版)
# 无需 Python，Arch Live CD 直接运行
# 作者: PAleimiao
# 协议: GPL-3.0
# ═══════════════════════════════════════════════════════════════

set -e
declare -A CFG I18N I18N_EN TPL

# ── 国际化 (i18n)：拼音 / 英文 / 中式英语，均为纯 ASCII，适配无中文字体的 Arch ISO ──

load_i18n_zh() {
    I18N["  密码:   arch"]="  Mi Ma:   arch"
    I18N["  桌面:   GNOME Wayland"]="  Zhuo Mian:   GNOME Wayland"
    I18N["  用户名: user"]="  Yong Hu Ming: user"
    I18N["  语言:   英文"]="  Yu Yan:   Ying Wen"
    I18N["- 分区/格式化"]="- Fen Qu/Ge Shi Hua"
    I18N["- 在终端中执行: bash /tmp/arch-install.sh"]="- Zai Zhong Duan Zhong Zhi Xing: bash /tmp/arch-install.sh"
    I18N["- 基础系统安装"]="- Ji Chu Xi Tong An Zhuang"
    I18N["- 常用软件"]="- Chang Yong Ruan Jian"
    I18N["- 建议先查看脚本内容确认无误"]="- Jian Yi Xian Cha Kan Jiao Ben Nei Rong Que Ren Wu Wu"
    I18N["- 建议在虚拟机中先行测试"]="- Jian Yi Zai Xu Ni Ji Zhong Xian Xing Ce Shi"
    I18N["- 本向导会格式化目标磁盘"]="- Ben Xiang Dao Hui Ge Shi Hua Mu Biao Ci Pan"
    I18N["- 桌面环境"]="- Zhuo Mian Huan Jing"
    I18N["- 系统优化"]="- Xi Tong You Hua"
    I18N["- 请确保已备份所有重要数据"]="- Qing Que Bao Yi Bei Fen Suo You Zhong Yao Shu Ju"
    I18N["- 驱动安装"]="- Qu Dong An Zhuang"
    I18N["============"]="============"
    I18N["Arch Linux 图形化安装向导"]="Arch Linux Tu Xing Hua An Zhuang Xiang Dao"
    I18N["Arch Linux 安装向导"]="Arch Linux An Zhuang Xiang Dao"
    I18N["CPU: "]="CPU: "
    I18N["EFI 分区"]="EFI Fen Qu"
    I18N["EFI 分区大小 (如 512M):"]="EFI Fen Qu Da Xiao (Ru 512M):"
    I18N["GNOME - 简洁现代，适合新手"]="GNOME - Jian Jie Xian Dai, Shi He Xin Shou"
    I18N["Home 分区"]="Home Fen Qu"
    I18N["Home 分区大小 (不需要输 none):"]="Home Fen Qu Da Xiao (Bu Xu Yao Shu none):"
    I18N["Hyprland - Wayland 平铺，极客首选"]="Hyprland - Wayland Ping Pu, Ji Ke Shou Xuan"
    I18N["KDE Plasma - 功能丰富，高度定制"]="KDE Plasma - Gong Neng Feng Fu, Gao Du Ding Zhi"
    I18N["Root 分区"]="Root Fen Qu"
    I18N["Root 分区大小 (输 max 表示剩余全部):"]="Root Fen Qu Da Xiao (Shu max Biao Shi Sheng Yu Quan Bu):"
    I18N["Root 密码"]="Root Mi Ma"
    I18N["Swap 分区"]="Swap Fen Qu"
    I18N["Swap 分区大小 (如 8G):"]="Swap Fen Qu Da Xiao (Ru 8G):"
    I18N["Wine"]="Wine"
    I18N["Wine 兼容层 + Lutris"]="Wine Jian Rong Ceng + Lutris"
    I18N["Wine:       自动安装"]="Wine:       Zi Dong An Zhuang"
    I18N["XFCE - 轻量稳定"]="XFCE - Qing Liang Wen Ding"
    I18N["[!!!] 双系统检测警告"]="[!!!] Shuang Xi Tong Jian Ce Jing Gao"
    I18N["[!!!] 警告：检测到双系统！"]="[!!!] Jing Gao: Jian Ce Dao Shuang Xi Tong!"
    I18N["[!] 所有数据将不可恢复！"]="[!] Suo You Shu Ju Jiang Bu Ke Hui Fu!"
    I18N["[!] 格式化确认"]="[!] Ge Shi Hua Que Ren"
    I18N["[!] 环境检测"]="[!] Huan Jing Jian Ce"
    I18N["[!] 缺少依赖"]="[!] Que Shao Yi Lai"
    I18N["[!] 警告：此操作将格式化"]="[!] Jing Gao: Ci Cao Zuo Jiang Ge Shi Hua"
    I18N["[!] 警告：此操作将格式化整个目标磁盘！"]="[!] Jing Gao: Ci Cao Zuo Jiang Ge Shi Hua Zheng Ge Mu Biao Ci Pan!"
    I18N["[!] 警告：此操作将清除磁盘上所有数据！"]="[!] Jing Gao: Ci Cao Zuo Jiang Qing Chu Ci Pan Shang Suo You Shu Ju!"
    I18N["[!] 需要安装 dialog 才能运行本向导"]="[!] Xu Yao An Zhuang dialog Cai Neng Yun Xing Ben Xiang Dao"
    I18N["[AUTO] Arch Linux 安装开始..."]="[AUTO] Arch Linux An Zhuang Kai Shi..."
    I18N["[AUTO] 自动安装 - 一键完成，默认配置"]="[AUTO] Zi Dong An Zhuang - Yi Jian Wan Cheng, Mo Ren Pei Zhi"
    I18N["[AUTO] 自动安装 -> 一键傻瓜式"]="[AUTO] Zi Dong An Zhuang -> Yi Jian Sha Gua Shi"
    I18N["[AUTO] 自动安装确认"]="[AUTO] Zi Dong An Zhuang Que Ren"
    I18N["[BOOT] 安装引导..."]="[BOOT] An Zhuang Yin Dao..."
    I18N["[CFG]  手动安装 -> 逐步自定义"]="[CFG]  Shou Dong An Zhuang -> Zhu Bu Zi Ding Yi"
    I18N["[CFG] 手动安装 - 逐步自定义"]="[CFG] Shou Dong An Zhuang - Zhu Bu Zi Ding Yi"
    I18N["[CFG] 配置系统..."]="[CFG] Pei Zhi Xi Tong..."
    I18N["[DISK] 正在分区"]="[DISK] Zheng Zai Fen Qu"
    I18N["[MIRROR] 配置镜像源..."]="[MIRROR] Pei Zhi Jing Xiang Yuan..."
    I18N["[NET] 设置网络..."]="[NET] She Zhi Wang Luo..."
    I18N["[OK] Arch Linux 安装完成！"]="[OK] Arch Linux An Zhuang Wan Cheng!"
    I18N["[OK] 分区完成"]="[OK] Fen Qu Wan Cheng"
    I18N["[OK] 双系统检测"]="[OK] Shuang Xi Tong Jian Ce"
    I18N["[OK] 向导完成！"]="[OK] Xiang Dao Wan Cheng!"
    I18N["[OK] 脚本已生成"]="[OK] Jiao Ben Yi Sheng Cheng"
    I18N["[PKG] 安装基础系统（可能需要 10-30 分钟）..."]="[PKG] An Zhuang Ji Chu Xi Tong (Ke Neng Xu Yao 10-30 Fen Zhong)..."
    I18N["bash /tmp/arch-install.sh"]="bash /tmp/arch-install.sh"
    I18N["btrfs - 高级功能，支持快照"]="btrfs - Gao Ji Gong Neng, Zhi Chi Kuai Zhao"
    I18N["ext4 - 推荐，稳定可靠"]="ext4 - Tui Jian, Wen Ding Ke Kao"
    I18N["xfs - 大文件性能优秀"]="xfs - Da Wen Jian Xing Neng You Xiu"
    I18N["一键傻瓜式"]="Yi Jian Sha Gua Shi"
    I18N["上海 (中国)"]="Shang Hai (Zhong Guo)"
    I18N["下一步需要输入确认信息。"]="Xia Yi Bu Xu Yao Shu Ru Que Ren Xin Xi."
    I18N["不安装桌面 - 仅基础系统"]="Bu An Zhuang Zhuo Mian - Jin Ji Chu Xi Tong"
    I18N["东京"]="Dong Jing"
    I18N["两次输入的密码不一致！请重新输入。"]="Liang Ci Shu Ru De Mi Ma Bu Yi Zhi! Qing Chong Xin Shu Ru."
    I18N["中国镜像"]="Zhong Guo Jing Xiang"
    I18N["中国镜像 (清华/中科大/阿里)"]="Zhong Guo Jing Xiang (Qing Hua/Zhong Ke Da/A Li)"
    I18N["主机名"]="Zhu Ji Ming"
    I18N["伦敦"]="Lun Dun"
    I18N["位置"]="Wei Zhi"
    I18N["位置: /tmp/arch-install.sh"]="Wei Zhi: /tmp/arch-install.sh"
    I18N["使用"]="Shi Yong"
    I18N["全自动一键安装"]="Quan Zi Dong Yi Jian An Zhuang"
    I18N["内存"]="Nei Cun"
    I18N["再次输入用户密码:"]="Zai Ci Shu Ru Yong Hu Mi Ma:"
    I18N["分区"]="Fen Qu"
    I18N["分区/格式化"]="Fen Qu/Ge Shi Hua"
    I18N["分区方案"]="Fen Qu Fang An"
    I18N["分区方案:   自动 (EFI + Root + Swap)"]="Fen Qu Fang An:   Zi Dong (EFI + Root + Swap)"
    I18N["办公套件 (LibreOffice)"]="Ban Gong Tao Jian (LibreOffice)"
    I18N["即将执行自动安装，以下配置不可更改："]="Ji Jiang Zhi Xing Zi Dong An Zhuang, Yi Xia Pei Zhi Bu Ke Geng Gai:"
    I18N["即将格式化磁盘"]="Ji Jiang Ge Shi Hua Ci Pan"
    I18N["可能为"]="Ke Neng Wei"
    I18N["台北"]="Tai Bei"
    I18N["向导将根据检测结果推荐驱动方案。"]="Xiang Dao Jiang Gen Ju Jian Ce Jie Guo Tui Jian Qu Dong Fang An."
    I18N["否"]="Fou"
    I18N["图形化安装向导"]="Tu Xing Hua An Zhuang Xiang Dao"
    I18N["在终端中执行"]="Zai Zhong Duan Zhong Zhi Xing"
    I18N["在终端中执行: bash /tmp/arch-install.sh"]="Zai Zhong Duan Zhong Zhi Xing: bash /tmp/arch-install.sh"
    I18N["基础系统安装"]="Ji Chu Xi Tong An Zhuang"
    I18N["声卡"]="Sheng Ka"
    I18N["声卡驱动"]="Sheng Ka Qu Dong"
    I18N["声卡驱动 (ALSA/PipeWire)"]="Sheng Ka Qu Dong (ALSA/PipeWire)"
    I18N["声卡驱动:   ALSA + PipeWire"]="Sheng Ka Qu Dong:   ALSA + PipeWire"
    I18N["多媒体 (VLC/MPV)"]="Duo Mei Ti (VLC/MPV)"
    I18N["安全提示"]="An Quan Ti Shi"
    I18N["安全提示："]="An Quan Ti Shi:"
    I18N["安装已取消。"]="An Zhuang Yi Qu Xiao."
    I18N["安装模式"]="An Zhuang Mo Shi"
    I18N["安装模式:   全自动一键安装"]="An Zhuang Mo Shi:   Quan Zi Dong Yi Jian An Zhuang"
    I18N["安装确认"]="An Zhuang Que Ren"
    I18N["安装脚本位置: /tmp/arch-install.sh"]="An Zhuang Jiao Ben Wei Zhi: /tmp/arch-install.sh"
    I18N["安装配置摘要"]="An Zhuang Pei Zhi Zhai Yao"
    I18N["官方镜像"]="Guan Fang Jing Xiang"
    I18N["密码不能为空！"]="Mi Ma Bu Neng Wei Kong!"
    I18N["已取消"]="Yi Qu Xiao"
    I18N["已检测"]="Yi Jian Ce"
    I18N["常用软件"]="Chang Yong Ruan Jian"
    I18N["建议先查看脚本内容确认无误"]="Jian Yi Xian Cha Kan Jiao Ben Nei Rong Que Ren Wu Wu"
    I18N["建议在虚拟机中先行测试"]="Jian Yi Zai Xu Ni Ji Zhong Xian Xing Ce Shi"
    I18N["当前仅为演示/测试模式，是否继续？"]="Dang Qian Jin Wei Yan Shi/Ce Shi Mo Shi, Shi Fou Ji Xu?"
    I18N["或先查看脚本内容确认无误后再执行。"]="Huo Xian Cha Kan Jiao Ben Nei Rong Que Ren Wu Wu Hou Zai Zhi Xing."
    I18N["手动分区"]="Shou Dong Fen Qu"
    I18N["手动分区 - 使用 cfdisk 自行划分"]="Shou Dong Fen Qu - Shi Yong cfdisk Zi Xing Hua Fen"
    I18N["手动安装脚本已生成！"]="Shou Dong An Zhuang Jiao Ben Yi Sheng Cheng!"
    I18N["手动模式配置:"]="Shou Dong Mo Shi Pei Zhi:"
    I18N["打印机驱动 (CUPS)"]="Da Yin Ji Qu Dong (CUPS)"
    I18N["执行命令: bash /tmp/arch-install.sh"]="Zhi Xing Ming Ling: bash /tmp/arch-install.sh"
    I18N["摄像头驱动 (V4L)"]="She Xiang Tou Qu Dong (V4L)"
    I18N["支持两种安装模式"]="Zhi Chi Liang Zhong An Zhuang Mo Shi"
    I18N["支持两种安装模式："]="Zhi Chi Liang Zhong An Zhuang Mo Shi:"
    I18N["文件系统"]="Wen Jian Xi Tong"
    I18N["无线"]="Wu Xian"
    I18N["无线网卡驱动"]="Wu Xian Wang Ka Qu Dong"
    I18N["日文"]="Ri Wen"
    I18N["时区"]="Shi Qu"
    I18N["是"]="Shi"
    I18N["是否确认继续？"]="Shi Fou Que Ren Ji Xu?"
    I18N["是否自动安装？ (pacman -S dialog)"]="Shi Fou Zi Dong An Zhuang? (pacman -S dialog)"
    I18N["显卡"]="Xian Ka"
    I18N["显卡驱动"]="Xian Ka Qu Dong"
    I18N["显卡驱动:   自动检测安装"]="Xian Ka Qu Dong:   Zi Dong Jian Ce An Zhuang"
    I18N["有线"]="You Xian"
    I18N["未找到 dialog 工具。"]="Wei Zhao Dao dialog Gong Ju."
    I18N["未检测"]="Wei Jian Ce"
    I18N["未检测到"]="Wei Jian Ce Dao"
    I18N["未检测到 Arch Live CD 环境。"]="Wei Jian Ce Dao Arch Live CD Huan Jing."
    I18N["未检测到双系统，可以继续安装。"]="Wei Jian Ce Dao Shuang Xi Tong, Ke Yi Ji Xu An Zhuang."
    I18N["未检测到磁盘！"]="Wei Jian Ce Dao Ci Pan!"
    I18N["本向导会格式化目标磁盘"]="Ben Xiang Dao Hui Ge Shi Hua Mu Biao Ci Pan"
    I18N["本向导应在 Arch ISO 启动后的 Live 环境中运行。"]="Ben Xiang Dao Ying Zai Arch ISO Qi Dong Hou De Live Huan Jing Zhong Yun Xing."
    I18N["根据硬件检测，选择要安装的驱动:"]="Gen Ju Ying Jian Jian Ce, Xuan Ze Yao An Zhuang De Qu Dong:"
    I18N["桌面环境"]="Zhuo Mian Huan Jing"
    I18N["桌面环境:   GNOME Wayland"]="Zhuo Mian Huan Jing:   GNOME Wayland"
    I18N["检测到"]="Jian Ce Dao"
    I18N["欢迎"]="Huan Ying"
    I18N["欢迎使用 Arch Linux 安装向导！"]="Huan Ying Shi Yong Arch Linux An Zhuang Xiang Dao!"
    I18N["浏览器 (Firefox)"]="Liu Lan Qi (Firefox)"
    I18N["游戏工具 (Steam/Lutris)"]="You Xi Gong Ju (Steam/Lutris)"
    I18N["用户名"]="Yong Hu Ming"
    I18N["用户密码"]="Yong Hu Mi Ma"
    I18N["目标磁盘"]="Mu Biao Ci Pan"
    I18N["硬件检测"]="Ying Jian Jian Ce"
    I18N["硬件检测报告"]="Ying Jian Jian Ce Bao Gao"
    I18N["确认"]="Que Ren"
    I18N["确认失败！必须输入 I KNOW（全大写）才能继续。"]="Que Ren Shi Bai! Bi Xu Shu Ru I KNOW (Quan Da Xie) Cai Neng Ji Xu."
    I18N["确认密码"]="Que Ren Mi Ma"
    I18N["笔记本"]="Bi Ji Ben"
    I18N["笔记本电源管理 (TLP)"]="Bi Ji Ben Dian Yuan Guan Li (TLP)"
    I18N["简体中文"]="Jian Ti Zhong Wen"
    I18N["系统优化"]="Xi Tong You Hua"
    I18N["系统优化:   zram + swap + fstab + 防火墙"]="Xi Tong You Hua:   zram + swap + fstab + Fang Huo Qiang"
    I18N["系统引导"]="Xi Tong Yin Dao"
    I18N["系统语言"]="Xi Tong Yu Yan"
    I18N["系统语言:   英文 (en_US.UTF-8)"]="Xi Tong Yu Yan:   Ying Wen (en_US.UTF-8)"
    I18N["繁体中文"]="Fan Ti Zhong Wen"
    I18N["纽约"]="Niu Yue"
    I18N["继续安装可能导致其他系统无法启动！"]="Ji Xu An Zhuang Ke Neng Dao Zhi Qi Ta Xi Tong Wu Fa Qi Dong!"
    I18N["编辑器 (Vim/Nano)"]="Bian Ji Qi (Vim/Nano)"
    I18N["网卡驱动"]="Wang Ka Qu Dong"
    I18N["网卡驱动:   有线 + 无线"]="Wang Ka Qu Dong:   You Xian + Wu Xian"
    I18N["脚本包含"]="Jiao Ben Bao Han"
    I18N["脚本包含："]="Jiao Ben Bao Han:"
    I18N["自动"]="Zi Dong"
    I18N["自动分区 - EFI(512M) + Swap(8G) + Root(剩余)"]="Zi Dong Fen Qu - EFI(512M) + Swap(8G) + Root(Sheng Yu)"
    I18N["自动安装"]="Zi Dong An Zhuang"
    I18N["自动安装脚本已生成！"]="Zi Dong An Zhuang Jiao Ben Yi Sheng Cheng!"
    I18N["自动检测"]="Zi Dong Jian Ce"
    I18N["自动检测安装"]="Zi Dong Jian Ce An Zhuang"
    I18N["自动模式配置:"]="Zi Dong Mo Shi Pei Zhi:"
    I18N["英文"]="Ying Wen"
    I18N["蓝牙"]="Lan Ya"
    I18N["蓝牙驱动"]="Lan Ya Qu Dong"
    I18N["蓝牙驱动:   自动检测"]="Lan Ya Qu Dong:   Zi Dong Jian Ce"
    I18N["触摸板"]="Chu Mo Ban"
    I18N["触摸板驱动"]="Chu Mo Ban Qu Dong"
    I18N["设置 Root 密码 (留空则与用户密码相同):"]="She Zhi Root Mi Ma (Liu Kong Ze Yu Yong Hu Mi Ma Xiang Tong):"
    I18N["设置主机名:"]="She Zhi Zhu Ji Ming:"
    I18N["设置用户名:"]="She Zhi Yong Hu Ming:"
    I18N["设置用户密码:"]="She Zhi Yong Hu Mi Ma:"
    I18N["语言"]="Yu Yan"
    I18N["请务必确认你知道自己在做什么！"]="Qing Wu Bi Que Ren Ni Zhi Dao Zi Ji Zai Zuo Shi Me!"
    I18N["请在终端中执行"]="Qing Zai Zhong Duan Zhong Zhi Xing"
    I18N["请在终端中执行:"]="Qing Zai Zhong Duan Zhong Zhi Xing:"
    I18N["请执行 reboot 重启"]="Qing Zhi Xing reboot Chong Qi"
    I18N["请确保已备份所有重要数据"]="Qing Que Bao Yi Bei Fen Suo You Zhong Yao Shu Ju"
    I18N["请输入 I KNOW 以确认继续:"]="Qing Shu Ru I KNOW Yi Que Ren Ji Xu:"
    I18N["请选择安装模式:"]="Qing Xuan Ze An Zhuang Mo Shi:"
    I18N["请选择要安装 Arch 的目标磁盘:"]="Qing Xuan Ze Yao An Zhuang Arch De Mu Biao Ci Pan:"
    I18N["选择 Root 分区文件系统:"]="Xuan Ze Root Fen Qu Wen Jian Xi Tong:"
    I18N["选择分区方式:"]="Xuan Ze Fen Qu Fang Shi:"
    I18N["选择安装模式"]="Xuan Ze An Zhuang Mo Shi"
    I18N["选择时区:"]="Xuan Ze Shi Qu:"
    I18N["选择桌面环境:"]="Xuan Ze Zhuo Mian Huan Jing:"
    I18N["选择磁盘"]="Xuan Ze Ci Pan"
    I18N["选择系统语言:"]="Xuan Ze Xi Tong Yu Yan:"
    I18N["选择要安装的额外软件:"]="Xuan Ze Yao An Zhuang De E Wai Ruan Jian:"
    I18N["选择软件源:"]="Xuan Ze Ruan Jian Yuan:"
    I18N["逐步自定义"]="Zhu Bu Zi Ding Yi"
    I18N["重要提示"]="Zhong Yao Ti Shi"
    I18N["重要提示："]="Zhong Yao Ti Shi:"
    I18N["错误"]="Cuo Wu"
    I18N["镜像源"]="Jing Xiang Yuan"
    I18N["镜像源:     中国镜像"]="Jing Xiang Yuan:     Zhong Guo Jing Xiang"
    I18N["防火墙"]="Fang Huo Qiang"
    I18N["韩文"]="Han Wen"
    I18N["额外软件"]="E Wai Ruan Jian"
    I18N["香港"]="Xiang Gang"
    I18N["驱动安装"]="Qu Dong An Zhuang"
    I18N["驱动选择"]="Qu Dong Xuan Ze"
    I18N["默认密码"]="Mo Ren Mi Ma"
    I18N["默认密码:   arch (用户名: user)"]="Mo Ren Mi Ma:   arch (Yong Hu Ming: user)"
    TPL["cpu_model"]="CPU: %s (%s He)"
    TPL["disk_part"]="[DISK] Zheng Zai Fen Qu %s..."
    TPL["dual_boot"]="%sJian Ce Dao %s Xi Tong Yin Dao\n"
    TPL["dual_ntfs"]="%sJian Ce Dao NTFS Fen Qu (Ke Neng Wei Windows)\n"
    TPL["err_line"]="[!] An Zhuang Zhong Duan Yu Di %s Hang"
    TPL["format_warn"]="[!] Jing Gao: Ci Cao Zuo Jiang Ge Shi Hua %s!"
    TPL["gpu_driver"]="Xian Ka Qu Dong (%s)"
    TPL["manual_part"]="# Shou Dong Fen Qu - Qing Shi Yong cfdisk %s Fen Qu Hou, Shou Dong Ge Shi Hua He Gua Zai"
    TPL["wifi_count"]="Yi Jian Ce (%s ge She Bei)"
    I18N["自定义分区大小"]="Zi Ding Yi Fen Qu Da Xiao - An Tian Xie De Rong Liang Zi Dong Fen Qu"
    I18N["请先执行"]="Qing Xian Zhi Xing"
    I18N["然后按如下挂载点挂载后再运行生成的安装脚本"]="Ran Hou An Ru Xia Gua Zai Dian Gua Zai Hou Zai Yun Xing Sheng Cheng De An Zhuang Jiao Ben"
    I18N["未检测到 Arch Live CD 环境。"]="Wei Jian Ce Dao Arch Live CD Huan Jing."
    I18N["本向导应在 Arch ISO 启动后的 Live 环境中运行。"]="Ben Xiang Dao Ying Zai Arch ISO Qi Dong Hou De Live Huan Jing Zhong Yun Xing."
    I18N["当前仅为演示/测试模式，是否继续？"]="Dang Qian Jin Wei Yan Shi/Ce Shi Mo Shi, Shi Fou Ji Xu?"
    I18N["中国香港 (Hong Kong, China)"]="Zhong Guo Xiang Gang (Hong Kong, China)"
    I18N["中国台北 (Taipei, China)"]="Zhong Guo Tai Bei (Taipei, China)"
    I18N["主机名不合法：仅允许字母、数字、点、横线和下划线，且不能以符号开头。"]="Zhu Ji Ming Bu He Fa: Jin Yun Xu Zi Mu, Shu Zi, Dian, Heng Xian He Xia Hua Xian."
    I18N["用户名不合法：需以小写字母或下划线开头，仅允许小写字母、数字、下划线和横线。"]="Yong Hu Ming Bu He Fa: Xu Yi Xiao Xie Zi Mu Huo Xia Hua Xian Kai Tou."
    I18N["支持三种安装模式"]="Zhi Chi San Zhong An Zhuang Mo Shi"
    I18N["[LITE] 精简安装 -> GNOME + 中文 + 输入法 + 上网 + WorkBuddy"]="[LITE] Jing Jian An Zhuang -> GNOME + Zhong Wen + Shu Ru Fa + Shang Wang + WorkBuddy"
    I18N["[LITE] 精简安装 - GNOME + 中文 + 输入法 + 上网 + WorkBuddy"]="[LITE] Jing Jian An Zhuang - GNOME + Zhong Wen + Shu Ru Fa + Shang Wang + WorkBuddy"
    I18N["[LITE] 精简安装确认"]="[LITE] Jing Jian An Zhuang Que Ren"
    I18N["即将执行精简安装，以下配置不可更改："]="Ji Jiang Zhi Xing Jing Jian An Zhuang, Yi Xia Pei Zhi Bu Ke Geng Gai:"
    I18N["精简安装"]="Jing Jian An Zhuang"
    I18N["中文字体"]="Zhong Wen Zi Ti"
    I18N["输入法"]="Shu Ru Fa"
    I18N["中文拼音"]="Zhong Wen Pin Yin"
    I18N["浏览器"]="Liu Lan Qi"
    I18N["中文语言包"]="Zhong Wen Yu Yan Bao"
    I18N["办公助手"]="Ban Gong Zhu Shou"
    I18N["其余软件"]="Qi Yu Ruan Jian"
    I18N["进系统后自行按需安装"]="Jin Xi Tong Hou Zi Xing An Xu An Zhuang"
    I18N["精简模式配置:"]="Jing Jian Mo Shi Pei Zhi:"
    I18N["  语言:   简体中文 + Fcitx5"]="  Yu Yan:   Jian Ti Zhong Wen + Fcitx5"
    I18N["精简安装脚本已生成！"]="Jing Jian An Zhuang Jiao Ben Yi Sheng Cheng!"    I18N["覆盖安装确认"]="Fu Gai An Zhuang Que Ren"
    I18N["检测到其他系统，是否覆盖安装？"]="Jian Ce Dao Qi Ta Xi Tong, Shi Fou Fu Gai An Zhuang?"
    I18N["选择 [否] 将取消安装，保留现有系统和数据。"]="Xuan [No] jiang qu xiao an zhuang, bao liu xian you xi tong he shu ju."

}

load_i18n_en() {
    I18N["  密码:   arch"]="  Password:   arch"
    I18N["  桌面:   GNOME Wayland"]="  Desktop:   GNOME Wayland"
    I18N["  用户名: user"]="  Username: user"
    I18N["  语言:   英文"]="  Language:   English"
    I18N["- 分区/格式化"]="- Partition/Format"
    I18N["- 在终端中执行: bash /tmp/arch-install.sh"]="- Execute in terminal: bash /tmp/arch-install.sh"
    I18N["- 基础系统安装"]="- Base system install"
    I18N["- 常用软件"]="- Common software"
    I18N["- 建议先查看脚本内容确认无误"]="- Recommended to review script content first"
    I18N["- 建议在虚拟机中先行测试"]="- Recommended to test in VM first"
    I18N["- 本向导会格式化目标磁盘"]="- This wizard will format the target disk"
    I18N["- 桌面环境"]="- Desktop environment"
    I18N["- 系统优化"]="- System optimization"
    I18N["- 请确保已备份所有重要数据"]="- Please ensure all important data is backed up"
    I18N["- 驱动安装"]="- Driver install"
    I18N["============"]="============"
    I18N["Arch Linux 图形化安装向导"]="Arch Linux Graphical Installation Wizard"
    I18N["Arch Linux 安装向导"]="Arch Linux Installation Wizard"
    I18N["CPU: "]="CPU: "
    I18N["EFI 分区"]="EFI Partition"
    I18N["EFI 分区大小 (如 512M):"]="EFI partition size (e.g. 512M):"
    I18N["GNOME - 简洁现代，适合新手"]="GNOME - Clean and modern, beginner friendly"
    I18N["Home 分区"]="Home Partition"
    I18N["Home 分区大小 (不需要输 none):"]="Home partition size (type none if not needed):"
    I18N["Hyprland - Wayland 平铺，极客首选"]="Hyprland - Wayland tiling, geek's choice"
    I18N["KDE Plasma - 功能丰富，高度定制"]="KDE Plasma - Feature rich, highly customizable"
    I18N["Root 分区"]="Root Partition"
    I18N["Root 分区大小 (输 max 表示剩余全部):"]="Root partition size (type max for all remaining):"
    I18N["Root 密码"]="Root Password"
    I18N["Swap 分区"]="Swap Partition"
    I18N["Swap 分区大小 (如 8G):"]="Swap partition size (e.g. 8G):"
    I18N["Wine"]="Wine"
    I18N["Wine 兼容层 + Lutris"]="Wine Compatibility Layer + Lutris"
    I18N["Wine:       自动安装"]="Wine:       Auto install"
    I18N["XFCE - 轻量稳定"]="XFCE - Lightweight and stable"
    I18N["[!!!] 双系统检测警告"]="[!!!] Dual Boot Detection Warning"
    I18N["[!!!] 警告：检测到双系统！"]="[!!!] Warning: Dual boot detected!"
    I18N["[!] 所有数据将不可恢复！"]="[!] All data will be unrecoverable!"
    I18N["[!] 格式化确认"]="[!] Format Confirmation"
    I18N["[!] 环境检测"]="[!] Environment Check"
    I18N["[!] 缺少依赖"]="[!] Missing Dependencies"
    I18N["[!] 警告：此操作将格式化"]="[!] Warning: This will format"
    I18N["[!] 警告：此操作将格式化整个目标磁盘！"]="[!] Warning: This will format the entire target disk!"
    I18N["[!] 警告：此操作将清除磁盘上所有数据！"]="[!] Warning: This will erase all data on the disk!"
    I18N["[!] 需要安装 dialog 才能运行本向导"]="[!] dialog is required to run this wizard"
    I18N["[AUTO] Arch Linux 安装开始..."]="[AUTO] Arch Linux installation starting..."
    I18N["[AUTO] 自动安装 - 一键完成，默认配置"]="[AUTO] Automatic Install - One-click, default config"
    I18N["[AUTO] 自动安装 -> 一键傻瓜式"]="[AUTO] Automatic Install -> One-click easy"
    I18N["[AUTO] 自动安装确认"]="[AUTO] Automatic Installation Confirmation"
    I18N["[BOOT] 安装引导..."]="[BOOT] Installing bootloader..."
    I18N["[CFG]  手动安装 -> 逐步自定义"]="[CFG]  Manual Install -> Step by step custom"
    I18N["[CFG] 手动安装 - 逐步自定义"]="[CFG] Manual Install - Step by step custom"
    I18N["[CFG] 配置系统..."]="[CFG] Configuring system..."
    I18N["[DISK] 正在分区"]="[DISK] Partitioning"
    I18N["[MIRROR] 配置镜像源..."]="[MIRROR] Configuring mirror source..."
    I18N["[NET] 设置网络..."]="[NET] Setting up network..."
    I18N["[OK] Arch Linux 安装完成！"]="[OK] Arch Linux installation complete!"
    I18N["[OK] 分区完成"]="[OK] Partitioning complete"
    I18N["[OK] 双系统检测"]="[OK] Dual Boot Check"
    I18N["[OK] 向导完成！"]="[OK] Wizard complete!"
    I18N["[OK] 脚本已生成"]="[OK] Script generated"
    I18N["[PKG] 安装基础系统（可能需要 10-30 分钟）..."]="[PKG] Installing base system (may take 10-30 minutes)..."
    I18N["bash /tmp/arch-install.sh"]="bash /tmp/arch-install.sh"
    I18N["btrfs - 高级功能，支持快照"]="btrfs - Advanced features, supports snapshots"
    I18N["ext4 - 推荐，稳定可靠"]="ext4 - Recommended, stable and reliable"
    I18N["xfs - 大文件性能优秀"]="xfs - Excellent large file performance"
    I18N["一键傻瓜式"]="One-click Easy"
    I18N["上海 (中国)"]="Shanghai (China)"
    I18N["下一步需要输入确认信息。"]="Next step requires confirmation input."
    I18N["不安装桌面 - 仅基础系统"]="No desktop - Base system only"
    I18N["东京"]="Tokyo"
    I18N["两次输入的密码不一致！请重新输入。"]="Passwords do not match! Please re-enter."
    I18N["中国镜像"]="China Mirror"
    I18N["中国镜像 (清华/中科大/阿里)"]="China Mirror (Tsinghua/USTC/Alibaba)"
    I18N["主机名"]="Hostname"
    I18N["伦敦"]="London"
    I18N["位置"]="Location"
    I18N["位置: /tmp/arch-install.sh"]="Location: /tmp/arch-install.sh"
    I18N["使用"]="Use"
    I18N["全自动一键安装"]="Fully Automatic One-click"
    I18N["内存"]="Memory"
    I18N["再次输入用户密码:"]="Re-enter user password:"
    I18N["分区"]="Partition"
    I18N["分区/格式化"]="Partition/Format"
    I18N["分区方案"]="Partition Scheme"
    I18N["分区方案:   自动 (EFI + Root + Swap)"]="Partition scheme:   Auto (EFI + Root + Swap)"
    I18N["办公套件 (LibreOffice)"]="Office Suite (LibreOffice)"
    I18N["即将执行自动安装，以下配置不可更改："]="About to execute automatic install, following config cannot be changed:"
    I18N["即将格式化磁盘"]="About to Format Disk"
    I18N["可能为"]="Possibly"
    I18N["台北"]="Taipei"
    I18N["向导将根据检测结果推荐驱动方案。"]="Wizard will recommend drivers based on detection results."
    I18N["否"]="No"
    I18N["图形化安装向导"]="Graphical Installation Wizard"
    I18N["在终端中执行"]="Execute in Terminal"
    I18N["在终端中执行: bash /tmp/arch-install.sh"]="Execute in terminal: bash /tmp/arch-install.sh"
    I18N["基础系统安装"]="Base system install"
    I18N["声卡"]="Audio"
    I18N["声卡驱动"]="Audio Driver"
    I18N["声卡驱动 (ALSA/PipeWire)"]="Audio Driver (ALSA/PipeWire)"
    I18N["声卡驱动:   ALSA + PipeWire"]="Audio driver:   ALSA + PipeWire"
    I18N["多媒体 (VLC/MPV)"]="Media (VLC/MPV)"
    I18N["安全提示"]="Safety Notes"
    I18N["安全提示："]="Safety Notes:"
    I18N["安装已取消。"]="Installation cancelled."
    I18N["安装模式"]="Install Mode"
    I18N["安装模式:   全自动一键安装"]="Install mode:   Fully automatic one-click"
    I18N["安装确认"]="Installation Confirmation"
    I18N["安装脚本位置: /tmp/arch-install.sh"]="Installation script location: /tmp/arch-install.sh"
    I18N["安装配置摘要"]="Installation Config Summary"
    I18N["官方镜像"]="Official Mirror"
    I18N["密码不能为空！"]="Password cannot be empty!"
    I18N["已取消"]="Cancelled"
    I18N["已检测"]="Detected"
    I18N["常用软件"]="Common software"
    I18N["建议先查看脚本内容确认无误"]="Recommended to review script content first"
    I18N["建议在虚拟机中先行测试"]="Recommended to test in VM first"
    I18N["当前仅为演示/测试模式，是否继续？"]="Currently in demo/test mode, continue?"
    I18N["或先查看脚本内容确认无误后再执行。"]="Or review script content first before executing."
    I18N["手动分区"]="Manual Partition"
    I18N["手动分区 - 使用 cfdisk 自行划分"]="Manual partition - Use cfdisk to partition manually"
    I18N["手动安装脚本已生成！"]="Manual install script generated!"
    I18N["手动模式配置:"]="Manual mode config:"
    I18N["打印机驱动 (CUPS)"]="Printer Driver (CUPS)"
    I18N["执行命令: bash /tmp/arch-install.sh"]="Execute command: bash /tmp/arch-install.sh"
    I18N["摄像头驱动 (V4L)"]="Camera Driver (V4L)"
    I18N["支持两种安装模式"]="Supports two installation modes"
    I18N["支持两种安装模式："]="Supports two installation modes:"
    I18N["文件系统"]="Filesystem"
    I18N["无线"]="Wireless"
    I18N["无线网卡驱动"]="Wireless Driver"
    I18N["日文"]="Japanese"
    I18N["时区"]="Timezone"
    I18N["是"]="Yes"
    I18N["是否确认继续？"]="Confirm to continue?"
    I18N["是否自动安装？ (pacman -S dialog)"]="Auto install? (pacman -S dialog)"
    I18N["显卡"]="GPU"
    I18N["显卡驱动"]="GPU Driver"
    I18N["显卡驱动:   自动检测安装"]="GPU driver:   Auto detect and install"
    I18N["有线"]="Wired"
    I18N["未找到 dialog 工具。"]="dialog tool not found."
    I18N["未检测"]="Not detected"
    I18N["未检测到"]="Not detected"
    I18N["未检测到 Arch Live CD 环境。"]="Arch Live CD environment not detected."
    I18N["未检测到双系统，可以继续安装。"]="No dual boot detected, can continue installation."
    I18N["未检测到磁盘！"]="No disk detected!"
    I18N["本向导会格式化目标磁盘"]="This wizard will format the target disk"
    I18N["本向导应在 Arch ISO 启动后的 Live 环境中运行。"]="This wizard should run in Arch ISO Live environment."
    I18N["根据硬件检测，选择要安装的驱动:"]="Based on hardware detection, select drivers to install:"
    I18N["桌面环境"]="Desktop Environment"
    I18N["桌面环境:   GNOME Wayland"]="Desktop:   GNOME Wayland"
    I18N["检测到"]="Detected"
    I18N["欢迎"]="Welcome"
    I18N["欢迎使用 Arch Linux 安装向导！"]="Welcome to Arch Linux Installation Wizard!"
    I18N["浏览器 (Firefox)"]="Browser (Firefox)"
    I18N["游戏工具 (Steam/Lutris)"]="Gaming Tools (Steam/Lutris)"
    I18N["用户名"]="Username"
    I18N["用户密码"]="User Password"
    I18N["目标磁盘"]="Target Disk"
    I18N["硬件检测"]="Hardware Detection"
    I18N["硬件检测报告"]="Hardware Detection Report"
    I18N["确认"]="Confirm"
    I18N["确认失败！必须输入 I KNOW（全大写）才能继续。"]="Confirm failed! Must type I KNOW (ALL CAPS) to continue."
    I18N["确认密码"]="Confirm Password"
    I18N["笔记本"]="Laptop"
    I18N["笔记本电源管理 (TLP)"]="Laptop Power Management (TLP)"
    I18N["简体中文"]="Simplified Chinese"
    I18N["系统优化"]="System Optimization"
    I18N["系统优化:   zram + swap + fstab + 防火墙"]="System optimize:   zram + swap + fstab + Firewall"
    I18N["系统引导"]="System Boot"
    I18N["系统语言"]="System Language"
    I18N["系统语言:   英文 (en_US.UTF-8)"]="System language:   English (en_US.UTF-8)"
    I18N["繁体中文"]="Traditional Chinese"
    I18N["纽约"]="New York"
    I18N["继续安装可能导致其他系统无法启动！"]="Continuing may cause other systems to fail booting!"
    I18N["编辑器 (Vim/Nano)"]="Editor (Vim/Nano)"
    I18N["网卡驱动"]="Network Driver"
    I18N["网卡驱动:   有线 + 无线"]="Network driver:   Wired + Wireless"
    I18N["脚本包含"]="Script includes"
    I18N["脚本包含："]="Script includes:"
    I18N["自动"]="Auto"
    I18N["自动分区 - EFI(512M) + Swap(8G) + Root(剩余)"]="Auto partition - EFI(512M) + Swap(8G) + Root(remaining)"
    I18N["自动安装"]="Auto Install"
    I18N["自动安装脚本已生成！"]="Auto install script generated!"
    I18N["自动检测"]="Auto Detect"
    I18N["自动检测安装"]="Auto Detect and Install"
    I18N["自动模式配置:"]="Auto mode config:"
    I18N["英文"]="English"
    I18N["蓝牙"]="Bluetooth"
    I18N["蓝牙驱动"]="Bluetooth Driver"
    I18N["蓝牙驱动:   自动检测"]="Bluetooth driver:   Auto detect"
    I18N["触摸板"]="Touchpad"
    I18N["触摸板驱动"]="Touchpad Driver"
    I18N["设置 Root 密码 (留空则与用户密码相同):"]="Set Root password (leave empty to use user password):"
    I18N["设置主机名:"]="Set hostname:"
    I18N["设置用户名:"]="Set username:"
    I18N["设置用户密码:"]="Set user password:"
    I18N["语言"]="Language"
    I18N["请务必确认你知道自己在做什么！"]="Please make sure you know what you are doing!"
    I18N["请在终端中执行"]="Please Execute in Terminal"
    I18N["请在终端中执行:"]="Please execute in terminal:"
    I18N["请执行 reboot 重启"]="Please run reboot to restart"
    I18N["请确保已备份所有重要数据"]="Please ensure all important data is backed up"
    I18N["请输入 I KNOW 以确认继续:"]="Please type I KNOW to confirm continue:"
    I18N["请选择安装模式:"]="Please select installation mode:"
    I18N["请选择要安装 Arch 的目标磁盘:"]="Please select target disk for Arch installation:"
    I18N["选择 Root 分区文件系统:"]="Select Root partition filesystem:"
    I18N["选择分区方式:"]="Select partition method:"
    I18N["选择安装模式"]="Select Installation Mode"
    I18N["选择时区:"]="Select timezone:"
    I18N["选择桌面环境:"]="Select desktop environment:"
    I18N["选择磁盘"]="Select Disk"
    I18N["选择系统语言:"]="Select system language:"
    I18N["选择要安装的额外软件:"]="Select extra software to install:"
    I18N["选择软件源:"]="Select software source:"
    I18N["逐步自定义"]="Step by Step Custom"
    I18N["重要提示"]="Important Notes"
    I18N["重要提示："]="Important Notes:"
    I18N["错误"]="Error"
    I18N["镜像源"]="Mirror Source"
    I18N["镜像源:     中国镜像"]="Mirror:     China Mirror"
    I18N["防火墙"]="Firewall"
    I18N["韩文"]="Korean"
    I18N["额外软件"]="Extra Software"
    I18N["香港"]="Hong Kong"
    I18N["驱动安装"]="Driver install"
    I18N["驱动选择"]="Driver Selection"
    I18N["默认密码"]="Default Password"
    I18N["默认密码:   arch (用户名: user)"]="Default password:   arch (Username: user)"
    TPL["cpu_model"]="CPU: %s (%s cores)"
    TPL["disk_part"]="[DISK] Partitioning %s..."
    TPL["dual_boot"]="%sDetected %s system boot\n"
    TPL["dual_ntfs"]="%sDetected NTFS partition (possibly Windows)\n"
    TPL["err_line"]="[!] Installation interrupted at line %s"
    TPL["format_warn"]="[!] Warning: This will format %s!"
    TPL["gpu_driver"]="GPU driver (%s)"
    TPL["manual_part"]="# Manual partition - use cfdisk %s, then format and mount manually"
    TPL["wifi_count"]="Detected (%s devices)"
    I18N["自定义分区大小"]="Custom Partition Sizes - Auto Partition by Entered Sizes"
    I18N["请先执行"]="Please run"
    I18N["然后按如下挂载点挂载后再运行生成的安装脚本"]="Then mount at the following mount points before running the generated script"
    I18N["未检测到 Arch Live CD 环境。"]="Arch Live CD environment not detected."
    I18N["本向导应在 Arch ISO 启动后的 Live 环境中运行。"]="This wizard should run in the Live environment booted from Arch ISO."
    I18N["当前仅为演示/测试模式，是否继续？"]="Currently in demo/test mode. Continue?"
    I18N["中国香港 (Hong Kong, China)"]="Hong Kong, China"
    I18N["中国台北 (Taipei, China)"]="Taipei, China"
    I18N["主机名不合法：仅允许字母、数字、点、横线和下划线，且不能以符号开头。"]="Invalid hostname: use letters, digits, dot, dash, underscore only; must start with alphanumeric."
    I18N["用户名不合法：需以小写字母或下划线开头，仅允许小写字母、数字、下划线和横线。"]="Invalid username: must start with lowercase letter or underscore; only lowercase letters, digits, _ and - allowed."
    I18N["支持三种安装模式"]="Supports three installation modes"
    I18N["[LITE] 精简安装 -> GNOME + 中文 + 输入法 + 上网 + WorkBuddy"]="[LITE] Minimal Install -> GNOME + Chinese + IME + Network + WorkBuddy"
    I18N["[LITE] 精简安装 - GNOME + 中文 + 输入法 + 上网 + WorkBuddy"]="[LITE] Minimal Install - GNOME + Chinese + IME + Network + WorkBuddy"
    I18N["[LITE] 精简安装确认"]="[LITE] Minimal Install Confirmation"
    I18N["即将执行精简安装，以下配置不可更改："]="About to run minimal install, following config cannot be changed:"
    I18N["精简安装"]="Minimal Install"
    I18N["中文字体"]="Chinese Fonts"
    I18N["输入法"]="Input Method"
    I18N["中文拼音"]="Chinese Pinyin"
    I18N["浏览器"]="Web Browser"
    I18N["中文语言包"]="Chinese Language Pack"
    I18N["办公助手"]="Office Assistant"
    I18N["其余软件"]="Other Software"
    I18N["进系统后自行按需安装"]="Install other apps yourself after boot"
    I18N["精简模式配置:"]="Minimal mode config:"
    I18N["  语言:   简体中文 + Fcitx5"]="  Language:   Simplified Chinese + Fcitx5"
    I18N["精简安装脚本已生成！"]="Minimal install script generated!"    I18N["覆盖安装确认"]="Overwrite Confirmation"
    I18N["检测到其他系统，是否覆盖安装？"]="Other OS detected. Overwrite and install anyway?"
    I18N["选择 [否] 将取消安装，保留现有系统和数据。"]="Choose [No] to cancel and keep your existing system and data."

}

load_i18n_ce() {
    I18N["  密码:   arch"]="  Password:   arch"
    I18N["  桌面:   GNOME Wayland"]="  Desktop:   GNOME Wayland"
    I18N["  用户名: user"]="  Username: user"
    I18N["  语言:   英文"]="  Language:   English"
    I18N["- 分区/格式化"]="- Disk cut / format ah"
    I18N["- 在终端中执行: bash /tmp/arch-install.sh"]="- Terminal inside run: bash /tmp/arch-install.sh"
    I18N["- 基础系统安装"]="- Base system install"
    I18N["- 常用软件"]="- Software, common use"
    I18N["- 建议先查看脚本内容确认无误"]="- Look script first, OK bu OK?"
    I18N["- 建议在虚拟机中先行测试"]="- Test in VM first, safer ah"
    I18N["- 本向导会格式化目标磁盘"]="- This wizard clean disk ah, data bye bye"
    I18N["- 桌面环境"]="- Desktop"
    I18N["- 系统优化"]="- System tune tune"
    I18N["- 请确保已备份所有重要数据"]="- Important data backup already? Sure bu sure?"
    I18N["- 驱动安装"]="- Driver install"
    I18N["============"]="============"
    I18N["Arch Linux 图形化安装向导"]="Arch Linux Install Wizard (click click)"
    I18N["Arch Linux 安装向导"]="Arch Linux Install Wizard"
    I18N["CPU: "]="CPU: "
    I18N["EFI 分区"]="EFI Partition"
    I18N["EFI 分区大小 (如 512M):"]="EFI size (like 512M):"
    I18N["GNOME - 简洁现代，适合新手"]="GNOME - Simple, newbie good"
    I18N["Home 分区"]="Home Partition"
    I18N["Home 分区大小 (不需要输 none):"]="Home size (no want? type none):"
    I18N["Hyprland - Wayland 平铺，极客首选"]="Hyprland - Tiling, geek like"
    I18N["KDE Plasma - 功能丰富，高度定制"]="KDE Plasma - Many function, play play"
    I18N["Root 分区"]="Root Partition"
    I18N["Root 分区大小 (输 max 表示剩余全部):"]="Root size (type max = all left):"
    I18N["Root 密码"]="Root Password"
    I18N["Swap 分区"]="Swap Partition"
    I18N["Swap 分区大小 (如 8G):"]="Swap size (like 8G):"
    I18N["Wine"]="Wine"
    I18N["Wine 兼容层 + Lutris"]="Wine + Lutris (run Windows app ah)"
    I18N["Wine:       自动安装"]="Wine:       Auto install"
    I18N["XFCE - 轻量稳定"]="XFCE - Light, stable, OK"
    I18N["[!!!] 双系统检测警告"]="[!!!] Dual Boot! Look look!"
    I18N["[!!!] 警告：检测到双系统！"]="[!!!] Have other OS inside! Danger ah!"
    I18N["[!] 所有数据将不可恢复！"]="[!] Data gone, no come back!"
    I18N["[!] 格式化确认"]="[!] Clean disk? OK bu OK?"
    I18N["[!] 环境检测"]="[!] Check environment"
    I18N["[!] 缺少依赖"]="[!] Thing missing ah"
    I18N["[!] 警告：此操作将格式化"]="[!] Danger: This clean"
    I18N["[!] 警告：此操作将格式化整个目标磁盘！"]="[!] Danger! Whole disk clean clean! You sure bu sure?!"
    I18N["[!] 警告：此操作将清除磁盘上所有数据！"]="[!] Danger! All data no more! OK bu OK?!"
    I18N["[!] 需要安装 dialog 才能运行本向导"]="[!] Need dialog first, no dialog no run"
    I18N["[AUTO] Arch Linux 安装开始..."]="[AUTO] Arch install start... go go~"
    I18N["[AUTO] 自动安装 - 一键完成，默认配置"]="[AUTO] Auto install - One click, default, OK?"
    I18N["[AUTO] 自动安装 -> 一键傻瓜式"]="[AUTO] Easy install -> Click once, finish"
    I18N["[AUTO] 自动安装确认"]="[AUTO] Auto install? OK bu OK?"
    I18N["[BOOT] 安装引导..."]="[BOOT] Install boot... wait wait"
    I18N["[CFG]  手动安装 -> 逐步自定义"]="[CFG] Manual -> You pick step by step"
    I18N["[CFG] 手动安装 - 逐步自定义"]="[CFG] Manual - You pick step by step"
    I18N["[CFG] 配置系统..."]="[CFG] Set system... wait"
    I18N["[DISK] 正在分区"]="[DISK] Cutting disk..."
    I18N["[MIRROR] 配置镜像源..."]="[MIRROR] Set mirror... wait"
    I18N["[NET] 设置网络..."]="[NET] Set network... wait"
    I18N["[OK] Arch Linux 安装完成！"]="[OK] Finish! Arch Linux OK! Good bu good?"
    I18N["[OK] 分区完成"]="[OK] Disk cut finish"
    I18N["[OK] 双系统检测"]="[OK] Dual boot check"
    I18N["[OK] 向导完成！"]="[OK] Wizard finish! Bye bye~"
    I18N["[OK] 脚本已生成"]="[OK] Script out already!"
    I18N["[PKG] 安装基础系统（可能需要 10-30 分钟）..."]="[PKG] Install base system (10-30 min, go drink water first)..."
    I18N["bash /tmp/arch-install.sh"]="bash /tmp/arch-install.sh"
    I18N["btrfs - 高级功能，支持快照"]="btrfs - Fancy, snapshot have"
    I18N["ext4 - 推荐，稳定可靠"]="ext4 - Good, stable, recommend"
    I18N["xfs - 大文件性能优秀"]="xfs - Big file fast"
    I18N["一键傻瓜式"]="One click finish"
    I18N["上海 (中国)"]="Shanghai (China)"
    I18N["下一步需要输入确认信息。"]="Next step: type word to confirm, OK?"
    I18N["不安装桌面 - 仅基础系统"]="No desktop - Base only"
    I18N["东京"]="Tokyo"
    I18N["两次输入的密码不一致！请重新输入。"]="Password same bu same? NO! Input again!"
    I18N["中国镜像"]="China Mirror"
    I18N["中国镜像 (清华/中科大/阿里)"]="China Mirror (Tsinghua/USTC/Alibaba)"
    I18N["主机名"]="Host name"
    I18N["伦敦"]="London"
    I18N["位置"]="Where"
    I18N["位置: /tmp/arch-install.sh"]="Where: /tmp/arch-install.sh"
    I18N["使用"]="Use"
    I18N["全自动一键安装"]="Auto one-click, no think"
    I18N["内存"]="Memory"
    I18N["再次输入用户密码:"]="Password again, same ah:"
    I18N["分区"]="Partition"
    I18N["分区/格式化"]="Partition / clean clean"
    I18N["分区方案"]="Disk plan"
    I18N["分区方案:   自动 (EFI + Root + Swap)"]="Disk plan:   Auto (EFI + Root + Swap)"
    I18N["办公套件 (LibreOffice)"]="Office (LibreOffice)"
    I18N["即将执行自动安装，以下配置不可更改："]="Auto install now! Below cannot change, OK bu OK?"
    I18N["即将格式化磁盘"]="Now clean disk ah!"
    I18N["可能为"]="Maybe"
    I18N["台北"]="Taipei, China"
    I18N["向导将根据检测结果推荐驱动方案。"]="Wizard see hardware, then say which driver good"
    I18N["否"]="Bu OK"
    I18N["图形化安装向导"]="Click-click Install Wizard"
    I18N["在终端中执行"]="Terminal inside run"
    I18N["在终端中执行: bash /tmp/arch-install.sh"]="Terminal inside run: bash /tmp/arch-install.sh"
    I18N["基础系统安装"]="Base system install"
    I18N["声卡"]="Sound"
    I18N["声卡驱动"]="Sound driver"
    I18N["声卡驱动 (ALSA/PipeWire)"]="Sound driver (ALSA/PipeWire)"
    I18N["声卡驱动:   ALSA + PipeWire"]="Sound driver:   ALSA + PipeWire"
    I18N["多媒体 (VLC/MPV)"]="Media (VLC/MPV)"
    I18N["安全提示"]="Careful ah"
    I18N["安全提示："]="Careful ah:"
    I18N["安装已取消。"]="No install liao~ Bye bye"
    I18N["安装模式"]="Install mode"
    I18N["安装模式:   全自动一键安装"]="Install mode:   Auto, click once"
    I18N["安装确认"]="Install? OK bu OK?"
    I18N["安装脚本位置: /tmp/arch-install.sh"]="Script where: /tmp/arch-install.sh"
    I18N["安装配置摘要"]="Config look look"
    I18N["官方镜像"]="Official Mirror"
    I18N["密码不能为空！"]="Password? No have! Input ah!"
    I18N["已取消"]="Cancel liao"
    I18N["已检测"]="Found ah"
    I18N["常用软件"]="Software, common use"
    I18N["建议先查看脚本内容确认无误"]="Look script first, sure bu sure?"
    I18N["建议在虚拟机中先行测试"]="Test in VM first, safer ah"
    I18N["当前仅为演示/测试模式，是否继续？"]="Test mode only! Go bu go?"
    I18N["或先查看脚本内容确认无误后再执行。"]="Or look script first, then run, OK?"
    I18N["手动分区"]="Manual partition"
    I18N["手动分区 - 使用 cfdisk 自行划分"]="Manual - You use cfdisk yourself"
    I18N["手动安装脚本已生成！"]="Manual script out already!"
    I18N["手动模式配置:"]="Manual mode config:"
    I18N["打印机驱动 (CUPS)"]="Printer driver (CUPS)"
    I18N["执行命令: bash /tmp/arch-install.sh"]="Run this: bash /tmp/arch-install.sh"
    I18N["摄像头驱动 (V4L)"]="Camera driver (V4L)"
    I18N["支持两种安装模式"]="Have two install modes"
    I18N["支持两种安装模式："]="Have two install modes:"
    I18N["文件系统"]="File system"
    I18N["无线"]="WiFi"
    I18N["无线网卡驱动"]="WiFi driver"
    I18N["日文"]="Japanese"
    I18N["时区"]="Time zone"
    I18N["是"]="OK!"
    I18N["是否确认继续？"]="OK bu OK? Go bu go?"
    I18N["是否自动安装？ (pacman -S dialog)"]="Auto install? (pacman -S dialog) OK bu OK?"
    I18N["显卡"]="GPU"
    I18N["显卡驱动"]="GPU driver"
    I18N["显卡驱动:   自动检测安装"]="GPU driver:   Auto find + install"
    I18N["有线"]="Cable"
    I18N["未找到 dialog 工具。"]="dialog? No have ah!"
    I18N["未检测"]="No find"
    I18N["未检测到"]="No find"
    I18N["未检测到 Arch Live CD 环境。"]="Arch Live CD? No find ah!"
    I18N["未检测到双系统，可以继续安装。"]="No other OS, can go ahead, OK!"
    I18N["未检测到磁盘！"]="Disk? No have ah!"
    I18N["本向导会格式化目标磁盘"]="This wizard clean disk ah, data bye bye"
    I18N["本向导应在 Arch ISO 启动后的 Live 环境中运行。"]="Run inside Arch ISO Live ah!"
    I18N["根据硬件检测，选择要安装的驱动:"]="Hardware see already, pick driver:"
    I18N["桌面环境"]="Desktop"
    I18N["桌面环境:   GNOME Wayland"]="Desktop:   GNOME Wayland"
    I18N["检测到"]="Found ah"
    I18N["欢迎"]="Welcome ah"
    I18N["欢迎使用 Arch Linux 安装向导！"]="Welcome ah! Install Arch? OK bu OK?"
    I18N["浏览器 (Firefox)"]="Browser (Firefox)"
    I18N["游戏工具 (Steam/Lutris)"]="Game (Steam/Lutris)"
    I18N["用户名"]="User name"
    I18N["用户密码"]="User password"
    I18N["目标磁盘"]="Which disk"
    I18N["硬件检测"]="Hardware check"
    I18N["硬件检测报告"]="Hardware report"
    I18N["确认"]="OK bu OK?"
    I18N["确认失败！必须输入 I KNOW（全大写）才能继续。"]="Not OK! Type I KNOW (BIG LETTER) then go!"
    I18N["确认密码"]="Password again"
    I18N["笔记本"]="Laptop"
    I18N["笔记本电源管理 (TLP)"]="Laptop power (TLP)"
    I18N["简体中文"]="Chinese Simple"
    I18N["系统优化"]="System tune tune"
    I18N["系统优化:   zram + swap + fstab + 防火墙"]="System tune:   zram + swap + fstab + Firewall"
    I18N["系统引导"]="Boot"
    I18N["系统语言"]="System language"
    I18N["系统语言:   英文 (en_US.UTF-8)"]="System language:   English (en_US.UTF-8)"
    I18N["繁体中文"]="Chinese Traditional"
    I18N["纽约"]="New York"
    I18N["继续安装可能导致其他系统无法启动！"]="Go on? Other OS maybe cannot boot! Sure bu sure?"
    I18N["编辑器 (Vim/Nano)"]="Editor (Vim/Nano)"
    I18N["网卡驱动"]="Network driver"
    I18N["网卡驱动:   有线 + 无线"]="Network driver:   Cable + WiFi"
    I18N["脚本包含"]="Script have"
    I18N["脚本包含："]="Script have:"
    I18N["自动"]="Auto"
    I18N["自动分区 - EFI(512M) + Swap(8G) + Root(剩余)"]="Auto partition - EFI(512M) + Swap(8G) + Root(left all)"
    I18N["自动安装"]="Auto install"
    I18N["自动安装脚本已生成！"]="Auto script out already!"
    I18N["自动检测"]="Auto find"
    I18N["自动检测安装"]="Auto find + install"
    I18N["自动模式配置:"]="Auto mode config:"
    I18N["英文"]="English"
    I18N["蓝牙"]="Bluetooth"
    I18N["蓝牙驱动"]="Bluetooth driver"
    I18N["蓝牙驱动:   自动检测"]="Bluetooth driver:   Auto find"
    I18N["触摸板"]="Touchpad"
    I18N["触摸板驱动"]="Touchpad driver"
    I18N["设置 Root 密码 (留空则与用户密码相同):"]="Root password (empty = same as user):"
    I18N["设置主机名:"]="Host name:"
    I18N["设置用户名:"]="User name:"
    I18N["设置用户密码:"]="User password:"
    I18N["语言"]="Language"
    I18N["请务必确认你知道自己在做什么！"]="You know what you do ah? Think think!"
    I18N["请在终端中执行"]="Terminal inside run ah"
    I18N["请在终端中执行:"]="Terminal inside run:"
    I18N["请执行 reboot 重启"]="Type reboot, restart ah!"
    I18N["请确保已备份所有重要数据"]="Data backup already? Sure bu sure?"
    I18N["请输入 I KNOW 以确认继续:"]="Type I KNOW to go on:"
    I18N["请选择安装模式:"]="Mode? Auto bu Auto? Pick one:"
    I18N["请选择要安装 Arch 的目标磁盘:"]="Which disk put Arch? Pick one:"
    I18N["选择 Root 分区文件系统:"]="Root file system? Pick one:"
    I18N["选择分区方式:"]="Partition how? Pick one:"
    I18N["选择安装模式"]="Pick install mode"
    I18N["选择时区:"]="Time zone? Pick one:"
    I18N["选择桌面环境:"]="Desktop? Pick one:"
    I18N["选择磁盘"]="Pick disk"
    I18N["选择系统语言:"]="Language? Pick one:"
    I18N["选择要安装的额外软件:"]="More software? Pick ah:"
    I18N["选择软件源:"]="Mirror? Pick one:"
    I18N["逐步自定义"]="Step by step, you pick"
    I18N["重要提示"]="Important! Read read"
    I18N["重要提示："]="Important! Read read:"
    I18N["错误"]="Error ah!"
    I18N["镜像源"]="Mirror"
    I18N["镜像源:     中国镜像"]="Mirror:     China Mirror"
    I18N["防火墙"]="Firewall"
    I18N["韩文"]="Korean"
    I18N["额外软件"]="More software"
    I18N["香港"]="Hong Kong, China"
    I18N["驱动安装"]="Driver install"
    I18N["驱动选择"]="Driver? Pick pick"
    I18N["默认密码"]="Default password"
    I18N["默认密码:   arch (用户名: user)"]="Default password:   arch (User: user)"
    TPL["cpu_model"]="CPU: %s (%s cores)"
    TPL["disk_part"]="[DISK] Cutting disk %s... wait wait"
    TPL["dual_boot"]="%sFound %s system boot\n"
    TPL["dual_ntfs"]="%sFound NTFS disk (maybe Windows)\n"
    TPL["err_line"]="[!] Stop at line %s, something wrong ah"
    TPL["format_warn"]="[!] Danger! Clean all data on %s! Sure bu sure?"
    TPL["gpu_driver"]="GPU driver (%s)"
    TPL["manual_part"]="# Manual partition - run cfdisk %s, then format + mount yourself"
    TPL["wifi_count"]="Found %s device(s)"
    I18N["自定义分区大小"]="You type size, wizard cut disk"
    I18N["请先执行"]="Run this first ah"
    I18N["然后按如下挂载点挂载后再运行生成的安装脚本"]="Then mount like below, then run script, OK?"
    I18N["中国香港 (Hong Kong, China)"]="Hong Kong, China"
    I18N["中国台北 (Taipei, China)"]="Taipei, China"
    I18N["主机名不合法：仅允许字母、数字、点、横线和下划线，且不能以符号开头。"]="Host name no good! Only letter, number, dot, dash, _, start with letter/number."
    I18N["用户名不合法：需以小写字母或下划线开头，仅允许小写字母、数字、下划线和横线。"]="User name no good! Start with small letter or _, only small letter, number, _, -."
    I18N["支持三种安装模式"]="Have three install modes"
    I18N["[LITE] 精简安装 -> GNOME + 中文 + 输入法 + 上网 + WorkBuddy"]="[LITE] Simple install -> GNOME + Chinese + Input + Net + WorkBuddy"
    I18N["[LITE] 精简安装 - GNOME + 中文 + 输入法 + 上网 + WorkBuddy"]="[LITE] Simple install - GNOME + Chinese + Input + Net + WorkBuddy"
    I18N["[LITE] 精简安装确认"]="[LITE] Simple install? OK bu OK?"
    I18N["即将执行精简安装，以下配置不可更改："]="Simple install now! Below cannot change, OK bu OK?"
    I18N["精简安装"]="Simple install"
    I18N["中文字体"]="Chinese font"
    I18N["输入法"]="Input method"
    I18N["中文拼音"]="Chinese Pinyin"
    I18N["浏览器"]="Browser"
    I18N["中文语言包"]="Chinese language pack"
    I18N["办公助手"]="WorkBuddy"
    I18N["其余软件"]="Other software"
    I18N["进系统后自行按需安装"]="After boot, install what you want yourself"
    I18N["精简模式配置:"]="Simple mode config:"
    I18N["  语言:   简体中文 + Fcitx5"]="  Language:   Chinese + Fcitx5"
    I18N["精简安装脚本已生成！"]="Simple script out already!"    I18N["覆盖安装确认"]="Cover install? Sure bu sure?"
    I18N["检测到其他系统，是否覆盖安装？"]="Have other OS ah! Cover install? OK bu OK?"
    I18N["选择 [否] 将取消安装，保留现有系统和数据。"]="Pick [No] = no install liao, keep old system + data, OK?"

}

load_i18n_en_fallback() {
    I18N_EN=()
    I18N_EN["  密码:   arch"]="  Password:   arch"
    I18N_EN["  桌面:   GNOME Wayland"]="  Desktop:   GNOME Wayland"
    I18N_EN["  用户名: user"]="  Username: user"
    I18N_EN["  语言:   英文"]="  Language:   English"
    I18N_EN["- 分区/格式化"]="- Partition/Format"
    I18N_EN["- 在终端中执行: bash /tmp/arch-install.sh"]="- Execute in terminal: bash /tmp/arch-install.sh"
    I18N_EN["- 基础系统安装"]="- Base system install"
    I18N_EN["- 常用软件"]="- Common software"
    I18N_EN["- 建议先查看脚本内容确认无误"]="- Recommended to review script content first"
    I18N_EN["- 建议在虚拟机中先行测试"]="- Recommended to test in VM first"
    I18N_EN["- 本向导会格式化目标磁盘"]="- This wizard will format the target disk"
    I18N_EN["- 桌面环境"]="- Desktop environment"
    I18N_EN["- 系统优化"]="- System optimization"
    I18N_EN["- 请确保已备份所有重要数据"]="- Please ensure all important data is backed up"
    I18N_EN["- 驱动安装"]="- Driver install"
    I18N_EN["============"]="============"
    I18N_EN["Arch Linux 图形化安装向导"]="Arch Linux Graphical Installation Wizard"
    I18N_EN["Arch Linux 安装向导"]="Arch Linux Installation Wizard"
    I18N_EN["CPU: "]="CPU: "
    I18N_EN["EFI 分区"]="EFI Partition"
    I18N_EN["EFI 分区大小 (如 512M):"]="EFI partition size (e.g. 512M):"
    I18N_EN["GNOME - 简洁现代，适合新手"]="GNOME - Clean and modern, beginner friendly"
    I18N_EN["Home 分区"]="Home Partition"
    I18N_EN["Home 分区大小 (不需要输 none):"]="Home partition size (type none if not needed):"
    I18N_EN["Hyprland - Wayland 平铺，极客首选"]="Hyprland - Wayland tiling, geek's choice"
    I18N_EN["KDE Plasma - 功能丰富，高度定制"]="KDE Plasma - Feature rich, highly customizable"
    I18N_EN["Root 分区"]="Root Partition"
    I18N_EN["Root 分区大小 (输 max 表示剩余全部):"]="Root partition size (type max for all remaining):"
    I18N_EN["Root 密码"]="Root Password"
    I18N_EN["Swap 分区"]="Swap Partition"
    I18N_EN["Swap 分区大小 (如 8G):"]="Swap partition size (e.g. 8G):"
    I18N_EN["Wine"]="Wine"
    I18N_EN["Wine 兼容层 + Lutris"]="Wine Compatibility Layer + Lutris"
    I18N_EN["Wine:       自动安装"]="Wine:       Auto install"
    I18N_EN["XFCE - 轻量稳定"]="XFCE - Lightweight and stable"
    I18N_EN["[!!!] 双系统检测警告"]="[!!!] Dual Boot Detection Warning"
    I18N_EN["[!!!] 警告：检测到双系统！"]="[!!!] Warning: Dual boot detected!"
    I18N_EN["[!] 所有数据将不可恢复！"]="[!] All data will be unrecoverable!"
    I18N_EN["[!] 格式化确认"]="[!] Format Confirmation"
    I18N_EN["[!] 环境检测"]="[!] Environment Check"
    I18N_EN["[!] 缺少依赖"]="[!] Missing Dependencies"
    I18N_EN["[!] 警告：此操作将格式化"]="[!] Warning: This will format"
    I18N_EN["[!] 警告：此操作将格式化整个目标磁盘！"]="[!] Warning: This will format the entire target disk!"
    I18N_EN["[!] 警告：此操作将清除磁盘上所有数据！"]="[!] Warning: This will erase all data on the disk!"
    I18N_EN["[!] 需要安装 dialog 才能运行本向导"]="[!] dialog is required to run this wizard"
    I18N_EN["[AUTO] Arch Linux 安装开始..."]="[AUTO] Arch Linux installation starting..."
    I18N_EN["[AUTO] 自动安装 - 一键完成，默认配置"]="[AUTO] Automatic Install - One-click, default config"
    I18N_EN["[AUTO] 自动安装 -> 一键傻瓜式"]="[AUTO] Automatic Install -> One-click easy"
    I18N_EN["[AUTO] 自动安装确认"]="[AUTO] Automatic Installation Confirmation"
    I18N_EN["[BOOT] 安装引导..."]="[BOOT] Installing bootloader..."
    I18N_EN["[CFG]  手动安装 -> 逐步自定义"]="[CFG]  Manual Install -> Step by step custom"
    I18N_EN["[CFG] 手动安装 - 逐步自定义"]="[CFG] Manual Install - Step by step custom"
    I18N_EN["[CFG] 配置系统..."]="[CFG] Configuring system..."
    I18N_EN["[DISK] 正在分区"]="[DISK] Partitioning"
    I18N_EN["[MIRROR] 配置镜像源..."]="[MIRROR] Configuring mirror source..."
    I18N_EN["[NET] 设置网络..."]="[NET] Setting up network..."
    I18N_EN["[OK] Arch Linux 安装完成！"]="[OK] Arch Linux installation complete!"
    I18N_EN["[OK] 分区完成"]="[OK] Partitioning complete"
    I18N_EN["[OK] 双系统检测"]="[OK] Dual Boot Check"
    I18N_EN["[OK] 向导完成！"]="[OK] Wizard complete!"
    I18N_EN["[OK] 脚本已生成"]="[OK] Script generated"
    I18N_EN["[PKG] 安装基础系统（可能需要 10-30 分钟）..."]="[PKG] Installing base system (may take 10-30 minutes)..."
    I18N_EN["bash /tmp/arch-install.sh"]="bash /tmp/arch-install.sh"
    I18N_EN["btrfs - 高级功能，支持快照"]="btrfs - Advanced features, supports snapshots"
    I18N_EN["ext4 - 推荐，稳定可靠"]="ext4 - Recommended, stable and reliable"
    I18N_EN["xfs - 大文件性能优秀"]="xfs - Excellent large file performance"
    I18N_EN["一键傻瓜式"]="One-click Easy"
    I18N_EN["上海 (中国)"]="Shanghai (China)"
    I18N_EN["下一步需要输入确认信息。"]="Next step requires confirmation input."
    I18N_EN["不安装桌面 - 仅基础系统"]="No desktop - Base system only"
    I18N_EN["东京"]="Tokyo"
    I18N_EN["两次输入的密码不一致！请重新输入。"]="Passwords do not match! Please re-enter."
    I18N_EN["中国镜像"]="China Mirror"
    I18N_EN["中国镜像 (清华/中科大/阿里)"]="China Mirror (Tsinghua/USTC/Alibaba)"
    I18N_EN["主机名"]="Hostname"
    I18N_EN["伦敦"]="London"
    I18N_EN["位置"]="Location"
    I18N_EN["位置: /tmp/arch-install.sh"]="Location: /tmp/arch-install.sh"
    I18N_EN["使用"]="Use"
    I18N_EN["全自动一键安装"]="Fully Automatic One-click"
    I18N_EN["内存"]="Memory"
    I18N_EN["再次输入用户密码:"]="Re-enter user password:"
    I18N_EN["分区"]="Partition"
    I18N_EN["分区/格式化"]="Partition/Format"
    I18N_EN["分区方案"]="Partition Scheme"
    I18N_EN["分区方案:   自动 (EFI + Root + Swap)"]="Partition scheme:   Auto (EFI + Root + Swap)"
    I18N_EN["办公套件 (LibreOffice)"]="Office Suite (LibreOffice)"
    I18N_EN["即将执行自动安装，以下配置不可更改："]="About to execute automatic install, following config cannot be changed:"
    I18N_EN["即将格式化磁盘"]="About to Format Disk"
    I18N_EN["可能为"]="Possibly"
    I18N_EN["台北"]="Taipei"
    I18N_EN["向导将根据检测结果推荐驱动方案。"]="Wizard will recommend drivers based on detection results."
    I18N_EN["否"]="No"
    I18N_EN["图形化安装向导"]="Graphical Installation Wizard"
    I18N_EN["在终端中执行"]="Execute in Terminal"
    I18N_EN["在终端中执行: bash /tmp/arch-install.sh"]="Execute in terminal: bash /tmp/arch-install.sh"
    I18N_EN["基础系统安装"]="Base system install"
    I18N_EN["声卡"]="Audio"
    I18N_EN["声卡驱动"]="Audio Driver"
    I18N_EN["声卡驱动 (ALSA/PipeWire)"]="Audio Driver (ALSA/PipeWire)"
    I18N_EN["声卡驱动:   ALSA + PipeWire"]="Audio driver:   ALSA + PipeWire"
    I18N_EN["多媒体 (VLC/MPV)"]="Media (VLC/MPV)"
    I18N_EN["安全提示"]="Safety Notes"
    I18N_EN["安全提示："]="Safety Notes:"
    I18N_EN["安装已取消。"]="Installation cancelled."
    I18N_EN["安装模式"]="Install Mode"
    I18N_EN["安装模式:   全自动一键安装"]="Install mode:   Fully automatic one-click"
    I18N_EN["安装确认"]="Installation Confirmation"
    I18N_EN["安装脚本位置: /tmp/arch-install.sh"]="Installation script location: /tmp/arch-install.sh"
    I18N_EN["安装配置摘要"]="Installation Config Summary"
    I18N_EN["官方镜像"]="Official Mirror"
    I18N_EN["密码不能为空！"]="Password cannot be empty!"
    I18N_EN["已取消"]="Cancelled"
    I18N_EN["已检测"]="Detected"
    I18N_EN["常用软件"]="Common software"
    I18N_EN["建议先查看脚本内容确认无误"]="Recommended to review script content first"
    I18N_EN["建议在虚拟机中先行测试"]="Recommended to test in VM first"
    I18N_EN["当前仅为演示/测试模式，是否继续？"]="Currently in demo/test mode, continue?"
    I18N_EN["或先查看脚本内容确认无误后再执行。"]="Or review script content first before executing."
    I18N_EN["手动分区"]="Manual Partition"
    I18N_EN["手动分区 - 使用 cfdisk 自行划分"]="Manual partition - Use cfdisk to partition manually"
    I18N_EN["手动安装脚本已生成！"]="Manual install script generated!"
    I18N_EN["手动模式配置:"]="Manual mode config:"
    I18N_EN["打印机驱动 (CUPS)"]="Printer Driver (CUPS)"
    I18N_EN["执行命令: bash /tmp/arch-install.sh"]="Execute command: bash /tmp/arch-install.sh"
    I18N_EN["摄像头驱动 (V4L)"]="Camera Driver (V4L)"
    I18N_EN["支持两种安装模式"]="Supports two installation modes"
    I18N_EN["支持两种安装模式："]="Supports two installation modes:"
    I18N_EN["文件系统"]="Filesystem"
    I18N_EN["无线"]="Wireless"
    I18N_EN["无线网卡驱动"]="Wireless Driver"
    I18N_EN["日文"]="Japanese"
    I18N_EN["时区"]="Timezone"
    I18N_EN["是"]="Yes"
    I18N_EN["是否确认继续？"]="Confirm to continue?"
    I18N_EN["是否自动安装？ (pacman -S dialog)"]="Auto install? (pacman -S dialog)"
    I18N_EN["显卡"]="GPU"
    I18N_EN["显卡驱动"]="GPU Driver"
    I18N_EN["显卡驱动:   自动检测安装"]="GPU driver:   Auto detect and install"
    I18N_EN["有线"]="Wired"
    I18N_EN["未找到 dialog 工具。"]="dialog tool not found."
    I18N_EN["未检测"]="Not detected"
    I18N_EN["未检测到"]="Not detected"
    I18N_EN["未检测到 Arch Live CD 环境。"]="Arch Live CD environment not detected."
    I18N_EN["未检测到双系统，可以继续安装。"]="No dual boot detected, can continue installation."
    I18N_EN["未检测到磁盘！"]="No disk detected!"
    I18N_EN["本向导会格式化目标磁盘"]="This wizard will format the target disk"
    I18N_EN["本向导应在 Arch ISO 启动后的 Live 环境中运行。"]="This wizard should run in Arch ISO Live environment."
    I18N_EN["根据硬件检测，选择要安装的驱动:"]="Based on hardware detection, select drivers to install:"
    I18N_EN["桌面环境"]="Desktop Environment"
    I18N_EN["桌面环境:   GNOME Wayland"]="Desktop:   GNOME Wayland"
    I18N_EN["检测到"]="Detected"
    I18N_EN["欢迎"]="Welcome"
    I18N_EN["欢迎使用 Arch Linux 安装向导！"]="Welcome to Arch Linux Installation Wizard!"
    I18N_EN["浏览器 (Firefox)"]="Browser (Firefox)"
    I18N_EN["游戏工具 (Steam/Lutris)"]="Gaming Tools (Steam/Lutris)"
    I18N_EN["用户名"]="Username"
    I18N_EN["用户密码"]="User Password"
    I18N_EN["目标磁盘"]="Target Disk"
    I18N_EN["硬件检测"]="Hardware Detection"
    I18N_EN["硬件检测报告"]="Hardware Detection Report"
    I18N_EN["确认"]="Confirm"
    I18N_EN["确认失败！必须输入 I KNOW（全大写）才能继续。"]="Confirm failed! Must type I KNOW (ALL CAPS) to continue."
    I18N_EN["确认密码"]="Confirm Password"
    I18N_EN["笔记本"]="Laptop"
    I18N_EN["笔记本电源管理 (TLP)"]="Laptop Power Management (TLP)"
    I18N_EN["简体中文"]="Simplified Chinese"
    I18N_EN["系统优化"]="System Optimization"
    I18N_EN["系统优化:   zram + swap + fstab + 防火墙"]="System optimize:   zram + swap + fstab + Firewall"
    I18N_EN["系统引导"]="System Boot"
    I18N_EN["系统语言"]="System Language"
    I18N_EN["系统语言:   英文 (en_US.UTF-8)"]="System language:   English (en_US.UTF-8)"
    I18N_EN["繁体中文"]="Traditional Chinese"
    I18N_EN["纽约"]="New York"
    I18N_EN["继续安装可能导致其他系统无法启动！"]="Continuing may cause other systems to fail booting!"
    I18N_EN["编辑器 (Vim/Nano)"]="Editor (Vim/Nano)"
    I18N_EN["网卡驱动"]="Network Driver"
    I18N_EN["网卡驱动:   有线 + 无线"]="Network driver:   Wired + Wireless"
    I18N_EN["脚本包含"]="Script includes"
    I18N_EN["脚本包含："]="Script includes:"
    I18N_EN["自动"]="Auto"
    I18N_EN["自动分区 - EFI(512M) + Swap(8G) + Root(剩余)"]="Auto partition - EFI(512M) + Swap(8G) + Root(remaining)"
    I18N_EN["自动安装"]="Auto Install"
    I18N_EN["自动安装脚本已生成！"]="Auto install script generated!"
    I18N_EN["自动检测"]="Auto Detect"
    I18N_EN["自动检测安装"]="Auto Detect and Install"
    I18N_EN["自动模式配置:"]="Auto mode config:"
    I18N_EN["英文"]="English"
    I18N_EN["蓝牙"]="Bluetooth"
    I18N_EN["蓝牙驱动"]="Bluetooth Driver"
    I18N_EN["蓝牙驱动:   自动检测"]="Bluetooth driver:   Auto detect"
    I18N_EN["触摸板"]="Touchpad"
    I18N_EN["触摸板驱动"]="Touchpad Driver"
    I18N_EN["设置 Root 密码 (留空则与用户密码相同):"]="Set Root password (leave empty to use user password):"
    I18N_EN["设置主机名:"]="Set hostname:"
    I18N_EN["设置用户名:"]="Set username:"
    I18N_EN["设置用户密码:"]="Set user password:"
    I18N_EN["语言"]="Language"
    I18N_EN["请务必确认你知道自己在做什么！"]="Please make sure you know what you are doing!"
    I18N_EN["请在终端中执行"]="Please Execute in Terminal"
    I18N_EN["请在终端中执行:"]="Please execute in terminal:"
    I18N_EN["请执行 reboot 重启"]="Please run reboot to restart"
    I18N_EN["请确保已备份所有重要数据"]="Please ensure all important data is backed up"
    I18N_EN["请输入 I KNOW 以确认继续:"]="Please type I KNOW to confirm continue:"
    I18N_EN["请选择安装模式:"]="Please select installation mode:"
    I18N_EN["请选择要安装 Arch 的目标磁盘:"]="Please select target disk for Arch installation:"
    I18N_EN["选择 Root 分区文件系统:"]="Select Root partition filesystem:"
    I18N_EN["选择分区方式:"]="Select partition method:"
    I18N_EN["选择安装模式"]="Select Installation Mode"
    I18N_EN["选择时区:"]="Select timezone:"
    I18N_EN["选择桌面环境:"]="Select desktop environment:"
    I18N_EN["选择磁盘"]="Select Disk"
    I18N_EN["选择系统语言:"]="Select system language:"
    I18N_EN["选择要安装的额外软件:"]="Select extra software to install:"
    I18N_EN["选择软件源:"]="Select software source:"
    I18N_EN["逐步自定义"]="Step by Step Custom"
    I18N_EN["重要提示"]="Important Notes"
    I18N_EN["重要提示："]="Important Notes:"
    I18N_EN["错误"]="Error"
    I18N_EN["镜像源"]="Mirror Source"
    I18N_EN["镜像源:     中国镜像"]="Mirror:     China Mirror"
    I18N_EN["防火墙"]="Firewall"
    I18N_EN["韩文"]="Korean"
    I18N_EN["额外软件"]="Extra Software"
    I18N_EN["香港"]="Hong Kong"
    I18N_EN["驱动安装"]="Driver install"
    I18N_EN["驱动选择"]="Driver Selection"
    I18N_EN["默认密码"]="Default Password"
    I18N_EN["默认密码:   arch (用户名: user)"]="Default password:   arch (Username: user)"    I18N_EN["覆盖安装确认"]="Overwrite Confirmation"
    I18N_EN["检测到其他系统，是否覆盖安装？"]="Other OS detected. Overwrite and install anyway?"
    I18N_EN["选择 [否] 将取消安装，保留现有系统和数据。"]="Choose [No] to cancel and keep your existing system and data."

}

load_i18n() {
    I18N=()
    TPL=()
    load_i18n_en_fallback
    case "${CFG[lang]}" in
        zh) load_i18n_zh ;;
        ce) load_i18n_ce ;;
        *)  load_i18n_en ;;
    esac
}

# 翻译：未命中的键回退英文表，绝不向 ISO 终端输出中文
t() {
    local key="$1"
    [[ ${#I18N_EN[@]} -gt 0 ]] || load_i18n_en_fallback
    if [[ -n "${I18N[$key]+x}" ]]; then
        printf '%s' "${I18N[$key]}"
        return
    fi
    if [[ -n "${I18N_EN[$key]+x}" ]]; then
        printf '%s' "${I18N_EN[$key]}"
        return
    fi
    printf '%s' "$key"
}

# 带参数翻译：按模板 ID 展开 %s 占位符
tp() {
    local id="$1"; shift
    local tpl="${TPL[$id]:-}"
    [[ -n "$tpl" ]] || return 0
    printf "$tpl" "$@"
}

# 语言选择（在 main() 中检查完 dialog 依赖后调用）
select_language() {
    local choice
    choice=$(dialog --title "Language / Yu Yan" --menu "Select language / Xuan Ze Yu Yan:" 12 55 3 \
        "zh" "Chinese (Han Yu Pin Yin)" \
        "ce" "Chinglish (Simple English)" \
        "en" "English" 2>&1 >/dev/tty) || choice=""
    CFG[lang]="${choice:-en}"
}

# 语言在 main() 中检查完 dialog 依赖后再选择


# ── 颜色定义 ──
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# ── 全局配置 ──

CFG[mode]=""
CFG[disk]=""
CFG[scheme]="auto"
CFG[hostname]="arch-pc"
CFG[username]="user"
CFG[password]=""
CFG[root_password]=""
CFG[de]="gnome"
CFG[timezone]="Asia/Shanghai"
CFG[locale]="en_US.UTF-8"
CFG[filesystem]="ext4"
CFG[swap_size]="8G"
CFG[efi_size]="512M"
CFG[mirror]="china"
CFG[gpu]="auto"
CFG[install_audio]="yes"
CFG[install_wifi]="yes"
CFG[install_bt]="yes"
CFG[install_touchpad]="yes"
CFG[install_tlp]="yes"
CFG[install_printer]="no"
CFG[install_camera]="no"
CFG[install_wine]="yes"
CFG[pkg_browser]="yes"
CFG[pkg_editor]="yes"
CFG[pkg_media]="no"
CFG[pkg_office]="no"
CFG[pkg_gaming]="no"

# ── 工具函数 ──

beep() {
    local count=${1:-3}
    for ((i=0; i<count; i++)); do
        printf '\a'
        sleep 0.3
    done
}

msg_box() {
    dialog --title "$1" --msgbox "$2" 15 60
}

yes_no() {
    dialog --title "$1" --yesno "$2" 10 60
    return $?
}

cancel_exit() {
    clear
    echo "$(t "安装已取消。")"
    exit 0
}

input_box() {
    local result
    result=$(dialog --title "$1" --inputbox "$2" 10 60 "$3" 2>&1 >/dev/tty) || cancel_exit
    printf '%s' "$result"
}

password_box() {
    local result
    result=$(dialog --title "$1" --passwordbox "$2" 10 60 2>&1 >/dev/tty) || cancel_exit
    printf '%s' "$result"
}

menu_box() {
    local title="$1"
    local text="$2"
    shift 2
    local result
    result=$(dialog --title "$title" --menu "$text" 20 70 15 "$@" 2>&1 >/dev/tty) || cancel_exit
    printf '%s' "$result"
}

checklist_box() {
    local title="$1"
    local text="$2"
    shift 2
    local result
    result=$(dialog --title "$title" --checklist "$text" 20 70 15 "$@" 2>&1 >/dev/tty) || cancel_exit
    printf '%s' "$result"
}

# ── 硬件检测 ──

detect_cpu() {
    local vendor=$(grep -m1 "vendor_id" /proc/cpuinfo | cut -d: -f2 | xargs)
    local model=$(grep -m1 "model name" /proc/cpuinfo | cut -d: -f2 | xargs)
    local cores=$(grep -m1 "cpu cores" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | xargs)
    [[ -n "$cores" ]] || cores=$(nproc 2>/dev/null || echo "?")
    echo "$(tp "cpu_model" "$model" "$cores")"
}

detect_gpu() {
    local gpus=$(lspci -nn | grep -E "VGA|3D|Display" || true)
    local gpu_list=""
    while IFS= read -r line; do
        [[ -z "$line" ]] && continue
        if echo "$line" | grep -qi "nvidia"; then
            gpu_list="${gpu_list}NVIDIA "
        elif echo "$line" | grep -qi "amd\|ati"; then
            gpu_list="${gpu_list}AMD "
        elif echo "$line" | grep -qi "intel"; then
            gpu_list="${gpu_list}Intel "
        fi
    done <<< "$gpus"
    echo "$gpu_list"
}

detect_audio() {
    if [[ -f /proc/asound/cards ]]; then
        head -1 /proc/asound/cards | sed 's/^[0-9]* \[//' | sed 's/\]:/:/'
    else
        echo "$(t "未检测到")"
    fi
}

detect_wireless() {
    local wifi=$(lspci -nn | grep -i "network\|wireless\|wifi" | wc -l)
    if [[ $wifi -gt 0 ]]; then
        echo "$(tp "wifi_count" "$wifi")"
    else
        echo "$(t "未检测")"
    fi
}

detect_bluetooth() {
    if lsusb 2>/dev/null | grep -qi "bluetooth"; then
        echo "$(t "已检测")"
    else
        echo "$(t "未检测")"
    fi
}

detect_touchpad() {
    if [[ -f /proc/bus/input/devices ]] && grep -qi "touchpad" /proc/bus/input/devices; then
        echo "$(t "已检测")"
    else
        echo "$(t "未检测")"
    fi
}

detect_laptop() {
    local chassis=$(cat /sys/class/dmi/id/chassis_type 2>/dev/null || echo 0)
    if [[ "$chassis" =~ ^(8|9|10|14)$ ]]; then
        echo "$(t "是")"
    else
        echo "$(t "否")"
    fi
}

detect_memory() {
    free -h | awk '/Mem/{print $2}'
}

get_disks() {
    local disks=""

    # 方法1: lsblk 排除虚拟/从属设备（loop/ram/dm/md/rom/part/lvm/crypt）
    disks=$(lsblk -d -n -o NAME,SIZE,MODEL,TYPE 2>/dev/null |
        awk '$NF !~ /^(loop|ram|dm-|md|rom|part|lvm|crypt)/ {
            model=$3; for (i=4; i<NF; i++) model=model" "$i;
            print "/dev/"$1"|"$2"|"model
        }')

    # 方法2: 如果方法1为空，遍历 /sys/block/（兼容所有内核识别的块设备）
    if [[ -z "$disks" ]]; then
        for dev in /sys/block/*; do
            [[ -d "$dev" ]] || continue
            local name=$(basename "$dev")
            # 跳过 loop/ram/dm/md 等虚拟设备
            [[ "$name" == loop* || "$name" == ram* || "$name" == dm-* || "$name" == md* ]] && continue
            local size=$(cat "$dev/size" 2>/dev/null)
            [[ -z "$size" ]] && continue
            # 转换 size 为人类可读
            local size_hr=""
            if command -v numfmt &>/dev/null; then
                size_hr=$(numfmt --from=si --to=iec "$((size * 512))" 2>/dev/null || echo "${size}sectors")
            else
                size_hr="${size}sectors"
            fi
            local model=$(cat "$dev/device/model" 2>/dev/null | tr -d ' ')
            [[ -z "$model" ]] && model="Unknown"
            disks="${disks}/dev/$name|$size_hr|$model"$'\n'
        done
    fi

    # 方法3: 如果还是为空，用 blkid
    if [[ -z "$disks" ]]; then
        disks=$(blkid -o device 2>/dev/null | while read dev; do
            local name=$(basename "$dev")
            [[ "$name" == loop* || "$name" == ram* || "$name" == dm-* || "$name" == md* ]] && continue
            local size=$(lsblk -d -n -o SIZE "/dev/$name" 2>/dev/null)
            [[ -z "$size" ]] && size="?"
            echo "/dev/$name|$size|Unknown"
        done)
    fi

    echo -e "$disks"
}

detect_dual_boot() {
    local warnings=""
    # 检查 EFI 中的其他系统
    if [[ -d /sys/firmware/efi/efivars ]]; then
        if [[ -d /boot/efi/EFI ]]; then
            for dir in /boot/efi/EFI/*/; do
                local name=$(basename "$dir" | tr '[:upper:]' '[:lower:]')
                case "$name" in
                    microsoft|windows|ubuntu|debian|fedora|opensuse|manjaro)
                        warnings="${warnings}$(tp "dual_boot" "$name")"
                        ;;
                esac
            done
        fi
    fi
    # 检查 NTFS
    if lsblk -o FSTYPE -n | grep -qi "ntfs"; then
        warnings="${warnings}$(tp "dual_ntfs")"
    fi
    echo -e "$warnings"
}

# ── 模式点阵横幅 (由图片转成的纯 ASCII 像素图，Arch ISO 无中文字体也能显示) ──

BANNER_AUTO=(
"                 ##."
"  ##            #@@@@######..##@@."
"  .@@.          @@##########@@@@@#"
"   #@@@#.   ...##.............#@@@ ."
"    #@@@@.  #......#........#...@@...."
"      @@@@###.......#..#.........@....."
"     .@@@@@@##@#.............#...##...##@@##."
"     .. .@@@@@@#     .. ... ....####...@@@@@@."
"     .#@@@@@@@@@.....      ...#####....#  #@@#"
"     #@##@@#@@@@##@@@@#.#@@@@##.  #....#. @@#"
"       .###@@@@@@@@@@@@#@@@@@@#.  .#....#."
"     .##...#.#@@@@@@@@..@@@@@@#@# #@.....#."
"     #...##.###@@@@@#@#@@@@@#@@##@@@#.#...#."
"    ####..#.@@.@#.##@#@@@@@@@@@@@@.  ##...##"
"    #. .####. #. #.    ##.##@@#  .####.#####"
"            . .######..##..###    .........."
"              .@.####.  ##....#"
"              #@@@@.      #@@@@."
"               ...         ...."
)

BANNER_LITE=(
""
"                 ............... ........"
"      ..........##############..######@##."
"     .####.##.########...@#.#@##@##.#@@@#."
"   ....##  .#.. #.#.##...@@#@@#@@@@#@###..."
"     .###..#####@@@@@@@@@@@@@@@@@@@@@@@@##."
"     .....#.##@@@@@@@@@@@@@@@@@@@@@@@@@@@##."
"   . ..##.###@##@@@@@@@@@@@@##@@@##@@@####.."
" .#...##@##@##.###@@@@@@@@##.###@#.#@##@###.."
" .#...##@#.@.#@..##@########@@####.########.#."
" .#....#@@#.#@...###@@@@####.#.@@#.###@####.#."
"    .#.#@@##@@##@##@@@@@@@#.#@#@@#########.#."
"     ...###.@@@@@@########@@@@#@@@@#########."
" .####@##@@@#@@@@@#@@@@@@#.@@#@@@@@@@.####."
" .@@@@@@@@@@#@@@@@@@@@@@@@#...#...###.##."
"  #@@@@@@#@#..#@@@@@@@@@@@@#@###.##. .."
"  .@@@@@@#@###@@@###@@@@@@@.#@@@@@@@..@.."
"   #@@@@@@@@@######@@@@@@@#..@######..#."
"   .@@@@@@@@@@@@@@@@@@@@@@@@#######@#.."
)

BANNER_CFG=(
"     .#........    ........            ..."
"     .#####.####################.....##@@."
"      ####@##.....###.......########@@@##"
"       ####...................#...######"
"       ....................#...#...####."
"        ...........#.......##...#.####."
"        ......##..##.......#@#.###.###."
"       .#..#..###.##....#.########.####"
"       .#..##.###.#####.#.#####@@######"
"       .#..##.@@@@@@@######@@@@@@@#..##."
"        ##...###@@##............ #.. .##"
"       .#. .####                ####...."
"          .#.##@@.           ..@@#.#..    ."
"            ####@@@@#..  ..#@@@@#..#."
"   .        ##.#@@@@@######@@@@#...@#"
"  .         .@..###..###########..#@."
" .        ..###...           .##.#@..          ."
"....       ...#@.#.          .#.###..         .."
". ....     ....###@.         #..##...        .."
)

BANNER_DONE=(
"         ### #########"
"      ## #       #  ##"
"     ##      ##  ######"
"    ##    ####     #####"
"    #     ####  ####    #"
"    ##                  #"
"    ##               # ##"
"    ##              ##"
"    ###   ##############"
" ####                   ###"
"##              ########  ##"
"#   ##         #       ### #"
"#   ##        #         ## #"
" #  ##        #          ###"
"  ## #        #         ##"
"     #        ##       ###"
"######         ##########"
"### ##           ###   ##"
"   ##      ####### #####"
"    ###### #     #######"
)

mode_banner() {
    local name="BANNER_AUTO"
    case "${CFG[mode]:-auto}" in
        lite)   name="BANNER_LITE" ;;
        manual) name="BANNER_CFG" ;;
    esac
    local -n _banner_ref="$name"
    local _line
    for _line in "${_banner_ref[@]}"; do
        printf '    %s\n' "$_line"
    done
}

# ── 页面函数 ──

page_welcome() {
    dialog --title "$(t "Arch Linux 安装向导")" --msgbox "
    $(t "Arch Linux 图形化安装向导")
    ==========================

    $(t "欢迎使用 Arch Linux 安装向导！")

    $(t "重要提示"):
    $(t "- 请确保已备份所有重要数据")
    $(t "- 本向导会格式化目标磁盘")
    $(t "- 建议在虚拟机中先行测试")

    $(t "支持三种安装模式"):
    $(t "[AUTO] 自动安装 -> 一键傻瓜式")
    $(t "[LITE] 精简安装 -> GNOME + 中文 + 输入法 + 上网 + WorkBuddy")
    $(t "[CFG]  手动安装 -> 逐步自定义")
" 21 68

    local choice=$(menu_box "$(t "选择安装模式")" "$(t "请选择安装模式:")" \
        "auto" "$(t "[AUTO] 自动安装 - 一键完成，默认配置")" \
        "lite" "$(t "[LITE] 精简安装 - GNOME + 中文 + 输入法 + 上网 + WorkBuddy")" \
        "manual" "$(t "[CFG] 手动安装 - 逐步自定义")")

    CFG[mode]="$choice"
}

# 选完模式先单独展示该模式专属点阵图，避免撑爆 24 行终端的确认页
page_mode_banner() {
    local mode_name
    case "${CFG[mode]}" in
        lite)   mode_name="[LITE] $(t "精简安装")" ;;
        manual) mode_name="[CFG] $(t "逐步自定义")" ;;
        *)      mode_name="[AUTO] $(t "全自动一键安装")" ;;
    esac
    dialog --title "$mode_name" --msgbox "
$(mode_banner)

    $mode_name
" 24 58 || exit 0
}

# 当前目标系统语言的可读名称（用于确认页与摘要）
lang_display() {
    case "${CFG[locale]}" in
        zh_CN.UTF-8) printf '%s' "$(t "简体中文")" ;;
        *)           printf '%s' "$(t "英文")" ;;
    esac
}

# 自动 / 精简模式的目标系统语言选择（英文或简体中文）
page_quick_lang() {
    local choice
    if [[ "${CFG[mode]}" == "lite" ]]; then
        choice=$(menu_box "$(t "系统语言")" "$(t "选择系统语言:")" \
            "zh_CN.UTF-8" "$(t "简体中文") (zh_CN.UTF-8)" \
            "en_US.UTF-8" "$(t "英文") (en_US.UTF-8)")
    else
        choice=$(menu_box "$(t "系统语言")" "$(t "选择系统语言:")" \
            "en_US.UTF-8" "$(t "英文") (en_US.UTF-8)" \
            "zh_CN.UTF-8" "$(t "简体中文") (zh_CN.UTF-8)")
    fi
    [[ -n "$choice" ]] && CFG[locale]="$choice"
}

page_hw_detect() {
    local cpu=$(detect_cpu)
    local gpu=$(detect_gpu)
    local audio=$(detect_audio)
    local wifi=$(detect_wireless)
    local bt=$(detect_bluetooth)
    local tp=$(detect_touchpad)
    local laptop=$(detect_laptop)
    local mem=$(detect_memory)

    dialog --title "$(t "硬件检测")" --msgbox "
    $(t "硬件检测报告")
    ============

    $cpu
    $(t "内存"):    $mem
    $(t "显卡"):    $gpu
    $(t "声卡"):    $audio
    $(t "无线"):    $wifi
    $(t "蓝牙"):    $bt
    $(t "触摸板"):  $tp
    $(t "笔记本"):  $laptop

    $(t "向导将根据检测结果推荐驱动方案。")
" 18 65
}

page_dual_boot_check() {
    local warnings=$(detect_dual_boot)

    if [[ -n "$warnings" ]]; then
        beep 3
        dialog --title "$(t "[!!!] 双系统检测警告")" --msgbox "
    $(t "[!!!] 警告：检测到双系统！")

    $warnings

    $(t "继续安装可能导致其他系统无法启动！")
    $(t "请务必确认你知道自己在做什么！")

    $(t "下一步需要输入确认信息。")
" 20 65

        if ! dialog --title "$(t "覆盖安装确认")" --yesno "
    $(t "检测到其他系统，是否覆盖安装？")

    $warnings

    $(t "选择 [否] 将取消安装，保留现有系统和数据。")
" 18 65; then
            dialog --title "$(t "已取消")" --msgbox "$(t "安装已取消。")" 8 40
            exit 0
        fi

        local confirm=$(input_box "$(t "确认")" "$(t "请输入 I KNOW 以确认继续:")" "")
        if [[ "$confirm" != "I KNOW" ]]; then
            dialog --title "$(t "错误")" --msgbox "$(t "确认失败！必须输入 I KNOW（全大写）才能继续。")" 8 50
            exit 1
        fi
    else
        dialog --title "$(t "[OK] 双系统检测")" --msgbox "$(t "未检测到双系统，可以继续安装。")" 8 50
    fi
}

page_disk_select() {
    local disks=()
    while IFS='|' read -r dev size model; do
        [[ -n "$dev" ]] || continue
        disks+=("$dev" "$size - $model")
    done <<< "$(get_disks)"

    if [[ ${#disks[@]} -eq 0 ]]; then
        dialog --title "$(t "错误")" --msgbox "$(t "未检测到磁盘！")" 8 40
        exit 1
    fi

    CFG[disk]=$(menu_box "$(t "选择磁盘")" "$(t "请选择要安装 Arch 的目标磁盘:")" "${disks[@]}")
}

page_partition() {
    local choice=$(menu_box "$(t "分区方案")" "$(t "选择分区方式:")" \
        "auto" "$(t "自动分区 - EFI(512M) + Swap(8G) + Root(剩余)")" \
        "custom" "$(t "自定义分区大小")" \
        "cfdisk" "$(t "手动分区 - 使用 cfdisk 自行划分")")

    CFG[scheme]="$choice"

    if [[ "$choice" == "custom" ]]; then
        CFG[efi_size]=$(input_box "$(t "EFI 分区")" "$(t "EFI 分区大小 (如 512M):")" "512M")
        CFG[swap_size]=$(input_box "$(t "Swap 分区")" "$(t "Swap 分区大小 (如 8G):")" "8G")
        CFG[root_size]=$(input_box "$(t "Root 分区")" "$(t "Root 分区大小 (输 max 表示剩余全部):")" "max")
        CFG[home_size]=$(input_box "$(t "Home 分区")" "$(t "Home 分区大小 (不需要输 none):")" "none")
    elif [[ "$choice" == "cfdisk" ]]; then
        dialog --title "$(t "手动分区")" --msgbox "
$(t "请先执行"): cfdisk ${CFG[disk]}
$(t "然后按如下挂载点挂载后再运行生成的安装脚本"):
  Root -> /mnt
  EFI  -> /mnt/boot/efi
  Swap -> swapon
" 14 60
    fi
}

page_format_confirm() {
    if ! dialog --title "$(t "[!] 格式化确认")" --yesno "
    $(t "即将格式化磁盘"): ${CFG[disk]}
    $(t "分区方案"): ${CFG[scheme]}

    $(t "[!] 警告：此操作将清除磁盘上所有数据！")
    $(t "[!] 所有数据将不可恢复！")

    $(t "是否确认继续？")
" 15 60; then
        dialog --title "$(t "已取消")" --msgbox "$(t "安装已取消。")" 8 40
        exit 0
    fi

    local fs=$(menu_box "$(t "文件系统")" "$(t "选择 Root 分区文件系统:")" \
        "ext4" "$(t "ext4 - 推荐，稳定可靠")" \
        "btrfs" "$(t "btrfs - 高级功能，支持快照")" \
        "xfs" "$(t "xfs - 大文件性能优秀")")
    CFG[filesystem]="$fs"
}

page_system_config() {
    while true; do
        CFG[hostname]=$(input_box "$(t "主机名")" "$(t "设置主机名:")" "${CFG[hostname]}")
        [[ "${CFG[hostname]}" =~ ^[a-zA-Z0-9][a-zA-Z0-9._-]*$ ]] && break
        dialog --title "$(t "错误")" --msgbox "$(t "主机名不合法：仅允许字母、数字、点、横线和下划线，且不能以符号开头。")" 8 55
    done
    while true; do
        CFG[username]=$(input_box "$(t "用户名")" "$(t "设置用户名:")" "${CFG[username]}")
        [[ "${CFG[username]}" =~ ^[a-z_][a-z0-9_-]*$ ]] && break
        dialog --title "$(t "错误")" --msgbox "$(t "用户名不合法：需以小写字母或下划线开头，仅允许小写字母、数字、下划线和横线。")" 8 55
    done

    while true; do
        local pw1=$(password_box "$(t "用户密码")" "$(t "设置用户密码:")")
        local pw2=$(password_box "$(t "确认密码")" "$(t "再次输入用户密码:")")

        if [[ "$pw1" != "$pw2" ]]; then
            dialog --title "$(t "错误")" --msgbox "$(t "两次输入的密码不一致！请重新输入。")" 8 50
        elif [[ -z "$pw1" ]]; then
            dialog --title "$(t "错误")" --msgbox "$(t "密码不能为空！")" 8 40
        else
            CFG[password]="$pw1"
            break
        fi
    done

    local root_pw=$(password_box "$(t "Root 密码")" "$(t "设置 Root 密码 (留空则与用户密码相同):")")
    if [[ -z "$root_pw" ]]; then
        CFG[root_password]="${CFG[password]}"
    else
        CFG[root_password]="$root_pw"
    fi

    CFG[timezone]=$(menu_box "$(t "时区")" "$(t "选择时区:")" \
        "Asia/Shanghai" "$(t "上海 (中国)")" \
        "Asia/Hong_Kong" "$(t "中国香港 (Hong Kong, China)")" \
        "Asia/Taipei" "$(t "中国台北 (Taipei, China)")" \
        "Asia/Tokyo" "$(t "东京")" \
        "Europe/London" "$(t "伦敦")" \
        "America/New_York" "$(t "纽约")")

    CFG[locale]=$(menu_box "$(t "系统语言")" "$(t "选择系统语言:")" \
        "zh_CN.UTF-8" "$(t "简体中文")" \
        "zh_TW.UTF-8" "$(t "繁体中文")" \
        "en_US.UTF-8" "$(t "英文")" \
        "ja_JP.UTF-8" "$(t "日文")" \
        "ko_KR.UTF-8" "$(t "韩文")")
}

page_desktop() {
    CFG[de]=$(menu_box "$(t "桌面环境")" "$(t "选择桌面环境:")" \
        "gnome" "$(t "GNOME - 简洁现代，适合新手")" \
        "kde" "$(t "KDE Plasma - 功能丰富，高度定制")" \
        "xfce" "$(t "XFCE - 轻量稳定")" \
        "hyprland" "$(t "Hyprland - Wayland 平铺，极客首选")" \
        "none" "$(t "不安装桌面 - 仅基础系统")")

    local pkgs=$(checklist_box "$(t "额外软件")" "$(t "选择要安装的额外软件:")" \
        "browser" "$(t "浏览器 (Firefox)")" on \
        "editor" "$(t "编辑器 (Vim/Nano)")" on \
        "media" "$(t "多媒体 (VLC/MPV)")" off \
        "office" "$(t "办公套件 (LibreOffice)")" off \
        "gaming" "$(t "游戏工具 (Steam/Lutris)")" off)

    [[ "$pkgs" == *"browser"* ]] && CFG[pkg_browser]="yes" || CFG[pkg_browser]="no"
    [[ "$pkgs" == *"editor"* ]] && CFG[pkg_editor]="yes" || CFG[pkg_editor]="no"
    [[ "$pkgs" == *"media"* ]] && CFG[pkg_media]="yes" || CFG[pkg_media]="no"
    [[ "$pkgs" == *"office"* ]] && CFG[pkg_office]="yes" || CFG[pkg_office]="no"
    [[ "$pkgs" == *"gaming"* ]] && CFG[pkg_gaming]="yes" || CFG[pkg_gaming]="no"
}

page_driver() {
    local gpu=$(detect_gpu)

    local drivers=$(checklist_box "$(t "驱动选择")" "$(t "根据硬件检测，选择要安装的驱动:")" \
        "gpu" "$(t "显卡驱动") ($gpu)" on \
        "audio" "$(t "声卡驱动 (ALSA/PipeWire)")" on \
        "wifi" "$(t "无线网卡驱动")" on \
        "bt" "$(t "蓝牙驱动")" on \
        "touchpad" "$(t "触摸板驱动")" on \
        "tlp" "$(t "笔记本电源管理 (TLP)")" on \
        "printer" "$(t "打印机驱动 (CUPS)")" off \
        "camera" "$(t "摄像头驱动 (V4L)")" off \
        "wine" "$(t "Wine 兼容层 + Lutris")" on)

    [[ "$drivers" == *"audio"* ]] && CFG[install_audio]="yes" || CFG[install_audio]="no"
    [[ "$drivers" == *"wifi"* ]] && CFG[install_wifi]="yes" || CFG[install_wifi]="no"
    [[ "$drivers" == *"bt"* ]] && CFG[install_bt]="yes" || CFG[install_bt]="no"
    [[ "$drivers" == *"touchpad"* ]] && CFG[install_touchpad]="yes" || CFG[install_touchpad]="no"
    [[ "$drivers" == *"tlp"* ]] && CFG[install_tlp]="yes" || CFG[install_tlp]="no"
    [[ "$drivers" == *"printer"* ]] && CFG[install_printer]="yes" || CFG[install_printer]="no"
    [[ "$drivers" == *"camera"* ]] && CFG[install_camera]="yes" || CFG[install_camera]="no"
    [[ "$drivers" == *"wine"* ]] && CFG[install_wine]="yes" || CFG[install_wine]="no"
}

page_network() {
    CFG[mirror]=$(menu_box "$(t "镜像源")" "$(t "选择软件源:")" \
        "china" "$(t "中国镜像 (清华/中科大/阿里)")" \
        "official" "$(t "官方镜像")")
}

page_confirm() {
    local summary="
    $(t "安装配置摘要")
    ============

    $(t "目标磁盘"):   ${CFG[disk]}
    $(t "分区方案"):   ${CFG[scheme]}
    $(t "文件系统"):   ${CFG[filesystem]}
    $(t "主机名"):     ${CFG[hostname]}
    $(t "用户名"):     ${CFG[username]}
    $(t "时区"):       ${CFG[timezone]}
    $(t "语言"):       ${CFG[locale]}
    $(t "桌面环境"):   ${CFG[de]}
    $(t "镜像源"):     ${CFG[mirror]}

    $(t "[!] 警告：此操作将格式化") ${CFG[disk]}!
"

    if ! dialog --title "$(t "安装确认")" --yesno "$summary" 20 60; then
        dialog --title "$(t "已取消")" --msgbox "$(t "安装已取消。")" 8 40
        exit 0
    fi
}

# ── 脚本生成 ──

# 将容量字符串（512M / 8G / 2T / 纯数字 MiB）转为 MiB
size_to_mib() {
    local s="${1,,}"
    s="${s// /}"
    local num unit
    if [[ "$s" =~ ^([0-9]+)([mgt])(i?b)?$ ]]; then
        num="${BASH_REMATCH[1]}"
        unit="${BASH_REMATCH[2]}"
        case "$unit" in
            m) echo "$num" ;;
            g) echo "$((num * 1024))" ;;
            t) echo "$((num * 1024 * 1024))" ;;
        esac
        return 0
    elif [[ "$s" =~ ^[0-9]+$ ]]; then
        echo "$s"
        return 0
    fi
    return 1
}

# NVMe / MMC / loop 分区名带 p 后缀（nvme0n1 -> nvme0n1p1）
part_dev() {
    local disk="$1" num="$2"
    if [[ "$disk" =~ (nvme[0-9]+n[0-9]+|mmcblk[0-9]+|loop[0-9]+|nbd[0-9]+)$ ]]; then
        echo "${disk}p${num}"
    else
        echo "${disk}${num}"
    fi
}

# POSIX sh 单引号转义（安全嵌入密码等任意字符串）
sh_quote() {
    local s="$1"
    s="${s//\'/\'\\\'\'}"
    printf "'%s'" "$s"
}

generate_script() {
    rm -f /tmp/arch-install.sh
    local disk="${CFG[disk]}"
    local fs="${CFG[filesystem]}"
    local p1 p2 p3 p4
    p1=$(part_dev "$disk" 1)
    p2=$(part_dev "$disk" 2)
    p3=$(part_dev "$disk" 3)
    p4=$(part_dev "$disk" 4)

    # 自动/精简模式使用默认密码 arch
    if [[ "${CFG[mode]}" == "auto" || "${CFG[mode]}" == "lite" ]]; then
        CFG[password]="arch"
        CFG[root_password]="arch"
    fi

    # 精简安装预设：GNOME + 中文 + 输入法 + 基础联网 + WorkBuddy
    if [[ "${CFG[mode]}" == "lite" ]]; then
        CFG[de]="gnome"
        [[ -n "${CFG[locale]:-}" ]] || CFG[locale]="zh_CN.UTF-8"
        CFG[scheme]="auto"
        CFG[filesystem]="ext4"
        CFG[efi_size]="512M"
        CFG[swap_size]="8G"
        CFG[root_size]="max"
        CFG[home_size]="none"
        CFG[mirror]="china"
        CFG[username]="user"
        CFG[hostname]="arch-pc"
        CFG[install_audio]="yes"
        CFG[install_wifi]="yes"
        CFG[install_bt]="no"
        CFG[install_touchpad]="no"
        CFG[install_tlp]="no"
        CFG[install_printer]="no"
        CFG[install_camera]="no"
        CFG[install_wine]="no"
        CFG[pkg_browser]="yes"
        CFG[pkg_editor]="no"
        CFG[pkg_media]="no"
        CFG[pkg_office]="no"
        CFG[pkg_gaming]="no"
    fi

    # 按硬件选择固件子包，避免全量 linux-firmware 拉几百 MB 无用固件
    local firmware_pkgs="linux-firmware-whence linux-firmware-realtek linux-firmware-other"
    local pci_txt=$(lspci -nn 2>/dev/null || true)
    echo "$pci_txt" | grep -qiE "amd|ati|radeon" && firmware_pkgs="$firmware_pkgs linux-firmware-amdgpu linux-firmware-radeon"
    echo "$pci_txt" | grep -qi "intel" && firmware_pkgs="$firmware_pkgs linux-firmware-intel"
    echo "$pci_txt" | grep -qi "nvidia" && firmware_pkgs="$firmware_pkgs linux-firmware-nvidia"
    echo "$pci_txt" | grep -qiE "mediatek|mt76" && firmware_pkgs="$firmware_pkgs linux-firmware-mediatek"
    echo "$pci_txt" | grep -qiE "broadcom|atheros|qualcomm" && firmware_pkgs="$firmware_pkgs linux-firmware-broadcom linux-firmware-atheros"
    [[ "$firmware_pkgs" == "linux-firmware-whence linux-firmware-realtek linux-firmware-other" ]] && firmware_pkgs="linux-firmware"

    # 构建包列表（仅使用官方仓库软件包）
    local gpu_pkgs=""
    local gpu=$(detect_gpu)
    if [[ "$gpu" == *"NVIDIA"* ]]; then
        gpu_pkgs="nvidia nvidia-utils nvidia-settings nvidia-prime"
    elif [[ "$gpu" == *"AMD"* ]]; then
        gpu_pkgs="mesa vulkan-radeon xf86-video-amdgpu libva-mesa-driver"
    elif [[ "$gpu" == *"Intel"* ]]; then
        gpu_pkgs="mesa vulkan-intel xf86-video-intel intel-media-driver"
    fi

    local audio_pkgs=""
    [[ "${CFG[install_audio]}" == "yes" ]] && audio_pkgs="alsa-utils alsa-plugins pipewire pipewire-pulse pipewire-alsa pipewire-jack wireplumber pavucontrol"

    local wifi_pkgs=""
    [[ "${CFG[install_wifi]}" == "yes" ]] && wifi_pkgs="wireless_tools wpa_supplicant iwd wireless-regdb broadcom-wl-dkms"

    local bt_pkgs=""
    [[ "${CFG[install_bt]}" == "yes" ]] && bt_pkgs="bluez bluez-utils"

    local tp_pkgs=""
    [[ "${CFG[install_touchpad]}" == "yes" ]] && tp_pkgs="xf86-input-libinput xf86-input-synaptics"

    local tlp_pkgs=""
    [[ "${CFG[install_tlp]}" == "yes" && "$(detect_laptop)" == "$(t "是")" ]] && tlp_pkgs="tlp tlp-rdw acpi_call"

    local print_pkgs=""
    [[ "${CFG[install_printer]}" == "yes" ]] && print_pkgs="cups cups-pdf hplip system-config-printer"

    local cam_pkgs=""
    [[ "${CFG[install_camera]}" == "yes" ]] && cam_pkgs="v4l-utils cheese"

    local wine_pkgs=""
    [[ "${CFG[install_wine]}" == "yes" ]] && wine_pkgs="wine wine-mono wine-gecko winetricks lutris gamemode lib32-gamemode"

    local extra_pkgs=""
    [[ "${CFG[pkg_browser]}" == "yes" ]] && extra_pkgs="$extra_pkgs firefox firefox-i18n-zh-cn"
    [[ "${CFG[pkg_editor]}" == "yes" ]] && extra_pkgs="$extra_pkgs nano vim neovim"
    [[ "${CFG[pkg_media]}" == "yes" ]] && extra_pkgs="$extra_pkgs vlc mpv ffmpeg"
    [[ "${CFG[pkg_office]}" == "yes" ]] && extra_pkgs="$extra_pkgs libreoffice-still libreoffice-still-zh-cn"
    [[ "${CFG[pkg_gaming]}" == "yes" ]] && extra_pkgs="$extra_pkgs steam lutris mangohud"
    extra_pkgs="${extra_pkgs# }"

    local de_pkgs=""
    case "${CFG[de]}" in
        gnome) de_pkgs="gnome gnome-tweaks gdm" ;;
        kde) de_pkgs="plasma plasma-wayland-session kde-applications sddm" ;;
        xfce) de_pkgs="xfce4 xfce4-goodies lightdm lightdm-gtk-greeter" ;;
        hyprland) de_pkgs="hyprland waybar rofi-wayland swww kitty thunar dolphin xdg-desktop-portal-hyprland" ;;
    esac

    local lite_pkgs=""
    local wb_block=""
    local lite_cfg_block=""
    local ime_cfg_block=""
    local ime_pkgs=""
    if [[ "${CFG[locale]}" == "zh_CN.UTF-8" ]]; then
        ime_pkgs="fcitx5 fcitx5-chinese-addons fcitx5-configtool fcitx5-gtk fcitx5-qt firefox-i18n-zh-cn"
        read -r -d '' ime_cfg_block <<'IME_CFG' || true
# Chinese input method environment (fcitx5) and autostart
mkdir -p /etc/environment.d /etc/xdg/autostart
cat > /etc/environment.d/99-fcitx.conf << 'IME'
GTK_IM_MODULE=fcitx
QT_IM_MODULE=fcitx
XMODIFIERS=@im=fcitx
INPUT_METHOD=fcitx
SDL_IM_MODULE=fcitx
GLIB_IM_MODULE=fcitx
IME
cat > /etc/xdg/autostart/fcitx5.desktop << 'AUTO'
[Desktop Entry]
Type=Application
Name=Fcitx5 Input Method
Exec=/usr/bin/fcitx5
Terminal=false
NoDisplay=true
X-GNOME-Autostart-enabled=true
AUTO
IME_CFG
    fi
    if [[ "${CFG[mode]}" == "lite" ]]; then
        lite_pkgs="fuse2"

        read -r -d '' wb_block <<'WB' || true
# Download WorkBuddy AppImage from official Tencent CDN (non-fatal on failure)
echo "[APP] Downloading WorkBuddy..."
wb_avail=$(df -m /mnt | awk 'NR==2{print $4}')
if (( wb_avail < 1024 )); then
    echo "[!] Not enough space for WorkBuddy (${wb_avail} MiB); run install-workbuddy after boot"
else
mkdir -p /mnt/opt/workbuddy
WB_JSON=$(curl -sL --max-time 15 "https://copilot.tencent.com/v2/update?platform=workbuddy-linux-x64-deb" || true)
WB_VER=$(printf '%s' "$WB_JSON" | grep -o '"version":"[^"]*"' | head -1 | cut -d'"' -f4)
WB_DEB=$(printf '%s' "$WB_JSON" | grep -o '"url":"[^"]*"' | head -1 | cut -d'"' -f4)
WB_HASH="${WB_DEB##*-}"
WB_HASH="${WB_HASH%.deb}"
if [[ -n "$WB_VER" && -n "$WB_HASH" ]]; then
    curl -fL --retry 2 --max-time 900 -o /mnt/opt/workbuddy/WorkBuddy.AppImage \
        "https://download.codebuddy.cn/workbuddy/saas/linux-x64/WorkBuddy-linux-x64-${WB_VER}-${WB_HASH}.AppImage" || true
fi
if [[ -s /mnt/opt/workbuddy/WorkBuddy.AppImage ]]; then
    chmod 755 /mnt/opt/workbuddy/WorkBuddy.AppImage
    echo "[OK] WorkBuddy AppImage downloaded"
else
    echo "[!] WorkBuddy download failed; run install-workbuddy after boot"
fi
fi
WB

        read -r -d '' lite_cfg_block <<'LITE' || true
mkdir -p /usr/local/bin /usr/share/applications
cat > /usr/share/applications/workbuddy.desktop << 'DESK' 
[Desktop Entry]
Name=WorkBuddy
Comment=Tencent WorkBuddy AI Agent
Exec=/opt/workbuddy/WorkBuddy.AppImage --appimage-extract-and-run
Icon=workbuddy
Terminal=false
Type=Application
Categories=Office;Development;
DESK
cat > /usr/local/bin/install-workbuddy << 'WBINSTALL'
#!/bin/bash
set -e
mkdir -p /opt/workbuddy
WB_JSON=$(curl -sL --max-time 15 "https://copilot.tencent.com/v2/update?platform=workbuddy-linux-x64-deb")
WB_VER=$(printf '%s' "$WB_JSON" | grep -o '"version":"[^"]*"' | head -1 | cut -d'"' -f4)
WB_DEB=$(printf '%s' "$WB_JSON" | grep -o '"url":"[^"]*"' | head -1 | cut -d'"' -f4)
WB_HASH="${WB_DEB##*-}"
WB_HASH="${WB_HASH%.deb}"
curl -fL --retry 2 --max-time 900 -o /opt/workbuddy/WorkBuddy.AppImage \
    "https://download.codebuddy.cn/workbuddy/saas/linux-x64/WorkBuddy-linux-x64-${WB_VER}-${WB_HASH}.AppImage"
chmod 755 /opt/workbuddy/WorkBuddy.AppImage
echo "WorkBuddy installed: /opt/workbuddy/WorkBuddy.AppImage"
echo "AUR alternative: yay -S workbuddy-agent"
WBINSTALL
chmod 755 /usr/local/bin/install-workbuddy
LITE
    fi
    local cfg_extra_block="${ime_cfg_block}"
    [[ "${CFG[mode]}" == "lite" ]] && cfg_extra_block="${cfg_extra_block}${lite_cfg_block}"

    local dm_enable=""
    [[ "${CFG[de]}" == "gnome" ]] && dm_enable="systemctl enable gdm"
    [[ "${CFG[de]}" == "kde" ]] && dm_enable="systemctl enable sddm"
    [[ "${CFG[de]}" == "xfce" ]] && dm_enable="systemctl enable lightdm"

    local mirror_block=""
    if [[ "${CFG[mirror]}" == "china" ]]; then
        mirror_block="cat > /etc/pacman.d/mirrorlist << 'MIRROR'
Server = https://mirrors.tuna.tsinghua.edu.cn/archlinux/\$repo/os/\$arch
Server = https://mirrors.ustc.edu.cn/archlinux/\$repo/os/\$arch
Server = https://mirrors.aliyun.com/archlinux/\$repo/os/\$arch
MIRROR"
    fi

    # 按方案与用户填写的容量生成分区命令
    local part_cmd=""
    if [[ "${CFG[scheme]}" == "auto" || "${CFG[scheme]}" == "custom" ]]; then
        local efi_mib swap_mib root_mib="max" home_mib=""
        efi_mib=$(size_to_mib "${CFG[efi_size]}") || { echo "Invalid EFI size: ${CFG[efi_size]}" >&2; return 1; }
        swap_mib=$(size_to_mib "${CFG[swap_size]}") || { echo "Invalid Swap size: ${CFG[swap_size]}" >&2; return 1; }
        if [[ -n "${CFG[root_size]:-}" && "${CFG[root_size]}" != "max" ]]; then
            root_mib=$(size_to_mib "${CFG[root_size]}") || { echo "Invalid Root size: ${CFG[root_size]}" >&2; return 1; }
        fi
        if [[ -n "${CFG[home_size]:-}" && "${CFG[home_size]}" != "none" ]]; then
            home_mib=$(size_to_mib "${CFG[home_size]}") || { echo "Invalid Home size: ${CFG[home_size]}" >&2; return 1; }
        fi

        local disk_bytes disk_mib
        disk_bytes=$(lsblk -b -dn -o SIZE "$disk" 2>/dev/null | head -1)
        if [[ -z "$disk_bytes" && -r "/sys/block/$(basename "$disk")/size" ]]; then
            disk_bytes=$(( $(cat "/sys/block/$(basename "$disk")/size") * 512 ))
        fi
        disk_mib=$(( ${disk_bytes:-0} / 1024 / 1024 ))
        if (( disk_mib < p1_mib + swap_mib + 2048 )); then
            echo "Disk $disk too small or size undetectable (${disk_mib} MiB)" >&2
            return 1
        fi

        # Legacy BIOS + GPT needs a BIOS Boot partition for GRUB core.img
        local uefi_boot=0
        [[ -d /sys/firmware/efi ]] && uefi_boot=1
        local p1_mib="$efi_mib"
        (( uefi_boot )) || p1_mib=2

        local efi_start=1
        local efi_end=$((efi_start + p1_mib))
        local swap_start=$efi_end
        local swap_end=$((swap_start + swap_mib))
        local root_start=$swap_end
        local root_end="100%"
        local use_home="no"

        if [[ -n "$home_mib" ]]; then
            if [[ "$root_mib" == "max" ]]; then
                root_end=$((disk_mib - home_mib - 1))
            else
                root_end=$((root_start + root_mib))
            fi
            use_home="yes"
        elif [[ "$root_mib" != "max" ]]; then
            root_end=$((root_start + root_mib))
        fi

        if [[ "$root_end" != "100%" ]] && (( root_end <= root_start )); then
            echo "Partition sizes exceed disk capacity (${disk_mib} MiB)" >&2
            return 1
        fi

        local root_end_str
        if [[ "$root_end" == "100%" ]]; then
            root_end_str="100%"
        else
            root_end_str="${root_end}MiB"
        fi

        if (( uefi_boot )); then
            part_cmd="parted -s '$disk' mklabel gpt
parted -s '$disk' mkpart primary ${efi_start}MiB ${efi_end}MiB
parted -s '$disk' set 1 esp on
parted -s '$disk' mkpart primary ${swap_start}MiB ${swap_end}MiB
parted -s '$disk' mkpart primary ${root_start}MiB ${root_end_str}
mkfs.fat -F32 '$p1'
mkswap '$p2'
mkfs.${fs} '$p3'
mount '$p3' /mnt
mkdir -p /mnt/boot/efi
mount '$p1' /mnt/boot/efi
swapon '$p2'"
        else
            part_cmd="parted -s '$disk' mklabel gpt
parted -s '$disk' mkpart primary ${efi_start}MiB ${efi_end}MiB
parted -s '$disk' set 1 bios_grub on
parted -s '$disk' mkpart primary ${swap_start}MiB ${swap_end}MiB
parted -s '$disk' mkpart primary ${root_start}MiB ${root_end_str}
mkswap '$p2'
mkfs.${fs} '$p3'
mount '$p3' /mnt
swapon '$p2'"
        fi
        if [[ "$use_home" == "yes" ]]; then
            part_cmd="${part_cmd}
mkfs.${fs} '$p4'
mkdir -p /mnt/home
mount '$p4' /mnt/home"
        fi
    else
        part_cmd="# Manual partitioning - run: cfdisk $disk
# Then mount root to /mnt, EFI partition to /mnt/boot/efi, and run swapon before executing this script"
    fi

    # 在生成阶段把条件展开成字面命令，避免安装脚本里出现未定义变量
    local svc_lines=""
    [[ "${CFG[install_bt]}" == "yes" ]] && svc_lines="${svc_lines}systemctl enable bluetooth"$'\n'
    [[ "${CFG[install_printer]}" == "yes" ]] && svc_lines="${svc_lines}systemctl enable cups"$'\n'
    [[ "${CFG[install_tlp]}" == "yes" && "$(detect_laptop)" == "$(t "是")" ]] && svc_lines="${svc_lines}systemctl enable tlp"$'\n'

    local de_line=""
    [[ -n "$de_pkgs" ]] && de_line="pacman -S --needed --noconfirm $de_pkgs"
    local extra_line=""
    [[ -n "$extra_pkgs" ]] && extra_line="pacman -S --needed --noconfirm $extra_pkgs"
    local wine_cfg=""
    [[ "${CFG[install_wine]}" == "yes" ]] && wine_cfg="sudo -u ${CFG[username]} env HOME=/home/${CFG[username]} bash -c 'winetricks corefonts vcrun2019 dotnet48 dxvk 2>/dev/null || true'"

    local root_pw_q user_pw_q
    root_pw_q=$(sh_quote "${CFG[root_password]}")
    user_pw_q=$(sh_quote "${CFG[password]}")

    # 生成脚本开头打印当前模式的点阵横幅（纯 ASCII，无引号冲突）
    local banner_arr=("${BANNER_AUTO[@]}")
    case "${CFG[mode]}" in
        lite)   banner_arr=("${BANNER_LITE[@]}") ;;
        manual) banner_arr=("${BANNER_CFG[@]}") ;;
    esac
    local banner_echo="" bl
    for bl in "${banner_arr[@]}"; do
        banner_echo+="echo '${bl}'"$'\n'
    done
    local banner_done_echo=""
    for bl in "${BANNER_DONE[@]}"; do
        banner_done_echo+="echo '${bl}'"$'\n'
    done

    cat > /tmp/arch-install.sh << EOF
#!/bin/bash
# ============================================================
# Arch Linux Install Script
# Generated: $(date)
# Config: ${CFG[username]}@${CFG[hostname]} / ${CFG[de]} / ${CFG[locale]}
# ============================================================

set -e

$banner_echo
echo ""

error_handler() {
    echo "[!] ERROR at line \$1" >&2
    echo "[\$(date)] Line \$1: \$2" >> /tmp/arch-install-error.log
    exit 1
}
trap 'error_handler \$LINENO "\$BASH_COMMAND"' ERR

echo "[AUTO] Arch Linux installation starting..."

# 1. Basic settings
echo "[NET] Setting up network..."
timedatectl set-ntp true || true

# 2. Mirror source and multilib
echo "[MIRROR] Configuring mirror source..."
$mirror_block
awk '
    /^#?\\[multilib\\]/ { in_ml=1; sub(/^#/, ""); print; next }
    in_ml && /^#?Include/ { sub(/^#/, ""); in_ml=0; print; next }
    { print }
' /etc/pacman.conf > /etc/pacman.conf.tmp && mv /etc/pacman.conf.tmp /etc/pacman.conf
pacman -Sy

# 3. Partitioning
echo "[DISK] Partitioning $disk..."
$part_cmd

echo "[OK] Partitioning complete"

# 4. Install base system
# Keep pacman cache on target disk: Live ISO / is tmpfs in RAM and too small
mkdir -p /mnt/var/cache/pacman/pkg
avail_mib=\$(df -m /mnt | awk 'NR==2{print \$4}')
if (( avail_mib < 5120 )); then
    echo "[!] ERROR: /mnt free space is \${avail_mib} MiB, need at least 5120 MiB" >&2
    exit 1
fi
echo "[PKG] Installing base system (may take 10-30 minutes)..."
pacstrap /mnt base base-devel linux $firmware_pkgs linux-headers \\
    grub efibootmgr os-prober networkmanager vim nano git curl wget \\
    man-db man-pages texinfo bash-completion \\
    noto-fonts-cjk noto-fonts-emoji \\
    xdg-utils xdg-user-dirs reflector pacman-contrib \\
    zram-generator ufw firewalld \\
    $gpu_pkgs $audio_pkgs $wifi_pkgs $bt_pkgs $tp_pkgs $tlp_pkgs $print_pkgs $cam_pkgs $wine_pkgs $lite_pkgs $ime_pkgs

# 5. fstab
genfstab -U /mnt > /mnt/etc/fstab

$wb_block

# 6. Chroot
echo "[CFG] Configuring system..."
arch-chroot /mnt /bin/bash << 'CHROOT'

# Enable multilib in target system too
awk '
    /^#?\\[multilib\\]/ { in_ml=1; sub(/^#/, ""); print; next }
    in_ml && /^#?Include/ { sub(/^#/, ""); in_ml=0; print; next }
    { print }
' /etc/pacman.conf > /etc/pacman.conf.tmp && mv /etc/pacman.conf.tmp /etc/pacman.conf
pacman -Sy

ln -sf /usr/share/zoneinfo/${CFG[timezone]} /etc/localtime
hwclock --systohc

echo "${CFG[locale]} UTF-8" >> /etc/locale.gen
locale-gen
echo "LANG=${CFG[locale]}" > /etc/locale.conf

echo "${CFG[hostname]}" > /etc/hostname
cat > /etc/hosts << 'HOSTS'
127.0.0.1   localhost
::1         localhost
127.0.1.1   ${CFG[hostname]}.localdomain  ${CFG[hostname]}
HOSTS

printf '%s\n' root:${root_pw_q} | chpasswd
useradd -m -G wheel,audio,video,storage,optical,power,network,lp,scanner -s /bin/bash ${CFG[username]}
printf '%s\n' ${CFG[username]}:${user_pw_q} | chpasswd

echo "%wheel ALL=(ALL:ALL) ALL" > /etc/sudoers.d/wheel
chmod 440 /etc/sudoers.d/wheel

# Enable services
systemctl enable NetworkManager
systemctl enable fstrim.timer
systemctl enable reflector.timer
systemctl enable firewalld
${svc_lines}
# zram
cat > /etc/systemd/zram-generator.conf << 'ZRAM'
[zram0]
zram-size = ram / 2
compression-algorithm = zstd
ZRAM

# Firewall (no D-Bus in chroot, write zone config directly)
mkdir -p /etc/firewalld/zones
cat > /etc/firewalld/zones/public.xml << 'FW'
<?xml version="1.0" encoding="utf-8"?>
<zone>
  <short>Public</short>
  <description>For use in public areas.</description>
  <service name="ssh"/>
  <service name="dhcpv6-client"/>
</zone>
FW

# fstab optimization
sed -i 's/relatime/noatime/' /etc/fstab

# Desktop environment
$de_line
$dm_enable

# Extra packages
$extra_line

# Wine configuration
$wine_cfg

$cfg_extra_block
# Clean package cache to save disk space
pacman -Scc --noconfirm >/dev/null 2>&1 || true

# Allow os-prober to detect other systems
echo 'GRUB_DISABLE_OS_PROBER=false' >> /etc/default/grub

CHROOT

# 7. GRUB (auto detect UEFI / Legacy BIOS)
echo "[BOOT] Installing bootloader..."
if [[ -d /sys/firmware/efi ]]; then
    arch-chroot /mnt grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=GRUB
else
    arch-chroot /mnt grub-install --target=i386-pc --recheck '$disk'
fi
arch-chroot /mnt grub-mkconfig -o /boot/grub/grub.cfg

# 8. Done
umount -R /mnt
echo ""
echo "============================================"
echo "[OK] Arch Linux installation complete!"
echo ""
$banner_done_echo
echo ""
echo "Username: ${CFG[username]}"
printf '%s\n' 'Password: '${user_pw_q}
echo "Desktop: ${CFG[de]}"
echo ""
echo "============================================"
if [[ -t 0 ]]; then
    for cd_sec in 3 2 1; do
        echo "Rebooting in \$cd_sec ... (press any key to cancel)"
        if read -r -n 1 -t 1 _cd_key; then
            echo ""
            echo "Auto reboot canceled. Please run: reboot"
            exit 0
        fi
    done
else
    echo "Rebooting in 3 seconds..."
    sleep 3
fi
reboot
EOF

    chmod 700 /tmp/arch-install.sh
}

page_lite_confirm() {
    if ! dialog --title "$(t "[LITE] 精简安装确认")" --yesno "
    $(t "即将执行精简安装，以下配置不可更改：")

    $(t "安装模式"):   $(t "精简安装")
    $(t "桌面环境"):   GNOME (Wayland)
    $(t "系统语言"):   $(lang_display) (${CFG[locale]})
    $(t "中文字体"):   Noto Sans CJK
$(if [[ "${CFG[locale]}" == "zh_CN.UTF-8" ]]; then printf '    %s:     Fcitx5 + %s' "$(t "输入法")" "$(t "中文拼音")"; else printf '    %s:     -' "$(t "输入法")"; fi)
    $(t "浏览器"):     Firefox + $(t "中文语言包")
    $(t "办公助手"):   WorkBuddy (AppImage)
    $(t "默认密码"):   arch ($(t "用户名"): user)
    $(t "分区方案"):   $(t "自动") (EFI + Root + Swap)
    $(t "镜像源"):     $(t "中国镜像")
    $(t "其余软件"):   $(t "进系统后自行按需安装")

    $(t "[!] 警告：此操作将格式化整个目标磁盘！")

    $(t "是否确认继续？")
" 25 62; then
        dialog --title "$(t "已取消")" --msgbox "$(t "安装已取消。")" 8 40
        exit 0
    fi
}

page_auto_confirm() {
    if ! dialog --title "$(t "[AUTO] 自动安装确认")" --yesno "
    $(t "即将执行自动安装，以下配置不可更改：")

    $(t "安装模式"):   $(t "全自动一键安装")
    $(t "桌面环境"):   GNOME Wayland
    $(t "系统语言"):   $(lang_display) (${CFG[locale]})
    $(t "默认密码"):   arch ($(t "用户名"): user)
    $(t "分区方案"):   $(t "自动") (EFI + Root + Swap)
    $(t "镜像源"):     $(t "中国镜像")
    $(t "显卡驱动"):   $(t "自动检测安装")
    $(t "声卡驱动"):   ALSA + PipeWire
    $(t "网卡驱动"):   $(t "有线") + $(t "无线")
    $(t "蓝牙驱动"):   $(t "自动检测")
    $(t "Wine"):       $(t "自动安装")
    $(t "系统优化"):   zram + swap + fstab + $(t "防火墙")

    $(t "[!] 警告：此操作将格式化整个目标磁盘！")

    $(t "是否确认继续？")
" 25 60; then
        dialog --title "$(t "已取消")" --msgbox "$(t "安装已取消。")" 8 40
        exit 0
    fi
}

page_auto_install() {
    generate_script || exit 1

    local mode_title
    if [[ "${CFG[mode]}" == "lite" ]]; then
        mode_title="$(t "精简安装脚本已生成！")"
    else
        mode_title="$(t "自动安装脚本已生成！")"
    fi

    dialog --title "$(t "[OK] 脚本已生成")" --msgbox "
    $mode_title

    $(t "位置"): /tmp/arch-install.sh

    $(t "安全提示"):
    $(t "- 建议先查看脚本内容确认无误")
    $(t "- 在终端中执行: bash /tmp/arch-install.sh")

    $(t "脚本包含"):
    $(t "- 分区/格式化")
    $(t "- 基础系统安装")
    $(t "- 驱动安装")
    $(t "- 桌面环境")
    $(t "- 常用软件")
    $(t "- 系统优化")
" 18 60
}

page_manual_install() {
    generate_script || exit 1

    dialog --title "$(t "[OK] 脚本已生成")" --msgbox "
    $(t "手动安装脚本已生成！")

    $(t "位置"): /tmp/arch-install.sh

    $(t "请在终端中执行"):
    bash /tmp/arch-install.sh

    $(t "或先查看脚本内容确认无误后再执行。")
" 15 60
}

# ── 主流程 ──

main() {
    # 1. 检查 dialog（必须在任何 dialog 调用之前，缺失时只能用纯文本确认）
    if ! command -v dialog &>/dev/null; then
        echo "[!] dialog not found."
        if command -v pacman &>/dev/null; then
            local ans=""
            read -r -p "Install dialog now? (pacman -Sy --noconfirm dialog) [Y/n] " ans || ans=""
            if [[ "${ans,,}" == "n" || "${ans,,}" == "no" ]]; then
                echo "[!] dialog is required to run this wizard"
                exit 1
            fi
            pacman -Sy --noconfirm dialog || {
                echo "[!] Failed to install dialog"
                exit 1
            }
        else
            echo "[!] dialog is required to run this wizard (pacman not found)"
            exit 1
        fi
    fi

    # 2. 语言选择与翻译表加载
    CFG[lang]="en"
    select_language
    load_i18n

    # 3. 检查是否在 Live CD（Arch ISO 中 /arch 是目录而非文件）
    if [[ ! -d /run/archiso ]] && ! grep -q "archiso" /proc/cmdline 2>/dev/null; then
        dialog --title "$(t "[!] 环境检测")" --yesno "
    $(t "未检测到 Arch Live CD 环境。")
    $(t "本向导应在 Arch ISO 启动后的 Live 环境中运行。")

    $(t "当前仅为演示/测试模式，是否继续？")
" 12 60 || exit 0
    fi

    # 欢迎页
    page_welcome
    page_mode_banner

    # 硬件检测（两种模式都要）
    page_hw_detect
    page_dual_boot_check

    if [[ "${CFG[mode]}" == "auto" || "${CFG[mode]}" == "lite" ]]; then
        # 自动 / 精简模式
        page_quick_lang
        page_disk_select
        if [[ "${CFG[mode]}" == "lite" ]]; then
            page_lite_confirm
        else
            page_auto_confirm
        fi
        page_auto_install
    else
        # 手动模式
        page_disk_select
        page_partition
        page_format_confirm
        page_system_config
        page_desktop
        page_driver
        page_network
        page_confirm
        page_manual_install
    fi

    clear
    echo ""
    echo "============================================"
    echo "$(t "[OK] 向导完成！")"
    echo ""
    echo "$(t "安装脚本位置: /tmp/arch-install.sh")"
    echo ""
    if [[ "${CFG[mode]}" == "lite" ]]; then
        echo "$(t "精简模式配置:")"
        echo "$(t "  用户名: user")"
        echo "$(t "  密码:   arch")"
        echo "$(t "  桌面:   GNOME Wayland")"
        if [[ "${CFG[locale]}" == "zh_CN.UTF-8" ]]; then
            echo "$(t "  语言:   简体中文 + Fcitx5")"
        else
            echo "  $(t "语言"):   $(lang_display) (${CFG[locale]})"
        fi
        echo "  WorkBuddy: /opt/workbuddy/WorkBuddy.AppImage"
    elif [[ "${CFG[mode]}" == "auto" ]]; then
        echo "$(t "自动模式配置:")"
        echo "$(t "  用户名: user")"
        echo "$(t "  密码:   arch")"
        echo "$(t "  桌面:   GNOME Wayland")"
        echo "  $(t "语言"):   $(lang_display) (${CFG[locale]})"
    else
        echo "$(t "手动模式配置:")"
        echo "  $(t "用户名"): ${CFG[username]}"
        echo "  $(t "主机名"): ${CFG[hostname]}"
        echo "  $(t "桌面环境"):   ${CFG[de]}"
        echo "  $(t "系统语言"):   ${CFG[locale]}"
    fi
    echo ""
    echo "$(t "执行命令: bash /tmp/arch-install.sh")"
    echo "============================================"
    echo ""
}

main "$@"
