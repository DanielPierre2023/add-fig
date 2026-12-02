#!/usr/bin/env bash
# Regenerate every derived icon from the two committed sources in assets/app-icon (512-unit
# full-bleed tiles, rx=110):
#   add-fig.svg        the ADD brand mark with this app's label (FIG) under the gold bar; used for
#                      every size from 32 px up and as the scalable Linux icon
#   add-fig-small.svg  the plain ADD mark without a label, for 16-24 px, where a label is unreadable
# The add-fig-nightly* variants are the same files with the tile fill #0504AA changed to #02015C.
# `cargo xtask icon` runs this script. assets/app-icon/README.md says how the label was drawn.
#
# Needs: rsvg-convert (librsvg: apt install librsvg2-bin / brew install librsvg), the renderer the
# other ADD apps' icons and ADD Launcher's copies were made with, and python3 (stdlib only). The
# outputs are committed, so building and packaging never need these tools.
#
#   packaging/icons.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="$ROOT/assets/app-icon"
SVG="$DIR/add-fig.svg"
SMALL="$DIR/add-fig-small.svg"
ID="com.addindividualsolutions.add-fig"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v rsvg-convert >/dev/null || { echo "error: rsvg-convert not found (apt install librsvg2-bin / brew install librsvg)" >&2; exit 1; }

# macOS icons follow Apple's grid: the tile body is 824 of 1024 px with a transparent margin, so
# the Dock shows it at the same size as other apps. 512 * 1024 / 824 = 636.27 units, margin 62.14.
mac() { sed 's/viewBox="0 0 512 512"/viewBox="-62.14 -62.14 636.27 636.27"/' "$1" >"$2"
  grep -q 'viewBox="-62.14' "$2" || { echo "error: unexpected viewBox in $1" >&2; exit 1; }; }
nightly() { sed 's/fill="#0504AA"/fill="#02015C"/' "$1" >"$2"
  grep -q '#02015C' "$2" || { echo "error: no #0504AA tile in $1" >&2; exit 1; }; }
MAC="$TMP/mac.svg"; MAC_SMALL="$TMP/mac-small.svg"; mac "$SVG" "$MAC"; mac "$SMALL" "$MAC_SMALL"
N="$TMP/n.svg"; N_SMALL="$TMP/n-small.svg"; nightly "$SVG" "$N"; nightly "$SMALL" "$N_SMALL"
N_MAC="$TMP/n-mac.svg"; N_MAC_SMALL="$TMP/n-mac-small.svg"; mac "$N" "$N_MAC"; mac "$N_SMALL" "$N_MAC_SMALL"

render() { local input="$1" size="$2" output="$3"; rsvg-convert -w "$size" -h "$size" "$input" -o "$output" </dev/null; }
# The labelled source from 32 px up, the plain mark below.
pick() { if [ "$2" -le 24 ]; then echo "$3"; else echo "$1"; fi; }

# add-fig-<size>.png and the Nightly's add-fig-nightly-<size>.png: Apple's grid (the window,
# Dock and in-app icons); add-fig-nightly.png is the 512 px frame the Linux packages use.
for s in 16 32 48 64 128 256 512 1024; do
  render "$(pick "$MAC" "$s" "$MAC_SMALL")" "$s" "$DIR/add-fig-$s.png"
  render "$(pick "$N_MAC" "$s" "$N_MAC_SMALL")" "$s" "$DIR/add-fig-nightly-$s.png"
done
cp "$DIR/add-fig-nightly-512.png" "$DIR/add-fig-nightly.png"

# Linux hicolor theme (full bleed).
for s in 16 32 48 64 128 256 512; do
  mkdir -p "$DIR/hicolor/${s}x${s}/apps"
  render "$(pick "$SVG" "$s" "$SMALL")" "$s" "$DIR/hicolor/${s}x${s}/apps/$ID.png"
done
mkdir -p "$DIR/hicolor/scalable/apps"
cp "$SVG" "$DIR/hicolor/scalable/apps/$ID.svg"

# Windows .ico files (full bleed, PNG-compressed entries, 16-256 px).
ico() {
  python3 - "$@" <<'PY'
import struct, sys
out, pngs = sys.argv[1], sys.argv[2:]
blobs = [open(p, "rb").read() for p in pngs]
head = struct.pack("<HHH", 0, 1, len(blobs))
entries, data, offset = b"", b"", 6 + 16 * len(blobs)
for b in blobs:
    w, h = struct.unpack(">II", b[16:24])  # IHDR
    entries += struct.pack("<BBBBHHII", w % 256, h % 256, 0, 0, 1, 32, len(b), offset)
    data += b
    offset += len(b)
open(out, "wb").write(head + entries + data)
PY
}
ICO_PNGS=(); N_ICO_PNGS=()
for s in 16 20 24 32 40 48 64 128 256; do
  render "$(pick "$SVG" "$s" "$SMALL")" "$s" "$TMP/ico-$s.png"
  render "$(pick "$N" "$s" "$N_SMALL")" "$s" "$TMP/n-ico-$s.png"
  ICO_PNGS+=("$TMP/ico-$s.png"); N_ICO_PNGS+=("$TMP/n-ico-$s.png")
done
ico "$DIR/add-fig.ico" "${ICO_PNGS[@]}"
ico "$DIR/add-fig-nightly.ico" "${N_ICO_PNGS[@]}"

# The Nightly's macOS .icns (16-1024 px, Apple's grid); the stable one is built when packaging.
SET="$TMP/nightly.iconset"
mkdir -p "$SET"
for s in 16 32 128 256 512; do
  render "$(pick "$N_MAC" "$s" "$N_MAC_SMALL")" "$s" "$SET/icon_${s}x${s}.png"
  render "$(pick "$N_MAC" $((s * 2)) "$N_MAC_SMALL")" $((s * 2)) "$SET/icon_${s}x${s}@2x.png"
done
if command -v iconutil >/dev/null; then
  iconutil -c icns -o "$DIR/add-fig-nightly.icns" "$SET"
else
  python3 - "$DIR/add-fig-nightly.icns" "$SET" <<'PY'
import struct, sys
from pathlib import Path
# ICNS entries holding PNG data, one per pixel size (Apple's OSType for each).
out, folder = sys.argv[1], Path(sys.argv[2])
types = [("icp4", "icon_16x16.png"), ("icp5", "icon_32x32.png"), ("icp6", "icon_32x32@2x.png"),
         ("ic07", "icon_128x128.png"), ("ic08", "icon_256x256.png"), ("ic09", "icon_512x512.png"),
         ("ic10", "icon_512x512@2x.png"), ("ic11", "icon_16x16@2x.png"), ("ic12", "icon_32x32@2x.png"),
         ("ic13", "icon_128x128@2x.png"), ("ic14", "icon_256x256@2x.png")]
body = b"".join(t.encode() + struct.pack(">I", 8 + len(d)) + d for t, d in ((t, (folder / f).read_bytes()) for t, f in types))
open(out, "wb").write(b"icns" + struct.pack(">I", 8 + len(body)) + body)
PY
fi
echo "icons written to $DIR"
