#!/bin/bash
# Builds NeonLyrics.app and NeonLyrics.zip (needs Xcode 26 or later)
set -euo pipefail
cd "$(dirname "$0")"
APP=build/NeonLyrics.app
rm -rf build
mkdir -p "$APP/Contents/MacOS"
for arch in arm64 x86_64; do
  swiftc -parse-as-library -O -target "$arch-apple-macos26.0" *.swift -o "build/$arch"
done
lipo -create build/arm64 build/x86_64 -output "$APP/Contents/MacOS/NeonLyrics"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleExecutable</key><string>NeonLyrics</string>
  <key>CFBundleIdentifier</key><string>io.github.pruthvirajwaghmare.neonlyrics</string>
  <key>CFBundleName</key><string>Neon Lyrics</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>LSMinimumSystemVersion</key><string>26.0</string>
  <key>NSAppleEventsUsageDescription</key><string>Neon Lyrics reads the current song from Music and Spotify and controls playback.</string>
</dict>
</plist>
PLIST
codesign --force --sign - "$APP"
"$APP/Contents/MacOS/NeonLyrics" --selftest
ditto -c -k --keepParent "$APP" build/NeonLyrics.zip
