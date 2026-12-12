# Implementation decisions and verification

## Architecture

- The interface is plain HTML, CSS and JavaScript with no runtime packages, bundler, server or database. It can be hosted on GitHub Pages or adapted to a TV browser that supports ordinary modern web APIs.
- Preferences are stored in `localStorage`. The APK's Android WebView enables DOM storage and reads a local asset copy, so it remains usable offline.
- The Android shell is a small Java Activity and WebView rather than Capacitor. This keeps local builds small and avoids Android Studio on the developer Mac; GitHub Actions installs the Android SDK and Gradle on a hosted runner.
- The wrapper declares launcher-intent queries for Leanback and standard launcher activities. It does not request broad installed-app visibility. Android 11 and later filter app queries unless an app declares its visibility needs, so actual package discovery remains scoped to launchable apps and still must be checked on the Stick.
- `StillNative` is a narrow bridge: it accepts a syntactically valid Android package identifier for app launch and permits Spotify/HTTPS links. It is only injected into the bundled local page. The APK's home screen remains Fire OS Home.
- Web navigation and D-pad focus use semantic buttons/links and geometry-based directional focus. Escape/Back closes settings or returns to Discover.
- CSS-generated atmospheres avoid shipping large video files and keep screen designs portable to the Toshiba/Vestel browser. The attached concept boards are inspiration only, not image backgrounds.

## Verified in this workspace

- `node --check app.js` passes.
- `tests/smoke.sh` checks app markup hooks and builds a static output folder.
- Wrapper project files, manifest, and GitHub Actions workflows are present.

## Not yet verified

- Android Gradle compilation and APK installation: requires the hosted GitHub Actions run.
- Fire OS 8.1.8.6 package-manager behaviour and actual launch targets: device testing needed.
- Silk app intent handling: not guaranteed; use APK wrapper for reliable package launching.
- Screen scaling, TV remote traversal, modal operation, and app return behaviour on the Stick: device testing needed.
- Spotify package/deep-link resolution and Proton VPN package availability on this Stick: device testing needed.
- GitHub Pages URL and APK distribution: require pushing the project to the user's chosen GitHub repository and enabling Pages.

## Platform references

- GitHub Pages custom workflows use the configure, artifact upload and deployment flow reflected in `.github/workflows/pages.yml`: [GitHub Pages custom workflows](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages).
- Android's package visibility rules require declaring the apps/intents the wrapper needs to query. This implementation uses launcher intent signatures rather than the broad `QUERY_ALL_PACKAGES` permission: [Android package visibility](https://developer.android.com/training/package-visibility).

## Future extension seams

The six-section screen renderer is intentionally separate from data sources. Movie/book arrays, shortcuts, scene preferences and favourites can be replaced with API-backed data later. A private Firebase sync layer could be added behind the existing preference read/write boundary, with authentication and conflict handling designed separately.
