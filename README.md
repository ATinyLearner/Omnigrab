# OmniGrab

**A modern Qt download manager for Linux — videos, audio, and any file, with first-class Firefox integration.**

![Python 3.13](https://img.shields.io/badge/Python-3.13-3776AB?logo=python&logoColor=white)
![Qt 6 / PySide6](https://img.shields.io/badge/Qt_6-PySide6-41CD52?logo=qt&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Linux-informational)
![Powered by yt-dlp](https://img.shields.io/badge/powered_by-yt--dlp-red)
![AppImage](https://img.shields.io/badge/packaging-AppImage-blueviolet)

<p align="center">
  <img src="docs/screenshot.png" alt="OmniGrab main window" width="760">
</p>

OmniGrab is a dark-themed desktop downloader built with **Qt 6 (PySide6)**. It downloads video and audio from any site supported by [yt-dlp](https://github.com/yt-dlp/yt-dlp), grabs direct files such as ZIP/RAR/7-Zip archives, PDFs, documents, installers and disk images, and hands downloads from Firefox straight to the app through a bundled WebExtension.

It ships as a **single self-contained AppImage** that includes Python, Qt, all Python packages, static FFmpeg and a bundled Firefox ESR with the OmniGrab Bridge extension pre-installed — now with **permanent extension install that survives Firefox restarts** when using your system Firefox.

---

## Table of contents

- [Features](#features)
- [Quick start (AppImage)](#quick-start-appimage)
- [Using OmniGrab](#using-omnigrab)
- [Firefox integration](#firefox-integration)
- [Firefox extension on addons.mozilla.org](#firefox-extension-on-addonsmozillaorg)
- [Settings](#settings)
- [Running from source](#running-from-source)
- [Building the AppImage](#building-the-appimage)
- [Project layout](#project-layout)
- [Changelog](#changelog)
- [Troubleshooting](#troubleshooting)
- [Credits](#credits)
- [License](#license)

---

## Features

### Video & audio downloads

- Download from YouTube and thousands of other sites supported by `yt-dlp`.
- Quality presets from **360p up to 4K**, in **MP4, MKV, WEBM, AVI, MOV, or FLV**.
- **Analyze formats** to fetch every available stream/format and pick an exact one. Video-only streams are automatically merged with the best audio.
- Extract audio to **MP3, M4A (AAC), OPUS, OGG (Vorbis), FLAC, WAV**, or keep the original audio track.
- Optional bitrate selection (320 / 256 / 192 / 128 kbps) for lossy audio.
- Embed title/artist metadata and cover art/thumbnail when available.

### Any direct file

- Downloads any direct HTTP(S) file, not just media.
- Detects the real format from `Content-Disposition`, MIME type, redirects, URL extension, or the Firefox download's filename/MIME hint.
- Proper queue labels such as **File · ZIP archive**, **File · PDF document**, **File · 7-Zip archive**, **File · Windows executable**, **File · Android app package**, and many more.
- Uses the real target filename, adds the correct extension from MIME type when missing, avoids name collisions, and resumes partial downloads.
- Broad built-in detection for archives, documents, executables, installers, disk images, ebooks, packages, subtitles and other formats.

### Download queue & UI

- Native-feeling **Qt 6 dark UI** matching KDE Plasma.
- Live progress bars with percentage, speed, ETA, and status.
- Controls for **Cancel**, **Retry**, **Remove**, **Open file**, **Open folder**, and **Clear finished**.
- Configurable concurrency (1–8 simultaneous downloads) and download folder.
- Settings persist in `~/.config/omnigrab/settings.json`.

### Firefox integration

- Local HTTP bridge on `127.0.0.1:8765` (configurable).
- Companion **OmniGrab Bridge** extension can:
  - Send the current page from a toolbar popup.
  - Send links, videos, audio, images, or the current page from the right-click menu.
  - **Catch Firefox downloads automatically** (on by default): Firefox pauses the download, hands the URL/filename/MIME type to OmniGrab, then cancels and removes the browser download on success — or resumes it if OmniGrab isn't running.
- Clipboard watcher: copy a link in Firefox and OmniGrab fills it in (optional auto-download).
- Optional **Use Firefox cookies** for login-protected videos.
- **Permanent extension install** for your system Firefox: OmniGrab auto-installs the Bridge extension into your Firefox profile(s) on startup (copying the XPI into each profile's `extensions/` directory and disabling signature enforcement via `user.js`), so it survives Firefox restarts — no more reloading via `about:debugging`.
- **Bundled Firefox ESR in the AppImage**: on startup OmniGrab automatically installs the extension in its own Firefox profile and opens it, so no manual add-on loading is needed.

### Self-contained AppImage

The AppImage bundles everything needed to run without installing Python, Qt, FFmpeg, or a browser:

- OmniGrab + standalone Python 3.13 + PySide6 + yt-dlp + all dependencies
- Static `ffmpeg` and `ffprobe`
- Firefox ESR + the OmniGrab Bridge extension (Manifest V3)

---

## Quick start (AppImage)

Grab the latest `OmniGrab-2.0.0-x86_64.AppImage` from the releases page (or build it yourself — see [Building the AppImage](#building-the-appimage)), then:

```bash
chmod +x OmniGrab-2.0.0-x86_64.AppImage
./OmniGrab-2.0.0-x86_64.AppImage
```

### What happens on first launch

1. OmniGrab starts and the local bridge begins listening (default `127.0.0.1:8765`).
2. **Auto-install:** OmniGrab detects your system Firefox profile(s) at `~/.mozilla/firefox/` (or `~/.config/mozilla/firefox/`) and installs the OmniGrab Bridge extension permanently — copying the XPI into each profile's `extensions/` directory and disabling signature enforcement in `user.js`. A one-time dialog confirms the install; you only need to restart Firefox once to activate it.
3. The bundled Firefox ESR is copied to `~/.local/share/omnigrab/firefox` (once per bundled version, about 300 MB; this lets Firefox keep running after OmniGrab exits and the AppImage is unmounted).
4. A dedicated profile is created at `~/.config/omnigrab/firefox-profile`, with the OmniGrab Bridge extension pre-installed and signature checks disabled for that profile.
5. The bundled Firefox opens automatically with the extension already active.

No `about:debugging` steps are needed with the AppImage.

> **Why a bundled Firefox?** Release builds of Firefox reject unsigned extensions for permanent installation. The AppImage ships Firefox ESR, which can run the unsigned locally-bundled extension permanently in a dedicated profile. Your system Firefox is left completely untouched.

- Use the **Open Firefox** button in OmniGrab's header to launch the bundled browser at any time.
- Disable automatic opening in **Settings → Firefox integration → Open the included Firefox automatically when OmniGrab starts**.
- Pin the OmniGrab icon from Firefox's extensions (puzzle-piece) menu to reach the toolbar popup. Right-click menu actions and automatic download capture work without pinning.

> On systems without FUSE 2, run the AppImage with `--appimage-extract-and-run`:
> ```bash
> ./OmniGrab-2.0.0-x86_64.AppImage --appimage-extract-and-run
> ```

---

## Using OmniGrab

1. **Paste a link** into the URL box, or click **Paste** to use the clipboard.
2. Choose a **Format** preset (or click **Analyze formats** to list every available format for a video page).
3. Choose the **Save to** folder if needed.
4. Click **Download** (or press Enter). The job appears in the queue with live progress, speed and ETA.
5. Use the queue actions to cancel, retry, remove, open the finished file, or open the download folder.

Direct file links (ZIP, PDF, EXE, 7z, ISO, …) don't need a video format preset — OmniGrab detects the type and downloads the file directly, then labels it in the queue.

### Video presets

| Video | Audio |
| --- | --- |
| Best quality (MP4 / MKV / WEBM / AVI / MOV / FLV) | MP3 |
| 2160p (4K) MP4 | M4A (AAC) |
| 1440p MP4 | OPUS |
| 1080p MP4 / MKV / WEBM | OGG (Vorbis) |
| 720p MP4 | FLAC (lossless) |
| 480p MP4 | WAV (lossless) |
| 360p MP4 | Original audio (no conversion) |

Bitrate choices for lossy audio: **Best quality, 320, 256, 192, 128 kbps**.

---

## Firefox integration

### Option A — Bundled Firefox (AppImage, recommended)

Everything is automatic:

- Extension installed in `~/.config/omnigrab/firefox-profile` as `omnigrab@local.app.xpi`.
- Active permanently; no signing or manual loading required.
- Managed profile prefs live in `~/.config/omnigrab/firefox-profile/user.js`.
- The bundled browser opens on startup unless already running or auto-launch is disabled.

### Option B — Your own Firefox (source run or system browser)

OmniGrab now **auto-installs the Bridge extension permanently** into your system Firefox profile(s) on startup. It:

1. Detects your Firefox profile(s) at `~/.mozilla/firefox/` (standard Firefox) or `~/.config/mozilla/firefox/`.
2. Copies the bundled `omnigrab@local.app.xpi` into each profile's `extensions/` directory.
3. Writes `user.js` with signature enforcement disabled (`xpinstall.signatures.required = false`) so Firefox accepts the unsigned extension permanently.
4. Shows a one-time confirmation dialog telling you to restart Firefox once to activate it.

If auto-install doesn't work for any reason, you can still load it manually:

1. Keep OmniGrab running with the bridge enabled.
2. Open `about:debugging#/runtime/this-firefox` in Firefox.
3. Click **Load Temporary Add-on…**.
4. Select either:
   - `firefox-extension/manifest.json`, or
   - the packaged `dist/omnigrab-firefox.xpi`.
5. The **OmniGrab Bridge** card should show its background script as running.

The temporary add-on is removed when Firefox restarts; reload it the same way afterwards. For a permanent install in your own Firefox without relying on OmniGrab's auto-install, sign the extension as an unlisted add-on via [addons.mozilla.org](https://addons.mozilla.org/developers/) or use Firefox ESR / Developer Edition / Nightly with `xpinstall.signatures.required = false`.

> Do **not** use `about:addons` → “Install Add-on From File…” for the unsigned files. Release Firefox will reject the `.xpi` as “not verified” and a raw `manifest.json` as “corrupt” — those messages come from the signed-add-on installer, not from a broken manifest.

### Extension actions

| Action | How |
| --- | --- |
| Send current page | Click the OmniGrab toolbar icon → **Send current page** |
| Send link / video / audio / image / page | Right-click → **Download with OmniGrab** |
| Catch normal Firefox downloads | Enabled by default (**Catch Firefox downloads** in the popup); clicking a download hands it to OmniGrab instead of Firefox |
| Change bridge port | Extension popup → **Bridge port** (must match OmniGrab's port setting) |
| Clipboard fallback | Copy a link address in Firefox; OmniGrab detects it and fills the URL box |

### Extension permissions

| Permission | Why it's needed |
| --- | --- |
| `contextMenus` | Adds the “Download with OmniGrab” right-click item |
| `activeTab` | Reads the current tab's title/URL when sending from the popup |
| `storage` | Saves bridge port and the “Catch Firefox downloads” toggle |
| `downloads` | Detects browser downloads, pauses/cancels them and erases them after hand-off |
| `http://127.0.0.1/*`, `http://localhost/*` | Talks only to the local OmniGrab bridge |

The bridge listens on loopback only and never exposes downloads or browsing data to the network.

---

## Firefox extension on addons.mozilla.org

The **OmniGrab Bridge** Firefox extension (Manifest V3) is published on [addons.mozilla.org](https://addons.mozilla.org/en-US/firefox/extensions/). You can install it directly from the AMO store — no manual loading required — and it will receive automatic updates through Firefox's built-in add-on system.

Extension ID: `omnigrab@local.app` (internal; AMO assigns its own public ID during review)

---

## Settings

Settings are stored in `~/.config/omnigrab/settings.json` and editable from **Settings** in the app.

| Key | Default | Description |
| --- | --- | --- |
| `download_dir` | `~/Downloads` | Where finished files are saved |
| `max_concurrent` | `2` | Simultaneous downloads (1–8) |
| `default_preset` | `video_best_mp4` | Default format preset |
| `allow_playlists` | `false` | Download every entry in a playlist link |
| `embed_metadata` | `true` | Write title/artist metadata into media |
| `embed_thumbnail` | `true` | Embed cover art when available |
| `bridge_enabled` | `true` | Run the local Firefox bridge on launch |
| `bridge_port` | `8765` | Loopback port for the bridge |
| `bridge_auto_download` | `true` | Start downloads immediately when sent from Firefox |
| `clipboard_watch` | `true` | Detect copied links in the clipboard |
| `clipboard_auto_download` | `false` | Automatically download clipboard links |
| `use_firefox_cookies` | `false` | Read cookies from Firefox for login-protected videos |
| `firefox_autolaunch` | `true` | AppImage only: open bundled Firefox automatically on launch |

---

## Running from source

Requirements: Linux, Python 3.10+ (tested on 3.13), and `ffmpeg`/`ffprobe` on `PATH`.

```bash
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
./run.sh
```

or launch the app module directly:

```bash
.venv/bin/python -m omnigrab
```

The source run does not include the bundled Firefox ESR; use the extension with your own Firefox via temporary loading (see [Option B](#option-b--your-own-firefox-source-run-or-system-browser) or the AMO-listed extension).

---

## Building the AppImage

The build script downloads the standalone Python runtime, static FFmpeg, Firefox ESR and `appimagetool`, assembles an AppDir and packs the final AppImage into `dist/`.

```bash
packaging/build_appimage.sh
```

- Output: `dist/OmniGrab-<version>-x86_64.AppImage`
- Build cache (downloads and AppDir): `${XDG_CACHE_HOME:-~/.cache}/omnigrab-build` by default. Override with `BUILD_DIR=/path/to/cache` and `OUT_DIR=/path/to/output`.
- Requirements: `bash`, `curl`, `tar`, `xz`, `python3`, and the project `.venv` with requirements installed.

What gets packed:

```text
AppDir/
├── AppRun                         launcher (sets PATH/PYTHONPATH, OMNIGRAB_* vars)
├── omnigrab.desktop               desktop entry
├── omnigrab.png / .DirIcon        app icon
└── usr/lib/omnigrab/
    ├── omnigrab/                  Python app package
    ├── assets/                    SVG icons
    ├── firefox-extension/         extension source
    ├── dist/omnigrab-firefox.xpi  packaged extension
    ├── python/                    standalone Python + site-packages
    ├── ffmpeg/bin/                static ffmpeg + ffprobe
    └── firefox/                   Firefox ESR
```

---

## Project layout

```text
omnigrab/
├── omnigrab/
│   ├── __main__.py        application entry point
│   ├── config.py          paths, settings, presets, format/MIME helpers
│   ├── theme.py           Qt stylesheet and palette
│   ├── engine.py          yt-dlp + FFmpeg workers, direct-file handling
│   ├── bridge.py          local HTTP bridge for the Firefox extension
│   ├── firefox_bundle.py  bundled Firefox ESR setup, profile seeding, launcher
│   ├── dialogs.py         format picker and settings dialogs
│   └── mainwindow.py      main window, queue model, progress delegate
├── firefox-extension/     Firefox MV3 WebExtension ("OmniGrab Bridge")
│   ├── manifest.json
│   ├── background.js
│   ├── popup.html / .css / .js
│   └── icons/
├── assets/                application and UI SVG icons
├── packaging/
│   ├── build_appimage.sh  self-contained AppImage builder
│   └── package_for_amo.sh AMO submission packager
├── docs/screenshot.png    README screenshot
├── dist/                  build outputs (AppImage, packaged XPI)
├── requirements.txt       PySide6-Essentials, yt-dlp[default]
├── run.sh                 source launcher
└── CHANGELOG.md           release history
```

### How it works

- **Engine**: `DownloadWorker`/`AnalyzeWorker` run `yt-dlp`'s Python API inside Qt `QThread`s. Direct files are resolved with a lightweight `HEAD`/`GET` probe (`Content-Disposition`, MIME type, final URL) and downloaded via a literal `outtmpl`; media streams are merged/converted with FFmpeg postprocessors.
- **Bridge**: `http.server.ThreadingHTTPServer` bound to `127.0.0.1` handles `GET /ping` and `POST /add`, emits a Qt signal, and the main window queues the job. Payloads are size-limited and validated.
- **Extension**: An MV3 service worker that sends page/link data to the bridge and intercepts `downloads.onCreated` to hand browser downloads over to OmniGrab.
- **Bundled Firefox**: `firefox_bundle.py` copies Firefox ESR into the user's data directory, writes a managed profile `user.js`, places the XPI in the profile's `extensions/` directory, and launches Firefox with `--new-instance --profile …`, checked against Firefox's profile lock.

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for release history. The latest release is **v2.0.0**.

---

## Troubleshooting

| Problem | Fix |
| --- | --- |
| System Firefox says the add-on “has not been verified” | Release Firefox only allows signed permanent add-ons. Use the AppImage's bundled Firefox, load temporarily via `about:debugging`, install from AMO, or sign via AMO. |
| System Firefox says `manifest.json` “appears to be corrupt” | You're using `about:addons` → Install Add-on From File. Use `about:debugging#/runtime/this-firefox` → **Load Temporary Add-on…** and select `manifest.json` or the `.xpi`. |
| Auto-install didn't install the extension in your system Firefox | Open **Settings → Firefox integration** and click **Install OmniGrab extension permanently in Firefox**, then restart Firefox. Check the status bar for error messages. |
| AppImage won't start (FUSE error) | Install FUSE 2, or run `./OmniGrab-*.AppImage --appimage-extract-and-run`. |
| Bridge chip is red / port already in use | Change the port in **Settings**, then set the same port in the extension popup (or restart OmniGrab with a free port). |
| Bundled Firefox didn't open or extension is missing | Delete `~/.config/omnigrab/firefox-profile` and `~/.local/share/omnigrab/firefox`, then restart the AppImage to recreate them. |
| Downloads from a site require login | Enable **Use Firefox cookies for login-protected videos** in Settings. |
| A site fails to download | Update `yt-dlp`/the app; some DRM-protected or unsupported sites aren't handled by yt-dlp. |
| First AppImage launch takes a few seconds | It copies the bundled Firefox ESR (~300 MB) to your data directory once per version. Later launches are fast. |

---

## Credits

- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — video/audio extraction engine
- [FFmpeg](https://ffmpeg.org/) — merging, conversion, audio extraction and embedding
- [Qt / PySide6](https://www.qt.io/qt-for-python) — desktop UI
- [Firefox ESR](https://www.mozilla.org/firefox/enterprise/) — bundled browser for the self-contained AppImage
- [AppImage](https://appimage.org/) — portable Linux packaging

---

## License

No license file is included in this repository yet.
