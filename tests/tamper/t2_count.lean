import CL7
-- planted defect: 84 sextics claimed where 85 is asserted
example : (Finset.univ.filter (fun m : Fin 4 → Fin 7 => (∑ i, (m i : ℕ)) = 6)).card = 85 :=
  CL7.sextic_count
