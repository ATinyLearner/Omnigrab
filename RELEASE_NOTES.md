# OmniGrab v1.0.0 — Initial Release

**Release date:** 2026-12-24

The first release of **OmniGrab**, a Qt 6 desktop download manager for Linux that downloads video, audio, and any direct file — with automatic Firefox integration.

Everything is packaged into a single self-contained AppImage: Python, Qt, yt-dlp, static FFmpeg, and a bundled Firefox ESR with the OmniGrab Bridge extension pre-installed.

---

## Highlights

- **Video & audio from thousands of sites** via yt-dlp, with formats from 360p up to 4K in MP4, MKV, WEBM, AVI, MOV, or FLV.
- **Audio extraction** to MP3, M4A (AAC), OPUS, OGG (Vorbis), FLAC, WAV, or the original audio track, with optional bitrate selection.
- **Exact format picking** — analyze a page, list every available stream/format, and pick the one you want. Video-only streams are merged with the best audio automatically.
- **Any direct file** — ZIP/RAR/7-Zip archives, PDFs, documents, installers, executables, disk images, ebooks, packages, and more. File type is detected from headers/redirects/URLs and shown with a proper label in the queue.
- **Modern Qt 6 dark UI** with live progress, speed, ETA, cancel/retry/remove, open file/folder, clear finished, configurable concurrency, and persistent settings.
- **Firefox integration** — send pages or links from the toolbar popup or right-click menu, and automatically hand normal Firefox downloads over to OmniGrab.
- **Zero-setup Firefox extension** — the AppImage ships Firefox ESR, creates a dedicated profile, pre-installs the extension, and opens the browser automatically on launch.

---

## Downloads

| File | Size | SHA-256 |
| --- | --- | --- |
| `OmniGrab-1.0.0-x86_64.AppImage` | 288 MB | `da0f7bee40af1e458c2eedc7f5a52cf73362c4c30c7adfcd07e71c836093201a` |

## Installation

```bash
chmod +x OmniGrab-1.0.0-x86_64.AppImage
./OmniGrab-1.0.0-x86_64.AppImage
```

On first launch, OmniGrab:

1. Starts the local Firefox bridge on `127.0.0.1:8765`.
2. Copies the bundled Firefox ESR to `~/.local/share/omnigrab/firefox` (about 300 MB, once per bundled version).
3. Creates a dedicated Firefox profile at `~/.config/omnigrab/firefox-profile` and pre-installs the **OmniGrab Bridge** extension there.
4. Opens the bundled Firefox automatically with the extension already active.

No `about:debugging`, Python, Qt, FFmpeg, or browser installation is needed.

> **FUSE not available?** Run with `--appimage-extract-and-run`:
> ```bash
> ./OmniGrab-1.0.0-x86_64.AppImage --appimage-extract-and-run
> ```

---

## What's included

- **OmniGrab 1.0.0** (Qt 6 / PySide6 6.12.1)
- **Python 3.13.18** standalone runtime with all dependencies
- **yt-dlp 2026.12.12** (with extras)
- **requests 2.34.2**
- **Static FFmpeg + FFprobe 7.0.2**
- **Firefox ESR 153.9.0** (bundled, dedicated profile)
- **OmniGrab Bridge extension 1.0.1** (`omnigrab@local.app`)

Also available separately: `omnigrab-firefox.xpi` for manual/temporary loading in your own Firefox.

---

## Using the Firefox extension

- **Send current page:** click the OmniGrab icon (pin it from the extensions puzzle menu) → **Send current page**.
- **Send a link, video, audio, image, or page:** right-click → **Download with OmniGrab**.
- **Catch Firefox downloads:** enabled by default in the popup. Firefox pauses the download, hands it to OmniGrab, and removes the browser download on success — or resumes it if OmniGrab isn't running.
- **Bridge port:** configurable in the extension popup; must match OmniGrab's port setting.
- **Clipboard fallback:** copy a link address in Firefox and OmniGrab can fill it into the URL box (optional auto-download).

Your system Firefox is left untouched. To use the extension in your own release Firefox, load `manifest.json` or `dist/omnigrab-firefox.xpi` temporarily via `about:debugging#/runtime/this-firefox`.

---

## Settings

Stored in `~/.config/omnigrab/settings.json` and editable in the app:

| Setting | Default |
| --- | --- |
| `download_dir` | `~/Downloads` |
| `max_concurrent` | `2` (1–8) |
| `default_preset` | `video_best_mp4` |
| `allow_playlists` | `false` |
| `embed_metadata` / `embed_thumbnail` | `true` |
| `bridge_enabled` / `bridge_auto_download` | `true` |
| `bridge_port` | `8765` |
| `clipboard_watch` / `clipboard_auto_download` | `true` / `false` |
| `use_firefox_cookies` | `false` |
| `firefox_autolaunch` | `true` |

---

## Known limitations

- **Linux x86_64 only** in this release; the AppImage requires FUSE 2 (or `--appimage-extract-and-run`).
- **System Firefox (release build) cannot permanently install the unsigned extension** — use the bundled Firefox ESR in the AppImage, load it temporarily via `about:debugging`, or sign it through AMO. This is a Firefox signing policy, not a bug in OmniGrab.
- **First launch takes a few seconds** while the ~300 MB bundled Firefox ESR is copied to the user data directory. Later launches are fast.
- **No automatic updates yet** — download a newer AppImage to update. The bundled Firefox profile and settings persist.
- **DRM-protected or unsupported sites** aren't handled by yt-dlp.
- **Clipboard auto-download is off by default** to avoid unexpected downloads.

---

## Verified in this release

- AppImage launches, starts the local bridge, copies Firefox ESR, creates the profile, and launches the bundled browser.
- OmniGrab Bridge extension is active on first run, with no onboarding/Terms dialogs.
- Bridge-delivered downloads save to the configured folder with correct contents.
- Bundled Python + static FFmpeg convert media end-to-end (e.g. MP4 → MP3).
- Bundled Firefox keeps running after OmniGrab exits and the AppImage is unmounted.
- Relaunching OmniGrab does not spawn a duplicate Firefox; **Open Firefox** launches it when closed.
- Settings and Firefox integration controls (auto-launch toggle, manual launch) work as expected.

---

## Credits

- [yt-dlp](https://github.com/yt-dlp/yt-dlp)
- [FFmpeg](https://ffmpeg.org/)
- [Qt / PySide6](https://www.qt.io/qt-for-python)
- [Firefox ESR](https://www.mozilla.org/firefox/enterprise/)
- [AppImage](https://appimage.org/)
