import CL7
-- planted defect: a false consequence of sum_pow_six
example : ((Finset.univ : Finset (ZMod 7)).sum (fun a => a ^ 6)) = 0 := by
  rw [CL7.sum_pow_six]; norm_num
