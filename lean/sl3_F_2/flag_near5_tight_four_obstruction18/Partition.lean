import sl3_F_2.flag_near5_tight_four_obstruction18.Common

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem quotientRows_mem (i : Fin 3) : quotientRows i∈radical tau (vec 8 1) := by
  rw [canonical_radical]
  fin_cases i <;> apply vec_mem_spanL <;> simp [radicalCodes]

theorem quotient_zero_of_vanish (v : V8) (hv : ∀ w∈radical tau (vec 8 1),v ⬝ᵥ w=0) :
    quotientRows *ᵥ v=0 := by
  funext i
  change quotientRows i ⬝ᵥ v=0
  rw [dotProduct_comm]
  exact hv _ (quotientRows_mem i)

noncomputable def remainingEquiv (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    Fin 9 ≃ remainingSlots D (vec 8 1) :=
  (Fintype.equivFinOfCardEq (show Fintype.card (remainingSlots D (vec 8 1))=9 from
    by rw [Fintype.card_coe];exact remaining_card D hD 1 (by decide +kernel) ha hb hc)).symm

theorem sum_remaining {α : Type*} [AddCommMonoid α]
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5)
    (F : Fin 18 → α) :
    (∑ t : Fin 9,F (remainingEquiv D hD ha hb hc t))=∑ t∈remainingSlots D (vec 8 1),F t := by
  calc
    _ = ∑ t : remainingSlots D (vec 8 1),F t.val :=
      Equiv.sum_comp (remainingEquiv D hD ha hb hc) (fun t => F t.val)
    _ = _ := by rw [Finset.sum_coe_sort]

/-- Removing the two disjoint active blocks preserves every coefficient
whose sum vanishes on each block. -/
theorem sum_all_eq_remaining {α : Type*} [AddCommMonoid α]
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (F : Fin 18 → α)
    (hI : ∑ t∈activeSlots D.a (vec 8 1),F t=0)
    (hK : ∑ t∈activeSlots D.b (vec 8 1),F t=0) :
    (∑ t : Fin 18,F t)=∑ t∈remainingSlots D (vec 8 1),F t := by
  classical
  let I := activeSlots D.a (vec 8 1)
  let K := activeSlots D.b (vec 8 1)
  have hIK : Disjoint I K := active_blocks_disjoint D hD 1 (by decide +kernel) ha hc
  have hIK0 : ∑ t∈I∪K,F t=0 := by rw [sum_union hIK,hI,hK,add_zero]
  have hh := sum_sdiff (f := F) (subset_univ (I∪K))
  rw [hIK0,add_zero] at hh
  exact hh.symm

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.sum_remaining
#print axioms Sl3Rank.Sl3.FlagFour.sum_all_eq_remaining
