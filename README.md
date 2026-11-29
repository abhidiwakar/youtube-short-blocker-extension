# Shorts Blocker

Cross-browser extension that hides Shorts on **youtube.com** and **m.youtube.com**, including after client-side (SPA) navigation. Not affiliated with YouTube or Google.

**Primary target:** `ytm-rich-section-renderer`  
**Also hides (desktop Shorts shelves):** `ytd-rich-shelf-renderer[is-shorts]`, `ytd-reel-shelf-renderer`  
**Also hides (sidebar guide):** parent `ytd-guide-entry-renderer` when a child `yt-formatted-string` has trimmed text exactly `Shorts`  
**Also hides (mobile pivot):** `ytm-pivot-bar-item-renderer` when it contains a `span` whose trimmed text is exactly `Shorts`  
**Redirects:** `/shorts/*` on `m.youtube.com`, `youtube.com`, and `www.youtube.com` → that host’s site root (`/`), including SPA navigations

| Browser | Support |
|---------|---------|
| Chrome / Chromium / Edge / Brave / Opera | Manifest V3 (load unpacked) |
| Firefox | Manifest V3 (temporary or permanent add-on) |
| Safari (macOS) | Convert with Xcode → Safari Web Extension |
| Safari (iOS / iPadOS) | Same Xcode wrapper; enable under Safari → Extensions |

**Permissions:** host access only for `youtube.com`, `www.youtube.com`, and `m.youtube.com`. No storage, tabs, or broader `<all_urls>` access.

---

## How it works

1. A content script and stylesheet inject at `document_start` on matching YouTube hosts.
2. CSS forces matching Shorts / rich-section nodes to stay hidden.
3. The script also finds `yt-formatted-string` labels whose trimmed text is exactly `Shorts` and hides the parent `ytd-guide-entry-renderer`.
4. On mobile, it hides `ytm-pivot-bar-item-renderer` items whose `span` label trims to exactly `Shorts`.
5. Visiting or SPA-navigating to `/shorts/...` redirects to the same host’s `/` via `location.replace`.
6. A `MutationObserver` plus YouTube navigation events (`yt-navigate-finish`, history hooks) re-hide nodes if the SPA re-injects them.

---

## Install

### Chrome / Chromium / Edge / Brave / Opera

1. Clone or download this repository.
2. Open `chrome://extensions` (or `edge://extensions`, etc.).
3. Enable **Developer mode**.
4. Click **Load unpacked** and select this repository’s root folder (the one that contains `manifest.json`).
5. Open [youtube.com](https://www.youtube.com) or [m.youtube.com](https://m.youtube.com) and confirm Shorts rich sections are hidden.

### Firefox

1. Open `about:debugging#/runtime/this-firefox`.
2. Click **Load Temporary Add-on…**.
3. Select `manifest.json` from this repository root.
4. Visit YouTube; the extension runs until Firefox is restarted.

For a lasting install during development, use [`web-ext`](https://extensionworkshop.com/documentation/develop/getting-started-with-web-ext/):

```bash
npx web-ext run --source-dir .
# or package:
npx web-ext build --source-dir .
```

Then load the built `.zip` via `about:addons` → gear → **Install Add-on From File…** (signed/self-distributed builds follow Mozilla’s usual rules for permanent install).

### Safari (desktop, macOS)

Safari cannot load this folder as an unpacked extension. The containing app is already in the repo:

1. Open `YouTube Short Blocker/YouTube Short Blocker.xcodeproj`.
2. Set your signing **Team** on the app and the extension.
3. Run on **My Mac**.
4. Safari → Settings → **Extensions** → enable **Shorts Blocker**.
5. Allow YouTube site access when prompted.

Building copies `manifest.json`, `content/`, and `icons/` into the extension. Full notes: [safari/README.md](safari/README.md).

### Safari for iPhone / iPad

1. Open `YouTube Short Blocker/YouTube Short Blocker.xcodeproj` and select the iOS app scheme.
2. Select an iOS Simulator or a physical device and run.
3. On the device: **Settings → Safari → Extensions** (on iOS 18 and later: **Settings → Apps → Safari → Extensions**) and enable **Shorts Blocker**.
4. Allow it for YouTube, then open Safari to `m.youtube.com` or `youtube.com`.

App Store archive steps, bundle IDs, and the privacy policy URL are in [safari/README.md](safari/README.md). Signing still requires your Apple Developer team; this repo does not contain a certificate or an uploaded build.

---

## Packaged builds (GitHub Actions)

### Automatic releases (merge to `main`)

1. **Bump version** runs on every push to `main` (except `chore(release):` commits).
2. It bumps the patch version in `manifest.json` and `VERSION`, commits `chore(release): vX.Y.Z`, and creates tag `vX.Y.Z`.
3. **Pack extension** then starts automatically (`workflow_run` after a successful bump), builds the browser zips, and attaches them to the GitHub Release for that tag.

So: merge a PR into `main` → wait for **Bump version** then **Pack extension** → open [Releases](../../releases) for the new `v*` assets.

### PR / branch artifacts

Pull requests and `cursor/**` branch pushes still pack zips as **Actions artifacts** (not Release assets):

| Artifact | Use with |
|----------|----------|
| `youtube-short-blocker-chromium-v*.zip` | Chrome, Edge, Brave, Opera, other Chromium browsers |
| `youtube-short-blocker-firefox-v*.zip` | Firefox (`about:addons` → Install Add-on From File, or temporary load) |

1. Open the [Actions](../../actions) tab → workflow **Pack extension**.
2. Open the latest successful run → **Artifacts**.
3. Download the zip for your browser.

Safari uses the Xcode app in [safari/README.md](safari/README.md). The browser zips do not include it.

Workflows: [`.github/workflows/bump-version.yml`](.github/workflows/bump-version.yml), [`.github/workflows/pack-extension.yml`](.github/workflows/pack-extension.yml).

---

## Project layout

```
manifest.json          # Manifest V3 (Chrome, Firefox, and the Safari extension)
VERSION                # Same semver as manifest.json (kept in sync by CI)
PRIVACY.md             # Store privacy policy
content/
  hide-shorts.css      # CSS hide rules
  hide-shorts.js       # MutationObserver + SPA navigation hooks
icons/                 # Extension icons
YouTube Short Blocker/ # Safari containing app (Xcode)
safari/README.md       # How to sign and submit the Safari app
.github/workflows/     # Version bump + CI packaging
```

---

## Development

- Edit `content/hide-shorts.js` / `content/hide-shorts.css`, then reload the extension in the browser.
- A Safari build copies the root web sources into the extension. See [safari/README.md](safari/README.md).
- Keep permissions limited to the YouTube hosts listed in `manifest.json`.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
