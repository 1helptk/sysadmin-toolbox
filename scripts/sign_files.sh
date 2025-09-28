#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
GPG_KEY="YOUR_KEY_ID"
gpg --default-key "$GPG_KEY" --armor --output files/checksums.txt.asc --sign files/checksums.txt
echo "✔ checksums.txt підписано GPG-ключем $GPG_KEY"
