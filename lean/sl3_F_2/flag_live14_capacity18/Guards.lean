import sl3_F_2.flag_live14_capacity18.Values

namespace Sl3Rank.Sat.FlagLive14Capacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix MinimalLive
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)

theorem high_bits_guard (hD : D.eval=tau) (p : FlagRec) (hp : p∈flagRecords)
    (m b : Fin 3) (hbm : b≠m) : 13≤ inactiveCount D m p ∨ 14≤liveCount D b p := by
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  have g0 := p.high_guard hp (by omega) D hD
  have g1 := p.high_guard hp (by omega) D.swap12 hD12
  have g2 := p.high_guard hp (by omega) D.swap23.swap12 hD312
  fin_cases m
  · fin_cases b
    · exact (hbm rfl).elim
    · rw [liveCount1]
      rcases g0 with h | h
      · left
        change 13 ≤ inactiveCount D 0 p
        have hs := inactive_active_sum D 0 p
        rw [activeCount0] at hs
        omega
      · exact Or.inr h.1
    · rw [liveCount2]
      rcases g0 with h | h
      · left
        change 13 ≤ inactiveCount D 0 p
        have hs := inactive_active_sum D 0 p
        rw [activeCount0] at hs
        omega
      · exact Or.inr h.2
  · fin_cases b
    · rw [liveCount0]
      rcases g1 with h | h
      · left
        change 13 ≤ inactiveCount D 1 p
        change D.wt2 (vec 8 p.x)≤5 at h
        have hs := inactive_active_sum D 1 p
        rw [activeCount1] at hs
        omega
      · exact Or.inr h.1
    · exact (hbm rfl).elim
    · rw [liveCount2]
      rcases g1 with h | h
      · left
        change 13 ≤ inactiveCount D 1 p
        change D.wt2 (vec 8 p.x)≤5 at h
        have hs := inactive_active_sum D 1 p
        rw [activeCount1] at hs
        omega
      · exact Or.inr h.2
  · fin_cases b
    · rw [liveCount0]
      rcases g2 with h | h
      · left
        change 13 ≤ inactiveCount D 2 p
        change D.wt3 (vec 8 p.x)≤5 at h
        have hs := inactive_active_sum D 2 p
        rw [activeCount2] at hs
        omega
      · exact Or.inr h.1
    · rw [liveCount1]
      rcases g2 with h | h
      · left
        change 13 ≤ inactiveCount D 2 p
        change D.wt3 (vec 8 p.x)≤5 at h
        have hs := inactive_active_sum D 2 p
        rw [activeCount2] at hs
        omega
      · exact Or.inr h.2
    · exact (hbm rfl).elim

theorem tight_bits_guard (hD : D.eval=tau) (p : FlagRec) (hp : p∈flagRecords)
    (m b : Fin 3) (hbm : b≠m) (t : Fin 18) :
    5≤activeCount D m p ∨ activeBit D m p t=true ∨ liveBit D b p t=true := by
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  have g0 := p.tight_slot_guard hp D hD t
  have g1 := p.tight_slot_guard hp D.swap12 hD12 t
  have g2 := p.tight_slot_guard hp D.swap23.swap12 hD312 t
  fin_cases m
  · fin_cases b
    · exact (hbm rfl).elim
    · simp only [activeCount0,activeBit,TC.dotv0,decide_eq_true_eq,liveBit1]
      rcases g0 with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h.1)
    · simp only [activeCount0,activeBit,TC.dotv0,decide_eq_true_eq,liveBit2]
      rcases g0 with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h.2)
  · fin_cases b
    · simp only [activeCount1,activeBit,TC.dotv1,decide_eq_true_eq,liveBit0]
      rcases g1 with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h.1)
    · exact (hbm rfl).elim
    · simp only [activeCount1,activeBit,TC.dotv1,decide_eq_true_eq,liveBit2]
      rcases g1 with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h.2)
  · fin_cases b
    · simp only [activeCount2,activeBit,TC.dotv2,decide_eq_true_eq,liveBit0]
      rcases g2 with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h.1)
    · simp only [activeCount2,activeBit,TC.dotv2,decide_eq_true_eq,liveBit1]
      rcases g2 with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h.2)
    · exact (hbm rfl).elim

end Sl3Rank.Sat.FlagLive14Capacity
#print axioms Sl3Rank.Sat.FlagLive14Capacity.high_bits_guard
#print axioms Sl3Rank.Sat.FlagLive14Capacity.tight_bits_guard
