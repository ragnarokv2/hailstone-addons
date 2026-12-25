#!/bin/sh
# Builds and publishes one add-on as its own GitHub release: tools/release.sh clicky-finder 1.0.0 "description"
# Needs a Hailstone client checkout (HAILSTONE_SRC, for tools/make_addon.py), python and gh.
# Tag: <name>-v<version>. A release holds that add-on's manifest and package; the client reads them as assets.
set -eu
name=$1; version=$2; desc=$3
out=$(mktemp -d)
python "$HAILSTONE_SRC/tools/make_addon.py" --name "$name" --kind script --version "$version" \
    --caps read,ui,commands,chat,events --required-tlos Me,Zone --suggested-tlos none \
    --author ragnarokv2 --description "$desc" --dir "$name" --out "$out"
gh release create "$name-v$version" "$out"/* --title "$name $version" --notes "$desc"
