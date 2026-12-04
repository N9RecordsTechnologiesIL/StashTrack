#!/bin/sh
# Builds an (unsigned) macOS installer .pkg that places StashTrack.vst3 into
# the system VST3 folder.
#
#   build-pkg.sh <path-to-StashTrack.vst3> <version> <out-dir>
#
# Install runtime tools with `sudo port install uv ffmpeg deno` or
# `brew install uv ffmpeg deno`. StashTrack uses uv to manage yt-dlp.
# For the unsigned pkg, use Open Anyway under System Settings > Privacy &
# Security if macOS blocks the installer.
set -eu

VST3_PATH="$1"
VERSION="$2"
OUT_DIR="$3"

[ -d "$VST3_PATH" ] || { echo "not a .vst3 bundle: $VST3_PATH"; exit 1; }
mkdir -p "$OUT_DIR"

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

mkdir -p "$STAGE/root"
cp -R "$VST3_PATH" "$STAGE/root/StashTrack.vst3"

PKG="$OUT_DIR/StashTrackv${VERSION}-macOS.pkg"

pkgbuild \
  --root "$STAGE/root" \
  --identifier "com.n9records.stashtrack" \
  --version "$VERSION" \
  --install-location "/Library/Audio/Plug-Ins/VST3" \
  "$PKG"

echo "built $PKG"
