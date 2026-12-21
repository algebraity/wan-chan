import sl3_F_2.flag_near5_nine_obstruction18.SixAugmented
import sl3_F_2.flag_near5_nine_obstruction18.SixImpossible

namespace Sl3Rank.Sl3.FlagNine
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem six_slices (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (a : Fin 7)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (a.val+1) ⬝ᵥ (quotientRows*ᵥ D.a t)=0)
 :
    (augmentedSix D hD ha hc sliceRows a).eval=tensor ∧
    (augmentedSix D hD ha hc quotientRows a).eval=0 := by
  constructor
  · rw [augmentedSix_eval D hD ha hc sliceRows a hA (ac_sum_I_zero D hD ha hc)]
    rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,slice_tensor_checked]
  · rw [augmentedSix_eval D hD ha hc quotientRows a hA]
    · rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,radical_cube_checked]
    · intro i j k
      apply sum_eq_zero
      intro t ht
      rw [quotient_zero_on_I D hD ha hc t ht]
      simp

theorem remaining_rank_three_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 9≤D.wt2 (vec 8 1))
    (a : Fin 7)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (a.val+1) ⬝ᵥ (quotientRows*ᵥ D.a t)=0)

    (hR : Module.finrank F2 (Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc)))=3) : False := by
  have hs := six_slices D hD ha hc a hA
  have hAlt := tensor_alt_contained (augmentedSix D hD ha hc sliceRows a) hs.1
  exact six_extra_impossible (by omega) (FlagLine.aR D hD ha hc) (FlagLine.bR D hD ha hc)
    (FlagLine.cR D hD ha hc) (middleSix D quotientRows a) a hAlt hR hs.2

end Sl3Rank.Sl3.FlagNine
#print axioms Sl3Rank.Sl3.FlagNine.remaining_rank_three_impossible
