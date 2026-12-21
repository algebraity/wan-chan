import sl3_F_2.flag_near5_nine_obstruction18.RemainingPlane
import sl3_F_2.flag_near5_nine_obstruction18.PairCounts
import sl3_F_2.flag_near5_eight_obstruction18.Canonical

namespace Sl3Rank.Sl3.FlagNine
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

theorem canonical_left_plane_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=9) (hc : D.wt3 (vec 8 1)=5)
    (hp : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank≤2) : False := by
  obtain ⟨a,hR,hK⟩ := remaining_left_plane D hD ha hc (by omega) hp
  obtain ⟨bit,hsmall⟩ := FlagEight.small_opposite_pair D hD ha hc a hK
  have ht := middle_pair_bounds D hD ha hb hc a hR bit
  have he := pairedVector_checked (⟨a.val+1,by omega⟩ : Fin 8) bit
  have hfloor := FlagFive.point_floor D (pairedCode (a.val+1) bit) hD ht.1
  change 4≤D.wt1 (vec 8 (pairedCode (a.val+1) bit)) at hfloor
  rw [← he] at hfloor
  change 4≤D.wt1 (pairedVector (a.val+1) bit) at hfloor
  rw [hb] at hsmall
  have hcode : D.wt1 (vec 8 (pairedCode (a.val+1) bit))=4 := by
    rw [← he]
    change D.wt1 (pairedVector (a.val+1) bit)=4
    omega
  have hh := (tight_four_opposite_weights (by omega) D hD _ ht.1 hcode).1
  change 6≤D.wt2 (vec 8 (pairedCode (a.val+1) bit)) at hh
  rw [← he] at hh
  change 6≤D.wt2 (pairedVector (a.val+1) bit) at hh
  omega

theorem canonical_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=9) (hc : D.wt3 (vec 8 1)=5) : False := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hd := FlagSlack.active_defect FlagSix.canonicalFlag FlagSix.canonicalFlag_mem D.swap12 h12
  change 4+(FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank+
    (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank≤D.wt2 (vec 8 1) at hd
  rw [hb] at hd
  have hcases : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank≤2 ∨
      (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.c).rank≤2 := by omega
  rcases hcases with hA | hC
  · exact canonical_left_plane_impossible D hD ha hb hc hA
  · let E := D.swap12.swap23.swap12
    have hE : E.eval=tau := by
      simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
    exact canonical_left_plane_impossible E hE hc hb ha hC

end Sl3Rank.Sl3.FlagNine
#print axioms Sl3Rank.Sl3.FlagNine.canonical_impossible
