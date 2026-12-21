import sl3_F_2.flag_near5_line_block18.Seven
import sl3_F_2.flag_near5_line_block18.ThreeSliced
import sl3_F_2.flag_near5_line_block18.ActiveLine

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem canonical_no_left_line (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 7≤D.wt2 (vec 8 1))
    (hline : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank≤1) : False := by
  obtain ⟨α,hα,hA,hrank⟩ := active_line D hD ha hc (by omega) hline
  by_cases hh : 8≤D.wt2 (vec 8 1)
  · exact high_line_impossible D hD ha hc hh α hα hA
  · exact canonical_leftline_impossible D hD ha (by omega) hc hrank

/-- In a full near-five completion of middle point weight at least seven,
both active opposite restrictions have rank at least two. -/
theorem canonical_active_ranks_ge_two (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 7≤D.wt2 (vec 8 1)) :
    2≤(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank ∧
    2≤(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank := by
  constructor
  · by_contra hn
    exact canonical_no_left_line D hD ha hc hw (by omega)
  · let E := D.swap12.swap23.swap12
    have hE : E.eval=tau := by
      simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
    by_contra hn
    have hline : (FlagSlack.restriction FlagSix.canonicalFlag E.swap12 E.a).rank≤1 := by
      change (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank≤1
      omega
    exact canonical_no_left_line E hE hc ha hw hline

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.canonical_active_ranks_ge_two
