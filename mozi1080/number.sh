#!/usr/bin/env bash
# Prefix each video with its line number in archive.txt: "mozi 1 ｜ Title [id].mp4".
# Safe to rerun: already numbered videos are skipped. Preview with ./number.sh -n
set -euo pipefail
shopt -s nullglob
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

n=0
while read -r _ id; do
    n=$((n + 1))
    for f in videos/*"[$id].mp4"; do
        name=${f##*/}
        [[ $name =~ ^mozi\ [0-9]+\ ｜\  ]] && continue
        new="mozi $n ｜ $name"
        echo "$new"
        [[ ${1-} == -n ]] || mv -n -- "$f" "videos/$new"
    done
done < archive.txt
