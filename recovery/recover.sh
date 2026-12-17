#!/bin/sh
# FrameOS recovery for the XORO CPF 10PF, without the FrameOS app.
# Needs ADB (Android SDK Platform-Tools) and the frame connected over USB.
# Every step asks first. Run from the folder that contains this script.
set -u
cd "$(dirname "$0")"
ADB="${ADB:-adb}"

ask() { printf '\n%s [y/N] ' "$1"; read -r a; [ "$a" = "y" ] || [ "$a" = "Y" ] || [ "$a" = "j" ] || [ "$a" = "J" ]; }

command -v "$ADB" >/dev/null 2>&1 || { echo "adb not found. Install Android SDK Platform-Tools and add it to PATH."; exit 1; }
echo "Connected devices:"; "$ADB" devices
"$ADB" get-state >/dev/null 2>&1 || { echo "No device. Check the USB cable and run 'adb devices'."; exit 1; }

if ask "1) Set another app as home screen?"; then
  echo "Installed home apps:"
  "$ADB" shell cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME | grep /
  printf 'Component to use [com.shinydiscoballsdev.kifossk/.MainActivity]: '; read -r comp
  "$ADB" shell cmd package set-home-activity "${comp:-com.shinydiscoballsdev.kifossk/.MainActivity}"
fi

if ask "2) Uninstall FrameOS?"; then
  "$ADB" uninstall de.krx.frameos
fi

if ask "3) Put back the boot fix (touch after restart)?"; then
  "$ADB" push frame-bootfix.rc /data/local/tmp/frame-bootfix.rc.new
  "$ADB" shell 'remount /product >/dev/null 2>&1; cp /data/local/tmp/frame-bootfix.rc.new /product/etc/init/frame-bootfix.rc && chmod 644 /product/etc/init/frame-bootfix.rc && chcon u:object_r:system_file:s0 /product/etc/init/frame-bootfix.rc && echo "boot fix restored"'
fi

if ask "4) Restore the original media_codecs.xml (H.265 limit 1920x1080)?"; then
  "$ADB" shell 'B=/data/local/tmp/backup/vendor-media_codecs.xml.bak; [ -s $B ] || { echo "no backup at $B"; exit 1; }; remount /vendor >/dev/null 2>&1; cp $B /vendor/etc/media_codecs.xml && chmod 644 /vendor/etc/media_codecs.xml && chcon u:object_r:vendor_configs_file:s0 /vendor/etc/media_codecs.xml && echo "media_codecs.xml restored"'
fi

if ask "5) Factory state: enable Uhale and the vendor apps again and set Uhale as home? (Uhale goes online with its cloud)"; then
  "$ADB" shell 'remount /product >/dev/null 2>&1; rm -f /product/media/bootanimation.zip; pm enable com.zeasn.frame; cmd package install-existing com.example; for p in com.softwinner.dragonaging com.softwinner.dragonfire com.softwinner.fireplayer com.allwinner.batterytest; do pm enable $p; done; cmd package set-home-activity com.zeasn.frame/.base.ui.boot.BootTipsActivity'
fi

if ask "6) Restart the frame now?"; then
  "$ADB" reboot
fi
echo "Done."
