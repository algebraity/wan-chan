import sl3_F_2.code20_tight_domain_obstruction18.Coordinates

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem regular_coefficients_checked : ∀ j : Fin 56,vec 16 (regularRows.getD j 0)=
    fun i => q (regularSlot i) (rowCoord j)*(v (regularSlot i) ⬝ᵥ rowVector j) := by decide +kernel

def branchTargetCheck (c : Fin 196) : Prop := ∀ j : Fin 56,
    bitF ((targetRhs (branchTarget.getD c 0)).getD j 0) 0=
      q 2 (rowCoord j)*(bitF (branchD2.getD c 0) 0*(vec 8 (branchV2.getD c 0) ⬝ᵥ rowVector j))+
      q 5 (rowCoord j)*(bitF (branchD5.getD c 0) 0*(vec 8 (branchV5.getD c 0) ⬝ᵥ rowVector j))

theorem branch_target_chunk_00 : ∀ k : Fin 14,branchTargetCheck ⟨14*0+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_01 : ∀ k : Fin 14,branchTargetCheck ⟨14*1+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_02 : ∀ k : Fin 14,branchTargetCheck ⟨14*2+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_03 : ∀ k : Fin 14,branchTargetCheck ⟨14*3+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_04 : ∀ k : Fin 14,branchTargetCheck ⟨14*4+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_05 : ∀ k : Fin 14,branchTargetCheck ⟨14*5+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_06 : ∀ k : Fin 14,branchTargetCheck ⟨14*6+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_07 : ∀ k : Fin 14,branchTargetCheck ⟨14*7+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_08 : ∀ k : Fin 14,branchTargetCheck ⟨14*8+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_09 : ∀ k : Fin 14,branchTargetCheck ⟨14*9+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_10 : ∀ k : Fin 14,branchTargetCheck ⟨14*10+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_11 : ∀ k : Fin 14,branchTargetCheck ⟨14*11+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_12 : ∀ k : Fin 14,branchTargetCheck ⟨14*12+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel
theorem branch_target_chunk_13 : ∀ k : Fin 14,branchTargetCheck ⟨14*13+k.val,by omega⟩ := by
  unfold branchTargetCheck
  decide +kernel

theorem branch_target_chunks : ∀ (g k : Fin 14),branchTargetCheck ⟨14*g.val+k.val,by omega⟩ := by
  intro g
  fin_cases g
  · exact branch_target_chunk_00
  · exact branch_target_chunk_01
  · exact branch_target_chunk_02
  · exact branch_target_chunk_03
  · exact branch_target_chunk_04
  · exact branch_target_chunk_05
  · exact branch_target_chunk_06
  · exact branch_target_chunk_07
  · exact branch_target_chunk_08
  · exact branch_target_chunk_09
  · exact branch_target_chunk_10
  · exact branch_target_chunk_11
  · exact branch_target_chunk_12
  · exact branch_target_chunk_13

theorem branch_target_checked : ∀ (c : Fin 196) (j : Fin 56),
    bitF ((targetRhs (branchTarget.getD c 0)).getD j 0) 0=
      q 2 (rowCoord j)*(bitF (branchD2.getD c 0) 0*(vec 8 (branchV2.getD c 0) ⬝ᵥ rowVector j))+
      q 5 (rowCoord j)*(bitF (branchD5.getD c 0) 0*(vec 8 (branchV5.getD c 0) ⬝ᵥ rowVector j)) := by
  intro c
  have hh := branch_target_chunks ⟨c.val/14,by omega⟩ ⟨c.val%14,by omega⟩
  have he : (⟨14*(c.val/14)+c.val%14,by omega⟩ : Fin 196)=c := by apply Fin.ext;dsimp;omega
  rw [he] at hh
  exact hh

end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.branch_target_checked
