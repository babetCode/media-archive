#!/usr/bin/env bash
# Download any playlist videos not yet listed in archive.txt.
# Extra arguments are passed through to yt-dlp, e.g. ./sync.sh --simulate
set -euo pipefail

# archive.txt and videos/ live next to this script.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# exec: yt-dlp replaces this shell, so it gets Ctrl+C and its exit code is kept.
exec yt-dlp \
    --download-archive archive.txt \
    --paths videos \
    -t sleep \
    -S "res:1080" \
    "$@" \
    "https://www.youtube.com/playlist?list=PLJE_RfhVsjiw"
