import sl3_F_2.flag_near5_eight_obstruction18.PairCounts

namespace Sl3Rank.Sl3.FlagNine
open Matrix Finset Bits PC FlagFour FlagEight AltThree AltThree.PlaneGeometry Finite.Leaves
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem paired_floor_sum_nine : ∀ q : Fin 7,rankFloor (q.val+1) false+rankFloor (q.val+1) true≤9 →
    q.val+1=1 ∨ q.val+1=2 := by decide +kernel

theorem middle_pair_sum (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (a : Fin 7)
    (hR : Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=planeSpace a) :
    D.wt2 (pairedVector (a.val+1) false)+D.wt2 (pairedVector (a.val+1) true)=D.wt2 (vec 8 1) := by
  classical
  have hw (bit : Bool) : D.wt2 (pairedVector (a.val+1) bit)=
      ∑ t : Fin 18,indicator (D.b t ⬝ᵥ pairedVector (a.val+1) bit) := by
    simp only [Decomp.wt2,card_eq_sum_ones,sum_filter,indicator]
  rw [hw,hw,← Finset.sum_add_distrib]
  have he (t : Fin 18) : indicator (D.b t ⬝ᵥ pairedVector (a.val+1) false)+
      indicator (D.b t ⬝ᵥ pairedVector (a.val+1) true)=(if t∈activeSlots D.b (vec 8 1) then 1 else 0) := by
    by_cases ht : t∈activeSlots D.b (vec 8 1)
    · have hx := (mem_filter.1 ht).2
      have hy0 : D.b t ⬝ᵥ pairedVector (a.val+1) false=(quotientRows*ᵥ D.b t) ⬝ᵥ vec 3 (a.val+1) := by simp [paired_dot]
      have hy1 : D.b t ⬝ᵥ pairedVector (a.val+1) true=(quotientRows*ᵥ D.b t) ⬝ᵥ vec 3 (a.val+1)+1 := by simp [paired_dot,hx]
      rw [if_pos ht,hy0,hy1]
      exact complement_count _
    · rw [if_neg ht,middle_zero_off_active D hD ha hc a hR t ht false,
        middle_zero_off_active D hD ha hc a hR t ht true]
      decide +kernel
  simp_rw [he]
  have hcard : (∑ t : Fin 18,if t∈activeSlots D.b (vec 8 1) then 1 else 0)=
      (activeSlots D.b (vec 8 1)).card := by simp
  rw [hcard]
  rfl

theorem middle_pair_bounds (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=9) (hc : D.wt3 (vec 8 1)=5) (a : Fin 7)
    (hR : Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=planeSpace a) :
    ∀ bit : Bool,pairedCode (a.val+1) bit∈flagsL ∧ D.wt2 (pairedVector (a.val+1) bit)≤5 := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hf0 := paired_floor D.swap12 h12 (a.val+1) (by omega) (by omega) false
  have hf1 := paired_floor D.swap12 h12 (a.val+1) (by omega) (by omega) true
  change rankFloor (a.val+1) false≤D.wt2 (pairedVector (a.val+1) false) at hf0
  change rankFloor (a.val+1) true≤D.wt2 (pairedVector (a.val+1) true) at hf1
  have hsum := middle_pair_sum D hD ha hc a hR
  rw [hb] at hsum
  have hp := paired_floor_sum_nine a (by omega)
  have hlow0 := paired_floor_low a false
  have hlow1 := paired_floor_low a true
  intro bit
  refine ⟨paired_flags a hp bit,?_⟩
  cases bit <;> omega

end Sl3Rank.Sl3.FlagNine
#print axioms Sl3Rank.Sl3.FlagNine.middle_pair_bounds
