import Mathlib.Tactic

namespace Sl3Rank.Sl3.Sem12FamilyCover
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

theorem original_list_getD_map {α β : Type*} {l : List α} {d : α} {n : ℕ}
    (f : α → β) : (l.map f).getD n (f d)=f (l.getD n d) := by
  simp only [List.getD_eq_getElem?_getD,List.getElem?_map,Option.getD_map]

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.original_list_getD_map
