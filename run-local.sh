#!/usr/bin/env bash
# Run the examples with a LOCAL mdbook checkout — for trying features that are
# not released yet. Looks in ../mdbook; set MDBOOK_HOME to point elsewhere.
#
#   ./run-local.sh                       build every example, fail on any error or warning
#   ./run-local.sh dev 05-linked-notes   live preview of one example
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
home=${MDBOOK_HOME:-$here/../mdbook}
[ -f "$home/bin/mdbook.mjs" ] || { echo "No mdbook checkout at $home (set MDBOOK_HOME)." >&2; exit 1; }
[ -d "$home/node_modules" ] || { echo "Run 'npm ci' in $home first." >&2; exit 1; }
home=$(cd "$home" && pwd)

branch=$(git -C "$home" rev-parse --abbrev-ref HEAD 2>/dev/null || echo '?')
commit=$(git -C "$home" rev-parse --short HEAD 2>/dev/null || echo '?')
dirty=$([ -z "$(git -C "$home" status --porcelain 2>/dev/null)" ] || echo ', uncommitted changes')
export MDBOOK_LABEL="local checkout $home ($branch @ $commit$dirty)"
export MDBOOK_VERSION=local
mdbook() { node "$home/bin/mdbook.mjs" "$@"; }
source "$here/scripts/run.sh"
