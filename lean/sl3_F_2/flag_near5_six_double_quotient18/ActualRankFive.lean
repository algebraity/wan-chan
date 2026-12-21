import sl3_F_2.flag_near5_six_double_quotient18.ActualAugmented
import sl3_F_2.flag_near5_six_double_quotient18.P5Factors

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 3400000
set_option maxRecDepth 100000

theorem augmented_slices (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5)
    (α γ : V3)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.c t=0 ∨ quotientRows*ᵥ D.c t=γ) :
    (augmentedPair D hD ha hb hc sliceRows α γ).eval=tensor ∧
    (augmentedPair D hD ha hb hc quotientRows α γ).eval=0 := by
  constructor
  · rw [augmentedPair_eval D hD ha hb hc sliceRows α γ hA hC (ac_sum_I_zero D hD ha hc)]
    rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,slice_tensor_checked]
  · rw [augmentedPair_eval D hD ha hb hc quotientRows α γ hA hC]
    · rw [Decomp.eval_map,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,radical_cube_checked]
    · intro i j k
      apply sum_eq_zero
      intro t ht
      rw [quotient_zero_on_I D hD ha hc t ht]
      simp

theorem augmented_rank_five (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5)
    (α γ : V3)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.c t=0 ∨ quotientRows*ᵥ D.c t=γ) :
    let A := extendFun (aR D hD ha hb hc) α
    let C := extendFun (cR D hD ha hb hc) γ
    altSpace≤productSpan A C ∧ Module.finrank F2 (productSpan A C)=5 := by
  let A := extendFun (aR D hD ha hb hc) α
  let C := extendFun (cR D hD ha hb hc) γ
  let B := extendFun (bR D hD ha hb hc) (middleK D quotientRows)
  have hs := augmented_slices D hD ha hb hc α γ hA hC
  have hAlt : altSpace≤productSpan A C := tensor_alt_contained (augmentedPair D hD ha hb hc sliceRows α γ) hs.1
  have hB : Module.finrank F2 (Submodule.span F2 (Set.range B))=3 := by
    have hlo : Submodule.span F2 (Set.range (bR D hD ha hb hc))≤Submodule.span F2 (Set.range B) := by
      apply Submodule.span_le.2
      rintro v ⟨t,rfl⟩
      exact Submodule.subset_span ⟨t.castSucc,by simp only [B,extendFun,Fin.lastCases_castSucc]⟩
    have hd := Submodule.finrank_mono hlo
    rw [bR_span_three D hD ha hb hc α hA] at hd
    have hup := Submodule.finrank_mono (show Submodule.span F2 (Set.range B)≤⊤ from le_top)
    simp only [finrank_top,Module.finrank_pi,Fintype.card_fin] at hup
    omega
  have hz (i : Fin 9) (j : Fin 3) : ∑ t : Fin 8,productVector (A t) (C t) i*B t j=0 := by
    have hh := congrArg (fun T => T j (Fin.ofNat 3 (i.val/3)) (Fin.ofNat 3 (i.val%3))) hs.2
    change (∑ t : Fin 8,B t j*A t (Fin.ofNat 3 (i.val/3))*C t (Fin.ofNat 3 (i.val%3)))=0 at hh
    calc
      _ = ∑ t : Fin 8,B t j*A t (Fin.ofNat 3 (i.val/3))*C t (Fin.ofNat 3 (i.val%3)) := by
        apply sum_congr rfl
        intro t _
        change (A t (Fin.ofNat 3 (i.val/3))*C t (Fin.ofNat 3 (i.val%3)))*B t j=_
        ring
      _ = 0 := hh
  have hup := GroupProjection.slot_pair_rank_bound (fun t => productVector (A t) (C t)) B hB hz
  have hlo := productSpan_dim_ge_five A C hAlt
  refine ⟨hAlt,?_⟩
  change Module.finrank F2 (productSpan A C)=5
  change Module.finrank F2 (productSpan A C)+3≤8 at hup
  omega

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.augmented_rank_five
