import CL7
-- Contradiction probe: assume the negation of the sextic count and derive False from the tree.
example (h : ¬ ((Finset.univ.filter (fun m : Fin 4 → Fin 7 => (∑ i, (m i : ℕ)) = 6)).card = 84)) :
    False :=
  h CL7.sextic_count
