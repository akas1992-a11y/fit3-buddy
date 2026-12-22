# Fit3 Buddy

An unofficial iPhone companion app for the Samsung Galaxy Fit3.

Fit3 Buddy is based on [Fit3Bridge](https://github.com/GokulArumugam/Fit3Bridge) by Gokul Arumugam and the Fit3-App project by Yuriy Urin. The Bluetooth protocol and app components are distributed under **GPL-3.0**. See [LICENSE](LICENSE) and [FIT3BRIDGE-README.md](FIT3BRIDGE-README.md) for upstream attribution.

## iPhone app

The native SwiftUI app is in `App/`; reusable Fit3 protocol code is in `Fit3Kit/`. The app uses CoreBluetooth and supports first-time band setup, notifications, call alerts, time sync, and reconnect behavior inherited from Fit3Bridge. The GitHub Actions workflow in `.github/workflows/build.yml` builds an unsigned iOS IPA.

## Bluefy connection page

Open the [Fit3 Buddy web page](https://akas1992-a11y.github.io/fit3-buddy/web/) in Bluefy on the iPhone. It uses the upstream tested BLE protocol implementation from `web/fit3.js`. The browser page needs to remain open during use.

## Install Fit3 Buddy on iPhone

The iPhone build is unsigned and must be signed on the phone with SideStore.

1. If SideStore is not set up yet, use a Windows computer and USB cable for the one-time setup. Install SideStore with the official [SideStore installation guide](https://docs.sidestore.io/docs/installation/install) and check the [prerequisites](https://docs.sidestore.io/docs/installation/prerequisites). You need an Apple Account. Install LocalDevVPN on the iPhone too.
2. On the iPhone, turn on LocalDevVPN, then tap this link to install Fit3 Buddy through SideStore: [Install Fit3 Buddy](sidestore://install?url=https%3A%2F%2Fgithub.com%2Fakas1992-a11y%2Ffit3-buddy%2Freleases%2Fdownload%2Flatest%2FFit3Buddy.ipa).
3. With a free Apple Account, refresh the app in SideStore before its 7-day signing period expires. SideStore needs LocalDevVPN connected when you install or refresh apps.

You can also [download the IPA directly](https://github.com/akas1992-a11y/fit3-buddy/releases/download/latest/Fit3Buddy.ipa). It will not install by itself until SideStore signs it.

## Build requirements

An iOS app can be compiled on a Mac with Xcode. Windows can edit the project and start GitHub's macOS cloud build, but cannot run Xcode or install the app directly from this computer. See upstream setup notes in [FIT3BRIDGE-README.md](FIT3BRIDGE-README.md).
