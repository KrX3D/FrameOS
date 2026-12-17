@echo off
rem FrameOS recovery for the XORO CPF 10PF, without the FrameOS app.
rem Needs ADB (Android SDK Platform-Tools) and the frame connected over USB.
rem Every step asks first. Run from the folder that contains this script.
setlocal
cd /d "%~dp0"
where adb >nul 2>nul || (echo adb not found. Install Android SDK Platform-Tools and add it to PATH, or copy adb.exe next to this script. & pause & exit /b 1)
echo Connected devices:
adb devices
adb get-state >nul 2>nul || (echo No device. Check the USB cable and run "adb devices". & pause & exit /b 1)

set /p a=1) Set another app as home screen? [y/N] 
if /i "%a%"=="y" (
  echo Installed home apps:
  adb shell "cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME | grep /"
  set comp=com.shinydiscoballsdev.kifossk/.MainActivity
  set /p comp=Component to use [com.shinydiscoballsdev.kifossk/.MainActivity]: 
  call adb shell cmd package set-home-activity %%comp%%
)

set /p a=2) Uninstall FrameOS? [y/N] 
if /i "%a%"=="y" adb uninstall de.krx.frameos

set /p a=3) Put back the boot fix (touch after restart)? [y/N] 
if /i "%a%"=="y" (
  adb push frame-bootfix.rc /data/local/tmp/frame-bootfix.rc.new
  adb shell "remount /product >/dev/null 2>&1; cp /data/local/tmp/frame-bootfix.rc.new /product/etc/init/frame-bootfix.rc && chmod 644 /product/etc/init/frame-bootfix.rc && chcon u:object_r:system_file:s0 /product/etc/init/frame-bootfix.rc && echo boot fix restored"
)

set /p a=4) Restore the original media_codecs.xml (H.265 limit 1920x1080)? [y/N] 
if /i "%a%"=="y" adb shell "B=/data/local/tmp/backup/vendor-media_codecs.xml.bak; [ -s $B ] || { echo no backup; exit 1; }; remount /vendor >/dev/null 2>&1; cp $B /vendor/etc/media_codecs.xml && chmod 644 /vendor/etc/media_codecs.xml && chcon u:object_r:vendor_configs_file:s0 /vendor/etc/media_codecs.xml && echo media_codecs.xml restored"

set /p a=5) Factory state: enable Uhale and the vendor apps and set Uhale as home? (Uhale goes online with its cloud) [y/N] 
if /i "%a%"=="y" adb shell "remount /product >/dev/null 2>&1; rm -f /product/media/bootanimation.zip; B=/data/local/tmp/backup/xoro-logo.bin; P=/dev/block/by-name/bootloader; [ -s $B ] && [ $(sha256sum < $B | cut -c1-64) = 97fc31ff16eafb8f7130aa5b2f52de21a1fd14ff80e4cf99b33501f369d2420e ] && [ $(dd if=$P bs=512 count=8369 2>/dev/null | sha256sum | cut -c1-64) = ea4c14fcbf1cd24949ffc75a5043b32fb3d39c243cc170bb1b2c890b291cb2f8 ] && dd if=$B of=$P bs=512 seek=8369 conv=notrunc,fsync && echo XORO logo restored; pm enable com.zeasn.frame; cmd package install-existing com.example; for p in com.softwinner.dragonaging com.softwinner.dragonfire com.softwinner.fireplayer com.allwinner.batterytest; do pm enable $p; done; cmd package set-home-activity com.zeasn.frame/.base.ui.boot.BootTipsActivity"

set /p a=6) Restart the frame now? [y/N] 
if /i "%a%"=="y" adb reboot
echo Done.
pause
