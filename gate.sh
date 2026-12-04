#!/bin/bash
# gate.sh — layer 1 of the CL7 verification battery.
#   1. `lake build` of the default target exits 0;
#   2. `lake env lean checks/Axioms.lean` prints one axiom line per declaration, all standard;
#   3. no `sorry`, `admit` or `native_decide` anywhere in the library;
#   4. every tamper file in tests/tamper/ is REJECTED by the kernel.
# Final line: `PASS (N declarations, standard axioms only, T/t tampered)` and exit 0, else FAIL.
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")" || exit 1
STD='[propext, Classical.choice, Quot.sound]'
fail() { echo "FAIL: $*"; exit 1; }

build=$(lake build 2>&1); bst=$?
printf '%s\n' "$build" | tail -1
[ "$bst" -eq 0 ] || { printf '%s\n' "$build" | grep -E 'error' | head -20; fail "build (lake build exit $bst)"; }

ax=$(lake env lean checks/Axioms.lean 2>&1); ast=$?
[ "$ast" -eq 0 ] || fail "axiom print (exit $ast)"
printf '%s\n' "$ax" | grep -qE 'error' && fail "Lean reported an error in checks/Axioms.lean"
n=$(printf '%s\n' "$ax" | grep -c 'depends on axioms')
[ "$n" -eq 22 ] || fail "expected 22 axiom reports, found $n"
bad=$(printf '%s\n' "$ax" | grep 'depends on axioms' | grep -vE '\[(propext|Classical.choice|Quot.sound)(, (propext|Classical.choice|Quot.sound))*\]')
[ -z "$bad" ] || fail "nonstandard axioms: $bad"

hits=$(grep -rn --include='*.lean' -E '\b(sorry|admit)\b|native_decide' CL7/ CL7.lean || true)
[ -z "$hits" ] || { printf '%s\n' "$hits"; fail "forbidden construct"; }

t=0; pass=0
for f in tests/tamper/*.lean; do
  t=$((t+1))
  if lake env lean "$f" >/dev/null 2>&1; then
    fail "tamper file accepted: $f"
  else
    pass=$((pass+1))
  fi
done

echo "PASS ($n declarations, standard axioms only, $pass/$t tampered)"
