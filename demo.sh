#!/usr/bin/env bash
# Show the examples to an audience: one command per example, each opened in the
# browser, with what to point at printed in the terminal.
#
#   ./demo.sh prepare          install mdbook, build the examples, pull the recipe images
#   ./demo.sh tour             the talk order, one example after another (Enter = next)
#   ./demo.sh show 13          one example (a number or a folder name)
#   ./demo.sh recipe sign-in   one recipe, with its service (needs Docker)
#   ./demo.sh stop             stop whatever the demo started
#   ./demo.sh list             the examples, the talk order and the recipes
#
# Uses the released mdbook in MDBOOK_VERSION, like ./run-release.sh. MDBOOK=local uses
# the checkout in ../mdbook instead, like ./run-local.sh. DEMO_NO_OPEN=1 prints the
# addresses without opening a browser.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$here"

ORDER="01 02 04 03 05 06 09 13 08 12"   # simple to complex; 8 and 12 close the talk
PORT=5173                            # mdbook dev
SERVE_PORT=8080                      # mdbook serve (13) and the recipes
state="$here/.cache/demo"            # pids and logs; .cache/ is ignored by Git
mkdir -p "$state"

run() { if [ "${MDBOOK:-release}" = local ]; then "$here/run-local.sh" "$@"; else "$here/run-release.sh" "$@"; fi; }

folder() { # 13, 013, 13-versioned-docs → 13-versioned-docs
  local n=${1%/} d
  [ -f "$n/.mdbook/config.yml" ] && { echo "$n"; return; }
  n=$(printf '%02d' "$((10#${n%%-*}))" 2>/dev/null) || true
  for d in "$n"-*/; do [ -f "$d.mdbook/config.yml" ] && { echo "${d%/}"; return; }; done
  echo "No example '$1'. Try: ./demo.sh list" >&2; exit 64
}

open_url() {
  echo "  → $1"
  [ -n "${DEMO_NO_OPEN:-}" ] && return 0
  if command -v open >/dev/null; then open "$1"; elif command -v xdg-open >/dev/null; then xdg-open "$1" >/dev/null 2>&1; fi
}

wait_for() { # url [seconds]
  local i
  for ((i = 0; i < ${2:-90}; i++)); do
    curl -fsS -o /dev/null "$1" 2>/dev/null && return 0
    sleep 1
  done
  echo "Nothing answered at $1. Logs: $state/*.log" >&2; return 1
}

# Each background job gets its own process group (set -m), so stop can end the
# job and every process it started: the run script, node, the gateway.
start_bg() { # name command…
  local name=$1; shift
  set -m
  "$@" > "$state/$name.log" 2>&1 &
  echo $! > "$state/$name.pid"
  set +m
}

stop() {
  local f pid
  for f in "$state"/*.pid; do
    [ -e "$f" ] || continue
    pid=$(cat "$f")
    kill -- -"$pid" 2>/dev/null || kill "$pid" 2>/dev/null || true
    rm -f "$f"
  done
  if [ -f "$state/recipe" ]; then
    (cd "recipes/$(cat "$state/recipe")" && docker compose down --remove-orphans >/dev/null 2>&1) || true
    rm -f "$state/recipe"
  fi
}

# What to point at, per example. Kept short: it is read off the terminal mid-talk.
notes() {
  case "$1" in
    01-*) cat <<'N' ;;
  The whole project: one README.md and three lines in .mdbook/config.yml.
  Show the folder next to the site. Nothing else is needed to publish.
N
    02-*) cat <<'N' ;;
  The menu comes from the folders; no list to keep up to date.
  Search (top bar) works without a server. The skin is one line of config.
N
    03-*) cat <<'N' ;;
  Callouts, folds, tabs, card grids, merged table cells, footnotes.
  A code block that names its file, a Mermaid diagram, a PDF published as a page.
N
    04-*) cat <<'N' ;;
  English at /, Lithuanian under /lt/. Switch language on a page with a translation,
  then on one without: you land on the nearest page above it, with a note and a way back.
  translationOf: pairs pages whose file names differ.
N
    05-*) cat <<'N' ;;
  "Linked from" under a note, the graph of its neighbours, a [@key] citation and the
  bibliography it adds, a formula. Comments are Giscus, kept in GitHub Discussions.
N
    06-*) cat <<'N' ;;
  A lesson that ends in a self-check: answer wrong, then right. "Before this page" lists
  the prerequisites. Open the opening talk as slides. The questionnaire scores itself.
N
    07-*) cat <<'N' ;;
  Run a request from the page and see the answer under it (http-run plugin).
N
    08-*) cat <<'N' ;;
  Three readers on one machine: ann (student) :5190, ben (student) :5191, tamm (teacher) :5192.
  As ann: comment under a lesson, fill the entry survey, take the graded check on Aliasing.
  View the page source: the answer key is not in it.
  As tamm: the staff notes, "Waiting for you", the Marking guide with ann's result and a CSV.
N
    09-*) cat <<'N' ;;
  One OpenAPI document, shown as one operation, a tag, a path, a schema, the whole of it.
  "A live FHIR server": open an operation and send it; hapi.fhir.org answers for real.
N
    10-*) cat <<'N' ;;
  A plugin kept in the site's own repository adds a glossary, a page list and a top-bar link.
N
    11-*) cat <<'N' ;;
  A wiki export as it comes. Each syntax example has its source in a fold. Concept tables
  are filled at build time from tx.helex.dev.
N
    12-*) cat <<'N' ;;
  Two wiki exports in one site, like spaces: a generated home page, a menu per space,
  the top bar switches spaces, links from one wiki into the other, one wiki in two languages.
N
    13-*) cat <<'N' ;;
  The Version list in the top bar. On Installing, switch to 1.x: same page.
  On The waiting list (new in 2.x), switch to 1.x: you land on Booking, the page above it.
  Every 1.x page says so, with a link to the same page in 2.x. Built once, served as files.
N
  esac
}

show() {
  local ex
  ex=$(folder "$1")
  stop
  echo
  echo "▶ $ex"
  notes "$ex"
  case "$ex" in
    08-*)
      # Comments, results and feedback live on the server, and the server needs to
      # know who the reader is: dev-gateway.mjs plays the sign-in gateway.
      run build "$ex" >/dev/null
      start_bg serve run serve "$ex" --port 5189
      wait_for "http://localhost:5189/" 60 || true
      start_bg gateway node "$ex/dev-gateway.mjs"
      wait_for "http://localhost:5190/" 30
      open_url "http://localhost:5190"
      open_url "http://localhost:5192"
      ;;
    13-*)
      # mdbook dev shows one version; the switcher needs the full build, served as files.
      start_bg serve run serve "$ex" --build --port "$SERVE_PORT"
      wait_for "http://localhost:$SERVE_PORT/" 120
      open_url "http://localhost:$SERVE_PORT"
      ;;
    09-*)
      # Straight to the page whose console calls a real FHIR server.
      start_bg dev run dev "$ex" --port "$PORT"
      wait_for "http://localhost:$PORT/" 90
      open_url "http://localhost:$PORT/reference/fhir"
      ;;
    *)
      start_bg dev run dev "$ex" --port "$PORT"
      wait_for "http://localhost:$PORT/" 90
      open_url "http://localhost:$PORT"
      ;;
  esac
}

recipe() {
  local r=${1:?usage: $0 recipe pdf-export|terminology|sign-in}
  [ -f "recipes/$r/compose.yml" ] || { echo "No recipe '$r'." >&2; exit 64; }
  command -v docker >/dev/null || { echo "The recipes need Docker." >&2; exit 1; }
  stop
  echo
  echo "▶ recipe $r"
  case "$r" in
    pdf-export) echo "  Download PDF on a page, on a section (cover and contents), on the whole site." ;;
    terminology) echo "  Concept tables filled at build time from a local FHIR server, in two languages." ;;
    sign-in) echo "  Sign in through Keycloak; one reader is refused the staff section, another is let in."
             echo "  The users and passwords are in recipes/sign-in/README.md." ;;
  esac
  (cd "recipes/$r" && docker compose up -d)
  echo "$r" > "$state/recipe"
  wait_for "http://localhost:$SERVE_PORT/" 240
  open_url "http://localhost:$SERVE_PORT"
}

prepare() {
  echo "Building the examples in the talk, so each one starts at once…"
  local list="" n
  for n in $ORDER; do list="$list $(folder "$n")"; done
  run build "$list"
  if command -v docker >/dev/null; then
    echo "Pulling the recipe images (the first pull takes a few minutes)…"
    for r in recipes/*/; do (cd "$r" && docker compose pull --quiet) || echo "  could not pull $r"; done
  else
    echo "No Docker: the recipes will not run. The examples do."
  fi
  echo "Ready. Start with: ./demo.sh tour"
}

tour() {
  local n
  trap 'stop; exit' INT
  for n in $ORDER; do
    show "$n"
    echo
    read -r -p "Enter for the next example, Ctrl-C to end… " _
  done
  stop
  echo "End of the tour. Recipes: ./demo.sh recipe pdf-export | terminology | sign-in"
}

list() {
  local d
  for d in [0-9][0-9]-*/; do echo "  ${d%/}"; done
  echo "Talk order: $ORDER"
  echo "Recipes: $(cd recipes && ls -d */ | tr -d / | tr '\n' ' ')"
}

case "${1:-help}" in
  prepare) prepare ;;
  tour) tour ;;
  show) show "${2:?usage: $0 show <number>}" ;;
  recipe) recipe "${2:-}" ;;
  stop) stop; echo "Stopped." ;;
  list) list ;;
  *) sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//' ;;
esac
