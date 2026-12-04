/-
CL7.Count — the counting core: spreads meet a class in `x` lines, `|L| = 57x`, and the
point-weight criterion of Lemma 2.1.
-/
import CL7.Basic

namespace CL7

open Finset

namespace Cfg

variable (c : Cfg)
variable {R : Type*} [CommRing R]

/-- **Spread count (F1).** If a line set has characteristic function `χ ℓ = Σ_{P ∈ ℓ} w P` and the
weights sum to `x`, then every spread meets it in exactly `x` lines. -/
theorem spread_meet (S : c.Spread) (χ : c.L → R) (w : c.P → R) (x : R)
    (hχ : ∀ ℓ, χ ℓ = (c.linePts ℓ).sum w)
    (hw : (Finset.univ : Finset c.P).sum w = x) :
    S.lines.sum χ = x := by
  calc S.lines.sum χ
      = S.lines.sum (fun ℓ => (c.linePts ℓ).sum w) := Finset.sum_congr rfl (fun ℓ _ => hχ ℓ)
    _ = (S.lines.biUnion c.linePts).sum w := (Finset.sum_biUnion S.disjoint).symm
    _ = (Finset.univ : Finset c.P).sum w := by rw [S.biUnion_linePts]
    _ = x := hw

/-- Indicator form of a sum over the points of a line. -/
theorem sum_linePts_eq (w : c.P → R) (ℓ : c.L) :
    (c.linePts ℓ).sum w
      = (Finset.univ : Finset c.P).sum (fun P => if c.inc P ℓ then w P else 0) := by
  rw [Cfg.linePts, Finset.sum_filter]

/-- **Class size (F2).** `|L| = 57 · Σ_P w_P` when `χ ℓ = Σ_{P ∈ ℓ} w P`. -/
theorem class_card (χ : c.L → R) (w : c.P → R)
    (hχ : ∀ ℓ, χ ℓ = (c.linePts ℓ).sum w) :
    (Finset.univ : Finset c.L).sum χ = 57 * (Finset.univ : Finset c.P).sum w := by
  have h1 : ∀ ℓ, (c.linePts ℓ).sum w
      = (Finset.univ : Finset c.P).sum (fun P => if c.inc P ℓ then w P else 0) :=
    c.sum_linePts_eq w
  have h2 : ∀ P, (Finset.univ : Finset c.L).sum (fun ℓ => if c.inc P ℓ then w P else 0)
      = 57 * w P := by
    intro P
    rw [← Finset.sum_filter]
    rw [Finset.sum_const, c.lines_per_point P, nsmul_eq_mul]
    simp
  calc (Finset.univ : Finset c.L).sum χ
      = (Finset.univ : Finset c.L).sum (fun ℓ => (c.linePts ℓ).sum w) :=
        Finset.sum_congr rfl (fun ℓ _ => hχ ℓ)
    _ = (Finset.univ : Finset c.L).sum
          (fun ℓ => (Finset.univ : Finset c.P).sum (fun P => if c.inc P ℓ then w P else 0)) := by
        exact Finset.sum_congr rfl (fun ℓ _ => h1 ℓ)
    _ = (Finset.univ : Finset c.P).sum
          (fun P => (Finset.univ : Finset c.L).sum (fun ℓ => if c.inc P ℓ then w P else 0)) :=
        Finset.sum_comm
    _ = (Finset.univ : Finset c.P).sum (fun P => 57 * w P) :=
        Finset.sum_congr rfl (fun P _ => h2 P)
    _ = 57 * (Finset.univ : Finset c.P).sum w := by rw [Finset.mul_sum]

/-- **Star swap.** Summing the line sums over the 57 lines through `P` counts `w P` 57 times and
every other weight once. -/
theorem star_sum_swap (w : c.P → R) (P : c.P) :
    (c.star P).sum (fun ℓ => (c.linePts ℓ).sum w)
      = 56 * w P + (Finset.univ : Finset c.P).sum w := by
  have h1 : ∀ ℓ, (c.linePts ℓ).sum w
      = (Finset.univ : Finset c.P).sum (fun Q => if c.inc Q ℓ then w Q else 0) :=
    c.sum_linePts_eq w
  have hP : (c.star P).sum (fun ℓ => if c.inc P ℓ then w P else 0) = 57 * w P := by
    have hconst : (c.star P).sum (fun ℓ => if c.inc P ℓ then w P else 0)
        = (c.star P).sum (fun _ => w P) := by
      apply Finset.sum_congr rfl
      intro ℓ hℓ
      have hℓ' : c.inc P ℓ := by simpa using hℓ
      simp [hℓ']
    rw [hconst, Finset.sum_const, c.card_star, nsmul_eq_mul]
    simp
  have hQ : ∀ Q ∈ (Finset.univ : Finset c.P).erase P,
      (c.star P).sum (fun ℓ => if c.inc Q ℓ then w Q else 0) = w Q := by
    intro Q hQ
    have hne : Q ≠ P := (Finset.mem_erase.mp hQ).1
    obtain ⟨ℓ0, ⟨hP0, hQ0⟩, huniq⟩ := c.unique_line P Q (Ne.symm hne)
    have hzero : ∀ ℓ ∈ c.star P, ℓ ≠ ℓ0 → (if c.inc Q ℓ then w Q else 0) = 0 := by
      intro ℓ hℓ hne'
      have hℓP : c.inc P ℓ := by simpa using hℓ
      by_cases hinc : c.inc Q ℓ
      · exact absurd (huniq ℓ ⟨hℓP, hinc⟩) hne'
      · simp [hinc]
    have hnot : ℓ0 ∉ c.star P → (if c.inc Q ℓ0 then w Q else 0) = 0 := by
      intro hnot
      exact absurd (by simpa using hP0) hnot
    rw [Finset.sum_eq_single ℓ0 hzero hnot]
    simp [hQ0]
  have hsplit : (c.star P).sum (fun ℓ => (c.linePts ℓ).sum w)
      = (Finset.univ : Finset c.P).sum
          (fun Q => (c.star P).sum (fun ℓ => if c.inc Q ℓ then w Q else 0)) := by
    calc (c.star P).sum (fun ℓ => (c.linePts ℓ).sum w)
        = (c.star P).sum (fun ℓ =>
            (Finset.univ : Finset c.P).sum (fun Q => if c.inc Q ℓ then w Q else 0)) :=
          Finset.sum_congr rfl (fun ℓ _ => h1 ℓ)
      _ = _ := Finset.sum_comm
  rw [hsplit, ← Finset.add_sum_erase _ _ (Finset.mem_univ P), hP,
    Finset.sum_congr rfl hQ, ← Finset.add_sum_erase _ _ (Finset.mem_univ P)]
  ring

/-- **Lemma 2.1 (F3), point-weight criterion.** If the point weights satisfy the line conditions
`Σ_{P ∈ ℓ} n P ∈ {8x, 8x + 56}` and the total `Σ_P n P = 456x`, then `χ ℓ = (Σ_{P ∈ ℓ} n P - 8x)/56`
is the characteristic function of a class with parameter `x`: every spread meets it in `x` lines and
the class reproduces the weights `n`. -/
theorem pointWeight_criterion (x : ℚ) (n : c.P → ℚ)
    (hcard : (Finset.univ : Finset c.P).sum n = 456 * x)
    (hline : ∀ ℓ, (c.linePts ℓ).sum n = 8 * x ∨ (c.linePts ℓ).sum n = 8 * x + 56) :
    ∃ χ : c.L → ℚ,
      (∀ ℓ, χ ℓ = 0 ∨ χ ℓ = 1) ∧
      (∀ S : c.Spread, S.lines.sum χ = x) ∧
      (∀ P, (c.star P).sum χ = n P) := by
  set w : c.P → ℚ := fun P => (n P - x) / 56 with hw
  have hsum_sub : (Finset.univ : Finset c.P).sum (fun P => (n P - x)) = 456 * x - 400 * x := by
    rw [Finset.sum_sub_distrib, hcard, Finset.sum_const, Finset.card_univ, c.point_card]
    norm_num
  have hwsum : (Finset.univ : Finset c.P).sum w = x := by
    have h : (Finset.univ : Finset c.P).sum w
        = ((Finset.univ : Finset c.P).sum (fun P => (n P - x))) / 56 := by
      rw [hw, ← Finset.sum_div]
    rw [h, hsum_sub]
    ring_nf
  have hline' : ∀ ℓ, (c.linePts ℓ).sum w = ((c.linePts ℓ).sum n - 8 * x) / 56 := by
    intro ℓ
    have hsub : (c.linePts ℓ).sum (fun P => (n P - x)) = (c.linePts ℓ).sum n - 8 * x := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, c.card_linePts]
      norm_num
    rw [hw, ← Finset.sum_div, hsub]
  refine ⟨fun ℓ => ((c.linePts ℓ).sum n - 8 * x) / 56, ?_, ?_, ?_⟩
  · intro ℓ
    show ((c.linePts ℓ).sum n - 8 * x) / 56 = 0 ∨ ((c.linePts ℓ).sum n - 8 * x) / 56 = 1
    rcases hline ℓ with h | h <;> rw [h] <;> norm_num
  · intro S
    have hχ : ∀ ℓ, ((c.linePts ℓ).sum n - 8 * x) / 56 = (c.linePts ℓ).sum w := by
      intro ℓ; rw [hline' ℓ]
    exact spread_meet (c := c) S (fun ℓ => ((c.linePts ℓ).sum n - 8 * x) / 56) w x hχ hwsum
  · intro P
    have hχ : ∀ ℓ, ((c.linePts ℓ).sum n - 8 * x) / 56 = (c.linePts ℓ).sum w := by
      intro ℓ; rw [hline' ℓ]
    have hstar : (c.star P).sum (fun ℓ => ((c.linePts ℓ).sum n - 8 * x) / 56)
        = 56 * w P + (Finset.univ : Finset c.P).sum w := by
      rw [Finset.sum_congr rfl (fun ℓ _ => hχ ℓ)]
      exact c.star_sum_swap w P
    rw [hstar, hwsum]
    show 56 * w P + x = n P
    rw [hw]
    field_simp
    ring

end Cfg

end CL7
