import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family3Types

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

theorem original_case_key_getD (xs : List CheckedMultipleMinorActualCase) (i : Fin xs.length) :
    (xs.get i).key=(xs.map (fun s => s.key)).getD i.val (0,0,0) := by
  calc
    _=(xs.map (fun s => s.key))[i.val]'(by simpa using i.isLt) := by simp
    _=_ := List.getElem_eq_getD _

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.original_case_key_getD
