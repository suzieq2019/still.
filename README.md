# still.

A local-first, remote-friendly TV dashboard for Fire TV, with a portable static web app and an optional Android TV APK wrapper. The first release is intentionally dependency-free in the browser. The visual concepts supplied with the brief informed the atmosphere, typography and modes; the live app uses original CSS-built backgrounds so the interface stays legible and fast on the Stick.

## Run it

Open `index.html` in a browser, or serve this folder over HTTP:

```sh
python3 -m http.server 8080
```

Open `http://localhost:8080`. For Fire TV Silk testing, open the computer's LAN address on the same Wi-Fi network. The Android wrapper bundles the exact same `index.html`, `styles.css` and `app.js`, and works offline apart from optional hosted fonts and external app links.

## First-version features

- Discover, Watch, The Reading Room, Social, Focus and Unwind screens.
- Large-screen and mobile layouts, visible focus rings, spatial D-pad navigation, Enter/Back handling, and reduced-motion support.
- Social mode with a movie picker/roulette, editable comfort-watch list, a saved tonight's pick, direct app shortcuts, an After Hours atmosphere, and Spotify handoff.
- Editable app labels/package names, favourite shortcuts, atmosphere selection, local preferences, visual ambient motion, and a 15/25/45/60-minute focus timer.
- Fire TV Android wrapper: fullscreen immersive WebView, offline bundled UI, D-pad and Back support, launch-into-installed-app support, plus Spotify/external link handoff.
- GitHub Pages deploy workflow and cloud Android APK build workflow. No local Android Studio installation is needed.

## Android app shortcuts

The APK calls Android's app launch intent for the package name configured in Settings. Starter package values are included as common candidates, not as verified package names for this Fire TV. Edit them on the TV if a shortcut reports that it cannot find an app. App launching is available in the wrapper; Silk cannot reliably enumerate installed apps and may ignore `intent://` links.

`Proton VPN` is only a shortcut to open the existing VPN app. still. does not inspect or change VPN state, configure split tunnelling, or control Fire OS networking. Enable the VPN yourself before opening an app that needs it.

## Publish and build

1. Push this folder's contents to a GitHub repository's `main` branch.
2. In repository Settings → Pages, select **GitHub Actions** as the build source. The Pages workflow publishes the static web app.
3. Use Actions → **Build still. for Android TV** → Run workflow. Download `still-fire-tv-debug-apk` from the completed run and sideload its APK with Downloader. A `v*` tag also triggers that build.

GitHub Pages is the hosted browser edition. The APK embeds a point-in-time copy of the static UI for predictable offline startup; building a new APK is how updates reach the wrapper. The project is not connected to a GitHub remote yet.

## Verification

Run `./tests/smoke.sh` for syntax, required-screen hooks, and static-site build checks. The GitHub Android workflow compiles the APK. No Fire TV is attached to this build environment, so actual focus behaviour, package names, fullscreen/overscan, Silk intents, and sideload launch remain unverified until the short device checklist in [docs/device-checklist.md](docs/device-checklist.md).

## Known boundaries

- No movie/book catalog, availability lookup, trailer service, user accounts, recommendation engine, or Firebase sync is wired yet. Discover and Reading Room are usable starter screens with local examples.
- Ambient playback is a slow CSS visual effect, not a video stream or soundtrack. Spotify handoff opens the Spotify app/deep link; remote playback and playlist control are not available through this app.
- Sleep reminder is a UI selection only; it does not power off the Stick or television.
- The Android wrapper has no startup receiver and does not replace Fire OS Home. Start still. from the Fire TV apps list. That keeps the system launcher and firmware untouched.
- Local storage belongs to the browser or installed wrapper separately. Cross-device sync is not included.
- Starter app package names are editable and not device-verified. App naming and availability can differ by region.

See [implementation decisions](docs/implementation.md) for the architecture and verification record.
