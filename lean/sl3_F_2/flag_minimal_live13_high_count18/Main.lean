import sl3_F_2.flag_minimal_live13_high_count18.Records

namespace Sl3Rank.Sl3.FlagHighCount
open Matrix Bits PC Sat.SharedCounters
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

/-- No restriction on the full decomposition length is needed. -/
theorem first_point_le_twelve {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL)
    (hL : subspaceLive D.a (radical tau (vec 8 x))=13) : D.wt1 (vec 8 x)≤12 := by
  obtain ⟨p,hp,heq,hready⟩ := record_for_flag x hx
  have hh := p.first_point_le_twelve hready D hD (by simpa only [heq] using hL)
  simpa only [heq] using hh

theorem every_mode_point_le_twelve {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL) (m : Fin 3)
    (hL : subspaceLive (rawFam D m) (radical tau (vec 8 x))=13) : rawWeight D m x≤12 := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h2312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  fin_cases m
  · exact first_point_le_twelve D hD x hx hL
  · exact first_point_le_twelve D.swap12 h12 x hx hL
  · exact first_point_le_twelve D.swap23.swap12 h2312 x hx hL

theorem two_fives_first_live13 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL)
    (hB : D.wt2 (vec 8 x)=5) (hC : D.wt3 (vec 8 x)=5) :
    subspaceLive D.a (radical tau (vec 8 x))=13 := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h1223 : D.swap12.swap23.eval=tau := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hfA := (FlagFive.opposite_live_floors D.swap12 x h12 hx).1
  have hfC := (FlagFive.opposite_live_floors D x hD hx).2
  change 13≤subspaceLive D.a (radical tau (vec 8 x)) at hfA
  rcases FlagFive.five_opposite_live_le D.swap12 x hr h12 hx hB with ha | hc
  · change subspaceLive D.a (radical tau (vec 8 x))≤13 at ha
    omega
  · change subspaceLive D.c (radical tau (vec 8 x))≤13 at hc
    have he : subspaceLive D.c (radical tau (vec 8 x))=13 := by omega
    have hp := FlagFive.minimal_second_profile hr D.swap12.swap23 h1223 x hx he
    have hn := hp.2.2.1
    exact False.elim (hn hC)

theorem two_fives_first_upper12 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL)
    (hB : D.wt2 (vec 8 x)=5) (hC : D.wt3 (vec 8 x)=5) : D.wt1 (vec 8 x)≤12 :=
  first_point_le_twelve D hD x hx (two_fives_first_live13 hr D hD x hx hB hC)

theorem all_two_fives_upper {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL) :
    (D.wt2 (vec 8 x)=5 → D.wt3 (vec 8 x)=5 → D.wt1 (vec 8 x)≤12) ∧
    (D.wt1 (vec 8 x)=5 → D.wt3 (vec 8 x)=5 → D.wt2 (vec 8 x)≤12) ∧
    (D.wt1 (vec 8 x)=5 → D.wt2 (vec 8 x)=5 → D.wt3 (vec 8 x)≤12) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h2312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  exact ⟨two_fives_first_upper12 hr D hD x hx,two_fives_first_upper12 hr D.swap12 h12 x hx,
    two_fives_first_upper12 hr D.swap23.swap12 h2312 x hx⟩

end Sl3Rank.Sl3.FlagHighCount
#print axioms Sl3Rank.Sl3.FlagHighCount.every_mode_point_le_twelve
#print axioms Sl3Rank.Sl3.FlagHighCount.all_two_fives_upper
