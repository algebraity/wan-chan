import sl3_F_2.flag_near5_tight_four_obstruction18.Main
import sl3_F_2.centralizer_tight_clusters18.Basic

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- A weight-four FLAG slice forces all three full radical live counts to be
at least fourteen. This is a full-completion floor, not restricted rank14. -/
theorem tight_four_all_live {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=4) :
    14≤subspaceLive D.a (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∧
    14≤subspaceLive D.c (radical tau (vec 8 x)) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have ho := FlagFive.nonfive_opposite_live D x hr hD hx (by omega)
  have hf := (FlagFive.opposite_live_floors D.swap12 x h12 hx).1
  change 13≤subspaceLive D.a (radical tau (vec 8 x)) at hf
  have ha : 14≤subspaceLive D.a (radical tau (vec 8 x)) := by
    by_contra hn
    have he : subspaceLive D.swap12.b (radical tau (vec 8 x))=13 := by
      change subspaceLive D.a (radical tau (vec 8 x))=13
      omega
    have hp := FlagFive.minimal_second_profile hr D.swap12 h12 x hx he
    exact flag_impossible hr D.swap12 h12 x hx hp.1 hw hp.2.1
  exact ⟨ha,ho⟩

theorem two_tight_four_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=4) (hb : D.wt2 (vec 8 x)=4) : False := by
  have hh := shared_radical_tight_pair_bound tau_isSymm D hD (radical tau (vec 8 x))
    (vec 8 x) (vec 8 x) (self_mem_radical tau_isSymm tau_alt _) le_rfl le_rfl
    4 4 13 (rrank_radical_flag_ge_13 x hx) (FlagFive.rank_floor x hx) (FlagFive.rank_floor x hx) ha hb
  omega

/-- The other point weights are at least six whenever a FLAG weight is four. -/
theorem tight_four_opposite_weights {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hw : D.wt1 (vec 8 x)=4) :
    6≤D.wt2 (vec 8 x) ∧ 6≤D.wt3 (vec 8 x) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  have h312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  have hb4 := FlagFive.point_floor D.swap12 x h12 hx
  have hc4 := FlagFive.point_floor D.swap23.swap12 x h312 hx
  have hbne4 : D.wt2 (vec 8 x)≠4 := fun hb => two_tight_four_impossible hr D hD x hx hw hb
  have hcne4 : D.wt3 (vec 8 x)≠4 := fun hc => two_tight_four_impossible hr D.swap23 h23 x hx hw hc
  have hall := tight_four_all_live hr D hD x hx hw
  have hbne5 : D.wt2 (vec 8 x)≠5 := by
    intro hb
    have hh := FlagFive.five_opposite_live_le D.swap12 x hr h12 hx hb
    change subspaceLive D.a (radical tau (vec 8 x))≤13 ∨ subspaceLive D.c (radical tau (vec 8 x))≤13 at hh
    omega
  have hcne5 : D.wt3 (vec 8 x)≠5 := by
    intro hc
    have hh := FlagFive.five_opposite_live_le D.swap23.swap12 x hr h312 hx hc
    change subspaceLive D.a (radical tau (vec 8 x))≤13 ∨ subspaceLive D.b (radical tau (vec 8 x))≤13 at hh
    omega
  change 4≤D.wt2 (vec 8 x) at hb4
  change 4≤D.wt3 (vec 8 x) at hc4
  omega

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.tight_four_all_live
#print axioms Sl3Rank.Sl3.FlagFour.tight_four_opposite_weights
