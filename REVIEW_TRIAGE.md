# REVIEW_TRIAGE — Paper CL7

Three independent reviews of the revised paper (`reviews/REVIEW_ASTRA_raw.md`,
`reviews/REVIEW_OPUS_raw.md`, `reviews/REVIEW_NEON_raw.md`), on the LaTeX source of 3 December 2026.
Models: `gpt-6.2-astra` at high reasoning effort (27 282 characters, 403 s), `claude-opus-5-5` at low
effort (8 877 characters; a first attempt at 24 000 reasoning tokens returned no text), and
`gemini-4-neon` at LOW thinking (7 159 characters). Prompts asked for a table of findings with
severity, a verdict, and an explicit statement of which computations carry which theorem.

**No review found a mathematical error in a proof, and none found a blocker in the logic of Theorems
1.1 or 1.2.** All three re-derived (I1)–(I5), Lemma 2.1 and the main steps of §7 independently; Astra
additionally gave an independent derivation of (I4) and of the rank claim of §9. The findings are
scope, precision and auditability fixes. 21 findings, all dispositioned below.

Dispositions: **applied** = the text changed; **noted** = recorded here, no change; **rejected** =
the finding is wrong.

## Round 1 findings

| # | source | finding | severity | disposition | where |
|---|---|---|---|---|---|
| 1 | Astra 1, Opus 1 | Abstract: "a class fixed by a collineation of order 5 or 7 has x = 25" omits "non-trivial" — the empty class and point-stars are fixed by such elements | MAJOR (false as written) | **applied** | abstract |
| 2 | Astra 2 | §1: x = 25 is not an open *existence* parameter — examples are known; what is open there is the classification | MINOR | **applied** | §1: the sentence now separates "not excluded", "existence settled at 25", "only the classification open" |
| 3 | Astra 3 | The consequences are about prescribing a group of **collineations**, not correlations; a correlation stabilising the class is not tested | MINOR | **applied** | abstract ("group of collineations"), §1, §12 |
| 4 | Astra 4 | §2.4 order 3: the list is of **subgroups**, not of elements up to conjugation and scalars (diag(1,1,1,ω) and diag(1,1,1,ω²) are not scalar-conjugate) | MINOR | **applied** | §2.4 |
| 5 | Astra 5, Opus 5 | Table 3.1: "BD, BDᶜ" should read as "exists", not as an exhaustive answer; "order 25 (Singer)" is a subgroup of a Singer group, not a Singer cycle | MINOR | **applied** | Table 3.1 row renamed and reworded |
| 6 | Astra 6 | §3: "reproduces every entry of the table" is too broad — the independent implementation covers orders 5, 7, 19, 25, not the order 2/3 verdicts | MINOR | **applied** | §3 |
| 7 | Astra 7 | §4.3: complementing a subset is not a symmetry of the pair conditions (t becomes 57−t, D need not stay integral); it is an equivariant bijection on orbits | MINOR | **applied** | §4.3 "Orbit lists" rewritten |
| 8 | Astra 8 | §§4.3, 7.1, 7.3: the most consequential operations (placements, full-profile linking, pruning) are not specified precisely enough to audit from the paper | MAJOR (auditability) | **applied** | new §4.4, with the survival lemma for pruning and the code pointers |
| 9 | Astra 9 | §6: "the two fixed lines" should be "the two pointwise fixed lines" | NIT | **applied** | §6 |
| 10 | Astra 10 | §7.3–7.4: the counts 90 and 18 are reduced-table counts, not cardinalities of full invariant subsets (a full orbit has size divisible by 8) | MINOR | **applied** | §7.4: labelled as reduced entries, with the 8-fold convention stated; the orbit numbers 20 and 3 are unaffected |
| 11 | Astra 11 | §7.4: w ↦ cw is already induced by GL(3,7) projectively, so it is not an unused extra symmetry | NIT | **applied** | §7.4 |
| 12 | Astra 12 | §7.5: the x = 25 experiment is a regression test for missed solutions, not an independent verification of completeness | MINOR | **applied** | §7.5 |
| 13 | Astra 13 | §9: the kernel assertion extends to all primes, but the exact integer encoding does not (counts can differ by p(p+1) with the same residues) | MINOR | **applied** | §9, closing paragraph |
| 14 | Opus 2 | §8/abstract: Theorem 1.1 is called proved while it rests on uncertified solver verdicts | MAJOR (verification) | **applied** | §8 new paragraph: "Theorem 1.1 is therefore conditional on the correctness of the programs…"; §10 repeats it |
| 15 | Opus 3 | §7.4 steps 3–4: "agrees at the intersection points" and the index by "values at three points" are not defined | MINOR | **applied** | §7.4 step 3 defines agreement as equality of the triple at one fixed representative, with the (1, λ⁴, λ²) rescaling |
| 16 | Opus 4 | §7.4 step 5: whether Σ r_P = 1068 is checked on completions is not stated | NIT | **applied** | §7.4 step 5 |
| 17 | Opus 6 | §5, x = 24: the second model leaves (18,30), excluded only by type counting, so the "independent confirmation" is partial | NIT | **applied** | §5 |
| 18 | Opus 7 | §1: citing [FMRXZ21] in the consequences is vacuous at q = 7 (that construction needs q ≡ 2 mod 3, and 7 ≡ 1) | NIT | **applied** | §1: Rodgers only, with the vacuity of [FMRXZ21] stated in parentheses |
| 19 | Opus 8, Neon 2 | §9: the p-rank closed form is a theorem, not an expectation — it follows from the generalized Reed–Muller description of the projective geometry codes | MINOR (underclaim) | **applied as a new Proposition 9.1**, with a proof; the p < 200 computation is kept as a cross-check | §9 |
| 20 | Neon 1 | Prop 7.5: the letter H denotes both the stabiliser and a matrix lift | MINOR | **applied** | §7: the lift is now M |
| 21 | Neon 3 | "3 December 2026" looks like a typo for 2025 | NIT | **rejected** — the date is correct (the paper is dated 3 December 2026) | — |

Not raised by any review but found in the same pass: the abstract's "examples are known only for
x = 25" and §1's "the parameters left open" were the same conflation as #2; both are fixed with it.

## What the reviews changed in the mathematics

Nothing in the proofs. Two changes are more than wording:

* **§9 now contains Proposition 9.1 with a proof for every prime p.** The paper previously reported a
  computation for p < 200 and an expectation. Astra's report contained a proof; it was checked line by
  line here, one sign was corrected in the derivation (the line condition reads Σ_a f(u+av) = −f(u),
  not −f(v); the argument works with either, but the printed one must be right), and the result is
  now stated with its proof. The p < 200 evaluation of Hamada's formula is retained as a numerical
  cross-check, and the direct rank computation for p = 3, 5, 7 as a second one.
* **§4.4 is new.** It specifies placements, full-profile linking and the pruning rule, and states the
  induction that a restriction of an actual class survives every pruning pass. This closes Astra's
  major finding: the operations were correct in the code but not auditable from the paper.

## Round 2 — re-review

Two reports on the revised text. **Astra again, with its own round-1 report** (`gpt-6.2-astra`, high
effort, 11 199 characters: `reviews/REVIEW_FINAL_ASTRA.md`), and **a second reader with no sight of
any round-1 report** (`reviews/REVIEW_FINAL_FRESH.md`). Disclosure on the second reader: the
independence requirement could not be met in its strongest form — `deep-seek-v4-pro` and
`claude-fable-5-2` were each asked twice and returned empty answers at every effort setting, so the
report was obtained from `gemini-4-neon` at LOW thinking on an excerpt (§§1, 8–13, the sections the
revision changed), with a fresh context and no sight of its own round-1 report. It is therefore a
fresh *read*, not a fresh *model*. Astra's report is the stricter of the two and found the two real
errors.

### Astra's dispositions

| # | status | evidence |
|---|---|---|
| 1 | closed | abstract now reads "a non-trivial class fixed by a collineation of order 5 or 7" |
| 2 | closed | §1: "For x = 25 existence is settled and only the classification is open" |
| 3 | partly → **closed after this round** | §9 and §1.3 now say "trivial collineation stabiliser" and "prescribing a non-identity group of collineations" |
| 4 | closed | §2.4 |
| 5 | partly → **closed after this round** | the semiregularity sentence for the order-25 row is added to Table 3.1's caption |
| 6 | closed | §3 |
| 7 | closed | §4.3 |
| 8 | partly → **closed after this round** | §4.4 now states the linking system as one equation per (point triple, line triple), with the configuration variables, and separates triples from configurations |
| 9 | not addressed → **fixed** | §6: "the two pointwise fixed lines" |
| 10 | not addressed → **fixed** | §7.4: reduced counts labelled, the eight-direction expansion stated |
| 11 | not addressed → **fixed** | §7.4: "the full residual stabiliser of the seed", with w ↦ cw noted as already projective |
| 12 | not addressed → **fixed** | §7.5: "as a regression test for missed solutions — not a proof of completeness", and "all 305 are recovered" |
| 13 | closed as to the generalisation | §9 |

### Findings new in round 2

| # | source | finding | severity | disposition | where |
|---|---|---|---|---|---|
| R1 | Astra r2 | **Proposition 9.1's proof was internally inconsistent**: the display gives Σ_a f(u+av) = −f(v), the next sentence said −f(u) | MAJOR (proof as printed) | **applied** | the proof now reads −f(v) throughout, and the contradiction is drawn from the positive u-degree of u^{e−b}v^b (|e| > |b|) against a right-hand side independent of u — Astra's own repair, checked line by line here |
| R2 | Astra r2 | **The §10 verification row for the forced run quoted the wrong sums**: "line sums 18 or 25" are the x = 24, (26,30) values; at x = 25, (21,28) the r-sums are 21 or 28 | MAJOR (false verification claim) | **applied** | §10 now says: each of the 6 classes verified on all 2850 lines as a class with parameter 25 and \|L\| = 1425, with the r-sums 21 or 28 stated in the forms convention |
| R3 | Astra r2 | **§11 overclaimed the prior-art negative**: "any statement about the stabiliser of a CL class at any q" is contradicted by the paper's own citation of CP19 Thm 3.9 | MAJOR (overclaim) | **applied** | §11 now claims the absence of *rigidity* results, and says explicitly that statements about the stabilisers of specific constructed classes exist and are cited |
| R4 | Astra r2 | The abstract's parameter inventory needs "for non-trivial classes" | MINOR | **applied** | abstract |
| R5 | Astra r2 | Dangling references to "§10.3", "Appendix 10.3", "Appendix 10.2", "Table tab:relax", "Conditions (b) and (c)" | MINOR | **applied** | all now point at §10 or Table 4.1, and the list items are cited as "Conditions 2 and 3" |
| R6 | Astra r2 | §3 says "all twelve rows"; Table 3.1 has thirteen (twelve of prime order); the order-2/3 verdicts also involve §7 at x = 24 | NIT | **applied** | §3 |
| R7 | Astra r2 | Lemma 2.2: "leading coefficient F(v)" should be "coefficient of λ⁶" (F(v) can vanish) | NIT | **applied** | Lemma 2.2 |
| R8 | Astra r2 | Proposition 7.5 should dispose of \|H\| ≤ 2 before "H has a unique involution" | NIT | **applied** | §7 |
| R9 | Astra r2 | The decisive negative computation is not available to a referee; access to the pinned artifacts, tables and per-seed replay is needed at referee time | MAJOR (evidentiary) | **partly** | the deposit is built and self-verifying, and this round re-ran the full tables and the x = 24 search from scratch (§10 and `VERIFICATION.md` record the outcome); publication of the archive remains Josh's call, so the referee-time access point cannot be closed here |
| R10 | fresh r2 | "Publication of the repository and of the archive is pending" is a blocker for refereeing | BLOCKER (by design) | **noted** | the brief for this work states explicitly that nothing is pushed or uploaded and that publication is Josh's decision; the deposit is ready for him to publish |
| R11 | fresh r2 | §1.3 and §8 referred to an "appendix" that no longer exists | MAJOR | **applied** | §1.3 now points at §10; §10 gained paragraphs on the positive-instance tests and on the independent re-implementations |
| R12 | fresh r2 | §8 accounted for the computational dependencies of Theorem 1.1 at x = 24 only | MAJOR | **applied** | §8 now gives the dependencies for Theorem 1.2 and for Theorem 1.1 at x = 18, 21 and 24 |
| R13 | fresh r2 | The two displays in §1.1 are unnumbered but referred to as (1) and (2) | MINOR | **applied** | the displays carry (1) and (2) |
| R14 | fresh r2 | §1.2 describes Count.lean:109 as "the point-weight criterion", not its sufficiency half | NIT | **applied** | §1.2 |
| R15 | fresh r2 | A stray `#` before §10 | NIT | **applied** | removed |
| R16 | fresh r2 | §10 did not re-run the core infeasibility computations | MAJOR | **partly** | the full local tables and the x = 24 search were re-run from scratch on jack in this round; the type-counting sweeps, the planar models and the grid model were not, and `pynauty` could not be installed, so the orbit lists were not either. `VERIFICATION.md` records exactly which |

### What this round changes about the paper

Two statements in the paper were wrong and are now right (R1, R2); one claim outran the literature
(R3); the rest are precision. That the *re-review* found two errors in text written during round 1 is
the point of having it: neither was in Josh's original, both were introduced by the revision, and
neither would have been caught by re-reading the parts of the paper that did not change.
