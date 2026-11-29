# Safari app (macOS and iOS)

Shorts Blocker for Safari ships inside the Xcode app in this repository:

`YouTube Short Blocker/YouTube Short Blocker.xcodeproj`

The app’s display name is **Shorts Blocker**. The extension resources (`manifest.json`, `content/`, `icons/`) are copied from the repository root into the extension bundle on every build. Edit those root files, then build again. Do not run `safari-web-extension-converter` over this project; that would replace the signed-ready project with a new template.

## Identity

| | |
|---|---|
| App bundle ID | `com.diwakarit.shorts-blocker` |
| Extension bundle ID | `com.diwakarit.shorts-blocker.extension` |
| Marketing version | Matches `manifest.json` (`1.0.3`) |

`ViewController.swift` uses the extension bundle ID to open Safari’s extension settings. If you change the extension ID, change that constant too.

## Run from Xcode

1. Open `YouTube Short Blocker/YouTube Short Blocker.xcodeproj`.
2. Select your Apple Developer **Team** under Signing & Capabilities for the app and the extension, on both iOS and macOS if you ship both.
3. Run on **My Mac**, an iOS Simulator, or a connected iPhone or iPad.

### Safari on Mac

1. Safari → Settings → Extensions → turn on **Shorts Blocker**.
2. Allow `youtube.com`.

The Mac app can also quit and open that settings pane.

### Safari on iPhone or iPad

1. Install the app from Xcode, TestFlight, or the App Store.
2. Settings → Safari → Extensions. On iOS 18 and later: Settings → Apps → Safari → Extensions.
3. Turn on **Shorts Blocker** and allow `youtube.com`.

## App Store

The project is what you archive. Uploading still needs an Apple Developer Program membership.

1. In Xcode, select your Team, then Product → Archive.
2. Distribute to App Store Connect.
3. In App Store Connect, use the name **Shorts Blocker**. The description can say it works on YouTube and is not affiliated with YouTube or Google.
4. Privacy policy URL, once this file is on `main`: `https://github.com/abhidiwakar/youtube-short-blocker-extension/blob/main/PRIVACY.md`
5. Support URL: `https://github.com/abhidiwakar/youtube-short-blocker-extension`
6. Privacy answers: data not collected, no tracking. The app and extension include `PrivacyInfo.xcprivacy`.
7. Export compliance: the app uses no non-exempt encryption.
8. Add screenshots from the device or simulator for every required size, including iPad (the app is universal). In the review notes, say the app’s only job is to turn on the Safari extension, and include the Settings path above.

The Mac and iOS apps are separate targets. Archive each one you want to sell or give away.
