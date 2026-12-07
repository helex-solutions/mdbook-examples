#!/usr/bin/env bash
# Shared by run-local.sh and run-release.sh. Not meant to be called directly.
#
#   MDBOOK_LABEL    what is being run, for the log ("local ../mdbook", "v1.10.1")
#   MDBOOK_VERSION  the version examples are checked against ("local" = anything goes)
#   mdbook()        a function that runs the mdbook command line
#
#   run.sh                      build every example and fail on any error or warning
#   run.sh build <example>      build one
#   run.sh dev   <example>      live preview of one (also: serve)
# Not -e: one failing example must not stop the others from being checked.
set +e -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

# mdbook reports these and carries on; for an example they are mistakes. An
# unfilled concept table counts too: example 11 fills its tables from
# tx.helex.dev, so this check also fails when that server does not answer.
WARNINGS='may not resolve|did not resolve|the bibliography does not have|was not filled'

examples() { for d in [0-9][0-9]-*/; do [ -f "$d.mdbook/config.yml" ] && echo "${d%/}"; done; }

# An example can name the first version it works with in .mdbook/requires
# (a version such as 1.11.0, or "unreleased"). Prints the reason to skip, if any.
skip_reason() {
  local need
  [ -f "$1/.mdbook/requires" ] || return 0
  need=$(tr -d ' \n' < "$1/.mdbook/requires")
  [ -z "$need" ] || [ "$MDBOOK_VERSION" = local ] && return 0
  if [ "$need" = unreleased ]; then echo "needs an unreleased mdbook"; return 0; fi
  local have=${MDBOOK_VERSION#v}
  [ "$(printf '%s\n%s\n' "${need#v}" "$have" | sort -V | head -1)" = "${need#v}" ] || echo "needs mdbook $need"
}

build_one() {
  local ex=$1 log reason
  reason=$(skip_reason "$ex")
  if [ -n "$reason" ]; then printf '  skip  %s  (%s)\n' "$ex" "$reason"; return 2; fi
  log=$(mktemp)
  if ! mdbook build --project "$ex" > "$log" 2>&1; then
    printf '  FAIL  %s  (build error)\n' "$ex"
    # The message and the file it names; the stack trace below them is noise.
    grep -E "Error|error:|^ +file: |^ +(line|column): " "$log" | grep -v "^ *at " | head -8 | sed 's/^/        /'
    printf '        full log: %s\n' "$log"; return 1
  fi
  if grep -qE "$WARNINGS" "$log"; then
    printf '  FAIL  %s  (warnings)\n' "$ex"
    grep -E "$WARNINGS|^  [^ ]" "$log" | sed 's/^/        /'; rm -f "$log"; return 1
  fi
  if [ ! -s "$ex/.mdbook/dist/index.html" ]; then
    printf '  FAIL  %s  (no index.html was produced)\n' "$ex"; rm -f "$log"; return 1
  fi
  printf '  ok    %s  (%s pages)\n' "$ex" "$(find "$ex/.mdbook/dist" -name '*.html' | wc -l | tr -d ' ')"
  rm -f "$log"
}

cmd=${1:-check}
case "$cmd" in
  check|build)
    echo "mdbook: $MDBOOK_LABEL"
    list=${2:-$(examples)}
    failed=0; built=0; skipped=0
    for ex in $list; do
      ex=${ex%/}
      [ -f "$ex/.mdbook/config.yml" ] || { echo "  FAIL  $ex  (no such example)"; failed=$((failed + 1)); continue; }
      build_one "$ex"
      case $? in 0) built=$((built + 1));; 2) skipped=$((skipped + 1));; *) failed=$((failed + 1));; esac
    done
    echo "$built built, $skipped skipped, $failed failed"
    [ "$failed" -eq 0 ]
    ;;
  dev|serve)
    ex=${2:?usage: $0 $cmd <example>}; ex=${ex%/}
    reason=$(skip_reason "$ex"); [ -z "$reason" ] || echo "warning: $ex $reason; some features will be missing" >&2
    shift 2
    mdbook "$cmd" --project "$ex" "$@"
    ;;
  *)
    echo "usage: $0 [check | build <example> | dev <example> | serve <example>]" >&2; exit 64
    ;;
esac
