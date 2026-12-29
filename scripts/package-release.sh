#!/usr/bin/env bash
set -euo pipefail

dist=${1:?provide an output directory}
mkdir -p "$dist"
dist=$(cd "$dist" && pwd)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT

for os in darwin linux windows; do
  for arch in amd64 arm64; do
    name=zettler
    if [[ $os == windows ]]; then name=zettler.exe; fi
    CGO_ENABLED=0 GOOS=$os GOARCH=$arch go build -trimpath -ldflags='-s -w' -o "$stage/$name" .
    archive="$dist/zettler-$os-$arch"
    if [[ $os == windows ]]; then
      zip -qj "$archive.zip" "$stage/$name"
    else
      tar -czf "$archive.tar.gz" -C "$stage" "$name"
    fi
  done
done
