import sl3_F_2.flag_near5_live_profile18.Basic

namespace Sl3Rank.Sl3.FlagFive
open Matrix Finset Bits PC
set_option maxHeartbeats 1400000

variable {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ)
local notation "W" => radical tau (vec 8 x)

theorem rank_floor (hx : x∈flagsL) : 4≤(tau.contract1 (vec 8 x)).rank := by
  have hf := flag_input_bounds x hx
  exact rank_contract_ge_four _ (vec_ne_zero (by norm_num;omega) hf.2)

theorem point_floor (hD : D.eval=tau) (hx : x∈flagsL) : 4≤D.wt1 (vec 8 x) := by
  have hh := D.rank_contract1_le_wt1 (vec 8 x)
  rw [hD] at hh
  exact (rank_floor x hx).trans hh

theorem opposite_live_floors (hD : D.eval=tau) (hx : x∈flagsL) : 13≤subspaceLive D.b W ∧ 13≤subspaceLive D.c W := by
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨subspaceLive_ge tau_isSymm D hD W (rrank_radical_flag_ge_13 x hx),
    subspaceLive_ge tau_isSymm D.swap23 h23 W (rrank_radical_flag_ge_13 x hx)⟩

theorem live_pairs (hr : r≤18) (hD : D.eval=tau) (hx : x∈flagsL) :
    (14≤subspaceLive D.a W ∨ 14≤subspaceLive D.b W) ∧
    (14≤subspaceLive D.a W ∨ 14≤subspaceLive D.c W) ∧
    (14≤subspaceLive D.b W ∨ 14≤subspaceLive D.c W) :=
  radical_live_all_pairs_strict tau_isSymm D hD (vec 8 x) W le_rfl
    (self_mem_radical tau_isSymm tau_alt _) (rrank_radical_flag_ge_13 x hx)
    (rank_floor x hx) (by omega)

theorem nonfive_opposite_live (hr : r≤18) (hD : D.eval=tau) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)≠5) :
    14≤subspaceLive D.b W ∧ 14≤subspaceLive D.c W := by
  have hf := point_floor D x hD hx
  by_cases h4 : D.wt1 (vec 8 x)=4
  · exact flag_tight_live_fourteen (by omega) D hD x hx h4
  · exact flag_weight_ge_six_live_fourteen hr D hD x hx (by omega)

theorem five_opposite_live_le (hr : r≤18) (hD : D.eval=tau) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=5) :
    subspaceLive D.b W≤13 ∨ subspaceLive D.c W≤13 := by
  have hv := D.near_tight_slice (vec 8 x) (hD ▸ tau_isSymm.contract1_symm _)
    (by rw [hD,hw];have hh := rank_floor x hx;omega)
  rcases hv with hb | hc
  · left
    have h := live_add_weight_le_of_active_vanish D (vec 8 x) D.b W (by
      intro t ht w hwm
      exact hb t ht w (hD ▸ mem_radical.1 hwm))
    rw [hw] at h
    omega
  · right
    have h := live_add_weight_le_of_active_vanish D (vec 8 x) D.c W (by
      intro t ht w hwm
      exact hc t ht w (hD ▸ mem_radical.1 hwm))
    rw [hw] at h
    omega

theorem minimal_second_weights (hr : r≤18) (hD : D.eval=tau) (hx : x∈flagsL) (hl : subspaceLive D.b W=13) :
    D.wt1 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)=5 := by
  have a : D.wt1 (vec 8 x)=5 := by
    by_contra ha
    have hh := (nonfive_opposite_live D x hr hD hx ha).1
    omega
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have c : D.wt3 (vec 8 x)=5 := by
    by_contra hc
    have hh := (nonfive_opposite_live E x hr hE hx hc).1
    change 14≤subspaceLive D.b W at hh
    omega
  exact ⟨a,c⟩

end Sl3Rank.Sl3.FlagFive
#print axioms Sl3Rank.Sl3.FlagFive.five_opposite_live_le
#print axioms Sl3Rank.Sl3.FlagFive.minimal_second_weights
