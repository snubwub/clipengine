# ClipEngine

A Termux-based bash script that automatically cuts a source video into short-form clips (like TikTok or YouTube Shorts) using a configurable clip length and output folders.

## How it works

- Watches a **SourceEpisodes** folder for `.mp4` files  
- Creates output folders for:
  - `GeneratedClips` – raw sliced clips
  - `Clips/Stitched` – stitched/combined output (future use)
- Uses a configurable `CLIP_LENGTH` (default: 20 seconds) to split the source video into evenly sized segments.
- Runs entirely on-device inside **Termux** on Android.

Key paths (from the script):

- `INPUT_DIR="/sdcard/ContentEngine/SourceEpisodes"`
- `CLIP_DIR="/sdcard/ContentEngine/GeneratedClips"`
- `STITCH_DIR="/sdcard/Clips/Stitched"`

## Usage

1. Install **Termux** on Android and set up `ffmpeg` (and any other deps you use).
2. Copy your source `.mp4` files into:

   ```text
   /sdcard/ContentEngine/SourceEpisodes
