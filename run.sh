#!/usr/bin/env bash
set -euo pipefail
archive=${1:?rootfs tar.zst or tar.gz}
hash=${2:?sha256}
out=${3:?new output tar}
[[ $hash =~ ^[a-f0-9]{64}$ && ! -e $out ]]
printf '%s  %s\n' "$hash" "$archive" | sha256sum --check --status
tmp=$(mktemp "$(dirname "$out")/.wsl.XXXXXX")
trap 'rm -f "$tmp"' EXIT
case "$archive" in
  *.zst) zstd -dc -- "$archive" > "$tmp";;
  *.gz) gzip -dc -- "$archive" > "$tmp";;
  *) exit 2;;
esac
tar -tf "$tmp" | sed 's|^\./||' | grep -Ex '((usr/)?bin/(sh|bash))' > /dev/null
mv "$tmp" "$out"
sha256sum -- "$out"
