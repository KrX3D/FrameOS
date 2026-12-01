# FrameOS

**In development.** FrameOS turns a cheap Android photo frame into a local photo and video frame with a Home Assistant view: no vendor cloud, works without internet. The app source will be published here when the app is finished; for now this repository holds the installer (releases), this README and the recovery scripts.

made by KrX

## Supported device

| | |
|---|---|
| Device | XORO CPF 10PF (10.1" photo frame, model `CPF10PF`) |
| Chip | Allwinner A133, 1 GB RAM, 32-bit userspace |
| Android | 10, firmware `uhale_v260130` (build `eng.ctk.20260130`, test-keys) |
| Display | 1200x1920 panel, used as landscape or portrait |

FrameOS runs as a system app on this frame, because the firmware is signed with the public AOSP test key. Other frames may work later through device profiles.

Device list and background: [wesbos/photo-frame-dashboard – devices](https://github.com/wesbos/photo-frame-dashboard/blob/main/docs/devices.md) and [XORO CPF10PF notes](https://github.com/wesbos/photo-frame-dashboard/blob/main/docs/xoro-cpf10pf.md).

## Status (0.0.x)

- Diagnostics screen, hardware video test (Media3)
- Adjustments tab: touch fix, H.265 limit, vendor apps, USB file access, FrameOS as home screen; each with Apply/Undo
- Updates from the releases of this repository, checked with the FrameOS release signature
- Optional web page on the home network (access code) for installing updates

Slideshow, SMB sync, Home Assistant, weather and system settings come in the next versions.

## Install (first time, over USB)

1. Install ADB: download **Android SDK Platform-Tools** from <https://developer.android.com/tools/releases/platform-tools> (Windows, macOS, Linux) and unpack it.
2. Connect the frame to the PC with a USB cable (data cable, not charge-only). Nothing needs to be enabled on the frame: ADB over USB is always on with this firmware.
3. Check the connection: `adb devices` must list a device starting with `XCPF10PF`.
4. Download `FrameOS-x.y.z.apk` from [Releases](../../releases) and run `adb install -r FrameOS-x.y.z.apk`.
5. Open FrameOS (or `adb shell am start -n de.krx.frameos/.MainActivity`), tab *Anpassungen / Adjustments*, and set FrameOS as the home screen.

## Updates

- In FrameOS: tab *Update*, *Check for updates*. The download is installed only if its SHA-256 and the FrameOS release signature (`.sig`) are valid.
- Without internet on the frame: enable the web page (tab *Web page*), open `http://<frame-ip>:8080` on a PC in the same network, enter the access code shown on the frame and upload the APK together with its `.sig` file.
- Over USB: `adb install -r FrameOS-x.y.z.apk`.

Each release has three files: `FrameOS-x.y.z.apk`, `FrameOS-x.y.z.apk.sig` (ECDSA P-256 signature) and `release.json` (version and SHA-256).

## Recovery (Notfall)

If FrameOS does not start, touch does not work after a restart, or you want the original state back:

1. Install ADB and connect the frame as described under *Install*.
2. Download the `recovery` folder of this repository.
3. Run `recovery/recover.bat` (Windows, double-click) or `sh recovery/recover.sh` (Linux/macOS). Each step asks first:
   1. set another app as home screen,
   2. uninstall FrameOS,
   3. put back the boot fix (touch after restart),
   4. restore the original `media_codecs.xml`,
   5. factory state: enable Uhale and the vendor apps, Uhale as home screen,
   6. restart.

If FrameOS still runs: tab *Adjustments*, *Undo all* returns the frame to its original state before you uninstall the app.

## Sources and credits

- [wesbos/photo-frame-dashboard](https://github.com/wesbos/photo-frame-dashboard): device list and CPF10PF notes
- [Quokka: security issues in digital picture frames](https://www.quokka.io/blog/major-security-issues-digital-picture-frames): why the vendor app is disabled
- [AOSP platform test key (android10-release)](https://android.googlesource.com/platform/build/+/refs/heads/android10-release/target/product/security/)
- [Home Assistant auth API](https://developers.home-assistant.io/docs/auth_api)
- Libraries: see [THIRD_PARTY.md](THIRD_PARTY.md)

## License

[Apache License 2.0](LICENSE)
