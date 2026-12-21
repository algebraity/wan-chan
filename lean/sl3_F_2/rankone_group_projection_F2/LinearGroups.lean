import sl3_F_2.rankone_group_projection_F2.Groups

namespace Sl3Rank.AltThree.GroupProjection
open Finset
set_option maxHeartbeats 2000000

/-- A family obtained by applying one fixed linear map per group inherits
that group's zero sum. Its span loses one dimension per disjoint group. -/
theorem linear_group_span_bound {ι κ V : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
    [AddCommGroup V] [Module F2 V] {n : ℕ}
    (f : ι → κ) (hf : Function.Surjective f) (L : κ → V →ₗ[F2] (Fin n → F2))
    (v : ι → V) (hv : ∀ g,∑ t ∈ univ.filter (fun t => f t=g),v t=0) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t => L (f t) (v t)))+
      Fintype.card κ≤Fintype.card ι := by
  classical
  apply column_span_bound f hf
  intro g
  have he : (∑ t ∈ univ.filter (fun t => f t=g),L (f t) (v t))=
      ∑ t ∈ univ.filter (fun t => f t=g),L g (v t) := by
    apply sum_congr rfl
    intro t ht
    rw [(mem_filter.1 ht).2]
  rw [he,← map_sum,hv,map_zero]

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.linear_group_span_bound
