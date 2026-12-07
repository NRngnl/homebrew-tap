#!/bin/sh
# Rewrites Casks/wireproxy-gui.rb for a release of NRngnl/wireproxy-gui (default: the latest).
# usage: scripts/bump.sh [vX.Y.Z]   needs gh, authenticated for the public repo.
set -eu
cd "$(dirname "$0")/.."
repo=NRngnl/wireproxy-gui
tag=${1:-$(gh release view -R "$repo" --json tagName -q .tagName 2>/dev/null || true)}
[ -n "$tag" ] || { echo "no release yet, nothing to bump"; exit 0; }
version=${tag#v}
# Each macOS zip ships with a .sha256 file. Until both are uploaded the release is still
# being built: wait for the next run instead of failing this one.
sha_for() {
  gh release download "$tag" -R "$repo" -p "wireproxy-gui_${version}_darwin_$1.app.zip.sha256" -O - 2>/dev/null |
    awk '{print $1}'
}
arm=$(sha_for aarch64) && intel=$(sha_for x86_64) && [ -n "$arm" ] && [ -n "$intel" ] || {
  echo "$tag has no macOS checksums yet, nothing to bump"; exit 0; }
# Edit only version and checksums so hand-made cask fixes survive the bump.
sed -i.bak \
  -e "s/^  version \".*\"/  version \"$version\"/" \
  -e "s/^  sha256 arm: *\"[0-9a-f]*\",/  sha256 arm:   \"$arm\",/" \
  -e "s/^         intel: \"[0-9a-f]*\"/         intel: \"$intel\"/" \
  Casks/wireproxy-gui.rb
rm -f Casks/wireproxy-gui.rb.bak
echo "wireproxy-gui $tag arm=$arm intel=$intel"
