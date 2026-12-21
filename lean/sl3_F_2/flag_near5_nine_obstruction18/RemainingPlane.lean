import sl3_F_2.flag_near5_nine_obstruction18.SixSliced
import sl3_F_2.flag_near5_eight_obstruction18.ChoosePlanes

namespace Sl3Rank.Sl3.FlagNine
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

theorem remaining_left_plane (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 9≤D.wt2 (vec 8 1))
    (hp : (FlagSlack.restriction FlagSix.canonicalFlag D.swap12 D.a).rank≤2) :
    ∃ a : Fin 7,Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=planeSpace a ∧
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t∈planeSpace a) := by
  have hdim := FlagLine.active_quotient_rank D D.a
  obtain ⟨a,haP⟩ := choose_plane (fun t : activeSlots D.b (vec 8 1) => quotientRows*ᵥ D.a t) (hdim.trans hp)
  have hA (t) (ht : t∈activeSlots D.b (vec 8 1)) := haP ⟨t,ht⟩
  have hAan (t) (ht : t∈activeSlots D.b (vec 8 1)) := (plane_mem a _).1 (hA t ht)
  let H := Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))
  have hR3 : Module.finrank F2 H≤3 := by
    have hh := Submodule.finrank_mono (show H≤⊤ from le_top)
    simpa only [finrank_top,Module.finrank_pi,Fintype.card_fin] using hh
  have hR2 : Module.finrank F2 H≤2 := by
    by_contra hn
    have he : Module.finrank F2 H=3 := by omega
    exact remaining_rank_three_impossible D hD ha hc hw a hAan he
  exact ⟨a,FlagEight.proper_remaining_plane D hD ha hc (planeSpace a) (plane_dim a) hA hR2,hA⟩

end Sl3Rank.Sl3.FlagNine
#print axioms Sl3Rank.Sl3.FlagNine.remaining_left_plane
