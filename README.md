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
- Expert options: touch fix, H.265 limit, vendor apps, USB file access, FrameOS as home screen; each with Apply/Undo. Vendor apps, home screen, start logo and animation are on the page *Original state* behind a code shown on screen
- Updates from the releases of this repository, checked with the FrameOS release signature
- Optional web page on the home network (access code) for installing updates

Slideshow, SMB sync, Home Assistant, weather and system settings come in the next versions.

## Install (first time, over USB)

1. Install ADB: download **Android SDK Platform-Tools** from <https://developer.android.com/tools/releases/platform-tools> (Windows, macOS, Linux) and unpack it.
2. Connect the frame to the PC with a USB cable (data cable, not charge-only). Nothing needs to be enabled on the frame: ADB over USB is on with this firmware unless you turned it off in FrameOS (*Security*).
3. Check the connection: `adb devices` must list a device starting with `XCPF10PF`.
4. Download `FrameOS-x.y.z.apk` from [Releases](../../releases), [check it](#check-a-download) and run `adb install -r FrameOS-x.y.z.apk`.
5. Open FrameOS (or `adb shell am start -n de.krx.frameos/.MainActivity`), page *Expertenoptionen / Expert options*, and set FrameOS as the home screen.

## Updates

- In FrameOS: tab *Update*, *Check for updates*. The download is installed only if its SHA-256 and the FrameOS release signature (`.sig`) are valid.
- Without internet on the frame: enable the web page (tab *Web page*), open `http://<frame-ip>:8080` on a PC in the same network, enter the access code shown on the frame and upload the APK together with its `.sig` file. The page turns itself off after 30 minutes. An older version has to be confirmed on the frame.
- Over USB: [check the download](#check-a-download), then `adb install -r FrameOS-x.y.z.apk`.
- When the frame is set up, turn USB debugging off in FrameOS (*Security*). *Diagnostics* shows who installed the current version.

Each release has three files: `FrameOS-x.y.z.apk`, `FrameOS-x.y.z.apk.sig` (ECDSA P-256 signature) and `release.json` (version and SHA-256).

### Check a download

Android accepts any app signed with this firmware's public test key as a FrameOS update, so check the file yourself whenever you install over USB:

1. Download the APK, its `.sig` file and [`release-pub.pem`](release-pub.pem) into one folder.
2. Run `openssl dgst -sha256 -verify release-pub.pem -signature FrameOS-x.y.z.apk.sig FrameOS-x.y.z.apk`. It must print `Verified OK`. On Windows, Git Bash includes `openssl`.

SHA-256 fingerprint of the key (`openssl pkey -pubin -in release-pub.pem -outform DER | openssl dgst -sha256`):
`d38b96d816fc4847f367d8d6f7ecc6f0b4d4529007f55ba5d773976ab486f9fd`

## Recovery (Notfall)

If FrameOS does not start, touch does not work after a restart, or you want the original state back:

1. Install ADB and connect the frame as described under *Install*. If USB debugging was turned off, turn it on first: FrameOS *Security*, or the developer options in the Android settings.
2. Download the `recovery` folder of this repository.
3. Run `recovery/recover.bat` (Windows, double-click) or `sh recovery/recover.sh` (Linux/macOS). Each step asks first:
   1. set another app as home screen,
   2. uninstall FrameOS,
   3. put back the boot fix (touch after restart),
   4. restore the original `media_codecs.xml`,
   5. factory state: enable Uhale and the vendor apps, Uhale as home screen, original start animation and logo,
   6. restart.

If FrameOS still runs: *Expert options* → *Original state* → *Undo all* returns the frame to its original state before you uninstall the app.

## Sources and credits

- [wesbos/photo-frame-dashboard](https://github.com/wesbos/photo-frame-dashboard): device list and CPF10PF notes
- [Quokka: security issues in digital picture frames](https://www.quokka.io/blog/major-security-issues-digital-picture-frames): why the vendor app is disabled
- [AOSP platform test key (android10-release)](https://android.googlesource.com/platform/build/+/refs/heads/android10-release/target/product/security/)
- [Home Assistant auth API](https://developers.home-assistant.io/docs/auth_api)
- Libraries: see [THIRD_PARTY.md](THIRD_PARTY.md)

## License

[Apache License 2.0](LICENSE)
