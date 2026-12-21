import sl3_F_2.flag_near5_commuting_strict_live16_18.Dependence

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- The five active terms form a rank-four B frame, and every C restriction
to W is constant across this whole frame. -/
theorem frame_common_third (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (R : Matrix (Fin 4) (Fin 8) F2) (hRrank : R.rank=4)
    (hRmem : ∀ i,R i∈radical tau (vec 8 x)) :
    ∀ w∈radical tau (vec 8 x),∃ c : F2,∀ t∈activeSlots D.a (vec 8 x),D.c t ⬝ᵥ w=c := by
  classical
  let I := activeSlots D.a (vec 8 x)
  let B : Matrix (Fin 8) I F2 := colMat (fun t : I => D.b t)
  let C : Matrix (Fin 8) I F2 := colMat (fun t : I => D.c t)
  have hI : Fintype.card I=5 := by rw [Fintype.card_coe];exact ha
  letI : Nonempty I := Fintype.card_pos_iff.1 (by rw [hI];omega)
  have hs := shared_five_block D hD x hx ha hc
  have hz (t : I) : ∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0 := by
    have ht : (t : Fin 18)∈zeroSlots D.b (radical tau (vec 8 x)) := by rw [← hs.1];exact t.2
    exact (mem_filter.1 ht).2
  have hCact (t : I) : D.c t ⬝ᵥ vec 8 x=1 := by
    have ht : (t : Fin 18)∈activeSlots D.c (vec 8 x) := by rw [hs.2.1,← hs.1];exact t.2
    exact (mem_filter.1 ht).2
  have hM : tau.contract1 (vec 8 x)=B*Cᵀ := by
    rw [show B*Cᵀ=∑ t : I,vecMulVec (D.b t) (D.c t) from colMat_mul_transpose _ _]
    rw [← hD,Decomp.contract1_eval_active,← Finset.sum_coe_sort]
    rfl
  have hRB : R*B=0 := by
    ext i t
    change R i ⬝ᵥ D.b t=0
    rw [dotProduct_comm]
    exact hz t _ (hRmem i)
  have hBlo : 4≤B.rank := (FlagFive.rank_floor x hx).trans (hM ▸ Matrix.rank_mul_le_left B Cᵀ)
  have hBhi := Matrix.rank_add_rank_le_card_of_mul_eq_zero hRB
  rw [hRrank,Fintype.card_fin] at hBhi
  have hBrank : B.rank=4 := by omega
  have hC1 : Cᵀ *ᵥ vec 8 x=(fun _ => 1) := by
    funext t
    change D.c t ⬝ᵥ vec 8 x=1
    exact hCact t
  have hB1 : B *ᵥ (fun _ => 1)=0 := by
    have hh := mem_radical.1 (self_mem_radical tau_isSymm tau_alt (vec 8 x))
    rw [hM,← Matrix.mulVec_mulVec,hC1] at hh
    exact hh
  intro w hw
  have hBw : B *ᵥ (Cᵀ *ᵥ w)=0 := by
    rw [Matrix.mulVec_mulVec,← hM]
    exact mem_radical.1 hw
  obtain ⟨c,hc⟩ := uniform_kernel B hI hBrank hB1 (Cᵀ *ᵥ w) hBw
  exact ⟨c,fun t ht => hc ⟨t,ht⟩⟩

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.frame_common_third
