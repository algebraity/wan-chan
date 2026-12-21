import sl3_F_2.alternating_three_projection_rank4_F2.Main

namespace Sl3Rank.AltThree.ProjectedSpanFloors
open Matrix Bits Finset
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

/-- The rank-four projection floor applies directly to rank-one generated
matrix spaces, before any tensor slice coefficients are chosen. -/
theorem two_of_record {r : ℕ} (p : ProjectionTwo.Rec) (hp : p.good)
    (a : Fin r → ProjectionTwo.V2) (b : Fin r → V3)
    (hS : spanL 6 p.slices≤ProjectionTwo.productSpan a b) :
    4≤Module.finrank F2 (ProjectionTwo.productSpan a b) := by
  classical
  let S := spanL 6 p.slices
  let Q := ProjectionTwo.productSpan a b
  let R := spanL 6 p.rankone
  have hSdim : Module.finrank F2 S=3 := by
    change Module.finrank F2 (spanL 6 p.slices)=3
    rw [← rankRows_eq]
    exact hp.2.2.2.2.1
  have hRdim : Module.finrank F2 R≤2 := by
    change Module.finrank F2 (spanL 6 p.rankone)≤2
    rw [← rankRows_eq]
    exact hp.2.2.2.2.2.1
  by_contra hn
  change ¬4≤Module.finrank F2 Q at hn
  have heq : S=Q := Submodule.eq_of_le_of_finrank_le hS (by
    change Module.finrank F2 Q≤Module.finrank F2 S
    omega)
  have hQR : Q≤R := by
    apply Submodule.span_le.2
    rintro v ⟨t,rfl⟩
    apply p.rankone_mem hp
    change ProjectionTwo.product (a t) (b t)∈S
    rw [heq]
    exact Submodule.subset_span ⟨t,rfl⟩
  have hd := Submodule.finrank_mono (hS.trans hQR)
  change Module.finrank F2 S≤Module.finrank F2 R at hd
  omega

end Sl3Rank.AltThree.ProjectedSpanFloors
#print axioms Sl3Rank.AltThree.ProjectedSpanFloors.two_of_record
