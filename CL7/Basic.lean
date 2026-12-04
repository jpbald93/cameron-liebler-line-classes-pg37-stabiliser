/-
CL7.Basic — the incidence structure used throughout the CL7 formalisation.

The paper works in `PG(3,7)`: 400 points, 2850 lines, 8 points on a line, 57 lines through a point,
a unique line through two distinct points, 8 planes through a line and 57 planes through a point
(the latter packaged as `PlaneData` in `CL7.Identities`).  We take these as the axioms of a `Cfg`
and prove the paper's counting statements for any `Cfg`.  Nothing here asserts that a `Cfg` exists;
`PG(3,7)` itself is not constructed in this development (see `STATEMENT_SHEET.md`).
-/
import Mathlib

namespace CL7

open Finset

/-- A finite point–line incidence structure with the numerical data of `PG(3,7)` that the paper's
counting arguments use. -/
structure Cfg where
  P : Type
  L : Type
  fP : Fintype P
  dP : DecidableEq P
  fL : Fintype L
  dL : DecidableEq L
  inc : P → L → Prop
  dec : DecidableRel inc
  /-- `PG(3,7)` has 400 points. -/
  point_card : Fintype.card P = 400
  /-- `PG(3,7)` has 2850 lines. -/
  line_card : Fintype.card L = 2850
  /-- Every point lies on 57 lines. -/
  lines_per_point : ∀ P, (univ.filter (fun ℓ => inc P ℓ)).card = 57
  /-- Every line has 8 points. -/
  points_per_line : ∀ ℓ, (univ.filter (fun P => inc P ℓ)).card = 8
  /-- Two distinct points lie on a unique line. -/
  unique_line : ∀ P Q, P ≠ Q → ∃! ℓ, inc P ℓ ∧ inc Q ℓ

attribute [instance] Cfg.fP Cfg.dP Cfg.fL Cfg.dL Cfg.dec

namespace Cfg

variable (c : Cfg)

/-- The star of a point: the lines through it. -/
def star (P : c.P) : Finset c.L := univ.filter (fun ℓ => c.inc P ℓ)

/-- The points of a line. -/
def linePts (ℓ : c.L) : Finset c.P := univ.filter (fun P => c.inc P ℓ)

/-- The point weight `n_P = |L ∩ star(P)|` for a line set with characteristic function `χ`. -/
def n (χ : c.L → ℤ) (P : c.P) : ℤ := (c.star P).sum χ

/-- The number of lines of the class in a plane, `m_π`, is a parameter of the plane data; here we
only need its point–line shadow: the number of class lines through `P` inside a given pencil. -/
def pencilCount (χ : c.L → ℤ) (pencil : Finset c.L) : ℤ := pencil.sum χ

@[simp] theorem mem_star {P : c.P} {ℓ : c.L} : ℓ ∈ c.star P ↔ c.inc P ℓ := by
  simp [star]

@[simp] theorem mem_linePts {P : c.P} {ℓ : c.L} : P ∈ c.linePts ℓ ↔ c.inc P ℓ := by
  simp [linePts]

theorem card_star (P : c.P) : (c.star P).card = 57 := c.lines_per_point P

theorem card_linePts (ℓ : c.L) : (c.linePts ℓ).card = 8 := c.points_per_line ℓ

/-- A spread: a set of pairwise disjoint lines covering all points. -/
structure Spread where
  lines : Finset c.L
  disjoint : ∀ ℓ ∈ lines, ∀ ℓ' ∈ lines, ℓ ≠ ℓ' → Disjoint (c.linePts ℓ) (c.linePts ℓ')
  cover : ∀ P, ∃ ℓ ∈ lines, c.inc P ℓ

namespace Spread

variable (S : Spread c)

/-- In a spread, the line through a point is unique. -/
theorem line_unique {P : c.P} {ℓ ℓ' : c.L} (hℓ : ℓ ∈ S.lines) (hℓ' : ℓ' ∈ S.lines)
    (hP : c.inc P ℓ) (hP' : c.inc P ℓ') : ℓ = ℓ' := by
  by_contra hne
  have hdisj := S.disjoint ℓ hℓ ℓ' hℓ' hne
  have h1 : P ∈ c.linePts ℓ := by simpa using hP
  have h2 : P ∈ c.linePts ℓ' := by simpa using hP'
  exact (Finset.disjoint_left.mp hdisj h1) h2

theorem biUnion_linePts : S.lines.biUnion c.linePts = univ := by
  ext P
  simp only [mem_biUnion, mem_univ, iff_true]
  obtain ⟨ℓ, hℓ, hP⟩ := S.cover P
  exact ⟨ℓ, hℓ, by simp [hP]⟩

end Spread

end Cfg

end CL7
