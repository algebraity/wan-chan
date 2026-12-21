import sl3_F_2.flag_near5_six_double_quotient18.ActualLines
import sl3_F_2.flag_near5_tight_four_obstruction18.ProjectionTerms

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

theorem sum_remaining {M : Type*} [AddCommMonoid M]
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) (F : Fin 18 → M) :
    (∑ t : Fin 7,F (remainingEquiv D hD ha hb hc t))=∑ t∈remainingSlots D (vec 8 1),F t := by
  calc
    _ = ∑ t : remainingSlots D (vec 8 1),F t.val :=
      Equiv.sum_comp (remainingEquiv D hD ha hb hc) (fun t => F t.val)
    _ = _ := by rw [Finset.sum_coe_sort]

theorem sum_all_eq_remaining_K {M : Type*} [AddCommMonoid M]
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) (F : Fin 18 → M)
    (hI : ∑ t∈activeSlots D.a (vec 8 1),F t=0) :
    (∑ t : Fin 18,F t)=(∑ t : Fin 7,F (remainingEquiv D hD ha hb hc t))+
      ∑ t∈activeSlots D.b (vec 8 1),F t := by
  classical
  have hh := sum_sdiff (f := F) (subset_univ (activeSlots D.a (vec 8 1)∪activeSlots D.b (vec 8 1)))
  rw [sum_union (active_blocks_disjoint D hD 1 (by decide +kernel) ha hc),hI,zero_add] at hh
  rw [sum_remaining D hD ha hb hc F]
  exact hh.symm

noncomputable def aR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) : Fin 7 → AltThree.V3 :=
  fun t => quotientRows*ᵥ D.a (remainingEquiv D hD ha hb hc t)
noncomputable def bR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) : Fin 7 → AltThree.V3 :=
  fun t => quotientRows*ᵥ D.b (remainingEquiv D hD ha hb hc t)
noncomputable def cR (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) : Fin 7 → AltThree.V3 :=
  fun t => quotientRows*ᵥ D.c (remainingEquiv D hD ha hb hc t)

theorem bR_nonzero (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) :
    ∀ t,bR D hD ha hb hc t≠0 := by
  intro t
  exact (remaining_B_nonzero D hD ha hc (remainingEquiv D hD ha hb hc t)
    (remainingEquiv D hD ha hb hc t).2).2.2.2

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.sum_all_eq_remaining_K
#print axioms Sl3Rank.Sl3.FlagSix.bR_nonzero
