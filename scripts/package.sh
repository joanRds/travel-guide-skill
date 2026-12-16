#!/usr/bin/env bash
# Builds dist/<skill>.zip for each skill, ready to upload in Claude.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
for dir in skills/*/; do
  name="$(basename "$dir")"
  rm -f "dist/${name}.zip"
  (cd skills && zip -rq "../dist/${name}.zip" "$name" -x '*.DS_Store')
  echo "Built dist/${name}.zip"
done
