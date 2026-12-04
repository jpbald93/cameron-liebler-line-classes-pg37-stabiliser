import CL7
-- planted defect: class_card applied without its hypothesis
example (c : CL7.Cfg) (χ : c.L → ℤ) (w : c.P → ℤ) :
    (Finset.univ : Finset c.L).sum χ = 57 * (Finset.univ : Finset c.P).sum w :=
  c.class_card χ w
