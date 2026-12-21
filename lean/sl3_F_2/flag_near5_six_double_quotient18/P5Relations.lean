import sl3_F_2.flag_near5_six_double_quotient18.P5Basic

namespace Sl3Rank.AltThree.FiveSpaces
open Matrix Bits Finset Superspaces
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

def typeVector (m : Fin 7) (t : Fin 6) : V9 := vec 9 ((typePoints (m.val+1)).getD t.val 0)

theorem type_size : ∀ m : Fin 7,(typePoints (m.val+1)).length=6 ∧ (typePoints (m.val+1)).Nodup ∧
    rankRows 9 (typePoints (m.val+1))=5 := by decide +kernel

theorem five_independent : ∀ m : Fin 7,∀ L∈(typePoints (m.val+1)).sublistsLen 5,rankRows 9 L=5 := by
  decide +kernel

theorem equal_factors_excluded : ∀ m : Fin 7,∀ a : Fin 8,productCode a.val a.val∉typePoints (m.val+1) := by
  decide +kernel

theorem relation_checked : ∀ m : Fin 7,∀ c : Fin 64,
    (∑ t : Fin 6,vec 6 c.val t • typeVector m t)=0 → ∀ t : Fin 6,vec 6 c.val t=vec 6 c.val 0 := by
  decide +kernel

theorem all_six_relation (m : Fin 7) (c : Fin 6 → F2)
    (h : (∑ t : Fin 6,c t • typeVector m t)=0) : ∀ t,c t=c 0 := by
  obtain ⟨k,hk,rfl⟩ := Sl3.exists_vec 6 c
  exact relation_checked m ⟨k,hk⟩ h

end Sl3Rank.AltThree.FiveSpaces
#print axioms Sl3Rank.AltThree.FiveSpaces.all_six_relation
