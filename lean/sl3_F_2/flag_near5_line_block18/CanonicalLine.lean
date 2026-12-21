import sl3_F_2.flag_near5_line_block18.ActivePlane
import sl3_F_2.flag_near5_line_block18.Sliced
import sl3_F_2.flag_near5_line_block18.Append

namespace Sl3Rank.Sl3.FlagLine
open Matrix Finset Bits PC FlagFour AltThree
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem line_plane_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) (hw : 7≤D.wt2 (vec 8 1))
    (α : V3) (r : Fin 7) (hα : α≠0)
    (hA : ∀ t∈activeSlots D.b (vec 8 1),quotientRows*ᵥ D.a t=0 ∨ quotientRows*ᵥ D.a t=α)
    (hC : ∀ t∈activeSlots D.b (vec 8 1),vec 3 (r.val+1) ⬝ᵥ (quotientRows*ᵥ D.c t)=0) : False := by
  have hs := augmented_slices D hD ha hc α r hA hC
  have hAlt := tensor_alt_contained (augmentedPair D hD ha hc sliceRows α r) hs.1
  exact AltThree.FlagLine.two_extra_impossible (by omega)
    (aR D hD ha hc) (bR D hD ha hc) (cR D hD ha hc) (middleK D quotientRows r)
    α r hα hAlt (bR_span_three D hD ha hc α hA) hs.2

end Sl3Rank.Sl3.FlagLine
#print axioms Sl3Rank.Sl3.FlagLine.line_plane_impossible
