import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.FourFamiliesCongruent
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family6Adapter

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

/-- Only the genuine-multiround and augmented collections remain explicit. -/
theorem all_named_families_of_remaining_two
    (h4 : FamilyOriginalRawObstructions 4) (h5 : FamilyOriginalRawObstructions 5) :
    ∀ family,FamilyOriginalRawObstructions family := by
  intro family
  fin_cases family
  · exact four_completed_actual_families 0
  · exact four_completed_actual_families 1
  · exact four_completed_actual_families 2
  · exact four_completed_actual_families 3
  · exact h4
  · exact h5
  · exact actual_family6_original_raw_obstructions

/-- A conditional completion theorem with exactly two remaining family gates.
It retains the same original tensor and does not assert either pending gate. -/
theorem actual_sem_live12_point6_impossible_of_two_remaining_families
    (h4 : FamilyOriginalRawObstructions 4) (h5 : FamilyOriginalRawObstructions 5)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉PC.flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : D.wt2 (vec 8 x)=6) : False :=
  actual_sem_live12_point6_impossible_of_all_named_families
    (all_named_families_of_remaining_two h4 h5) hr D hD x hx hs hl hk

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_named_families_of_remaining_two
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_sem_live12_point6_impossible_of_two_remaining_families
