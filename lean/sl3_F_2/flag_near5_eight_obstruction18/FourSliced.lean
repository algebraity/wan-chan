import sl3_F_2.flag_near5_eight_obstruction18.FourAugmented
import sl3_F_2.flag_near5_eight_obstruction18.FourImpossible

namespace Sl3Rank.Sl3.FlagEight
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem four_slices (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (a b : Fin 7)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (a.val+1) ⬝ᵥ (quotientRows*ᵥ D.a t)=0)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (b.val+1) ⬝ᵥ (quotientRows*ᵥ D.c t)=0) :
    (augmentedFour D hD ha hc sliceRows a b).eval=tensor ∧
    (augmentedFour D hD ha hc quotientRows a b).eval=0 := by
  constructor
  · rw [augmentedFour_eval D hD ha hc sliceRows a b hA hC (ac_sum_I_zero D hD ha hc)]
    rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,slice_tensor_checked]
  · rw [augmentedFour_eval D hD ha hc quotientRows a b hA hC]
    · rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,radical_cube_checked]
    · intro i j k
      apply sum_eq_zero
      intro t ht
      rw [quotient_zero_on_I D hD ha hc t ht]
      simp

theorem remaining_rank_three_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 8≤D.wt2 (vec 8 1))
    (a b : Fin 7)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (a.val+1) ⬝ᵥ (quotientRows*ᵥ D.a t)=0)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (b.val+1) ⬝ᵥ (quotientRows*ᵥ D.c t)=0)
    (hR : Module.finrank F2 (Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc)))=3) : False := by
  have hs := four_slices D hD ha hc a b hA hC
  have hAlt := tensor_alt_contained (augmentedFour D hD ha hc sliceRows a b) hs.1
  exact four_extra_impossible (by omega) (FlagLine.aR D hD ha hc) (FlagLine.bR D hD ha hc)
    (FlagLine.cR D hD ha hc) (middleFour D quotientRows a b) a b hAlt hR hs.2

end Sl3Rank.Sl3.FlagEight
#print axioms Sl3Rank.Sl3.FlagEight.remaining_rank_three_impossible
