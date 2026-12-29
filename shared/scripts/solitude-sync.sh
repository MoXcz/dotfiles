#!/usr/bin/env bash
# Regenerate the Solitude exports in solitude.nvim and copy them into this repo.
# Run it after changing the palette, then run `theme apply`.
# Usage: solitude-sync.sh [path to solitude.nvim]

set -euo pipefail

scripts="$(dirname "$(realpath "$0")")"
repo="${1:-$("$scripts/gcl.sh" --check MoXcz/solitude.nvim)}"
config="$scripts/../.config"

(cd "$repo" && nvim --headless -u NONE -l scripts/export.lua)

for name in solitude-dark-sea solitude-dark-forest solitude-light-sun; do
  mkdir -p "$config/themes/$name"
  cp "$repo/extras/$name/"* "$config/themes/$name/"
done
mkdir -p "$config/VSCodium/solitude-theme"
cp -r "$repo/extras/vscode/." "$config/VSCodium/solitude-theme/"
