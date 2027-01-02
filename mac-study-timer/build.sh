#!/bin/bash
# Builds StudyTimer.app and StudyTimer.zip (needs macOS with Xcode command line tools)
set -euo pipefail
cd "$(dirname "$0")"
APP=build/StudyTimer.app
rm -rf build
mkdir -p "$APP/Contents/MacOS"
for arch in arm64 x86_64; do
  swiftc -parse-as-library -O -target "$arch-apple-macos13.0" StudyTimer.swift -o "build/$arch"
done
lipo -create build/arm64 build/x86_64 -output "$APP/Contents/MacOS/StudyTimer"
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleExecutable</key><string>StudyTimer</string>
  <key>CFBundleIdentifier</key><string>io.github.pruthvirajwaghmare.studytimer</string>
  <key>CFBundleName</key><string>Study Timer</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>LSMinimumSystemVersion</key><string>13.0</string>
</dict>
</plist>
PLIST
codesign --force --sign - "$APP"
ditto -c -k --keepParent "$APP" build/StudyTimer.zip
