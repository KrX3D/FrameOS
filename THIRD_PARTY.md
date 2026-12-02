# Third-party software and sources

FrameOS uses these libraries. Most are licensed under the Apache License 2.0; the SMB client brings a few under MIT-style licences.

| Library | Version | License | Link |
|---|---|---|---|
| AndroidX Core KTX | 1.19.1 | Apache-2.0 | https://developer.android.com/jetpack/androidx/releases/core |
| AndroidX Activity Compose | 1.13.0 | Apache-2.0 | https://developer.android.com/jetpack/androidx/releases/activity |
| Jetpack Compose (BOM) | 2026.11.01 | Apache-2.0 | https://developer.android.com/jetpack/compose |
| AndroidX Media3 (ExoPlayer, UI) | 1.11.1 | Apache-2.0 | https://github.com/androidx/media |
| Ktor server (core, CIO) | 3.6.2 | Apache-2.0 | https://github.com/ktorio/ktor |
| Kotlin standard library, kotlinx.coroutines | 2.4.21 / via Compose | Apache-2.0 | https://kotlinlang.org |
| smbj (SMB2/3 client) | 0.15.0 | Apache-2.0 | https://github.com/hierynomus/smbj |
| asn-one (used by smbj) | 0.6.0 | Apache-2.0 | https://github.com/hierynomus/asn-one |
| Bouncy Castle bcprov-jdk18on (used by smbj) | 1.85.2 | Bouncy Castle Licence (MIT-style) | https://www.bouncycastle.org/about/license/ |
| MBassador (used by smbj) | 1.3.2 | MIT | https://github.com/bennidi/mbassador |
| SLF4J API (used by smbj and Ktor) | 2.0.20 | MIT | https://www.slf4j.org |

Build tools: Android Gradle Plugin 9.5.3, Gradle 9.9.3 (Apache-2.0).

## Sources used for the device work

- wesbos/photo-frame-dashboard – device list and XORO CPF10PF notes: https://github.com/wesbos/photo-frame-dashboard
- Quokka report on Uhale photo frames: https://www.quokka.io/blog/major-security-issues-digital-picture-frames
- AOSP platform test key (android10-release, build/target/product/security): https://android.googlesource.com/platform/build/+/refs/heads/android10-release/target/product/security/
- Chromium MediaCodec decoder selection (why browsers used the software H.265 decoder): https://chromium.googlesource.com/chromium/src/+/main/media/gpu/android/media_codec_video_decoder.cc
- Home Assistant auth API: https://developers.home-assistant.io/docs/auth_api

## Tools that were used on the frame during setup (not part of FrameOS)

- kiFOSSk (kiosk browser): https://github.com/ShinyDiscoBallsDev/kiFOSSk
- Text Launcher (F-Droid): https://f-droid.org/packages/ademar.textlauncher/
- LineageOS WebView prebuilt: https://github.com/LineageOS/android_external_chromium-webview_prebuilt_arm
