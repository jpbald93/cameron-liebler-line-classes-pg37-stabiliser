import CL7
-- planted defect: the point-weight criterion with the line condition faked
example (c : CL7.Cfg) (x : ℚ) (n : c.P → ℚ)
    (hcard : (Finset.univ : Finset c.P).sum n = 456 * x) :
    ∃ χ : c.L → ℚ, (∀ ℓ, χ ℓ = 0 ∨ χ ℓ = 1) := by
  obtain ⟨χ, h1, _, _⟩ := c.pointWeight_criterion x n hcard (fun ℓ => Or.inl rfl)
  exact ⟨χ, h1⟩
