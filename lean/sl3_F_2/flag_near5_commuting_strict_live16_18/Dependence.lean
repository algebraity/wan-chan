import sl3_F_2.flag_near5_tight_four_obstruction18.Common

namespace Sl3Rank.Sl3.FlagStrict
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000

/-- The opposite columns on a tight slice are linearly independent. -/
theorem tight_active_independent {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (y : Fin 8 → F2) (htight : D.wt1 y≤(D.eval.contract1 y).rank) :
    LinearIndependent F2 (fun t : activeSlots D.a y => D.b t) := by
  classical
  let I := activeSlots D.a y
  let B : Matrix (Fin 8) I F2 := colMat (fun t : I => D.b t)
  let C : Matrix (Fin 8) I F2 := colMat (fun t : I => D.c t)
  have hM : D.eval.contract1 y=B*Cᵀ := by
    rw [show B*Cᵀ=∑ t : I,vecMulVec (D.b t) (D.c t) from colMat_mul_transpose _ _]
    rw [Decomp.contract1_eval_active,← Finset.sum_coe_sort]
    rfl
  have hcard : Fintype.card I=D.wt1 y := by rw [Fintype.card_coe];rfl
  have hB : Fintype.card I≤B.rank := by
    rw [hcard]
    exact htight.trans (hM ▸ Matrix.rank_mul_le_left B Cᵀ)
  have heq : B.rank=Fintype.card I := le_antisymm (Matrix.rank_le_card_width _) hB
  apply linearIndependent_iff_card_eq_finrank_span.2
  have hh := Matrix.rank_eq_finrank_span_cols B
  change B.rank=Module.finrank F2 (Submodule.span F2 (Set.range fun t : I => D.b t)) at hh
  change Fintype.card I=Module.finrank F2 (Submodule.span F2 (Set.range fun t : I => D.b t))
  rw [← hh]
  exact heq.symm

/-- A nonempty zero-sum subfamily cannot be contained in a tight active set. -/
theorem no_tight_with_zero_subfamily {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (y : Fin 8 → F2) (I : Finset (Fin r)) (hI : I.Nonempty)
    (hsub : I⊆activeSlots D.a y) (hsum : ∑ t∈I,D.b t=0) :
    ¬D.wt1 y≤(D.eval.contract1 y).rank := by
  classical
  intro htight
  let e : I → activeSlots D.a y := fun t => ⟨t.val,hsub t.2⟩
  have he : Function.Injective e := by
    intro s t h
    exact Subtype.ext (congrArg (fun u => u.val) h)
  have hLI := (tight_active_independent D y htight).comp e he
  have hz : ∑ t : I,(1 : F2) • D.b t=0 := by
    simp only [one_smul,Finset.sum_coe_sort]
    exact hsum
  obtain ⟨t,ht⟩ := hI
  have hh := (linearIndependent_iff'.1 hLI) univ (fun _ => (1 : F2)) hz ⟨t,ht⟩ (mem_univ _)
  exact one_ne_zero hh

end Sl3Rank.Sl3.FlagStrict
#print axioms Sl3Rank.Sl3.FlagStrict.tight_active_independent
#print axioms Sl3Rank.Sl3.FlagStrict.no_tight_with_zero_subfamily
