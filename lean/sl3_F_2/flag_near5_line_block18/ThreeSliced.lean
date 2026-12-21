import sl3_F_2.flag_near5_line_block18.ThreeAugmented

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000

theorem three_slices (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (α : V3)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α) :
    (augmentedThree D hD ha hc sliceRows α).eval=tensor ∧
    (augmentedThree D hD ha hc quotientRows α).eval=0 := by
  constructor
  · rw [augmentedThree_eval D hD ha hc sliceRows α hA (ac_sum_I_zero D hD ha hc)]
    rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,slice_tensor_checked]
  · rw [augmentedThree_eval D hD ha hc quotientRows α hA]
    · rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,radical_cube_checked]
    · intro i j k
      apply sum_eq_zero
      intro t ht
      rw [quotient_zero_on_I D hD ha hc t ht]
      simp

theorem high_line_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 8≤D.wt2 (vec 8 1))
    (α : V3) (hα : α≠0)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α) : False := by
  have hs := three_slices D hD ha hc α hA
  have hAlt := tensor_alt_contained (augmentedThree D hD ha hc sliceRows α) hs.1
  exact AltThree.FlagLine.three_extra_impossible (by omega)
    (aR D hD ha hc) (bR D hD ha hc) (cR D hD ha hc) (middleThree D quotientRows)
    α hα hAlt (bR_span_three D hD ha hc α hA) hs.2

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.high_line_impossible
