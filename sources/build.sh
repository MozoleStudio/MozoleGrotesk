#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$ROOT_DIR"

rm -rf fonts/variable fonts/ttf fonts/webfonts
mkdir -p fonts/variable fonts/ttf fonts/webfonts

gftools builder sources/config.yaml
python3 sources/postprocess.py
