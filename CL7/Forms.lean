/-
CL7.Forms — the numbers behind §2.3 and §7: sextic and ternary monomial counts, the sums of
powers over 𝔽₇, and the coefficient count of the forms description.
-/
import CL7.Basic

set_option maxRecDepth 100000

namespace CL7

/-- **Sextic monomials (F9).** There are 84 monomials of degree 6 in four variables. -/
theorem sextic_count :
    (Finset.univ.filter (fun m : Fin 4 → Fin 7 => (∑ i, (m i : ℕ)) = 6)).card = 84 := by
  decide

/-- **Kernel dimension arithmetic (F9).** `400 - 316 = 84`. -/
theorem kernel_dim : 400 - 316 = 84 := by norm_num

/-- **Ternary counts (F11).** 28 + 15 + 6 = 49 coefficients for `(A₆, A₄, A₂)`. -/
theorem ternary_deg6 :
    (Finset.univ.filter (fun m : Fin 3 → Fin 7 => (∑ i, (m i : ℕ)) = 6)).card = 28 := by
  decide

theorem ternary_deg4 :
    (Finset.univ.filter (fun m : Fin 3 → Fin 7 => (∑ i, (m i : ℕ)) = 4)).card = 15 := by
  decide

theorem ternary_deg2 :
    (Finset.univ.filter (fun m : Fin 3 → Fin 7 => (∑ i, (m i : ℕ)) = 2)).card = 6 := by
  decide

theorem ternary_total : 28 + 15 + 6 = 49 := by norm_num

/-- **Sums of powers over 𝔽₇ (F10).** For `0 ≤ k < 6` the sum vanishes. -/
theorem sum_pow_seven (k : ℕ) (hk : k < 6) :
    ((Finset.univ : Finset (ZMod 7)).sum (fun a => a ^ k)) = 0 := by
  interval_cases k <;> decide

/-- **Sums of powers over 𝔽₇ (F10).** For `k = 6` the sum is `-1`. -/
theorem sum_pow_six : ((Finset.univ : Finset (ZMod 7)).sum (fun a => a ^ 6)) = -1 := by
  decide

end CL7
