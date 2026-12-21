import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.CanonicalMixedBlockRows
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.OriginalActiveFrame
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.OriginalPencilRank

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

noncomputable def originalResidualPencil {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (eK : Fin 4 ≃ tightActive D) :
    Fin 3 → Matrix (Fin 4) (Fin 4) F2 := fun u i j =>
  (tau.map offRadicalRows quotientRows offRadicalRows) i u j -
    ∑ t : Fin 4, (offRadicalRows*ᵥD.a (eK t)) i *
      (quotientRows*ᵥD.b (eK t)) u * (offRadicalRows*ᵥD.c (eK t)) j

/-- Exact original K/R partition, with every outside full middle column killed on Q. -/
theorem actual_residual_pencil_exact_same_original_eight {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (eK : Fin 4 ≃ tightActive D) (eR : Fin 8 ≃ tightRemainder D) :
    ∀ u i j, originalResidualPencil D eK u i j=
      ∑ t : Fin 8, (offRadicalRows*ᵥD.a (eR t)) i *
        (quotientRows*ᵥD.b (eR t)) u * (offRadicalRows*ᵥD.c (eR t)) j := by
  classical
  intro u i j
  let f : Fin r → F2 := fun t => (offRadicalRows*ᵥD.a t) i *
    (quotientRows*ᵥD.b t) u * (offRadicalRows*ᵥD.c t) j
  have hactual : (D.map offRadicalRows quotientRows offRadicalRows).eval=
      tau.map offRadicalRows quotientRows offRadicalRows := by
    rw [Decomp.eval_map,hD]
  have htarget := congrFun (congrFun (congrFun hactual i) u) j
  change (∑ t : Fin r, f t)=
    (tau.map offRadicalRows quotientRows offRadicalRows) i u j at htarget
  have hselected : (∑ t : Fin r, f t)=∑ t∈Sem12Actual.selected D 64, f t := by
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro t _ht hn
    have hb : ∀ w∈radical tau (vec 8 64), D.b t ⬝ᵥw=0 := by
      simpa only [Sem12Actual.selected,Finset.mem_filter,Finset.mem_univ,true_and,not_not] using hn
    have hz : (quotientRows*ᵥD.b t) u=0 := by
      change quotientRows u ⬝ᵥD.b t=0
      rw [dotProduct_comm]
      exact hb _ (quotient_rows_in_radical u)
    simp only [f,hz,mul_zero,zero_mul]
  have heK : (∑ t : Fin 4, f (eK t))=∑ t∈tightActive D, f t := by
    rw [← Finset.sum_coe_sort (tightActive D)]
    exact Fintype.sum_equiv eK _ _ (fun _ => rfl)
  have heR : (∑ t : Fin 8, f (eR t))=∑ t∈tightRemainder D, f t := by
    rw [← Finset.sum_coe_sort (tightRemainder D)]
    exact Fintype.sum_equiv eR _ _ (fun _ => rfl)
  have hpartition : (∑ t∈tightRemainder D, f t)+(∑ t∈tightActive D, f t)=
      ∑ t∈Sem12Actual.selected D 64, f t :=
    Finset.sum_sdiff (tight_active_subset_selected D)
  change (tau.map offRadicalRows quotientRows offRadicalRows) i u j-
    (∑ t : Fin 4, f (eK t))=∑ t : Fin 8, f (eR t)
  apply sub_eq_iff_eq_add.mpr
  rw [heR,heK]
  exact htarget.symm.trans (hselected.trans hpartition.symm)

/-- The complete residual pencil stacks retain the same original outer rows. -/
theorem actual_residual_pencil_stacks_bounded_by_original_rows {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (eK : Fin 4 ≃ tightActive D) (eR : Fin 8 ≃ tightRemainder D) :
    (OriginalPencilRank.horizontal (originalResidualPencil D eK)).rank≤
      Matrix.rank (fun i t => (offRadicalRows*ᵥD.a (eR t)) i :
        Matrix (Fin 4) (Fin 8) F2) ∧
    (OriginalPencilRank.vertical (originalResidualPencil D eK)).rank≤
      Matrix.rank (fun i t => (offRadicalRows*ᵥD.c (eR t)) i :
        Matrix (Fin 4) (Fin 8) F2) := by
  let A : Matrix (Fin 4) (Fin 8) F2 := fun i t => (offRadicalRows*ᵥD.a (eR t)) i
  let B : Fin 8 → Fin 3 → F2 := fun t u => (quotientRows*ᵥD.b (eR t)) u
  let C : Matrix (Fin 4) (Fin 8) F2 := fun i t => (offRadicalRows*ᵥD.c (eR t)) i
  have h := actual_residual_pencil_exact_same_original_eight D hD eK eR
  exact ⟨OriginalPencilRank.horizontal_rank_le_original_first A B C _ h,
    OriginalPencilRank.vertical_rank_le_original_third A B C _ h⟩

/-- Every actual own4/live12 decomposition supplies a rank-at-most-three pencil,
with its point-active four and remainder eight identified in the same original D. -/
theorem actual_tight4_original_residual_pencil_both_stacked_ranks_le_three {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (hw : D.wt2 (vec 8 64)=4) :
    ∃ eK : Fin 4 ≃ tightActive D, ∃ eR : Fin 8 ≃ tightRemainder D,
      (∀ u i j, originalResidualPencil D eK u i j=
        ∑ t : Fin 8, (offRadicalRows*ᵥD.a (eR t)) i *
          (quotientRows*ᵥD.b (eR t)) u * (offRadicalRows*ᵥD.c (eR t)) j) ∧
      (OriginalPencilRank.horizontal (originalResidualPencil D eK)).rank≤3 ∧
      (OriginalPencilRank.vertical (originalResidualPencil D eK)).rank≤3 := by
  obtain ⟨eK,_hK⟩ := actual_canonical_tight4_same_original_paired_frame D hD hw
  obtain ⟨eR,ha,hc⟩ :=
    actual_canonical_tight4_same_original_both_offradical_ranks_le_three D hD hl hw
  have h := actual_residual_pencil_stacks_bounded_by_original_rows D hD eK eR
  exact ⟨eK,eR,actual_residual_pencil_exact_same_original_eight D hD eK eR,
    h.1.trans ha,h.2.trans hc⟩

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_residual_pencil_exact_same_original_eight
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_residual_pencil_stacks_bounded_by_original_rows
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_tight4_original_residual_pencil_both_stacked_ranks_le_three
