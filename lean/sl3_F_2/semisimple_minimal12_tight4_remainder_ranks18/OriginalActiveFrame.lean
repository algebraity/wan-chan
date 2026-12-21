import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.CanonicalActualEight

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits
set_option maxHeartbeats 4000000

def activeFrameZIndex : Fin 4 → Fin 8 := ![1,3,4,5]

def activeFrameSlice : Matrix (Fin 4) (Fin 4) F2 :=
  fun i j => tau.contract1 (vec 8 64) (activeFrameZIndex i) (activeFrameZIndex j)

theorem active_frame_actual_slice_det_nonzero : activeFrameSlice.det ≠ 0 := by
  decide +kernel

/-- The full original active outer columns annihilate the entire radical. -/
theorem tight_active_original_outer_vanish_radical {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (hw : D.wt2 (vec 8 64) = 4) :
    ∀ t ∈ tightActive D, ∀ w ∈ radical tau (vec 8 64),
      D.a t ⬝ᵥ w = 0 ∧ D.c t ⬝ᵥ w = 0 := by
  let E := D.swap12
  have hE : E.eval = tau := by
    simp only [E, Decomp.eval_swap12, hD, tau_isSymm.swap12_eq]
  have hwt : E.wt1 (vec 8 64) ≤ (E.eval.contract1 (vec 8 64)).rank := by
    rw [hE]
    have h4 := rank_contract_ge_four (vec 8 64) (vec_ne_zero (by decide) (by decide))
    have he : E.wt1 (vec 8 64) = 4 := hw
    omega
  intro t ht w hw0
  have h1 : E.a t ⬝ᵥ vec 8 64 = 1 := (Finset.mem_filter.1 ht).2
  have hz : E.eval.contract1 (vec 8 64) *ᵥ w = 0 := by
    rw [hE]
    exact mem_radical.1 hw0
  exact E.tight_slice (vec 8 64)
    (by rw [hE]; exact tau_isSymm.contract1_symm _) hwt t h1 w hz

/-- The same four original paired columns give a nonsingular actual frame.
No point-active slot or full outer column is replaced or independently relabeled. -/
theorem actual_canonical_tight4_same_original_paired_frame {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (hw : D.wt2 (vec 8 64) = 4) :
    ∃ e : Fin 4 ≃ tightActive D,
      let A : Matrix (Fin 4) (Fin 4) F2 := fun i t => D.a (e t) (activeFrameZIndex i)
      let C : Matrix (Fin 4) (Fin 4) F2 := fun i t => D.c (e t) (activeFrameZIndex i)
      A * Cᵀ = activeFrameSlice ∧ A.det ≠ 0 ∧ C.det ≠ 0 ∧
      ∀ t, ∀ w ∈ radical tau (vec 8 64),
        D.a (e t) ⬝ᵥ w = 0 ∧ D.c (e t) ⬝ᵥ w = 0 := by
  classical
  have hk : (tightActive D).card = 4 := hw
  let e : Fin 4 ≃ tightActive D :=
    (Equiv.cast (congrArg Fin hk.symm)).trans (tightActive D).equivFin.symm
  let A : Matrix (Fin 4) (Fin 4) F2 := fun i t => D.a (e t) (activeFrameZIndex i)
  let C : Matrix (Fin 4) (Fin 4) F2 := fun i t => D.c (e t) (activeFrameZIndex i)
  have hE : D.swap12.eval = tau := by
    rw [Decomp.eval_swap12, hD, tau_isSymm.swap12_eq]
  have hfull : tau.contract1 (vec 8 64) =
      ∑ t : Fin 4, Matrix.vecMulVec (D.a (e t)) (D.c (e t)) := by
    calc
      _ = ∑ t ∈ tightActive D, Matrix.vecMulVec (D.a t) (D.c t) := by
        have h := D.swap12.contract1_eval_active (vec 8 64)
        rw [hE] at h
        exact h
      _ = ∑ t : tightActive D, Matrix.vecMulVec (D.a t) (D.c t) :=
        (Finset.sum_coe_sort (tightActive D)
          (fun t => Matrix.vecMulVec (D.a t) (D.c t))).symm
      _ = _ := (Fintype.sum_equiv e _ _ (fun _ => rfl)).symm
  have hAC : A * Cᵀ = activeFrameSlice := by
    ext i j
    have h := congrFun (congrFun hfull (activeFrameZIndex i)) (activeFrameZIndex j)
    change (∑ t : Fin 4, D.a (e t) (activeFrameZIndex i) * D.c (e t) (activeFrameZIndex j)) =
      tau.contract1 (vec 8 64) (activeFrameZIndex i) (activeFrameZIndex j)
    simpa only [Matrix.sum_apply, Matrix.vecMulVec_apply] using h.symm
  have hdet : A.det * C.det = activeFrameSlice.det := by
    simpa only [Matrix.det_mul, Matrix.det_transpose] using congrArg Matrix.det hAC
  have ha : A.det ≠ 0 := by
    intro hz
    rw [hz, zero_mul] at hdet
    exact active_frame_actual_slice_det_nonzero hdet.symm
  have hc : C.det ≠ 0 := by
    intro hz
    rw [hz, mul_zero] at hdet
    exact active_frame_actual_slice_det_nonzero hdet.symm
  refine ⟨e, hAC, ha, hc, ?_⟩
  intro t w hwm
  exact tight_active_original_outer_vanish_radical D hD hw (e t) (e t).property w hwm

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.active_frame_actual_slice_det_nonzero
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.tight_active_original_outer_vanish_radical
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_canonical_tight4_same_original_paired_frame
