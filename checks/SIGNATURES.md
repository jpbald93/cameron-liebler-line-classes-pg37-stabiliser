The declarations of the CL7 Lean development, with all comments and docstrings removed.
`Cfg` is a structure: a finite point type `P`, a finite line type `L`, an incidence relation
`inc`, with the fields `point_card : Fintype.card P = 400`, `line_card : Fintype.card L = 2850`,
`lines_per_point : ∀ P, (univ.filter (inc P ·)).card = 57`, `points_per_line : ∀ ℓ, (univ.filter (· ℓ)).card = 8`,
`unique_line : ∀ P Q, P ≠ Q → ∃! ℓ, inc P ℓ ∧ inc Q ℓ`. `c.star P` is the set of lines through `P`,
`c.linePts ℓ` the set of points on `ℓ`, `c.n χ P = Σ_{ℓ ∈ star P} χ ℓ`.
`c.Spread` is a structure: a finite set `lines` of lines, pairwise disjoint point sets, covering all points.

1. theorem Cfg.spread_meet (S : c.Spread) (χ : c.L → R) (w : c.P → R) (x : R)
     (hχ : ∀ ℓ, χ ℓ = Σ_{P ∈ linePts ℓ} w P) (hw : Σ_P w P = x) : Σ_{ℓ ∈ S.lines} χ ℓ = x

2. theorem Cfg.class_card (χ : c.L → R) (w : c.P → R)
     (hχ : ∀ ℓ, χ ℓ = Σ_{P ∈ linePts ℓ} w P) : Σ_ℓ χ ℓ = 57 * Σ_P w P

3. theorem Cfg.star_sum_swap (w : c.P → R) (P : c.P) :
     Σ_{ℓ ∈ star P} Σ_{Q ∈ linePts ℓ} w Q = 56 * w P + Σ_Q w Q

4. theorem Cfg.pointWeight_criterion (x : ℚ) (n : c.P → ℚ)
     (hcard : Σ_P n P = 456 * x)
     (hline : ∀ ℓ, Σ_{P ∈ linePts ℓ} n P = 8 * x ∨ Σ_{P ∈ linePts ℓ} n P = 8 * x + 56) :
     ∃ χ : c.L → ℚ, (∀ ℓ, χ ℓ = 0 ∨ χ ℓ = 1) ∧ (∀ S : c.Spread, Σ_{ℓ ∈ S.lines} χ ℓ = x)
       ∧ (∀ P, Σ_{ℓ ∈ star P} χ ℓ = n P)

5. theorem Cfg.n_congruent_mod_eight (D : PlaneData c)
     (hcommon : ∀ P Q, ∃ π, D.bel P π ∧ D.bel Q π) : ∀ P Q, (8 : ℤ) ∣ D.nw Q - D.nw P
   where PlaneData is a structure with a plane type, an incidence `bel`, plane counts `m : Plane → ℤ`,
   a parameter `x : ℤ`, flag counts `t : P → Plane → ℤ`, point weights `nw : P → ℤ`, and the field
   `flag : ∀ P π, bel P π → nw P + m π = x + 8 * t P π`.

6. theorem Cfg.star_identity {I : Type} [Fintype I] (k : I → ℤ) (n x : ℤ)
     (hcard : Fintype.card I = 57) (hsum : Σ_π k π = 8 * n) (hsq : Σ_π (k π)^2 = n^2 + 7*n) :
     Σ_π (x + 8 * k π - n)^2 = -7*n^2 + (448 + 14*x)*n + 57*x^2

7. theorem Cfg.pattern_identity (t : Fin 8 → Fin 8 → ℚ) (a b : Fin 8 → ℚ)
     (ht : ∀ i j, t i j = a i + b j) :
     Σ_i (Σ_j t i j)^2 + Σ_j (Σ_i t i j)^2 = 8 * Σ_i Σ_j (t i j)^2 + (Σ_i Σ_j t i j)^2 / 8

8. theorem sextic_count : card {m : Fin 4 → Fin 7 // Σ_i m i = 6} = 84

9. theorem kernel_dim : 400 - 316 = 84

10. theorem ternary_deg6 : card {m : Fin 3 → Fin 7 // Σ_i m i = 6} = 28
11. theorem ternary_deg4 : card {m : Fin 3 → Fin 7 // Σ_i m i = 4} = 15
12. theorem ternary_deg2 : card {m : Fin 3 → Fin 7 // Σ_i m i = 2} = 6
13. theorem ternary_total : 28 + 15 + 6 = 49

14. theorem sum_pow_seven (k : ℕ) (hk : k < 6) : Σ_{a : ZMod 7} a^k = 0
15. theorem sum_pow_six : Σ_{a : ZMod 7} a^6 = -1

16. theorem fixed_line_congruence (x f p k : ℕ) (h : 57 * x = f + p * k) : 57 * x ≡ f [MOD p]
17. theorem five_dvd_of_dvd (x : ℕ) (h : 5 ∣ 57 * x) : 5 ∣ x
18. theorem type4_excludes (x : ZMod 7) (h : 57 * x = 0 ∨ 57 * x = 1) : x = 0 ∨ x = 1
19. theorem pgl_order : 7^6 * 48 * 342 * 2400 = 2^10 * 3^4 * 5^2 * 7^6 * 19
20. theorem prime_dvd_pgl_order (p : ℕ) (hp : p.Prime) (h : p ∣ 2^10 * 3^4 * 5^2 * 7^6 * 19) :
      p = 2 ∨ p = 3 ∨ p = 5 ∨ p = 7 ∨ p = 19

21. theorem stabiliser_compl {G X : Type} [Group G] [MulAction G X] (L : Set X) :
      MulAction.stabilizer G Lᶜ = MulAction.stabilizer G L

22. theorem stabiliser_trivial_of_prime_free {G X : Type} [Group G] [Fintype G] [MulAction G X] (L : X)
      (hG : Fintype.card G = 2^10 * 3^4 * 5^2 * 7^6 * 19)
      (hprime : ∀ (g : G), g ≠ 1 → ∀ p : ℕ, p.Prime → orderOf g = p →
        (p = 2 ∨ p = 3 ∨ p = 5 ∨ p = 7 ∨ p = 19) → g • L ≠ L) :
      MulAction.stabilizer G L = ⊥

Plus the structural lemmas `Cfg.Spread.line_unique`, `Cfg.Spread.biUnion_linePts`,
`Cfg.sum_linePts_eq`, `Cfg.card_star`, `Cfg.card_linePts`, used in the proofs and not claimed
as results.
