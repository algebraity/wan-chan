import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.TwoFamiliesRemaining
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.Family5Adapter

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

/-- The completed augmented collection leaves only genuine multiround explicit. -/
theorem all_named_families_of_remaining_one
    (h4 : FamilyOriginalRawObstructions 4) :
    ∀ family, FamilyOriginalRawObstructions family :=
  all_named_families_of_remaining_two h4 actual_family5_original_raw_obstructions

/-- The original actual point6 theorem with exactly one pending family gate. -/
theorem actual_sem_live12_point6_impossible_of_one_remaining_family
    (h4 : FamilyOriginalRawObstructions 4)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉PC.flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : D.wt2 (vec 8 x)=6) : False :=
  actual_sem_live12_point6_impossible_of_two_remaining_families
    h4 actual_family5_original_raw_obstructions hr D hD x hx hs hl hk

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_named_families_of_remaining_one
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_sem_live12_point6_impossible_of_one_remaining_family
