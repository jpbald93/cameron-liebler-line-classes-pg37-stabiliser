import CL7
-- Hypothesis ablation: the point-weight criterion without the total hypothesis `hcard`.
-- The proof fails at the step that computes Σ w = (456x − 400x)/56 = x, so the ablated
-- statement cannot be obtained from the tree. This file must be REJECTED.
example (c : CL7.Cfg) (x : ℚ) (n : c.P → ℚ)
    (hline : ∀ ℓ, (c.linePts ℓ).sum n = 8 * x ∨ (c.linePts ℓ).sum n = 8 * x + 56) :
    ∃ χ : c.L → ℚ, (∀ ℓ, χ ℓ = 0 ∨ χ ℓ = 1) := by
  obtain ⟨χ, h1, _, _⟩ := c.pointWeight_criterion x n (by ring) hline
  exact ⟨χ, h1⟩
