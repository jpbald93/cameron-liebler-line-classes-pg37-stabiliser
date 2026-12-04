# Divergences between the Lean statements (A) and the paper (B)

**Item 4 vs Lemma 2.1.** NARROWER.
- **Paper:** the condition is necessary *and* sufficient. Moreover, the class is identified explicitly as L = {ℓ : Σ_{P∈ℓ} n_P = 8x+56}.
- **Lean:** proves only the "if" direction, that some χ exists. The converse is missing, and so is the explicit description of L. Uniqueness is not asserted.
- The setting is an abstract `Cfg` rather than PG(3,7). This is wider in scope but harmless. Clause (b) is vacuous if no spreads exist.

**Item 5 vs (I2).** DIFFERENT / NARROWER.
- **Paper:** derives the pencil identity n_P + m_π = x + 8|L ∩ pencil(P,π)| from a Cameron–Liebler class. It concludes that all n_P are congruent mod 8, *and* all m_π are congruent mod 8.
- **Lean:** takes the identity as an axiom of an abstract `PlaneData`. Nothing ties n, m or t to L, nor planes to actual planes. The hypothesis that every two points share a plane is assumed rather than proved. The congruence of the m_π is not stated.

**Item 6 vs (I5).** NARROWER.
- **Paper:** gives the star identity for m_π. The hypotheses Σk = 8n and Σk² = n² + 7n are derived by counting lines of L. The dual identity is also claimed.
- **Lean:** is a pure integer identity under assumed hypotheses. There is no derivation of those hypotheses, no link to m_π, and no dual.

**Item 7 vs (I4).** NARROWER / DIFFERENT.
- **Paper:** K(x,χ) = rS₂ + S²/r + 2χS − rχ. It includes the specific values of S₂ (depending on χ) and the derivation t_ij = a_i + b_j from the exchange relation.
- **Lean:** states only (row sums)² + (column sums)² = 8Σt² + (Σt)²/8 for a matrix that is *assumed* additive. The terms 2χS − rχ are absent. There is no S₂ evaluation and no derivation of additivity.

**Items 8 and 9 vs Lemma 2.2.** NARROWER (item 8 is also AGREE-BUT-AMBIGUOUS).
- **Paper:** claims a sextic form F exists with n_P − x ≡ F(P) mod 7. It uses rank 316 (Hamada) and says the kernel equals the span of the sextics.
- **Lean:** gives only the count 84 and the arithmetic 400 − 316 = 84. The rank, the kernel and the existence of F are not formalised.
- Item 8 depends on how the sum is read. It is true if the sum is taken in ℕ and false if taken mod 7.

**Items 10–15 vs §7.2.** NARROWER.
- **Paper:** gives the representation r(v) = 3 + A6 + A4 + A2, the special values at C and on the axis, and the converse criterion (r-sums 18 or 25, Σr = 1068, x = 24, n_C = 30).
- **Lean:** gives only monomial counts and power-sum facts. None of the representation or the criterion is stated.
- Items 10–12 carry the same ℕ-versus-mod-7 ambiguity as item 8.

**Item 16 vs §3.** NARROWER.
- **Paper:** if H has prime order p and fixes f lines of L, then 57x ≡ f mod p.
- **Lean:** assumes 57x = f + pk outright, which reduces the statement to the definition of congruence. There is no group, no orbit argument, and no primality of p.

**Item 17 vs §3.** NARROWER.
- **Paper:** an element of order 5 fixes no line, so 5 | x, which excludes x = 18, 21, 24.
- **Lean:** has only the arithmetic step from 5 | 57x to 5 | x. The fixed-point fact and the exclusions are absent.

**Item 18 vs §3.** DIFFERENT.
- **Paper:** the type-(4) element fixes exactly one line, so x ≡ 0, 1 mod 7, which excludes x = 18, 24, 25.
- **Lean:** is a tautology, since 57 ≡ 1 in ℤ/7. Its hypothesis "57x ∈ {0,1}" does not correspond to "f = 1", and it excludes nothing.

**Item 22 vs §1.** NARROWER.
- **Paper:** a class has a non-trivial stabiliser *if and only if* it is fixed by an element of prime order in {2,3,5,7,19}. It also says one subgroup per conjugacy class suffices.
- **Lean:** proves one direction only, for an abstract group of that order. There is no conjugacy reduction and no identification of G with PGL(4,7).

**Items 19, 20 and 21** agree with the paper. Item 19 is the order arithmetic only. Item 21 is the complement-stabiliser statement. **Items 1–3** are auxiliary and have no direct paper counterpart.

# Overall verdict

The Lean development faithfully covers only the numerical arithmetic and the "if" half of Lemma 2.1. Every other substantive claim (I2, I5, I4, Lemma 2.2, the §3 divisibility arguments and §7.2) is either assumed as a hypothesis, reduced to a bare count or identity, or, in the case of item 18, replaced by a tautology. It is therefore not a faithful formalisation of the paper's results, but a collection of supporting lemmas whose connection to the geometry is left unformalised.