# Referee report: "Cameron–Liebler line classes in PG(3,7) with parameter 18, 21 or 24 have trivial stabiliser"

## Summary of what I re-derived

I found no step that invalidates a headline theorem. I re-derived the following by hand, and all are correct:

- **(I1).** Summing over the points of ℓ counts each line meeting ℓ once, and counts ℓ eight times when ℓ ∈ 𝓛. This gives 8x + 48χ + 8χ = 8x + 56χ.
- **(I2) and the mod-8 claim.** For two points P, P′ in a common plane π, n_P ≡ x − m_π ≡ n_{P′} (mod 8).
- **(I4).** From t_ij = a_i + b_j:
  - ΣR_i² + ΣC_j² = rΣt_ij² + r(A+B)².
  - r(A+B) = Σt_ij = 8x + 48χ = S − rχ.
  - Adding 2χ(ΣR + ΣC) + 2rχ and expanding gives exactly K = rS₂ + S²/r + 2χS − rχ.
  - I spot-checked S₂ on a point-star with χ = 0 (S₂ = 8 = x(q+x)) and with χ = 1 (S₂ = 8·49 = 392 = 343 + 49).
- **(I5).** Σc_π = 8n_P and Σc_π² = n_P² + 7n_P. Expanding Σ(x − n + 8c)² over 57 planes gives −7n² + (448 + 14x)n + 57x².
- **Lemma 2.1.** w = (n − x)/56 need not be integral; rational row space is all that is required. Σ_P w_P = (456x − 400x)/56 = x, so |𝓛 ∩ star(P)| = 56w_P + x = n_P. The "iff" and the reconstruction of 𝓛 are correct.
- **Lemma 2.2.**
  - Σ_λ λ^k = 0 for 0 ≤ k ≤ 5 and = −1 for k = 6.
  - A sextic vanishing on all points vanishes on F₇⁴.
  - C(9,3) = 84 = 400 − 316. The kernel equals the sextics, given the rank 316.
- **§2.4.**
  - For p ∈ {5, 7, 19}, the map λ ↦ λ^p is bijective on F₇^×, so lifts of order p exist.
  - X³ − c is irreducible for non-cube c, which excludes order-3 lifts with non-cube cube.
  - Order 5 fixes no line, since 5 ∤ |PGL(2,7)|.
  - The fixed-line counts 114, 66, 50, 18 are correct, and so is the order of PGL(4,7).
- **Divisibility (§3).** 57x ≡ f (mod p) holds, where f is the number of fixed lines lying in 𝓛. With 57 ≡ 1 (mod 7), this gives x ≡ 0, 1 for type (4).
- **Planar model (§4.2).**
  - D is integral.
  - (4.1) and the six-line count are correct: |𝓛 ∩ pencil(Q, ⟨E,r⟩)| = (n_Q + m − x)/8 = t_Q + s_r + D.
  - The line sums and the sum of squares on EQ are correct (all 8 planes through EQ are of the form ⟨E,r⟩).
- **Lemma 4.1.**
  - Both the F₂ and F₃ computations check: a ≡ t, b ≡ s, s + t ≡ D for p = 2; and s + t ≡ 0, a ≡ s + D, b ≡ t + D for p = 3.
  - S₀ is determined by T₀ because S ∈ {0,1} are distinct mod 3.
- **Lemma 4.2.** The intersection label γ − δ(Q,Q₀) and the first equation are correct; I re-derived Σν = s + 7D − t_{Q₀} + 7y using x = s + t + 8D.
- **Pair counts for homologies.**
  - x = 18: (I3) forces n ≡ 1 (mod 4) and s ≡ t (mod 8), which gives exactly 36 + 28 = 64 pairs.
  - x = 24: (I3) forces n ≡ 2 (mod 4) and {s, t} ≡ {2, 6} (mod 8), which gives 49 pairs.
- **(57,57) for x = 18.** Removing a star gives a class with x = 17, which is excluded by [GM18].
- **Lemma 6.1 and the grid model.** Both are correct; the 32 variables are 4 × 8.
- **Lemma 7.1.**
  - (26,30): n ∈ {6, …, 54}, r ≡ F + 4, r(C) = 3, r ≡ A₆ + A₄ + A₂ + 3 at affine points, r ≡ A₆ + 4 on the axis.
  - Line sums 18/25 and Σr = 1068 are correct.
  - The dual (30,26) data are also correct.
  - The "iff" is true.
- **Definition 7.2.** (b) and (c) are correct, with t_Q = r_Q + 1.
- **Case split (§7.1).** The four "neither P1 nor L7" subcases are among the eight refuted ones, so the conclusion follows.
- **Lemma 7.3.**
  - After a triangle, the free parameters are A₂ (none), A₄ = xyz·linear (3), A₆ = xyz·cubic (10).
  - There are 36 = 57 − 21 lines avoiding the vertices.
  - The 42-element group in Lemma 7.3(b) is correct.
- **Proposition 7.5.** Correct in every step:
  - λ = 1, so K = A ⊕ μ.
  - In odd dimension, A² = cI₃ forces c to be a square.
  - The (2,2)-dichotomy holds.
  - There is a unique involution, so H is cyclic or generalised quaternion.
  - μ² = −c is impossible.
- **Order-3 (2,1,1) symmetry reduction.** Using the E₂ ↔ E₃ swap while fixing E = E₂ is legitimate, because the image class is also ⟨g⟩-invariant.

## Findings

| # | Location | Severity | What is wrong or unjustified | Why | Suggested fix |
|---|---|---|---|---|---|
| 1 | Abstract, last sentences | MINOR | "a class fixed by a collineation of order 5 or 7 has x = 25" omits "non-trivial". | The empty class (x = 0) and point-stars (x = 1) are fixed by elements of order 5 resp. 7. Theorem 1.2 itself is stated correctly. | Insert "non-trivial". |
| 2 | §8, Thm 1.1 (all x) | MAJOR (verification, not logic) | The orders 2/3 verdicts, type counting, the case split and the forms search are infeasibility claims from CP-SAT and a single C program, with no certificates. The paper calls the theorem proved. | The logic closes only if every such computation is correct. The "seconds-scale" models could easily be certified, but this was not done. The forms search has only a soundness/completeness test on x = 25, which is sampled. | Produce VIPR/DRAT certificates for the IP steps. Provide an independent re-implementation of the forms search. State Thm 1.1 as conditional on the listed computations until then. |
| 3 | §7.4, Steps 3–4 | MINOR | "Agrees at the intersection points" and the table index "values at three points" are not defined precisely. | Agreement must be of the triple (B₆(q), B₄(q), B₂(q)) with a common representative q. Rescaling q multiplies the triple by (1, λ⁴, λ²), so matching on r-values or on A₆ alone would be unsound. I believe the code does the right thing, but the text does not say so. | Define agreement as equality of the three form values at a fixed representative vector. |
| 4 | §7.4, Step 5 / Lemma 7.1 | NIT | It is not stated whether Σr = 1068 is checked on completions. | Omitting the check only enlarges the search set. A solution with line sums 18/25 but a wrong total would still be a CL class of a different parameter. Harmless since there are no solutions. | Say so. |
| 5 | §3, Table 3.1 | NIT | "order 25 (Singer)" | This is the order-25 subgroup of a Singer group of order 400, not a Singer cycle. | Rename. |
| 6 | §5, homology x = 24 | NIT | The second, independent model leaves (18,30), which is excluded only by type counting. The claim of independent confirmation is therefore partial. | — | State it. |
| 7 | §1, consequences | NIT | Citing [FMRXZ21] here is vacuous for q = 7. | That construction needs q ≡ 2 (mod 3), and 7 ≡ 1 (mod 3). The conclusion is still true. | Mention only Rodgers-type constructions. |
| 8 | §9 | MINOR | "We expect this to hold for all primes p." | For prime fields, the p-ary code of points and lines of PG(m,p) is a (projective) generalised Reed–Muller code (Delsarte; Assmus–Key Ch. 5). Its dual has dimension C(p+2,3) for m = 3, so this is very likely already a theorem. | Check and cite the GRM identification instead of conjecturing. |
| 9 | §3, x = 25 enumeration | NIT | This is fine as stated, since "not a classification" is disclosed. However, the name "known classes" overlaps with [CP19]'s 𝓛‴, which is not among the six. | — | Fine; perhaps rename. |

## (a) Verdict

**No mathematical error found.** I found no blockers. The logic of both theorems closes, given the cited results ([M14], [GM14], [GM18], [GMo14] S₂ formula) and the correctness of the computations.

## (b) Three most important things to fix

1. Provide machine-checkable infeasibility certificates (or independent reproductions) for the order-2/3 relaxations, the type counting and the eight case-split models.
2. Independently re-implement the forms search of §7.4 and specify the point-agreement rule precisely (finding 3).
3. Fix the abstract's missing "non-trivial", and replace the §9 conjecture with the GRM-code citation if that citation holds.

## (c) Literature

- The kernel dimension C(p+2,3) for the points/lines matrix of PG(3,p) should follow from the generalised Reed–Muller description of projective geometry codes over prime fields: Delsarte (1970), and Assmus–Key, *Designs and their Codes*, Ch. 5.
- The pattern identity is essentially [GMo14], [GM18, Result 2.2]. The star identity is a routine consequence of Penttila's pencil identity.

## (d) Computer dependence: which wrong computation breaks which theorem

- **Orbit models (orders 5, 7, 19).** An error here would break Thm 1.2(1)–(2) and part of Thm 1.1. These are reproduced three times, so the risk is low. Thm 1.2(3) and the order-5 part of Thm 1.1 are pure divisibility and need no computer.
- **Order-3 relaxations (Stage 1, planar model, type counting, the count 804).** An error would break Thm 1.1 for 18, 21, 24.
- **Order-2 relaxations (Stage 1, grid model, homology type counting, (9,9) orbit model, orbit lists).** An error would break Thm 1.1 for 18, 21, and Prop 7.5 for 24.
- **Case split and the local tables Φ.**
  - The tables are cross-checked by the plane check.
  - The case split was solved by CP-SAT and SCIP.
  - The forms search is a single C program.
  - These carry only the step from |Stab| ≤ 2 to trivial for x = 24 (Thm 7.4).