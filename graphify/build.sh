#!/bin/bash
# Rebuilds the graphify code map (graphify-out/). Local, no AI, no API key.
# Exclude files with .graphifyignore.
set -euo pipefail
cd "$(dirname "$0")/../.."
export PATH="$HOME/.local/bin:$PATH"
command -v graphify >/dev/null || { echo "graphify is missing, run: bash tools/graphify/ready.sh" >&2; exit 1; }
export GRAPHIFY_BACKEND=none
# Always build from scratch: otherwise deleted files stay in the map
export GRAPHIFY_FORCE=1
rm -f graphify-out/graph.json graphify-out/manifest.json
graphify extract . --code-only --no-cluster --force >/dev/null
graphify cluster-only . --no-label >/dev/null
echo "[graphify] done: graphify-out/"
