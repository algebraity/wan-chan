import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family0Adapter
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family1Adapter
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family2Adapter
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family3CongruentPackedAdapter

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

theorem four_completed_actual_families (f : Fin 4) :
    FamilyOriginalRawObstructions ⟨f.val,by have h:=f.isLt;omega⟩ := by
  fin_cases f
  · exact actual_family0_original_raw_obstructions
  · exact actual_family1_original_raw_obstructions
  · exact actual_family2_original_raw_obstructions
  · exact actual_family3_original_raw_obstructions_packed

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.four_completed_actual_families
