import sl3_F_2.flag_near5_line_block18.AllWeights

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits Superspaces DoubleQuotient
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def planeCodes (a : Fin 7) : List ℕ :=
  [(DoubleQuotient.quotientRows.getD (a.val+1) (0,0)).1,
   (DoubleQuotient.quotientRows.getD (a.val+1) (0,0)).2]
def tensorCodes (a b : Fin 7) : List ℕ :=
  (planeCodes a).flatMap fun u => (planeCodes b).map fun v => productCode u v

def bigCodes (a b : Fin 7) : List ℕ := altCodes++tensorCodes a b

def halfCodes (a : Fin 7) : List ℕ :=
  (planeCodes a).flatMap fun u => [1,2,4].map fun v => productCode u v

theorem plane_ranks : ∀ a : Fin 7,rankRows 3 (planeCodes a)=2 := by decide +kernel

theorem tensor_ranks : ∀ a b : Fin 7,rankRows 9 (tensorCodes a b)=4 := by decide +kernel

theorem big_ranks : ∀ a b : Fin 7,rankRows 9 (bigCodes a b)=(if a=b then 6 else 7) := by decide +kernel

theorem half_ranks : ∀ a : Fin 7,rankRows 9 (halfCodes a)=6 ∧ rankRows 9 (altCodes++halfCodes a)=8 := by decide +kernel

theorem plane_member_checked : ∀ a : Fin 7,∀ v : Fin 8,
    rankRows 3 (v.val::planeCodes a)=rankRows 3 (planeCodes a) ↔ vec 3 (a.val+1) ⬝ᵥ vec 3 v.val=0 := by decide +kernel

theorem same_plane_rankone_checked : ∀ a : Fin 7,∀ u v : Fin 8,
    rankRows 9 (productCode u.val v.val::bigCodes a a)=rankRows 9 (bigCodes a a) →
      u.val=0 ∨ v.val=0 ∨
        (vec 3 (a.val+1) ⬝ᵥ vec 3 u.val=0 ∧ vec 3 (a.val+1) ⬝ᵥ vec 3 v.val=0) := by decide +kernel

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.big_ranks
#print axioms Sl3Rank.AltThree.PlaneGeometry.same_plane_rankone_checked
