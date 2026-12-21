import sl3_F_2.cross_mode_rank4_18.Main
import sl3_F_2.centralizer_tight_clusters18.Basic

namespace Sl3Rank.Sl3
open Bits
set_option maxHeartbeats 400000

/-- Stronger binary exclusion: every two modes cannot both be tight4. -/
theorem rank4_pair_threshold_at {r : ℕ} (hr : r ≤ 19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : x ∈ rank4) :
    5 ≤ D.wt1 (vec 8 x) ∨ 5 ≤ D.wt2 (vec 8 x) := by
  have hxf := of_decide_eq_true (List.all_eq_true.1 rank4_nonzero_table x hx)
  have hd := rank_contract_ge_four (vec 8 x) (vec_ne_zero (by simpa using hxf.1) hxf.2)
  exact shared_radical_threshold_pair tau_isSymm hr D hD (radical tau (vec 8 x))
    (vec 8 x) (vec 8 x) (self_mem_radical tau_isSymm tau_alt _) le_rfl le_rfl
    4 4 12 (rrank_radical_ge_12 x hx) (by omega) hd hd

/-- All147 stronger binary clauses, for the actual49 rank4 directions. -/
theorem rank4_all_binary_threshold_pairs {r : ℕ} (hr : r ≤ 19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : x ∈ rank4) :
    (5 ≤ D.wt1 (vec 8 x) ∨ 5 ≤ D.wt2 (vec 8 x)) ∧
    (5 ≤ D.wt1 (vec 8 x) ∨ 5 ≤ D.wt3 (vec 8 x)) ∧
    (5 ≤ D.wt2 (vec 8 x) ∨ 5 ≤ D.wt3 (vec 8 x)) := by
  have hD23 : D.swap23.eval = tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  have hD123 : D.swap12.swap23.eval = tau := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  exact ⟨rank4_pair_threshold_at hr D hD x hx,rank4_pair_threshold_at hr D.swap23 hD23 x hx,
    rank4_pair_threshold_at hr D.swap12.swap23 hD123 x hx⟩

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.rank4_all_binary_threshold_pairs
