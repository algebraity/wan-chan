import sl3_F_2.flag_near5_eight_obstruction18.FourSliced
import sl3_F_2.flag_near5_eight_obstruction18.ChoosePlanes

namespace Sl3Rank.Sl3.FlagEight
open Matrix Finset Bits PC FlagFour AltThree AltThree.PlaneGeometry
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem remaining_plane (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=8) (hc : D.wt3 (vec 8 1)=5) :
    ∃ a : Fin 7,Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))=planeSpace a ∧
      (∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t∈planeSpace a) := by
  obtain ⟨a,b,hA,hC⟩ := active_planes D hD ha hb hc
  have hAan (t) (ht : t∈activeSlots D.b (vec 8 1)) := (plane_mem a _).1 (hA t ht)
  have hCan (t) (ht : t∈activeSlots D.b (vec 8 1)) := (plane_mem b _).1 (hC t ht)
  let H := Submodule.span F2 (Set.range (FlagLine.bR D hD ha hc))
  have hR3 : Module.finrank F2 H≤3 := by
    have hh := Submodule.finrank_mono (show H≤⊤ from le_top)
    simpa only [finrank_top,Module.finrank_pi,Fintype.card_fin] using hh
  have hR2 : Module.finrank F2 H≤2 := by
    by_contra hn
    have he : Module.finrank F2 H=3 := by omega
    exact remaining_rank_three_impossible D hD ha hc (by omega) a b hAan hCan he
  exact ⟨a,proper_remaining_plane D hD ha hc (planeSpace a) (plane_dim a) hA hR2,hA⟩

end Sl3Rank.Sl3.FlagEight
#print axioms Sl3Rank.Sl3.FlagEight.remaining_plane
