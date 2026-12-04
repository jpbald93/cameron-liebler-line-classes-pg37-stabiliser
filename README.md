# Cameron–Liebler line classes in PG(3,7) with parameter 18, 21 or 24

Lean 4 / Mathlib development, computational record and verification material accompanying the paper
`papercl7.pdf` (markdown source `PAPER.md`, LaTeX `build/cl7.tex`).

The paper proves, with computer assistance, that a Cameron–Liebler line class of PG(3, 7) with parameter
18, 21 or 24 (or, by complementation, 32, 29 or 26) has trivial stabiliser in PGL(4, 7) — so no such
class can be found by prescribing a group of collineations. It also shows that only the trivial classes
admit a collineation of order 19, and that a non-trivial class fixed by a collineation of order 5 or 7
has x = 25. The proof runs over the conjugacy classes of elements of prime order, with exact orbit and
point-weight models, a family of relaxations for elements with many fixed lines, and — for the last
case, an involution homology at x = 24 — an exact reformulation: modulo 7 the point counts of a class
are the values of a sextic form, so a fixed class is a triple of ternary forms over F₇ whose
restrictions to the lines of the axis lie in a table computed exhaustively.

What Lean formalises is the counting core and the logical reduction, not the searches: the point-weight
criterion, the pencil congruence, the pattern and star identities, the sextic and power-sum counts, the
congruence and divisibility steps, and the step from "no prime-order element fixes the class" to
"trivial stabiliser" (`stabiliser_trivial_of_prime_free`). The tree is 503 lines in six modules plus the
root target: 22 headline declarations, 27 theorems in all including the structural lemmas, no `sorry`,
`admit` or `native_decide`, and every declaration on `[propext, Classical.choice, Quot.sound]` or a
subset. **No numbered theorem of the paper is formalised in full**; `STATEMENT_SHEET.md` records 2 full,
7 narrower and 15 none of the 24 numbered statements, and §12 of the paper says what rests on the
programs.

## Layout

| path | what it is |
|---|---|
| `CL7/` | the development: `Basic`, `Count`, `Identities`, `Forms`, `Modular`, `Main` — 497 lines |
| `CL7.lean` | the default build target |
| `checks/Axioms.lean` | the axiom print for the 22 headline declarations |
| `checks/SIGNATURES.txt` | the signatures the axiom print was taken on |
| `gate.sh` | builds, prints the axioms, requires the standard ones, rejects `sorry`/`admit`/`native_decide`, and runs the five planted tamper defects |
| `tests/tamper/` | the five planted defects, each of which must be rejected |
| `tests/ablation.lean`, `tests/contradiction.lean` | the hypothesis-ablation and contradiction probes |
| `build/build_papercl7.py` | the house build (Latin Modern, 11 pt, 1 in margins) — `PAPER.md` → `build/cl7.tex` → `papercl7.pdf` |
| `reviews/` | the three-model referee reports of 2026-12-03, the two re-reviews and the raw logs |
| `checks/BLIND_PROSE.md`, `checks/COMPARER.md`, `checks/SIGNATURES.md` | the layer 13–15 records: blind re-statement, the comparison, and the statement signatures |
| `PIN.md` | toolchain, Mathlib revision, job count, axiom line, pin |
| `REPORT_COMPLETION.md` | completion receipt with the SHA-256 of every Lean source file at the pin |
| `SCOUT.md` | the prior-art record of 2026-12-03, run before any Lean work |
| `GATE.md` | the pre-formalisation gate on the frozen claim sheet |
| `STATEMENT_SHEET.md` | a formalisability verdict per numbered statement |
| `LAYER13_COMPARISON.md` | the blind re-statement and its comparison |
| `REVIEW_TRIAGE.md` | the 21 round-1 findings and the two re-reviews, every disposition |
| `CHANGE_LOG.md` | every change from the author's revised PDF to this version |
| `VERIFICATION.md` | the full verification record: every layer, its command and its observed output |
| `CLAIMS.md` | the supplement's own claim-to-program table |
| `papercl7.pdf`, `PAPER.md` | the paper |

## Build and check

Requires [elan](https://github.com/leanprover/elan) with `leanprover/lean4:v4.33.1`, and a Mathlib
checkout at `0df444a360` (see `PIN.md` for the git pin to use in `lakefile.toml`).

```
lake build      # -> Build completed successfully (8713 jobs).
bash gate.sh    # -> PASS (22 declarations, standard axioms only, 5/5 tampered)
```

The job count is from the machine the development ran on, with Mathlib at the pin above. `gate.sh`
prints the axiom line for every headline declaration and refuses anything outside the standard three
axioms or a subset of them; it then replays the five planted defects and requires each to be rejected.

## What is not here

The stabiliser theorems rest on computations (orbit models, relaxations, the type counting and the forms
search in the supplement) and on solver infeasibility verdicts with no independently checkable
certificate; §8 and §12 of the paper say so, and `VERIFICATION.md` states which layer supports which
claim and what was not re-run. No classification at x = 25 is claimed and no existence question is
settled. The paper is licensed CC BY 4.0; the Lean code is Apache 2.0, as stated in the paper's title
footnote.
