#!/usr/bin/env bash
# Packs each folder in skills/ into downloads/<name>.skill
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$root/downloads"
rm -f "$root"/downloads/*.skill

cd "$root/skills"
for dir in */; do
  name="${dir%/}"
  zip -qr -X "$root/downloads/$name.skill" "$name"
  echo "packed $name"
done
