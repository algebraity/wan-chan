import sl3_F_2.flag_near5_line_block18.CanonicalLine

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem canonical_leftline_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=7) (hc : D.wt3 (vec 8 1)=5)
    (hline : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank=1) : False := by
  obtain ⟨α,r,hα,hA,hC⟩ := active_line_plane D hD ha hb hc hline
  exact line_plane_impossible D hD ha hc (by omega) α r hα hA hC

theorem canonical_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=7) (hc : D.wt3 (vec 8 1)=5) : False := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hl := FlagSlack.seven_ranks_and_supports (by omega) FlagSix.canonicalFlag FlagSix.canonicalFlag_mem D.swap12 h12 hb
  rcases hl.1 with hA | hC
  · exact canonical_leftline_impossible D hD ha hb hc hA
  · let E := D.swap12.swap23.swap12
    have hE : E.eval=tau := by
      simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
    exact canonical_leftline_impossible E hE hc hb ha hC

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.canonical_impossible
