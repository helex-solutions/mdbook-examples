#!/usr/bin/env bash
# Run the examples with the exact PUBLISHED mdbook version named in MDBOOK_VERSION
# (a release tag) — what a reader who copies an example will get.
#
#   ./run-release.sh                      build every example, fail on any error or warning
#   ./run-release.sh dev 02-small-book    live preview of one example
#   MDBOOK_VERSION=v1.9.0 ./run-release.sh   try another tag
#
# Examples that need something newer than this version are skipped, not failed.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
MDBOOK_VERSION=${MDBOOK_VERSION:-$(tr -d ' \n' < "$here/MDBOOK_VERSION")}
case "$MDBOOK_VERSION" in
  v[0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "MDBOOK_VERSION must be a release tag such as v1.10.1, not '$MDBOOK_VERSION'." >&2; exit 1 ;;
esac
export MDBOOK_VERSION
export MDBOOK_LABEL="release $MDBOOK_VERSION"

# Installed the way the GitHub Action installs it: the tag is checked out and its
# locked dependencies installed, once, under .cache/ (ignored by Git).
home="$here/.cache/mdbook-$MDBOOK_VERSION"
if [ ! -d "$home/node_modules" ]; then
  echo "Installing mdbook $MDBOOK_VERSION into .cache/ (first run only)…"
  rm -rf "$home"
  git clone --quiet --depth 1 --branch "$MDBOOK_VERSION" https://github.com/helex-solutions/mdbook.git "$home" 2>/dev/null \
    || { echo "No such release tag: $MDBOOK_VERSION" >&2; exit 1; }
  (cd "$home" && npm ci --omit=dev --silent --no-audit --no-fund) || { rm -rf "$home/node_modules"; echo "npm ci failed." >&2; exit 1; }
fi
mdbook() { node "$home/bin/mdbook.mjs" "$@"; }
source "$here/scripts/run.sh"
