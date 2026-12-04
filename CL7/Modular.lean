/-
CL7.Modular — the divisibility steps of §3 and Theorem 1.2: the fixed-line congruence
`57x ≡ f (mod p)`, the order-5 exclusion, and the order-7 type-(4) exclusion.
-/
import CL7.Basic

namespace CL7

/-- **Fixed-line congruence (F5).** If `|L| = 57x` and the class has `f` fixed lines under an
element of order `p`, then `57x ≡ f (mod p)`.  The orbit-counting input (the non-fixed lines fall
into orbits of size `p`) is what produces `57 * x = f + p * k`; this lemma is the arithmetic step.
-/
theorem fixed_line_congruence (x f p k : ℕ) (h : 57 * x = f + p * k) :
    57 * x ≡ f [MOD p] := by
  rw [Nat.ModEq, h, Nat.add_mul_mod_self_left]

/-- **Order 5 (F4, Theorem 1.2(3)).** If `5 ∣ 57x` then `5 ∣ x`. -/
theorem five_dvd_of_dvd (x : ℕ) (h : 5 ∣ 57 * x) : 5 ∣ x := by
  have hcop : Nat.Coprime 5 57 := by decide
  rw [mul_comm] at h
  exact (Nat.Coprime.dvd_of_dvd_mul_right hcop) h

/-- **Order 7, type (4) (F14).** `57 ≡ 1 (mod 7)`, so `57x ≡ f` with `f ∈ {0,1}` forces
`x ≡ 0` or `1`. -/
theorem type4_excludes (x : ZMod 7) (h : (57 : ZMod 7) * x = 0 ∨ (57 : ZMod 7) * x = 1) :
    x = 0 ∨ x = 1 := by
  have h57 : (57 : ZMod 7) = 1 := by decide
  rw [h57, one_mul] at h
  exact h

/-- The order of `PGL(4,7)` used in §1 and in the prime-order reduction. -/
theorem pgl_order : 7 ^ 6 * 48 * 342 * 2400 = 2 ^ 10 * 3 ^ 4 * 5 ^ 2 * 7 ^ 6 * 19 := by
  norm_num

/-- **Prime divisors of `|PGL(4,7)|`.** A prime dividing the group order is one of
`2, 3, 5, 7, 19`. -/
theorem prime_dvd_pgl_order (p : ℕ) (hp : p.Prime)
    (h : p ∣ 2 ^ 10 * 3 ^ 4 * 5 ^ 2 * 7 ^ 6 * 19) :
    p = 2 ∨ p = 3 ∨ p = 5 ∨ p = 7 ∨ p = 19 := by
  have hfac : 2 ^ 10 * 3 ^ 4 * 5 ^ 2 * 7 ^ 6 * 19
      = 2 ^ 10 * (3 ^ 4 * (5 ^ 2 * (7 ^ 6 * 19))) := by ring
  rw [hfac] at h
  rcases hp.dvd_mul.mp h with h2 | h'
  · have hp2 : p ∣ 2 := hp.dvd_of_dvd_pow h2
    have hle := Nat.le_of_dvd (by norm_num) hp2
    interval_cases p <;> simp_all [Nat.Prime]
  rcases hp.dvd_mul.mp h' with h3 | h'
  · have hp3 : p ∣ 3 := hp.dvd_of_dvd_pow h3
    have hle := Nat.le_of_dvd (by norm_num) hp3
    interval_cases p <;> simp_all [Nat.Prime]
  rcases hp.dvd_mul.mp h' with h5 | h'
  · have hp5 : p ∣ 5 := hp.dvd_of_dvd_pow h5
    have hle := Nat.le_of_dvd (by norm_num) hp5
    interval_cases p <;> simp_all [Nat.Prime]
  rcases hp.dvd_mul.mp h' with h7 | h19
  · have hp7 : p ∣ 7 := hp.dvd_of_dvd_pow h7
    have hle := Nat.le_of_dvd (by norm_num) hp7
    interval_cases p <;> simp_all [Nat.Prime]
  · have hp19 : p ∣ 19 := h19
    have hle := Nat.le_of_dvd (by norm_num) hp19
    interval_cases p <;> simp_all [Nat.Prime]

end CL7
