import sl3_F_2.flag_near5_line_block18.PlaneAugmented

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000

theorem augmented_slices (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5)
    (α : V3) (r : Fin 7)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (r.val+1) ⬝ᵥ (quotientRows*ᵥ D.c t)=0) :
    (augmentedPair D hD ha hc sliceRows α r).eval=tensor ∧
    (augmentedPair D hD ha hc quotientRows α r).eval=0 := by
  constructor
  · rw [augmentedPair_eval D hD ha hc sliceRows α r hA hC (ac_sum_I_zero D hD ha hc)]
    rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,slice_tensor_checked]
  · rw [augmentedPair_eval D hD ha hc quotientRows α r hA hC]
    · rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,radical_cube_checked]
    · intro i j k
      apply sum_eq_zero
      intro t ht
      rw [quotient_zero_on_I D hD ha hc t ht]
      simp

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.augmented_slices
