import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualUpperSix
import sl3_F_2.semisimple_minimal12_point6_actual_family_key_adapters18.CompletePoint6
import sl3_F_2.semisimple_minimal12_point5_obstruction18.Main
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.AllCenters

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits PC MinimalLive Sem12Actual

/-- After the other selected-point cases are discharged, a twelve-live
ordinary completion has selected point weight exactly four. -/
theorem actual_sem_live12_own_point_eq_four {r : ℕ} (hr : r ≤ 18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : x ∈ rank4) (hs : x ∉ flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x)) = 12) :
    D.wt2 (vec 8 x) = 4 := by
  have h6 := Sem12SevenEightLineModes.actual_sem_live12_own_point_le_six hr D hD x hx hs hl
  have h5 := Sem12Point5.actual_sem_live12_own_point_ne_five hr D hD x hx hs hl
  have hn6 : D.wt2 (vec 8 x) ≠ 6 := by
    intro hw
    exact Sem12FamilyCover.actual_sem_live12_point6_impossible hr D hD x hx hs hl hw
  have hnonzero : ∀ y ∈ rank4, (vec 8 y : Fin 8 → F2) ≠ 0 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide ((vec 8 y : Fin 8 → F2) ≠ 0)) = true by
        decide +kernel) y hy)
  have hE : D.swap12.eval = tau := by
    rw [Decomp.eval_swap12, hD, tau_isSymm.swap12_eq]
  have hf := D.swap12.rank_contract1_le_wt1 (vec 8 x)
  rw [hE] at hf
  have hlo : 4 ≤ D.wt2 (vec 8 x) :=
    (rank_contract_ge_four (vec 8 x) (hnonzero x hx)).trans hf
  omega

theorem actual_sem_all_modes_live12_own_point_eq_four {r : ℕ} (hr : r ≤ 18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : x ∈ rank4) (hs : x ∉ flagsL) :
    (subspaceLive D.a (radical tau (vec 8 x)) = 12 → D.wt1 (vec 8 x) = 4) ∧
    (subspaceLive D.b (radical tau (vec 8 x)) = 12 → D.wt2 (vec 8 x) = 4) ∧
    (subspaceLive D.c (radical tau (vec 8 x)) = 12 → D.wt3 (vec 8 x) = 4) := by
  have h12 : D.swap12.eval = tau := by
    rw [Decomp.eval_swap12, hD, tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval = tau := by
    rw [Decomp.eval_swap23, hD, tau_isSymm.swap23_eq]
  exact ⟨actual_sem_live12_own_point_eq_four hr D.swap12 h12 x hx hs,
    actual_sem_live12_own_point_eq_four hr D hD x hx hs,
    actual_sem_live12_own_point_eq_four hr D.swap23 h23 x hx hs⟩

/-- Both full outer matrices use the same actual original eight slots.
No selected-point-weight premise is supplied by the caller. -/
theorem actual_sem_live12_same_original_eight_outer_ranks_le_six {r : ℕ} (hr : r ≤ 18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : x ∈ rank4) (hs : x ∉ flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x)) = 12) :
    D.wt2 (vec 8 x) = 4 ∧
    ∃ e : Fin 8 ≃ originalRemainderAt D x,
      Matrix.rank (fun k t => D.a (e t) k : Matrix (Fin 8) (Fin 8) F2) ≤ 6 ∧
      Matrix.rank (fun k t => D.c (e t) k : Matrix (Fin 8) (Fin 8) F2) ≤ 6 := by
  have hw := actual_sem_live12_own_point_eq_four hr D hD x hx hs hl
  exact ⟨hw, actual_all_SEM_tight4_same_original_both_outer_ranks_le_six D hD x hx hs hl hw⟩

/-- Completion-level live floor outside the only remaining selected weight. -/
theorem actual_sem_own_point_ne_four_live_ge_thirteen {r : ℕ} (hr : r ≤ 18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : x ∈ rank4) (hs : x ∉ flagsL)
    (hw : D.wt2 (vec 8 x) ≠ 4) :
    13 ≤ subspaceLive D.b (radical tau (vec 8 x)) := by
  have hlo := actual_rank4_live_ge_twelve D hD x hx
  by_contra hn
  have hl : subspaceLive D.b (radical tau (vec 8 x)) = 12 := by omega
  exact hw (actual_sem_live12_own_point_eq_four hr D hD x hx hs hl)

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_sem_live12_own_point_eq_four
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_sem_all_modes_live12_own_point_eq_four
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_sem_live12_same_original_eight_outer_ranks_le_six
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_sem_own_point_ne_four_live_ge_thirteen
