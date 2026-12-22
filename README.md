# Fit3 Buddy

An unofficial iPhone companion app for the Samsung Galaxy Fit3.

Fit3 Buddy is based on [Fit3Bridge](https://github.com/GokulArumugam/Fit3Bridge) by Gokul Arumugam and the Fit3-App project by Yuriy Urin. The Bluetooth protocol and app components are distributed under **GPL-3.0**. See [LICENSE](LICENSE) and [FIT3BRIDGE-README.md](FIT3BRIDGE-README.md) for upstream attribution.

## iPhone app

The native SwiftUI app is in `App/`; reusable Fit3 protocol code is in `Fit3Kit/`. The app uses CoreBluetooth and supports first-time band setup, notifications, call alerts, time sync, and reconnect behavior inherited from Fit3Bridge. The GitHub Actions workflow in `.github/workflows/build.yml` builds an unsigned iOS IPA.

## Bluefy connection page

Open the [Fit3 Buddy web page](https://akas1992-a11y.github.io/fit3-buddy/web/) in Bluefy on the iPhone. It uses the upstream tested BLE protocol implementation from `web/fit3.js`. The browser page needs to remain open during use.

## Build requirements

An iOS app can be compiled on a Mac with Xcode. Windows can edit the project and start GitHub's macOS cloud build, but cannot run Xcode or install the app directly from this computer. See upstream setup notes in [FIT3BRIDGE-README.md](FIT3BRIDGE-README.md).
