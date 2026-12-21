import sl3_F_2.flag_near5_eight_obstruction18.SmallOpposite
import sl3_F_2.flag_near5_tight_four_obstruction18.Consequences

namespace Sl3Rank.Sl3.FlagEight
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- The full actual canonical FLAG (5,8,5) completion is impossible. -/
theorem canonical_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=8) (hc : D.wt3 (vec 8 1)=5) : False := by
  obtain ⟨a,hR,hK⟩ := remaining_plane D hD ha hb hc
  obtain ⟨bit,hsmall⟩ := small_opposite_pair D hD ha hc a hK
  have ht := middle_pair_tight D hD ha hb hc a hR bit
  have he := pairedVector_checked (⟨a.val+1,by omega⟩ : Fin 8) bit
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hcode : D.swap12.wt1 (vec 8 (pairedCode (a.val+1) bit))=4 := by
    change D.wt2 (vec 8 (pairedCode (a.val+1) bit))=4
    rw [← he]
    exact ht.2
  have hh := (tight_four_opposite_weights (by omega) D.swap12 h12 _ ht.1 hcode).1
  change 6≤D.wt1 (vec 8 (pairedCode (a.val+1) bit)) at hh
  rw [← he] at hh
  change 6≤D.wt1 (pairedVector (a.val+1) bit) at hh
  rw [hb] at hsmall
  omega

end Sl3Rank.Sl3.FlagEight
#print axioms Sl3Rank.Sl3.FlagEight.canonical_impossible
