import sl3_F_2.flag_minimal_live13_middle_ten18.Frame

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem frame_common_first (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (R : Matrix (Fin 4) (Fin 8) F2) (hRrank : R.rank=4)
    (hRmem : ∀ i,R i∈radical tau (vec 8 x)) :
    ∀ w∈radical tau (vec 8 x),∃ a : F2,∀ t∈activeSlots D.a (vec 8 x),D.a t ⬝ᵥ w=a := by
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  intro w hw
  obtain ⟨a,ha'⟩ := frame_common_third E hE x hx hc ha R hRrank hRmem w hw
  have hs := shared_five_block D hD x hx ha hc
  refine ⟨a,?_⟩
  intro t ht
  apply ha' t
  change t∈activeSlots D.c (vec 8 x)
  rw [hs.2.1,← hs.1]
  exact ht

/-- The middle full-factor frame sums to zero, independently of all lifts
of the other two factor families. -/
theorem frame_middle_sum_zero (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    ∑ t∈activeSlots D.a (vec 8 x),D.b t=0 := by
  classical
  let I := activeSlots D.a (vec 8 x)
  let B : Matrix (Fin 8) I F2 := colMat (fun t : I => D.b t)
  let C : Matrix (Fin 8) I F2 := colMat (fun t : I => D.c t)
  have hs := shared_five_block D hD x hx ha hc
  have hCact (t : I) : D.c t ⬝ᵥ vec 8 x=1 := by
    have ht : (t : Fin 18)∈activeSlots D.c (vec 8 x) := by rw [hs.2.1,← hs.1];exact t.2
    exact (mem_filter.1 ht).2
  have hM : tau.contract1 (vec 8 x)=B*Cᵀ := by
    rw [show B*Cᵀ=∑ t : I,vecMulVec (D.b t) (D.c t) from colMat_mul_transpose _ _]
    rw [← hD,Decomp.contract1_eval_active,← Finset.sum_coe_sort]
    rfl
  have hC1 : Cᵀ *ᵥ vec 8 x=(fun _ => 1) := by
    funext t
    change D.c t ⬝ᵥ vec 8 x=1
    exact hCact t
  have hB1 : B *ᵥ (fun _ => 1)=0 := by
    have hh := mem_radical.1 (self_mem_radical tau_isSymm tau_alt (vec 8 x))
    rw [hM,← Matrix.mulVec_mulVec,hC1] at hh
    exact hh
  rw [← Finset.sum_coe_sort]
  funext i
  have hh := congrFun hB1 i
  simpa only [B,colMat,Matrix.of_apply,Matrix.mulVec,dotProduct,mul_one,Finset.sum_apply,Pi.zero_apply] using hh

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.frame_common_first
#print axioms Sl3Rank.Sl3.FlagTen.frame_middle_sum_zero
