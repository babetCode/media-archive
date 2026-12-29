#!/usr/bin/env bash
# Prefix each video with its zero-padded line number in archive.txt:
# "terry 001 ｜ Title [id].mkv". Padding keeps alphabetical order correct up to 999.
# Safe to rerun: already numbered videos are skipped. Preview with ./number.sh -n
set -euo pipefail
shopt -s nullglob
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

n=0
while read -r _ id; do
    n=$((n + 1))
    printf -v num '%03d' "$n"
    for f in videos/*"[$id]".{mkv,webm,mp4}; do
        name=${f##*/}
        [[ $name =~ ^terry\ [0-9]+\ ｜\  ]] && continue
        new="terry $num ｜ $name"
        echo "$new"
        [[ ${1-} == -n ]] || mv -n -- "$f" "videos/$new"
    done
done < archive.txt
