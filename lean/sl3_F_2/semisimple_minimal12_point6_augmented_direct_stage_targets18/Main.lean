import sl3_F_2.semisimple_minimal12_point6_augmented_direct_stage_targets18.CollectionChunk00
import sl3_F_2.semisimple_minimal12_point6_augmented_direct_stage_targets18.CollectionChunk01
import sl3_F_2.semisimple_minimal12_point6_augmented_direct_stage_targets18.CollectionChunk02
import sl3_F_2.semisimple_minimal12_point6_augmented_direct_stage_targets18.CollectionChunk03
import sl3_F_2.semisimple_minimal12_point6_augmented_direct_stage_targets18.CollectionChunk04
import sl3_F_2.semisimple_minimal12_point6_augmented_direct_stage_targets18.CollectionChunk05
namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors Sem12CommonPoint
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

def augmented_direct_case_list : List CheckedAugmentedDirectCase := augmented_direct_chunk00++augmented_direct_chunk01++augmented_direct_chunk02++augmented_direct_chunk03++augmented_direct_chunk04++augmented_direct_chunk05

theorem augmented_direct_case_list_length : augmented_direct_case_list.length=384 := by
  simp only [augmented_direct_case_list,List.length_append,augmented_direct_chunk00_length,augmented_direct_chunk01_length,augmented_direct_chunk02_length,augmented_direct_chunk03_length,augmented_direct_chunk04_length,augmented_direct_chunk05_length]

def checkedAugmentedDirectCases (m : Fin 384) : CheckedAugmentedDirectCase :=
  augmented_direct_case_list.get ⟨m.val,by rw [augmented_direct_case_list_length];exact m.isLt⟩

theorem all_augmented_direct_good (m : Fin 384) : (checkedAugmentedDirectCases m).leaf.good :=
  (checkedAugmentedDirectCases m).good

theorem all384_augmented_direct_actual_original_raw_impossible (m : Fin 384)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e (checkedAugmentedDirectCases m).key.1
      (checkedAugmentedDirectCases m).key.2.1 (checkedAugmentedDirectCases m).key.2.2) : False := by
  exact checked_augmented_direct_actual_raw_impossible (checkedAugmentedDirectCases m) hr D hD e hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.augmented_direct_case_list_length
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all_augmented_direct_good
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all384_augmented_direct_actual_original_raw_impossible
