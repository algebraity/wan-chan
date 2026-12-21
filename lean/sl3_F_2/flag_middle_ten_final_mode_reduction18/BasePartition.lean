import sl3_F_2.flag_middle_ten_final_mode_reduction18.CaseData
namespace Sl3Rank.BinaryMinor.FinalModes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem base_partition : ∀ c : Fin 2,∀ m : Fin 64,
 baseSeparators c m≠0 ∨ simple c (baseIndex c m (baseSimpleSide c m)) (baseWitness c m) ∨
 (∃ i : Fin 28,(modeRecords i).caseIndex=c ∧ (modeRecords i).near=m ∧ retainedChoices i=[]) ∨
 (∃ g : Fin 4,(pairGroups g).caseIndex=c ∧ (pairGroups g).near=m) := by decide +kernel
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.base_partition
