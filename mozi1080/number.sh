#!/usr/bin/env bash
# Prefix each video with its line number in archive.txt: "mozi 0001 ｜ Title [id].mp4".
# Safe to rerun: correctly numbered videos are skipped, and numbers with
# different padding are fixed. Preview with ./number.sh -n
set -euo pipefail
shopt -s nullglob
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

n=0
while read -r _ id; do
    n=$((n + 1))
    printf -v prefix 'mozi %04d ｜ ' "$n"
    for f in videos/*"[$id].mp4"; do
        name=${f##*/}
        title=$name
        [[ $name =~ ^mozi\ [0-9]+\ ｜\ (.*)$ ]] && title=${BASH_REMATCH[1]}
        new=$prefix$title
        [[ $name == "$new" ]] && continue
        echo "$new"
        [[ ${1-} == -n ]] || mv -n -- "$f" "videos/$new"
    done
done < archive.txt
