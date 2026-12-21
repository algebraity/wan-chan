import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.SymbolicKeyCore
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.SymbolicKeyData

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

theorem actual_family3_key_codes_symbolic (m : Fin 3426) :
    keyCode (actualFamily3Key m).1 (actualFamily3Key m).2.1 (actualFamily3Key m).2.2=
      (familyKeyCodes 3).getD m.val 0 := by
  have hk : actualFamily3Key m=symbolicMultipleKeys.getD m.val (0,0,0) := by
    change (multiple_minor_case_list.get _).key=_
    rw [original_case_key_getD,actual_multiple_minor_all_keys]
  have hc:=congrArg (fun xs : List ℕ => xs.getD m.val 0) symbolic_multiple_key_codes
  rw [List.getD_map] at hc
  exact (congrArg (fun k : CaseKey => keyCode k.1 k.2.1 k.2.2) hk).trans hc

theorem actual_family3_original_raw_obstructions_symbolic : FamilyOriginalRawObstructions 3 :=
  actual_family_obstructions_of_checked_key_map 3 actualFamily3Key rfl
    actual_family3_key_codes_symbolic actualFamily3Key_obstruction

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family3_key_codes_symbolic
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family3_original_raw_obstructions_symbolic
