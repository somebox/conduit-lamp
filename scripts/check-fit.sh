#!/usr/bin/env bash
# Run the fit checks in cad/check.scad: for every diffuser type, and for
# both end caps. A check passes when the overlap it draws is empty.
set -euo pipefail
cd "$(dirname "$0")/.."
openscad=${OPENSCAD:-openscad}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
failed=0
run() {  # run <check> <kind>
  local check=$1 kind=$2 ext=svg
  [ "$check" = joint ] || [ "$check" = cap ] && ext=stl
  log=$("$openscad" --backend=Manifold -o "$tmp/out.$ext" \
    -D "check=\"$check\"" -D "kind=\"$kind\"" cad/check.scad 2>&1 || true)
  if grep -qiE 'top level object is (empty|not a 2D object)' <<<"$log"; then
    echo "ok    $check $kind"
  else
    echo "FAIL  $check $kind: the parts overlap (or the check did not run)"
    grep -iE 'warning|error' <<<"$log" | grep -v NoError || true
    failed=1
  fi
}
for kind in textured prisms curved; do
  for check in joint legs stand; do run "$check" "$kind"; done
done
for kind in plain controller; do run cap "$kind"; done
exit $failed
