#!/bin/sh
# Points the tui-desk formula at a release: ./bump.sh v0.7.1
# Reads the release's SHA256SUMS and rewrites the URLs (Homebrew reads the version from them)
# and their checksums.
set -eu
tag=${1:?usage: ./bump.sh vX.Y.Z}
cd "$(dirname "$0")"
sums=$(curl -fsSL "https://github.com/gak4u/tui-desk/releases/download/$tag/SHA256SUMS")
f=Formula/tui-desk.rb
trap 'rm -f "$f.new"' EXIT
SUMS=$sums awk -v tag="$tag" '
  BEGIN {
    n = split(ENVIRON["SUMS"], lines, "\n")
    for (i = 1; i <= n; i++) { split(lines[i], p, " "); sum[p[2]] = p[1] }
  }
  /url "https:\/\/github.com\/gak4u\/tui-desk\/releases\/download\// {
    sub(/download\/v[^\/]*\//, "download/" tag "/")
    asset = $0; sub(/.*\//, "", asset); sub(/".*/, "", asset)
  }
  /^ *sha256 "/ {
    if (!(asset in sum)) { print "no checksum for " asset > "/dev/stderr"; exit 1 }
    sub(/"[0-9a-f]*"/, "\"" sum[asset] "\"")
  }
  { print }
' "$f" > "$f.new"
mv "$f.new" "$f"
git diff --stat
