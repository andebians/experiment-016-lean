#!/bin/sh
# Optional Lean 4.34.1 build, axiom audit, and kernel replay (`leanchecker`) for `SpernerPowers`.
# Run on a machine with `elan`/`lake` accessible (outside restricted workspace sandboxes):
#   sh tools/verify_lean.sh
set -eu
cd "$(dirname "$0")/.."
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-4}"
lake env lean --version
if [ "${SKIP_FETCH:-0}" != 1 ]; then
  lake exe cache get
fi
echo "== lake build"
lake build
echo "== axioms"
out="$(lake env lean SpernerPowers/Audit.lean)"
printf '%s\n' "$out"
bad="$(printf '%s\n' "$out" | grep 'depends on axioms' | grep -vc 'depends on axioms: \[propext, Classical.choice, Quot.sound\]$' | grep -vc 'depends on axioms: \[propext, Quot.sound\]$' | grep -vc 'depends on axioms: \[propext\]$' || true)"
if [ "$bad" -ne 0 ]; then
  echo "unexpected axioms detected"
  exit 1
fi
echo "== leanchecker"
lake env leanchecker -v SpernerPowers
echo "== Lean verification succeeded"
