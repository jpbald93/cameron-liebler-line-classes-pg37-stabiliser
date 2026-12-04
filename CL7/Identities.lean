/-
CL7.Identities — the identities (I2), (I4), (I5) of §2.1, in the form in which the paper uses
them: the mod-8 congruence of point weights, the star identity, and the additive-pattern algebra
behind the pattern identity (I4).
-/
import CL7.Basic
import CL7.Count

namespace CL7

open Finset

namespace Cfg

variable (c : Cfg)

/-- Plane data: the planes of the configuration, their incidence with points, the plane counts
`m π` of a line set, and the flag equation (I2).  A class fixed by a group has all this data
invariant, which is what the paper uses. -/
structure PlaneData where
  Plane : Type
  fPl : Fintype Plane
  dPl : DecidableEq Plane
  bel : c.P → Plane → Prop
  decBel : DecidableRel bel
  /-- the number of lines of the class in the plane -/
  m : Plane → ℤ
  /-- the parameter -/
  x : ℤ
  /-- the flag counts of (I2) -/
  t : c.P → Plane → ℤ
  /-- the point weight `n_P`, supplied by the caller -/
  nw : c.P → ℤ
  flag : ∀ P π, bel P π → nw P + m π = x + 8 * t P π

attribute [instance] PlaneData.fPl PlaneData.dPl PlaneData.decBel

/-- **(I2) congruence (F6).** All point weights are congruent modulo 8, given that any two points
lie in a common plane. -/
theorem n_congruent_mod_eight (D : PlaneData c)
    (hcommon : ∀ P Q, ∃ π, D.bel P π ∧ D.bel Q π) :
    ∀ P Q, (8 : ℤ) ∣ D.nw Q - D.nw P := by
  intro P Q
  obtain ⟨π, hP, hQ⟩ := hcommon P Q
  have h1 : D.nw P + D.m π = D.x + 8 * D.t P π := D.flag P π hP
  have h2 : D.nw Q + D.m π = D.x + 8 * D.t Q π := D.flag Q π hQ
  exact ⟨D.t Q π - D.t P π, by linarith⟩

/-- **Star identity (F7), algebraic core.** With 57 planes through a point, each class line
through the point lying in exactly 8 of them, the plane counts satisfy the paper's quadratic
identity. -/
theorem star_identity {I : Type*} [Fintype I] (k : I → ℤ) (n x : ℤ)
    (hcard : Fintype.card I = 57)
    (hsum : (∑ π, k π) = 8 * n)
    (hsq : (∑ π, (k π) ^ 2) = n ^ 2 + 7 * n) :
    (∑ π, (x + 8 * k π - n) ^ 2) = -7 * n ^ 2 + (448 + 14 * x) * n + 57 * x ^ 2 := by
  have hexp : ∀ π : I, (x + 8 * k π - n) ^ 2
      = 64 * (k π) ^ 2 + (16 * x - 16 * n) * k π + (x - n) ^ 2 := by
    intro π; ring
  calc (∑ π, (x + 8 * k π - n) ^ 2)
      = ∑ π, (64 * (k π) ^ 2 + (16 * x - 16 * n) * k π + (x - n) ^ 2) :=
        Finset.sum_congr rfl (fun π _ => hexp π)
    _ = 64 * (∑ π, (k π) ^ 2) + (16 * x - 16 * n) * (∑ π, k π)
          + (Fintype.card I : ℤ) * (x - n) ^ 2 := by
        rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.mul_sum, Finset.mul_sum,
          Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul]
    _ = -7 * n ^ 2 + (448 + 14 * x) * n + 57 * x ^ 2 := by
        rw [hsq, hsum, hcard]; ring

/-- **(I4) pattern identity (F8), algebra.** For an additive 8×8 pattern `t i j = a i + b j`,
the sum of the squared row and column sums is `8 Σ t² + (Σ t)²/8`. -/
theorem pattern_identity (t : Fin 8 → Fin 8 → ℚ) (a b : Fin 8 → ℚ)
    (ht : ∀ i j, t i j = a i + b j) :
    (∑ i, (∑ j, t i j) ^ 2) + (∑ j, (∑ i, t i j) ^ 2)
      = 8 * (∑ i, ∑ j, (t i j) ^ 2) + (∑ i, ∑ j, t i j) ^ 2 / 8 := by
  simp only [Fin.sum_univ_eight, ht]
  norm_num
  ring

end Cfg

end CL7
