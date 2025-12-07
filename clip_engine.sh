#!/data/data/com.termux/files/usr/bin/bash

# =========================
# CONFIG
# =========================
INPUT_DIR="/sdcard/ContentEngine/SourceEpisodes"
CLIP_DIR="/sdcard/ContentEngine/GeneratedClips"
STITCH_DIR="/sdcard/Clips/Stitched"
CLIP_LENGTH=20   # seconds per clip (change to 15/30 if you want)

mkdir -p "$CLIP_DIR"
mkdir -p "$STITCH_DIR"

# =========================
# CUT VIDEO INTO CLIPS
# =========================

cut_video() {
    INPUT="$(ls "$INPUT_DIR"/*.mp4 2>/dev/null | head -n 1)"

    if [ -z "$INPUT" ]; then
        echo "No .mp4 file found in $INPUT_DIR"
        exit 1
    fi

    echo "Cutting '$INPUT' into $CLIP_LENGTH-second clips..."

    # Get duration in seconds (integer) using ffprobe
    duration_raw=$(ffprobe -v error -select_streams v:0 \
        -show_entries stream=duration -of default=nw=1:nk=1 "$INPUT")
    total_seconds=${duration_raw%.*}   # drop decimal part

    start=0
    n=1

    while [ "$start" -lt "$total_seconds" ]; do
        outfile="$CLIP_DIR/clip_$(printf "%03d" $n).mp4"

        ffmpeg -y -ss "$start" -i "$INPUT" -t "$CLIP_LENGTH" -c copy "$outfile" >/dev/null 2>&1
        if [ $? -ne 0 ] || [ ! -s "$outfile" ]; then
            rm -f "$outfile"
            break
        fi

        echo "Created: $outfile"
        n=$((n+1))
        start=$((start + CLIP_LENGTH))
    done

    echo "All clips created in: $CLIP_DIR"
}


# =========================
# STITCH CLIPS
# =========================
stitch_clips() {
    selection="$1"
    if [ -z "$selection" ]; then
        echo "Usage: ./clip_engine.sh stitch 4-7   OR   ./clip_engine.sh stitch 1,3,8"
        exit 1
    fi

    list=$(mktemp)

    if [[ "$selection" == *"-"* ]]; then
        IFS='-' read -r A B <<< "$selection"
        for i in $(seq $A $B); do
            echo "file '$CLIP_DIR/clip_$(printf "%03d" $i).mp4'" >> "$list"
        done
    else
        IFS=',' read -ra arr <<< "$selection"
        for x in "${arr[@]}"; do
            echo "file '$CLIP_DIR/clip_$(printf "%03d" $x).mp4'" >> "$list"
        done
    fi

    out="$STITCH_DIR/stitched_$(date +%Y%m%d_%H%M%S).mp4"
    ffmpeg -y -f concat -safe 0 -i "$list" -c copy "$out"

    rm "$list"
    echo "Saved stitched file → $out"
}

# =========================
# MAIN
# =========================
cmd="$1"
[ -z "$cmd" ] && cmd="cut"

case "$cmd" in
    cut)
        cut_video
        ;;
    stitch)
        shift
        stitch_clips "$1"
        ;;
    *)
        echo "Unknown command"
        ;;
esac
