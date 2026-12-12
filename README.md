# newifi-d2-immortalwrt

ImmortalWrt 25.12.2 Newifi-D2（d-team_newifi-d2）主路由固件，用官方 ImageBuilder 打包。

- 去掉无线驱动和 wpad（不用 WiFi）
- 加入：EasyTier、DDNS、网络唤醒、watchcat、UPnP、ttyd 网页终端、定时重启（均带中文）
- EasyTier 来自 [EasyTier/luci-app-easytier](https://github.com/EasyTier/luci-app-easytier/releases) 的 mipsel_24kc apk 包

## 构建

GitHub：Actions → Build Newifi-D2 firmware → Run workflow，完成后在 Releases 下载 `*-squashfs-sysupgrade.bin`。
改 `packages.txt` 推到 main 也会自动构建。

本地：`./build.sh`，固件输出在 `out/`。

## 刷机

从官方 ImmortalWrt/OpenWrt 升级：系统 → 备份/升级 → 刷写固件，选 sysupgrade.bin。
默认 LAN：192.168.123.1，账号 root，密码 password（`files/etc/uci-defaults/99-custom`，刷机时不要保留配置才会生效）。

从 Breed 刷：直接上传 sysupgrade.bin。
