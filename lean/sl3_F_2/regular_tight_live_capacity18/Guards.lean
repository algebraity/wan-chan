import sl3_F_2.regular_tight_live_capacity18.Values

namespace Sl3Rank.Sat.RegularTightLiveCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RegularTightLive
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)

theorem bits_guard (hD : D.eval=tau) (p : Rec) (hp : p∈records)
    (m b : Fin 3) (hbm : b≠m) : p.d+1≤activeCount D m p ∨ p.liveLower≤liveCount D b p := by
  have hD12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hD312 : D.swap23.swap12.eval=tau := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  have g0 := p.positive_guard hp (by omega) D hD
  have g1 := p.positive_guard hp (by omega) D.swap12 hD12
  have g2 := p.positive_guard hp (by omega) D.swap23.swap12 hD312
  fin_cases m
  · fin_cases b
    · exact (hbm rfl).elim
    · rw [activeCount0,liveCount1]
      rcases g0 with h | h
      · exact Or.inl h
      · exact Or.inr h.1
    · rw [activeCount0,liveCount2]
      rcases g0 with h | h
      · exact Or.inl h
      · exact Or.inr h.2
  · fin_cases b
    · rw [activeCount1,liveCount0]
      rcases g1 with h | h
      · exact Or.inl h
      · exact Or.inr h.1
    · exact (hbm rfl).elim
    · rw [activeCount1,liveCount2]
      rcases g1 with h | h
      · exact Or.inl h
      · exact Or.inr h.2
  · fin_cases b
    · rw [activeCount2,liveCount0]
      rcases g2 with h | h
      · exact Or.inl h
      · exact Or.inr h.1
    · rw [activeCount2,liveCount1]
      rcases g2 with h | h
      · exact Or.inl h
      · exact Or.inr h.2
    · exact (hbm rfl).elim

end Sl3Rank.Sat.RegularTightLiveCapacity
#print axioms Sl3Rank.Sat.RegularTightLiveCapacity.bits_guard
