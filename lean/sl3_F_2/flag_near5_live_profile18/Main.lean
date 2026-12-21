import sl3_F_2.flag_near5_live_profile18.Floors

namespace Sl3Rank.Sl3.FlagFive
open Matrix Finset Bits PC
set_option maxHeartbeats 1600000

/-- A minimum-live second family has both opposite weights five, its own
weight at most thirteen and different from five, and both opposite lives fourteen. -/
theorem minimal_second_profile {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=13) :
    D.wt1 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)=5 ∧ D.wt2 (vec 8 x)≠5 ∧
      D.wt2 (vec 8 x)≤13 ∧ 14≤subspaceLive D.a (radical tau (vec 8 x)) ∧
      14≤subspaceLive D.c (radical tau (vec 8 x)) := by
  let W := radical tau (vec 8 x)
  have hw := minimal_second_weights D x hr hD hx hl
  obtain ⟨hab,hac,hbc⟩ := live_pairs D x hr hD hx
  change subspaceLive D.b W=13 at hl
  change 14≤subspaceLive D.a W ∨ 14≤subspaceLive D.b W at hab
  change 14≤subspaceLive D.b W ∨ 14≤subspaceLive D.c W at hbc
  have ha : 14≤subspaceLive D.a W := by omega
  have hc : 14≤subspaceLive D.c W := by omega
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hb : D.wt2 (vec 8 x)≠5 := by
    intro hb
    have hn := five_opposite_live_le D.swap12 x hr h12 hx hb
    change subspaceLive D.a W≤13 ∨ subspaceLive D.c W≤13 at hn
    omega
  have hbound := point_weight_le_live D.b (vec 8 x) W (self_mem_radical tau_isSymm tau_alt _)
  change D.wt2 (vec 8 x)≤subspaceLive D.b W at hbound
  exact ⟨hw.1,hw.2,hb,by omega,ha,hc⟩

/-- The point-only FLAG profile used by the positive CNF clauses. -/
theorem five_profile {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL)
    (hw : D.wt1 (vec 8 x)=5) :
    (D.wt2 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)≠5 ∧ D.wt3 (vec 8 x)≤13) ∨
    (D.wt3 (vec 8 x)=5 ∧ D.wt2 (vec 8 x)≠5 ∧ D.wt2 (vec 8 x)≤13) := by
  have hf := opposite_live_floors D x hD hx
  rcases five_opposite_live_le D x hr hD hx hw with hb | hc
  · right
    have he : subspaceLive D.b (radical tau (vec 8 x))=13 := by omega
    have hp := minimal_second_profile hr D hD x hx he
    exact ⟨hp.2.1,hp.2.2.1,hp.2.2.2.1⟩
  · left
    have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
    have he : subspaceLive D.c (radical tau (vec 8 x))=13 := by omega
    have hp := minimal_second_profile hr D.swap23 h23 x hx he
    exact ⟨hp.2.1,hp.2.2.1,hp.2.2.2.1⟩

/-- Complete three-mode point profiles: zero or exactly two weights five,
and whenever two are five the remaining weight is at most thirteen. -/
theorem all_profiles {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL) :
    (D.wt1 (vec 8 x)=5 → (D.wt2 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)≠5 ∧ D.wt3 (vec 8 x)≤13) ∨
      (D.wt3 (vec 8 x)=5 ∧ D.wt2 (vec 8 x)≠5 ∧ D.wt2 (vec 8 x)≤13)) ∧
    (D.wt2 (vec 8 x)=5 → (D.wt1 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)≠5 ∧ D.wt3 (vec 8 x)≤13) ∨
      (D.wt3 (vec 8 x)=5 ∧ D.wt1 (vec 8 x)≠5 ∧ D.wt1 (vec 8 x)≤13)) ∧
    (D.wt3 (vec 8 x)=5 → (D.wt1 (vec 8 x)=5 ∧ D.wt2 (vec 8 x)≠5 ∧ D.wt2 (vec 8 x)≤13) ∨
      (D.wt2 (vec 8 x)=5 ∧ D.wt1 (vec 8 x)≠5 ∧ D.wt1 (vec 8 x)≤13)) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h2312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨five_profile hr D hD x hx,five_profile hr D.swap12 h12 x hx,
    five_profile hr D.swap23.swap12 h2312 x hx⟩

end Sl3Rank.Sl3.FlagFive
#print axioms Sl3Rank.Sl3.FlagFive.all_profiles
