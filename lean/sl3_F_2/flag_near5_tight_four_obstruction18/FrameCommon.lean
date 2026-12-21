import sl3_F_2.flag_near5_tight_four_obstruction18.Frame

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def radicalRows : Matrix (Fin 4) (Fin 8) F2 := ofRows 8 ![1,2,32,64]

theorem radicalRows_rank : radicalRows.rank=4 := by
  rw [radicalRows,rank_ofRows]
  decide +kernel

theorem radicalRows_mem (i : Fin 4) : radicalRows i∈radical tau (vec 8 1) := by
  rw [canonical_radical]
  apply vec_mem_spanL
  fin_cases i <;> simp [radicalRows,ofRows,radicalCodes]

/-- The five active terms form a rank-four B frame, and every C restriction
to W is constant across this whole frame. -/
theorem frame_common_third (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) :
    ∀ w∈radical tau (vec 8 1),∃ c : F2,∀ t∈activeSlots D.a (vec 8 1),D.c t ⬝ᵥ w=c := by
  classical
  have hx : 1∈flagsL := by decide +kernel
  let I := activeSlots D.a (vec 8 1)
  let B : Matrix (Fin 8) I F2 := colMat (fun t : I => D.b t)
  let C : Matrix (Fin 8) I F2 := colMat (fun t : I => D.c t)
  have hI : Fintype.card I=5 := by rw [Fintype.card_coe];exact ha
  letI : Nonempty I := Fintype.card_pos_iff.1 (by rw [hI];omega)
  have hs := shared_five_block D hD 1 hx ha hc
  have hz (t : I) : ∀ w∈radical tau (vec 8 1),D.b t ⬝ᵥ w=0 := by
    have ht : (t : Fin 18)∈zeroSlots D.b (radical tau (vec 8 1)) := by rw [← hs.1];exact t.2
    exact (mem_filter.1 ht).2
  have hCact (t : I) : D.c t ⬝ᵥ vec 8 1=1 := by
    have ht : (t : Fin 18)∈activeSlots D.c (vec 8 1) := by rw [hs.2.1,← hs.1];exact t.2
    exact (mem_filter.1 ht).2
  have hM : tau.contract1 (vec 8 1)=B*Cᵀ := by
    rw [show B*Cᵀ=∑ t : I,vecMulVec (D.b t) (D.c t) from colMat_mul_transpose _ _]
    rw [← hD,Decomp.contract1_eval_active,← Finset.sum_coe_sort]
    rfl
  have hRB : radicalRows*B=0 := by
    ext i t
    change radicalRows i ⬝ᵥ D.b t=0
    rw [dotProduct_comm]
    exact hz t _ (radicalRows_mem i)
  have hBlo : 4≤B.rank := (FlagFive.rank_floor 1 hx).trans (hM ▸ Matrix.rank_mul_le_left B Cᵀ)
  have hBhi := Matrix.rank_add_rank_le_card_of_mul_eq_zero hRB
  rw [radicalRows_rank,Fintype.card_fin] at hBhi
  have hBrank : B.rank=4 := by omega
  have hC1 : Cᵀ *ᵥ vec 8 1=(fun _ => 1) := by
    funext t
    change D.c t ⬝ᵥ vec 8 1=1
    exact hCact t
  have hB1 : B *ᵥ (fun _ => 1)=0 := by
    have hh := mem_radical.1 (self_mem_radical tau_isSymm tau_alt (vec 8 1))
    rw [hM,← Matrix.mulVec_mulVec,hC1] at hh
    exact hh
  intro w hw
  have hBw : B *ᵥ (Cᵀ *ᵥ w)=0 := by
    rw [Matrix.mulVec_mulVec,← hM]
    exact mem_radical.1 hw
  obtain ⟨c,hc⟩ := uniform_kernel B hI hBrank hB1 (Cᵀ *ᵥ w) hBw
  exact ⟨c,fun t ht => hc ⟨t,ht⟩⟩

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.frame_common_third
