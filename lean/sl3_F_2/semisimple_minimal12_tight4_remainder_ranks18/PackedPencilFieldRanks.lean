import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PackedPencilControlCore
import Sl3Rank.Bits

namespace Sl3Rank.PackedPencilControls
open Matrix Bits
set_option maxHeartbeats 2000000

def encodedStack (code axis : ℕ) : Matrix (Fin 12) (Fin 4) F2 :=
  Bits.ofRows 4 (fun i=>stackRow code axis i.val)

theorem checked_positive_pencil_stack_rank_ge_four (code tag : ℕ)
    (h : PencilControl code tag) (ht : tag≠0) :
    4≤(encodedStack code (witnessAxis tag)).rank := by
  unfold PencilControl at h
  rw [if_neg ht] at h
  obtain ⟨_haxis,hbounds,hrank⟩:=h
  let ids : Fin 4 → Fin 12:=fun i=>⟨witnessRow tag i,hbounds i⟩
  have he : (encodedStack code (witnessAxis tag)).submatrix ids id=
      Bits.ofRows 4 (fun i : Fin 4=>stackRow code (witnessAxis tag) (witnessRow tag i)) := rfl
  have hminor : ((encodedStack code (witnessAxis tag)).submatrix ids id).rank=4 := by
    rw [he,Bits.rank_ofRows]
    exact hrank
  have hmono:=Matrix.rank_submatrix_le (encodedStack code (witnessAxis tag)) ids id
  omega

theorem checked_zero_pencil_literal_and_exact_ranks (code : ℕ)
    (h : PencilControl code 0) :
    ∃ i : Fin 39, code=lowPencilCodes i ∧
      (encodedStack code 0).rank=3 ∧ (encodedStack code 1).rank=3 := by
  unfold PencilControl at h
  rw [if_pos rfl] at h
  obtain ⟨⟨i,hi⟩,h0,h1⟩:=h
  refine ⟨i,hi,?_,?_⟩
  · rw [encodedStack,Bits.rank_ofRows]
    exact h0
  · rw [encodedStack,Bits.rank_ofRows]
    exact h1

theorem checked_pencil_with_both_stacks_le_three_is_literal (code tag : ℕ)
    (h : PencilControl code tag)
    (h0 : (encodedStack code 0).rank≤3) (h1 : (encodedStack code 1).rank≤3) :
    ∃ i : Fin 39, code=lowPencilCodes i ∧
      (encodedStack code 0).rank=3 ∧ (encodedStack code 1).rank=3 := by
  by_cases ht : tag=0
  · subst tag
    exact checked_zero_pencil_literal_and_exact_ranks code h
  · have hlow:=checked_positive_pencil_stack_rank_ge_four code tag h ht
    have haxis : witnessAxis tag<2 := by
      unfold PencilControl at h
      rw [if_neg ht] at h
      exact h.1
    have hcases : witnessAxis tag=0 ∨ witnessAxis tag=1 := by omega
    rcases hcases with ha|ha
    · rw [ha] at hlow
      omega
    · rw [ha] at hlow
      omega

end Sl3Rank.PackedPencilControls
#print axioms Sl3Rank.PackedPencilControls.checked_positive_pencil_stack_rank_ge_four
#print axioms Sl3Rank.PackedPencilControls.checked_zero_pencil_literal_and_exact_ranks
#print axioms Sl3Rank.PackedPencilControls.checked_pencil_with_both_stacks_le_three_is_literal
