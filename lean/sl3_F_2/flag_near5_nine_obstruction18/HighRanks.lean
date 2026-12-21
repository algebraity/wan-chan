import sl3_F_2.flag_near5_eight_obstruction18.SmallOpposite
import sl3_F_2.flag_near5_eight_obstruction18.ChoosePlanes

namespace Sl3Rank.Sl3.FlagNine
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem high_no_left_plane (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 10≤D.wt2 (vec 8 1))
    (hp : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank≤2) : False := by
  have hdim := FlagLine.active_quotient_rank D D.a
  obtain ⟨a,haP⟩ := choose_plane (fun t : activeSlots D.b (vec 8 1) => quotientRows*ᵥ D.a t) (hdim.trans hp)
  have hK (t) (ht : t∈activeSlots D.b (vec 8 1)) := haP ⟨t,ht⟩
  obtain ⟨bit,hsmall⟩ := FlagEight.small_opposite_pair D hD ha hc a hK
  have hf := paired_floor D hD (a.val+1) (by omega) (by omega) bit
  have hh := (FlagEight.paired_floor_low a bit).trans hf
  change 4≤D.wt1 (pairedVector (a.val+1) bit) at hh
  omega

theorem high_active_ranks_ge_three (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 10≤D.wt2 (vec 8 1)) :
    3≤(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank ∧
    3≤(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank := by
  constructor
  · by_contra hn
    exact high_no_left_plane D hD ha hc hw (by omega)
  · let E := D.swap12.swap23.swap12
    have hE : E.eval=tau := by
      simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
    by_contra hn
    have hline : (FlagSlack.restriction FlagSix.canonicalFlag E.swap12 E.a).rank≤2 := by
      change (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank≤2
      omega
    exact high_no_left_plane E hE hc ha hw hline

end Sl3Rank.Sl3.FlagNine
#print axioms Sl3Rank.Sl3.FlagNine.high_active_ranks_ge_three
