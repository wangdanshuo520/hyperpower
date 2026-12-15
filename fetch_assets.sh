#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
rev=c83fe32afb60bbfbaccaf4be982887e1e8dbc222
while read -r hash file; do
  if [[ -f "$file" ]]; then
    [[ "$(git hash-object "$file")" == "$hash" ]] || { echo "Checksum mismatch: $file" >&2; exit 1; }
    continue
  fi
  mkdir -p "$(dirname "$file")"
  curl -fLsS --retry 3 -o "$file.part" "https://raw.githubusercontent.com/Savoxism/HyperProve/$rev/$file"
  [[ "$(git hash-object "$file.part")" == "$hash" ]] || { echo "Checksum mismatch: $file.part" >&2; exit 1; }
  mv "$file.part" "$file"
done < assets.sha1
