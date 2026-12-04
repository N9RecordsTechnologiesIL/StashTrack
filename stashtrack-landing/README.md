# StashTrack Landing Page

Live marketing and download site for `stashtrack.n9records.com`.

StashTrack is a JUCE VST3 by N9 Records for FL Studio beatmakers. Paste a URL,
clip the range, download with bundled yt-dlp/Deno/ffmpeg, preview the waveform, and
drag the WAV straight into the playlist.

## Stack

- Next.js 16 App Router
- React 19
- CSS Modules
- Bun for install/build/start
- Render free Node web service

## Local Development

```bash
bun install
bun run dev
```

## Production Check

```bash
bun install --frozen-lockfile
bun run typecheck
bun run build
bun run start -- -H 0.0.0.0 -p 3000
```

## Installer Download

The download buttons use local routes that redirect to the latest GitHub release assets.

- `/download/windows` serves the Windows installer.
- `/download/macos` serves `StashTrack-macOS.pkg`, the unsigned universal VST3
  installer for Intel and Apple Silicon on macOS 15 Sequoia or later. Install the
  download tools with `sudo port install uv ffmpeg deno` via MacPorts or
  `brew install uv ffmpeg deno` via Homebrew. StashTrack uses uv to run yt-dlp.
- `/download/linux` serves the Linux x86_64 tarball.

The visible version labels call `/api/latest-release`, which uses the same
GitHub latest-release resolver and falls back to the last known installer if
GitHub is temporarily unavailable.

## Render

The repository root includes `render.yaml`. It configures a Render web service
with:

- `runtime: node`
- `plan: free`
- `rootDir: stashtrack-landing`
- `buildCommand: bun install --frozen-lockfile && bun run build`
- `startCommand: bun run start -- -H 0.0.0.0 -p $PORT`
- custom domain: `stashtrack.n9records.com`

## Legal

Only download content you own, have licensed, or have rights to use.

StashTrack is free to use, copy, modify, and share for non-commercial purposes
only. No commercial use or profit is allowed. See the root `LICENSE.md`.

## Support

Email [stashtrack-support@n9records.com](mailto:stashtrack-support@n9records.com).
