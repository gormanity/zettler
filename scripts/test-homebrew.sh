#!/usr/bin/env bash
set -euo pipefail

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
formula="$tmp/zettler.rb"
cp Formula/zettler.rb "$formula"
for os in darwin linux; do
  for arch in amd64 arm64; do
    file="zettler-$os-$arch.tar.gz"
    echo "$file" > "$tmp/$file"
  done
done

update() { python3 scripts/update-homebrew.py "$formula" "$tmp" "$1"; }
update v99.0.0
grep -q 'version "99.0.0"' "$formula"
for archive in "$tmp"/*.tar.gz; do
  hash=$(shasum -a 256 "$archive" | cut -d' ' -f1)
  grep -A1 "/$(basename "$archive")\"" "$formula" | grep -F "$hash" >/dev/null
done

cp "$formula" "$tmp/expected"
update v99.0.0
if update v98.0.0; then exit 1; fi
rm "$tmp/zettler-linux-arm64.tar.gz"
if update v99.0.1; then exit 1; fi
cmp "$formula" "$tmp/expected"
