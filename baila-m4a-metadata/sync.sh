#!/usr/bin/env bash
# Download any playlist songs not yet listed in archive.txt.
# Extra arguments are passed through to yt-dlp, e.g. ./sync.sh --simulate
set -euo pipefail

# archive.txt and songs/ live next to this script.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# exec: yt-dlp replaces this shell, so it gets Ctrl+C and its exit code is kept.
exec yt-dlp \
    --download-archive archive.txt \
    --paths songs \
    -f "ba[ext=m4a]" \
    --embed-metadata \
    --embed-thumbnail \
    --no-embed-chapters \
    -t sleep \
    "$@" \
    "https://music.youtube.com/playlist?list=PLZ4uid1yktsQllxBi_yF4eOvtOXdxSAuQ"
