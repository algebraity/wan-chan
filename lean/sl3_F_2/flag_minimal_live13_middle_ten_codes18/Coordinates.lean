import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Target

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def L : Matrix (Fin 8) (Fin 7) F2 := ofRows 7 ![0,1,2,4,8,16,32,64]

theorem QL_checked : Q*L=1 := by decide +kernel
theorem LQ_checked : L*Q=1-Matrix.single 0 0 1 := by decide +kernel
theorem xL_checked : vec 8 1 ᵥ* L=0 := by decide +kernel
theorem x_coordinate (v : Fin 8 → F2) : v ⬝ᵥ vec 8 1=v 0 := by
  have hx : vec 8 1=Pi.single 0 1 := by decide +kernel
  rw [hx,dotProduct_single,mul_one]

/-- Every one of the seven free coordinates yields a full Ann(x) factor. -/
theorem coordinates_complete (u : Fin 7 → F2) :
    (L*ᵥ u) ⬝ᵥ vec 8 1=0 ∧ Q*ᵥ(L*ᵥ u)=u := by
  constructor
  · rw [dotProduct_comm,dotProduct_mulVec,xL_checked]
    simp
  · rw [mulVec_mulVec,QL_checked,one_mulVec]

/-- Projection to the seven coordinates loses no part of a full Ann(x) factor. -/
theorem coordinates_recover (v : Fin 8 → F2) (hx : v ⬝ᵥ vec 8 1=0) : L*ᵥ(Q*ᵥ v)=v := by
  have hv : v 0=0 := by rwa [x_coordinate] at hx
  rw [mulVec_mulVec,LQ_checked,sub_mulVec,one_mulVec,Matrix.single_mulVec]
  simp [hv]

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.coordinates_recover
