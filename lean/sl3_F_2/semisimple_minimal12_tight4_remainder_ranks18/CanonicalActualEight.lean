import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.OriginalEight
import sl3_F_2.semisimple_minimal12_exclusion18.Extraction

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def quotientRows : Matrix (Fin 3) (Fin 8) F2 :=
  fun i=>vec 8 (![1,4,128] i)

def reversedThirdRows : Matrix (Fin 3) (Fin 8) F2 :=
  fun i=>vec 8 (![128,4,1] i)

theorem quotient_rows_in_radical :
    ∀ i,quotientRows i∈radical tau (vec 8 64) := by
  intro i
  rw [mem_radical]
  fin_cases i <;> decide +kernel

theorem actual_quotient_volume :
    (tau.map quotientRows quotientRows reversedThirdRows).swap23.swap12=
      AltThree.tensor := by
  decide +kernel

noncomputable def tightActive {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) : Finset (Fin r) := by
  classical
  exact univ.filter fun t=>D.b t ⬝ᵥ vec 8 64=1

noncomputable def tightRemainder {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) : Finset (Fin r) := by
  classical
  exact Sem12Actual.selected D 64\tightActive D

theorem tight_active_subset_selected {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) :
    tightActive D⊆Sem12Actual.selected D 64 := by
  classical
  intro t ht
  apply Finset.mem_filter.2
  refine ⟨Finset.mem_univ _,?_⟩
  intro hn
  have hx:=self_mem_radical tau_isSymm tau_alt (vec 8 64)
  have h1: D.b t ⬝ᵥ vec 8 64=1 := (Finset.mem_filter.1 ht).2
  have h0:=hn (vec 8 64) hx
  exact zero_ne_one (h0.symm.trans h1)

theorem tight_remainder_card_eight {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (hw : D.wt2 (vec 8 64)=4) :
    (tightRemainder D).card=8 := by
  classical
  have hj : (Sem12Actual.selected D 64).card=12 := hl
  have hk : (tightActive D).card=4 := hw
  rw [tightRemainder,Finset.card_sdiff_of_subset (tight_active_subset_selected D),hj,hk]

theorem tight_active_first_projection_zero {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4) :
    ∀ t∈tightActive D,quotientRows*ᵥD.a t=0 := by
  classical
  let E:=D.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hwt : E.wt1 (vec 8 64)≤(E.eval.contract1 (vec 8 64)).rank := by
    rw [hE]
    have h4:=rank_contract_ge_four (vec 8 64) (vec_ne_zero (by decide) (by decide))
    have he : E.wt1 (vec 8 64)=4 := hw
    omega
  intro t ht
  have h1 : E.a t ⬝ᵥ vec 8 64=1 := (Finset.mem_filter.1 ht).2
  ext i
  have hz : E.eval.contract1 (vec 8 64)*ᵥquotientRows i=0 := by
    rw [hE]
    exact mem_radical.1 (quotient_rows_in_radical i)
  have hv:=E.tight_slice (vec 8 64)
    (by rw [hE];exact tau_isSymm.contract1_symm _) hwt t h1 (quotientRows i) hz
  change quotientRows i ⬝ᵥD.a t=0
  rw [dotProduct_comm]
  exact hv.1

theorem outside_remainder_projection_zero {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4) :
    ∀ t,t∉tightRemainder D →
      quotientRows*ᵥD.a t=0 ∨ quotientRows*ᵥD.b t=0 := by
  classical
  intro t ht
  by_cases hj : t∈Sem12Actual.selected D 64
  · have hk : t∈tightActive D := by
      by_contra hn
      exact ht (Finset.mem_sdiff.2 ⟨hj,hn⟩)
    exact Or.inl (tight_active_first_projection_zero D hD hw t hk)
  · right
    have hn : ∀ w∈radical tau (vec 8 64),D.b t ⬝ᵥ w=0 := by
      simpa only [Sem12Actual.selected,Finset.mem_filter,Finset.mem_univ,true_and,not_not] using hj
    ext i
    change quotientRows i ⬝ᵥD.b t=0
    rw [dotProduct_comm]
    exact hn _ (quotient_rows_in_radical i)

/-- The eight unchanged original third factors in the canonical tight-four
remainder have full eight-coordinate column rank at most six. -/
theorem actual_canonical_tight4_original_third_rank_le_six {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (hw : D.wt2 (vec 8 64)=4) :
    ∃ e : Fin 8 ≃ tightRemainder D,
      Matrix.rank (fun k t=>D.c (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 := by
  classical
  have hc:=tight_remainder_card_eight D hl hw
  let e : Fin 8 ≃ tightRemainder D :=
    (Equiv.cast (congrArg Fin hc.symm)).trans (tightRemainder D).equivFin.symm
  refine ⟨e,?_⟩
  apply AltThree.Sem12TightFour.original_eight_full_third_rank_le_six
    D (tightRemainder D) e quotientRows reversedThirdRows
    (outside_remainder_projection_zero D hD hw)
  · rw [hD]
    exact actual_quotient_volume
  · intro u w
    rw [hD]
    exact tau_alt u w

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.quotient_rows_in_radical
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_quotient_volume
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.tight_active_subset_selected
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.tight_remainder_card_eight
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.tight_active_first_projection_zero
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.outside_remainder_projection_zero
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_canonical_tight4_original_third_rank_le_six
