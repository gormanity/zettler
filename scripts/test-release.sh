#!/usr/bin/env bash
set -euo pipefail

dist=$(mktemp -d)
trap 'rm -rf "$dist"' EXIT
bash scripts/package-release.sh "$dist"
for os in darwin linux windows; do
  for arch in amd64 arm64; do
    archive="$dist/zettler-$os-$arch"
    if [[ $os == windows ]]; then
      [[ $(unzip -Z1 "$archive.zip") == zettler.exe ]]
    else
      [[ $(tar -tzf "$archive.tar.gz") == zettler ]]
    fi
  done
done

tar -xzf "$dist/zettler-$(go env GOOS)-$(go env GOARCH).tar.gz" -C "$dist"
"$dist/zettler" --help > "$dist/help"
grep -q 'Usage:' "$dist/help"
