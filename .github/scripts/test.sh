#!/usr/bin/env bash
# Every test, or the ones that are named, against the checkout of BalrogsGate in $BALROGSGATE. They run side by side.
set -euo pipefail

: "${BALROGSGATE:?names the checkout of BalrogsGate that is tested}"
BALROGSGATE="$(cd "$BALROGSGATE" && pwd)"
logs="$(mktemp -d)"
trap 'rm -rf -- "$logs"' EXIT
export BALROGSGATE logs

if (($# == 0)); then
  mapfile -t tests < <(basename -s .rb tests/*.rb)
  set -- "${tests[@]}"
fi

one() {
  local began=$SECONDS
  if ruby "tests/$1.rb" >"$logs/$1" 2>&1; then
    printf 'passed %s (%s s): %s\n' "$1" "$((SECONDS - began))" "$(tail -n 1 "$logs/$1")"
  else
    printf 'FAILED %s (%s s)\n' "$1" "$((SECONDS - began))"
    tail -n 60 "$logs/$1" | sed 's/^/    /'
    return 1
  fi
}

status=0
running=0
for test in "$@"; do
  if ((running == ${JOBS:-4})); then
    wait -n || status=1
    running=$((running - 1))
  fi
  one "$test" &
  running=$((running + 1))
done
while ((running > 0)); do
  wait -n || status=1
  running=$((running - 1))
done
exit "$status"
