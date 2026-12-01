#!/usr/bin/env bash
set -euo pipefail
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
mkdir -p "$dir/root/bin"
cp /bin/busybox "$dir/root/bin/"
ln -s busybox "$dir/root/bin/sh"
tar -C "$dir/root" -czf "$dir/fs.tar.gz" .
hash=$(sha256sum "$dir/fs.tar.gz" | cut -d' ' -f1)
./run.sh "$dir/fs.tar.gz" "$hash" "$dir/import.tar"
tar -xOf "$dir/import.tar" ./bin/busybox | cmp /bin/busybox -
if ./run.sh "$dir/fs.tar.gz" "${hash//?/0}" "$dir/bad.tar"; then exit 1; fi
