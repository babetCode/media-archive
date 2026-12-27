#!/usr/bin/env bash
# Download any channel videos not yet listed in archive.txt, oldest first.
# Extra arguments are passed through to yt-dlp, e.g. ./sync.sh --simulate
set -euo pipefail

# archive.txt and videos/ live next to this script.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# -f/-S: best audio, plus the best video up to 1080p,
#        preferring AV1 (smallest), then VP9, then H.264. "res" is the smaller
#        dimension, so vertical videos are handled correctly too.
# sleep-*: go easy on YouTube's rate limits. The random interval applies before
#        each file, and video and audio are separate files (two per video).
# plugin-dirs: loads stop-on-block, which ends the run if YouTube blocks us.
# merge/remux: put the streams in an mp4 without re-encoding.
# exec: yt-dlp replaces this shell, so it gets Ctrl+C and its exit code is kept.
exec yt-dlp \
    --download-archive archive.txt \
    --plugin-dirs ../yt-dlp-plugins \
    --paths videos \
    --playlist-reverse \
    --sleep-requests 1.5 \
    --sleep-interval 20 \
    --max-sleep-interval 75 \
    -f "bv*+ba/b" \
    -S "res:1080,vcodec" \
    --merge-output-format mp4 \
    --remux-video mp4 \
    "$@" \
    "https://www.youtube.com/@AlexHormozi/videos"
