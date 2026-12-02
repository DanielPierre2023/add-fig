#!/usr/bin/env bash
# Stage the ADD Fig Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.add-fig-nightly"
mv "$stage/bin/add-fig" "$stage/bin/.add-fig-nightly/add-fig"
awk -v real='"$(dirname "$0")/.add-fig-nightly/add-fig"' '{ gsub(/@REAL_BIN@/, real); print }' \
  "$here/nightly-package-launch.sh" >"$stage/bin/add-fig"
chmod 755 "$stage/bin/add-fig"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
