#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
rm -f files/checksums.txt
for f in downloads/*; do
  [ -f "$f" ] || continue
  sha256sum "$f" >> files/checksums.txt
  echo "✔ Хеш згенеровано для $f"
done
