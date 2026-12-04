# LAYER13_COMPARISON — blind re-statement of the Lean statements (Paper CL7)

**Result: the Lean development is a faithful formalisation of a *supporting layer*, not of the
paper's numbered results, and the paper says so. Three divergences in wording were found and fixed;
the rest are the recorded scope reduction.**

## What was done

The series' layer 13 in its ideal form — a blind writer rebuilds the paper's statements in Lean, a
comparer proves them equivalent to ours — is not available for CL7, and saying otherwise would be the
error this layer exists to catch: the paper's statements are about PG(3,7), which the tree does not
construct, and the tree's statements are about an abstract `Cfg`, which a reader of the paper would
not write. The layer was run in the direction that still tests the interpretation gap:

1. **Blind writer** (`claude-fable-5-2`), seeing only the 22 signatures with all comments and
   docstrings stripped (`checks/SIGNATURES.md`), wrote the mathematics each statement means
   (`checks/BLIND_PROSE.md`; transcript `checks/log_blind.txt`). It read nothing else and reported its
   readings, including four `AMBIGUOUS` flags.
2. **Comparer** (`claude-opus-5-5`), on a different model, was given the blind restatement and the
   paper's own statements and asked for divergences only (`checks/COMPARER.md`).
3. Every divergence was checked against the tree by hand.

## What the comparer found

The comparer's summary, which the hand check confirms: *"The Lean development faithfully covers only
the numerical arithmetic and the 'if' half of Lemma 2.1. Every other substantive claim (I2, I5, I4,
Lemma 2.2, the §3 divisibility arguments and §7.2) is either assumed as a hypothesis, reduced to a
bare count or identity, or, in the case of item 18, replaced by a tautology."*

| item | Lean carries | paper says | verdict |
|---|---|---|---|
| 1–3 | spread sum, class size, star double count | Lemma 2.1's counting steps | agree (auxiliary) |
| 4 | sufficiency of the point-weight criterion over ℚ | Lemma 2.1, an iff, with L named explicitly | **narrower** — converse and the description of L absent |
| 5 | mod-8 congruence from assumed plane data | (I2), derived from the class, and the same for m_π | **narrower / different** — the flag relation is a hypothesis, m_π congruence not stated |
| 6 | integer identity from the two moments | (I5), with the moments derived | **narrower** |
| 7 | additive-matrix identity | (I4) with S₂ and the K(x,χ) constant | **narrower** |
| 8–9 | 84 monomials, 400−316=84 | Lemma 2.2: existence of the sextic F, rank 316 | **narrower** (item 8 ambiguous in reading; see below) |
| 10–15 | monomial counts, power sums | §7.2 representation and its converse | **narrower** |
| 16 | 57x = f + pk ⇒ congruence | divisibility from a group action | **narrower** — reduces to the definition |
| 17 | 5 ∣ 57x ⇒ 5 ∣ x | order-5 exclusion | **narrower** |
| 18 | 57 ≡ 1 in ℤ/7 | type-(4) exclusion, with f ∈ {0,1} from the geometry | **tautology as stated** — the geometry is absent |
| 19–21 | order arithmetic, prime divisors, complement stabiliser | §1 | agree |
| 22 | one direction, abstract group of that order | iff, with the conjugacy reduction | **narrower** |

## What was changed because of it

**1. §1.2 of the paper was tightened.** It said the tree formalises "the point-weight criterion of
Lemma 2.1", "the mod-8 congruence (I2)" and "the divisibility steps of §3" — true of the cores, but a
reader could take it as the statements. It now says: the *sufficiency half* of the point-weight
criterion, the *arithmetic core* of (I2), the *algebraic core* of (I5) and (I4), and the *arithmetic
steps* of the divisibility arguments. This is the one place where the blind comparison found the paper
claiming more than the tree carries, and it was a wording matter, now fixed.

**2. The statement sheet marks 15 of 24 numbered statements "none", 7 "narrower", 2 "full".** Before
the comparison, the sheet already said the paper's theorems were not formalised; the comparison
sharpened *why* for each: the geometry is assumed, not derived. `STATEMENT_SHEET.md` now names the
missing half for each narrower row.

**3. The monomial-count ambiguity was resolved in the record.** The blind reader asked whether the
exponent sum is taken in ℕ or in ℤ/7 (under the latter all four counts would be false). The Lean
statements carry the cast `(m i : ℕ)`, so the ℕ reading is the one formalised; a reader of the
signatures alone cannot see the cast, which is exactly what this layer is for. Recorded, no change.

**4. `type4_excludes` is a tautology and is described as such.** The comparer is right: with 57 ≡ 1
in ℤ/7 the hypothesis is the conclusion. The mathematically contentful part of the paper's argument
(f ∈ {0,1} because the element fixes exactly one line) is not formalised, and the statement sheet
marks row 14 accordingly. The declaration is kept because it is the step the paper uses, but it is not
presented as more than arithmetic.

## Verdict

**The gate is passed for what the paper claims, and it fails for what the paper does not claim.** The
tree is a supporting layer: counting, arithmetic, and one group-theoretic reduction. The paper states
this in §1.2, §10 and the AI paragraph, and `STATEMENT_SHEET.md` gives the count (2 full, 7 narrower,
15 none). The layer's value here was to force those three sentences to be exact; it also records that
a formalisation of the paper's theorems would require constructing PG(3,7) and PGL(4,7) in Lean, which
this development does not do.
