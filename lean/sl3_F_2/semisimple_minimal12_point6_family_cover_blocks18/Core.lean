import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.ArrayKeys

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

def firstInThreeRowBlock (b : Fin 9) (j : Fin 3) : Fin 27 :=
  ⟨3*b.val+j.val,by have hb:=b.isLt;have hj:=j.isLt;omega⟩

theorem original_profile_of_three_row_blocks (i : Fin 40)
    (h : ∀ b : Fin 9,∀ j : Fin 3,∀ c : Fin 27,
      CachedCheckedFamilyDispatch i (firstInThreeRowBlock b j) c) :
    ∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro a c
  let b : Fin 9:=⟨a.val/3,by have ha:=a.isLt;omega⟩
  let j : Fin 3:=⟨a.val%3,Nat.mod_lt _ (by decide)⟩
  have he : firstInThreeRowBlock b j=a := by
    apply Fin.ext
    change 3*(a.val/3)+a.val%3=a.val
    omega
  apply original_dispatch_of_cached
  simpa only [he] using h b j c

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.original_profile_of_three_row_blocks
