# Neon Lyrics for Mac

Shows lyrics for the song playing in Apple Music or Spotify, with Liquid Glass text,
a clock, blurred album art and rain. Colours follow the album art and the mood of English lyrics. Needs macOS 26 or later.

## Install
1. Download `NeonLyrics.zip` from the newest Neon Lyrics entry in
   [Releases](https://github.com/pruthvirajwaghmare/programming-practice/releases).
2. Unzip it and drag `NeonLyrics.app` into **Applications**.
3. Open it. macOS will block it the first time because it is not notarized by Apple.
   If you trust it, go to **System Settings > Privacy & Security** and click **Open Anyway**.
4. When asked, allow it to control Music or Spotify.

## Notes
- The song title and artist are sent to [LRCLIB](https://lrclib.net) to find lyrics. Some songs have none.
- YouTube is not supported yet.
- Turn on **Idle screen** to go full screen after 2 idle minutes while music plays. The app must stay open.
  This keeps the display on; it is not the macOS lock screen.

## Build it yourself
Run `./build.sh` (Xcode 26 or later).
