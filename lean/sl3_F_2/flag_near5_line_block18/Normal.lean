import sl3_F_2.flag_near5_six_double_quotient18.ActualQuotients

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

theorem remaining_card (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) :
    (remainingSlots D (vec 8 1)).card=13-D.wt2 (vec 8 1) := by
  classical
  rw [remainingSlots,card_sdiff_of_subset (subset_univ _),
    card_union_of_disjoint (active_blocks_disjoint D hD 1 (by decide +kernel) ha hc)]
  change 18-(D.wt1 (vec 8 1)+D.wt2 (vec 8 1))=13-D.wt2 (vec 8 1)
  omega

noncomputable def remainingEquiv (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) :
    Fin (13-D.wt2 (vec 8 1)) ≃ remainingSlots D (vec 8 1) :=
  (Fintype.equivFinOfCardEq (show Fintype.card (remainingSlots D (vec 8 1))=13-D.wt2 (vec 8 1) from
    by rw [Fintype.card_coe];exact remaining_card D hD ha hc)).symm

theorem sum_remaining {M : Type*} [AddCommMonoid M]
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (F : Fin 18 → M) :
    (∑ t : Fin (13-D.wt2 (vec 8 1)),F (remainingEquiv D hD ha hc t))=
      ∑ t∈remainingSlots D (vec 8 1),F t := by
  calc
    _ = ∑ t : remainingSlots D (vec 8 1),F t.val :=
      Equiv.sum_comp (remainingEquiv D hD ha hc) (fun t => F t.val)
    _ = _ := by rw [Finset.sum_coe_sort]

theorem sum_all_eq_remaining_K {M : Type*} [AddCommMonoid M]
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (F : Fin 18 → M)
    (hI : ∑ t∈activeSlots D.a (vec 8 1),F t=0) :
    (∑ t : Fin 18,F t)=(∑ t : Fin (13-D.wt2 (vec 8 1)),F (remainingEquiv D hD ha hc t))+
      ∑ t∈activeSlots D.b (vec 8 1),F t := by
  classical
  have hh := sum_sdiff (f := F) (subset_univ (activeSlots D.a (vec 8 1)∪activeSlots D.b (vec 8 1)))
  rw [sum_union (active_blocks_disjoint D hD 1 (by decide +kernel) ha hc),hI,zero_add] at hh
  rw [sum_remaining D hD ha hc F]
  exact hh.symm

noncomputable def aR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) : Fin (13-D.wt2 (vec 8 1)) → V3 :=
  fun t => quotientRows*ᵥ D.a (remainingEquiv D hD ha hc t)
noncomputable def bR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) : Fin (13-D.wt2 (vec 8 1)) → V3 :=
  fun t => quotientRows*ᵥ D.b (remainingEquiv D hD ha hc t)
noncomputable def cR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) : Fin (13-D.wt2 (vec 8 1)) → V3 :=
  fun t => quotientRows*ᵥ D.c (remainingEquiv D hD ha hc t)

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.sum_all_eq_remaining_K
