import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverBasic
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000

theorem pencil_count_identity (c : Fin 16 → ℕ) (hz : c 0=0) (ht : ∑ q,c q=13)
    (p : CoverPencil) (hp : p∈coverPencils) :
    fastIncidence c p.x+fastIncidence c p.y+fastIncidence c p.z+2*zeroCount c p=26 := by
  simp only [Fin.sum_univ_succ] at ht
  norm_num at ht
  simp only [coverPencils,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp [fastIncidence,incidenceFlags,zeroCount,Fin.sum_univ_succ] <;> omega

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.pencil_count_identity
