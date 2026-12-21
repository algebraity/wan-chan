import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PackedPencilFieldRanks
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.OriginalPencilRank

namespace Sl3Rank.PackedPencilControls
open Matrix Bits
set_option maxHeartbeats 2000000

def packedFieldPencil (code : ℕ) : Fin 3 → Matrix (Fin 4) (Fin 4) F2 :=
  fun u i j=>bitF (residualCode code u) (4*i.val+j.val)

theorem packed_axis_zero_row_entry (code : ℕ) (u : Fin 3) (i j : Fin 4) :
    bitF (stackRow code 0 (4*u.val+i.val)) j.val=packedFieldPencil code u i j := by
  have hu : ((4*u.val+i.val)/4)%3=u.val := by omega
  have hi : (4*u.val+i.val)%4=i.val := by omega
  simp only [stackRow,if_pos rfl,hu,hi]
  change bitF (((residualCode code u) >>> (4*i.val))%16) j.val=
    bitF (residualCode code u) (4*i.val+j.val)
  unfold bitF
  change (if (((residualCode code u) >>> (4*i.val))%2^4).testBit j.val then 1 else 0)=_
  rw [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
  simp only [j.isLt,decide_true,Bool.true_and]

theorem packed_axis_one_row_entry (code : ℕ) (u : Fin 3) (i j : Fin 4) :
    bitF (stackRow code 1 (4*u.val+i.val)) j.val=packedFieldPencil code u j i := by
  have hu : ((4*u.val+i.val)/4)%3=u.val := by omega
  have hi : (4*u.val+i.val)%4=i.val := by omega
  simp only [stackRow,Nat.one_ne_zero,if_false,hu,hi]
  change bitF (packBits 4 (fun k=>(residualCode code u).testBit (4*k+i.val))) j.val=
    bitF (residualCode code u) (4*j.val+i.val)
  unfold bitF
  rw [Bits.testBit_packBits]
  simp only [j.isLt,decide_true,Bool.true_and]

theorem encoded_stack_ranks_are_exact_pencil_stack_ranks (code : ℕ) :
    (encodedStack code 0).rank=(OriginalPencilRank.vertical (packedFieldPencil code)).rank ∧
    (encodedStack code 1).rank=(OriginalPencilRank.horizontal (packedFieldPencil code)).rank := by
  let e : Fin 3 × Fin 4 ≃ Fin 12:=finProdFinEquiv
  have hflat (p : Fin 3 × Fin 4) : (e p).val=4*p.1.val+p.2.val := by
    change p.2.val+4*p.1.val=4*p.1.val+p.2.val
    omega
  have h0 : (encodedStack code 0).submatrix e (Equiv.refl (Fin 4))=
      OriginalPencilRank.vertical (packedFieldPencil code) := by
    ext p j
    change bitF (stackRow code 0 (e p).val) j.val=packedFieldPencil code p.1 p.2 j
    rw [hflat]
    exact packed_axis_zero_row_entry code p.1 p.2 j
  have h1 : (encodedStack code 1).submatrix e (Equiv.refl (Fin 4))=
      (OriginalPencilRank.horizontal (packedFieldPencil code))ᵀ := by
    ext p j
    change bitF (stackRow code 1 (e p).val) j.val=packedFieldPencil code p.1 j p.2
    rw [hflat]
    exact packed_axis_one_row_entry code p.1 p.2 j
  constructor
  · have h:=Matrix.rank_submatrix (encodedStack code 0) e (Equiv.refl (Fin 4))
    rw [h0] at h
    exact h.symm
  · have h:=Matrix.rank_submatrix (encodedStack code 1) e (Equiv.refl (Fin 4))
    rw [h1,Matrix.rank_transpose] at h
    exact h.symm

theorem checked_packed_pencil_stacks_le_three_force_literal39 (code tag : ℕ)
    (h : PencilControl code tag)
    (hv : (OriginalPencilRank.vertical (packedFieldPencil code)).rank≤3)
    (hh : (OriginalPencilRank.horizontal (packedFieldPencil code)).rank≤3) :
    ∃ i : Fin 39, code=lowPencilCodes i ∧
      (OriginalPencilRank.vertical (packedFieldPencil code)).rank=3 ∧
      (OriginalPencilRank.horizontal (packedFieldPencil code)).rank=3 := by
  have he:=encoded_stack_ranks_are_exact_pencil_stack_ranks code
  obtain ⟨i,hi,h0,h1⟩:=checked_pencil_with_both_stacks_le_three_is_literal code tag h
    (he.1.trans_le hv) (he.2.trans_le hh)
  exact ⟨i,hi,he.1.symm.trans h0,he.2.symm.trans h1⟩

end Sl3Rank.PackedPencilControls
#print axioms Sl3Rank.PackedPencilControls.packed_axis_zero_row_entry
#print axioms Sl3Rank.PackedPencilControls.packed_axis_one_row_entry
#print axioms Sl3Rank.PackedPencilControls.encoded_stack_ranks_are_exact_pencil_stack_ranks
#print axioms Sl3Rank.PackedPencilControls.checked_packed_pencil_stacks_le_three_force_literal39
