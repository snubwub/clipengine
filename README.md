[README.md](https://github.com/user-attachments/files/24017229/README.md)
# ClipEngine

A Termux-based bash script that automatically cuts a source video into short-form clips (like TikTok or YouTube Shorts) using a configurable clip length and output folders.

## How it works

- Watches a `SourceEpisodes` folder for `.mp4` files  
- Creates output folders for:
  - `GeneratedClips` — raw sliced clips
  - `Clips/Stitched` — stitched/combined output (future use)
- Uses a configurable `CLIP_LENGTH` (default: 20 seconds) to split the source video into evenly sized segments
- Runs entirely on-device inside **Termux** on Android with `ffmpeg`.

### Key paths from the script:

```text
INPUT_DIR="/sdcard/ContentEngine/SourceEpisodes"
CLIP_DIR="/sdcard/ContentEngine/GeneratedClips"
STITCH_DIR="/sdcard/Clips/Stitched"
```

## Usage

1️⃣ Install Termux and ffmpeg:
```bash
pkg install ffmpeg
```

2️⃣ Place your `.mp4` files into:
```text
/sdcard/ContentEngine/SourceEpisodes
```

3️⃣ Make the script executable:
```bash
chmod +x clip_engine.sh
```

4️⃣ Run the script:
```bash
./clip_engine.sh
```

5️⃣ Generated clips are saved here:
```text
/sdcard/ContentEngine/GeneratedClips
```

## Future improvements

- Scene-based clip cutting instead of strict time slicing  
- Automatic stitching for compilations  
- Optional audio-analysis scoring for higher-engagement segments  
