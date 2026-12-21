import sl3_F_2.flag_near5_tight_four_obstruction18.FrameCommon

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Both near-five restrictions are constant on the common five-slot block. -/
theorem frame_common_both (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (w : Fin 8 → F2) (hw : w∈radical tau (vec 8 1))
    (s t : Fin 18) (hs : s∈activeSlots D.a (vec 8 1)) (ht : t∈activeSlots D.a (vec 8 1)) :
    D.a s ⬝ᵥ w=D.a t ⬝ᵥ w ∧ D.c s ⬝ᵥ w=D.c t ⬝ᵥ w := by
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  obtain ⟨c,hc'⟩ := frame_common_third D hD ha hc w hw
  obtain ⟨a,ha'⟩ := frame_common_third E hE hc ha w hw
  have hx : 1∈flagsL := by decide +kernel
  have hsets := shared_five_block D hD 1 hx ha hc
  have hse : s∈activeSlots E.a (vec 8 1) := by
    change s∈activeSlots D.c (vec 8 1)
    rw [hsets.2.1,← hsets.1]
    exact hs
  have hte : t∈activeSlots E.a (vec 8 1) := by
    change t∈activeSlots D.c (vec 8 1)
    rw [hsets.2.1,← hsets.1]
    exact ht
  exact ⟨(ha' s hse).trans (ha' t hte).symm,(hc' s hs).trans (hc' t ht).symm⟩

/-- The middle full-factor frame sums to zero, independently of all lifts
of the other two factor families. -/
theorem frame_middle_sum_zero (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) :
    ∑ t∈activeSlots D.a (vec 8 1),D.b t=0 := by
  classical
  have hx : 1∈flagsL := by decide +kernel
  let I := activeSlots D.a (vec 8 1)
  let B : Matrix (Fin 8) I F2 := colMat (fun t : I => D.b t)
  let C : Matrix (Fin 8) I F2 := colMat (fun t : I => D.c t)
  have hs := shared_five_block D hD 1 hx ha hc
  have hCact (t : I) : D.c t ⬝ᵥ vec 8 1=1 := by
    have ht : (t : Fin 18)∈activeSlots D.c (vec 8 1) := by rw [hs.2.1,← hs.1];exact t.2
    exact (mem_filter.1 ht).2
  have hM : tau.contract1 (vec 8 1)=B*Cᵀ := by
    rw [show B*Cᵀ=∑ t : I,vecMulVec (D.b t) (D.c t) from colMat_mul_transpose _ _]
    rw [← hD,Decomp.contract1_eval_active,← Finset.sum_coe_sort]
    rfl
  have hC1 : Cᵀ *ᵥ vec 8 1=(fun _ => 1) := by
    funext t
    change D.c t ⬝ᵥ vec 8 1=1
    exact hCact t
  have hB1 : B *ᵥ (fun _ => 1)=0 := by
    have hh := mem_radical.1 (self_mem_radical tau_isSymm tau_alt (vec 8 1))
    rw [hM,← Matrix.mulVec_mulVec,hC1] at hh
    exact hh
  rw [← Finset.sum_coe_sort]
  funext i
  have hh := congrFun hB1 i
  simpa only [B,colMat,Matrix.of_apply,Matrix.mulVec,dotProduct,mul_one,Finset.sum_apply,Pi.zero_apply] using hh

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.frame_common_both
#print axioms Sl3Rank.Sl3.FlagFour.frame_middle_sum_zero
