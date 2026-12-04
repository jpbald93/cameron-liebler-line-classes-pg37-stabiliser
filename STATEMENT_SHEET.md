# STATEMENT_SHEET — Paper CL7

One row per numbered statement of `PAPER.md` (final, 2026-12-03), against the Lean tree at pin
`63dea16` (`lean/`, Lean 4.33.1, Mathlib `0df444a360`). "Full" = the tree carries a declaration
whose statement is the paper's, modulo the abstraction noted; "narrower" = a declaration carries the
mathematical core but not the full statement; "none" = no declaration.

| # | statement | status | declaration / why not |
|---|-----------|--------|-----------------------|
| 1 | Theorem 1.1 (trivial stabiliser at 18, 21, 24) | **none** | computer-assisted; rests on the orbit models, the relaxations and the forms search. The *logical step* from "no prime-order element fixes L" to "trivial stabiliser" is `CL7.stabiliser_trivial_of_prime_free` (see row 24) |
| 2 | Theorem 1.2(1) (order 19) | **none** | orbit model (Table 3.1), not formalised |
| 3 | Theorem 1.2(2) (order 7, type (3,1), x = 25) | **none** | orbit model plus divisibility; only the divisibility half is formalised (row 13) |
| 4 | Theorem 1.2(3) (order 5) | **narrower** | `CL7.five_dvd_of_dvd` (5 ∣ 57x → 5 ∣ x) and `CL7.fixed_line_congruence`; the orbit-counting input "p ∣ 57x − f" is assumed, not derived |
| 5 | Lemma 2.1 (point-weight criterion) | **narrower** | `CL7.Cfg.pointWeight_criterion` proves the *sufficiency* over ℚ: line sums in {8x, 8x+56}, total 456x ⇒ χ ∈ {0,1}, every spread meets it in x, star counts reproduce n. The necessity half (a class satisfies the two conditions) is (I1) plus |L| = 57x and is not formalised. The paper's "iff" and the identification L = {ℓ : Σ n = 8x+56} follow from χ itself |
| 6 | Lemma 2.2 (sextic forms, rank 316) | **none** | the rank 316 is not computed in Lean and the kernel is not constructed; the counting ingredients are rows 8–9 of the declarations (`sextic_count`, `sum_pow_seven`) |
| 7 | (I1) line equations | **none** | requires the incidence geometry; not formalised |
| 8 | (I2) pencil identity and mod-8 congruence | **narrower** | `CL7.Cfg.n_congruent_mod_eight`: given plane data with the flag equation, any two points in a common plane have weights congruent mod 8. The flag equation itself (the pencil identity) is assumed, not derived |
| 9 | (I3) modular equality | **none** | Gavrilyuk–Metsch, cited; used as a tool |
| 10 | (I4) pattern identity | **narrower** | `CL7.Cfg.pattern_identity` is the algebraic core: for an additive 8×8 pattern, Σ(row sums²) + Σ(column sums²) = 8Σt² + (Σt)²/8. The identification of the pattern t_{ij} and of S₂ is not formalised |
| 11 | (I5) star identity | **narrower** | `CL7.Cfg.star_identity`: from Σ_π k = 8n and Σ_π k² = n² + 7n over 57 planes, Σ(x+8k−n)² = −7n² + (448+14x)n + 57x². The derivation of the two moments from the geometry is not formalised |
| 12 | Table 3.1 (orbit-model verdicts) | **none** | computer-assisted |
| 13 | §3 divisibility 57x ≡ f (mod p) | **narrower** | `CL7.fixed_line_congruence`: 57x = f + p·k ⇒ 57x ≡ f [MOD p]. The orbit counting that produces the equation is assumed |
| 14 | §3 order-7 type-(4) exclusion | **narrower** | `CL7.type4_excludes`: 57x = 0 or 1 in ℤ/7 ⇒ x = 0 or 1, i.e. 57 ≡ 1 (mod 7) used |
| 15 | Lemma 4.1 (parity for homologies) | **none** | not formalised |
| 16 | Lemma 4.2 (plane check) | **none** | not formalised |
| 17 | Lemma 6.1 ((2,2) parity) | **none** | not formalised |
| 18 | Lemma 7.1 (forms description) | **none** | not formalised |
| 19 | Definition 7.2 (the local table Φ) | **none** | not formalised |
| 20 | Lemma 7.3 (symmetry reductions) | **none** | not formalised (the group action used is GL(3,7) on lines of a plane) |
| 21 | Theorem 7.4 (no involution homology at x = 24) | **none** | computer-assisted (the forms search) |
| 22 | Proposition 7.5 (|Stab| ≤ 2) | **none** | the group-theoretic argument is not formalised; it is a natural target for a future addition |
| 23 | Proposition 9.1 (kernel = forms of degree p−1, all primes) | **none** | not formalised; the Lean tree does carry the two arithmetic ingredients `CL7.sum_pow_six` and `CL7.sextic_count` used in its proof |
| 24 | §1 |PGL(4,7)| and its prime divisors | **full** | `CL7.pgl_order` (`7^6·48·342·2400 = 2^10·3^4·5^2·7^6·19`) and `CL7.prime_dvd_pgl_order` (a prime divisor is one of 2, 3, 5, 7, 19). With `CL7.stabiliser_trivial_of_prime_free` this is the whole prime-order reduction |

Tally: 2 full (rows 24 and the declaration behind it), 7 narrower (4, 5, 8, 10, 11, 13, 14),
15 none. No theorem of the paper is claimed formalised in full, and `PAPER.md` §1.2 and §10 say so.

**What the tree does carry, in full.** Beyond the paper's numbered statements, seven declarations
are genuine theorems of the development and are used by the paper's argument:

* `CL7.Cfg.spread_meet` and `CL7.Cfg.class_card` — spreads meet a point-weighted class in x lines and
  |L| = 57x (the counting core of Lemma 2.1);
* `CL7.Cfg.star_sum_swap` — the star double count 56w_P + Σw;
* `CL7.sextic_count`, `CL7.ternary_deg6/4/2`, `CL7.ternary_total` — 84, 28, 15, 6, 49 monomials;
* `CL7.sum_pow_seven`, `CL7.sum_pow_six` — the sums of powers over 𝔽₇;
* `CL7.kernel_dim`, `CL7.pgl_order` — the arithmetic identities.

**Abstraction.** All configuration statements are proved for a structure `Cfg` carrying the numerical
data of PG(3,7) (400 points, 2850 lines, 8 points on a line, 57 lines through a point, a unique line
through two distinct points). PG(3,7) itself is not constructed in the tree, so no statement is
asserted about the actual projective space: the tree proves that any structure with that data
satisfies the identities. This is the same abstraction the paper's counting uses, and it is stated
in `PAPER.md` §1.2.
