#!/bin/bash
# Installs graphify if it is missing and builds the map if it is missing or
# belongs to another commit. After changes you have not committed yet, run build.sh.
set -uo pipefail
cd "$(dirname "$0")/../.." || exit 1

GRAPHIFY_VERSION=0.9.130
export PATH="$HOME/.local/bin:$PATH"

if ! command -v graphify >/dev/null; then
  if command -v uv >/dev/null; then
    uv tool install "graphifyy==$GRAPHIFY_VERSION"
  elif command -v pipx >/dev/null; then
    pipx install "graphifyy==$GRAPHIFY_VERSION"
  else
    echo "graphify needs uv (https://docs.astral.sh/uv/) or pipx to install. Continue without the map." >&2
    exit 1
  fi
  command -v graphify >/dev/null || { echo "graphify: installation failed. Continue without the map." >&2; exit 1; }
elif ! graphify --version 2>/dev/null | grep -qwF "$GRAPHIFY_VERSION"; then
  # Other projects may need the installed version, so only report it
  echo "graphify: tested with $GRAPHIFY_VERSION, installed is: $(graphify --version 2>/dev/null)" >&2
fi

# graph.json records the commit it was built from
head="$(git rev-parse HEAD 2>/dev/null || echo unknown)"
grep -q "\"built_at_commit\": *\"$head\"" graphify-out/graph.json 2>/dev/null && exit 0
bash tools/graphify/build.sh
