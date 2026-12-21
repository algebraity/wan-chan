import sl3_F_2.rankone_group_projection_F2.Sums
import sl3_F_2.rankone_group_projection_F2.LinearGroups
import sl3_F_2.alternating_three_projection_span_floors_F2.Main

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Finset
set_option maxHeartbeats 2000000

/-- A fixed second factor gives a linear family of rank-one matrices. -/
def fixedRight (v : V3) : V3 →ₗ[F2] V9 where
  toFun u := productVector u v
  map_add' u w := by funext i;simp [productVector,add_mul]
  map_smul' c u := by funext i;simp [productVector,smul_eq_mul,mul_assoc]

def twoFactors (a b : V3) : V3 →ₗ[F2] ProjectionTwo.V2 where
  toFun u := ![a ⬝ᵥ u,b ⬝ᵥ u]
  map_add' u v := by funext i;fin_cases i <;> simp [dotProduct_add]
  map_smul' c u := by funext i;fin_cases i <;> simp [dotProduct_smul,smul_eq_mul]

def oneFactor (a : V3) : V3 →ₗ[F2] F2 where
  toFun u := a ⬝ᵥ u
  map_add' u w := dotProduct_add a u w
  map_smul' z u := dotProduct_smul z a u

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]

/-- The actual two-row image inherits the independent group relations. -/
theorem two_image_span_bound (f : ι → κ) (hf : Function.Surjective f)
    (a b : V3) (v : ι → V3) (c : κ → V3)
    (hq : Submodule.span F2 (Set.range (groupSums f v))≤LinearMap.ker (twoFactors a b)) :
    Module.finrank F2 ((Submodule.span F2 (Set.range fun t => productVector (v t) (c (f t)))).map
      (ProjectedSpanFloors.twoRowMap a b))+Fintype.card κ≤Fintype.card ι := by
  classical
  let q := twoFactors a b
  let L : κ → ProjectionTwo.V2 →ₗ[F2] V6 := fun g =>
    {toFun u := ProjectionTwo.product u (c g)
     map_add' u w := by funext i;simp [ProjectionTwo.product,add_mul]
     map_smul' z u := by funext i;simp [ProjectionTwo.product,smul_eq_mul,mul_assoc]}
  have hz (g : κ) : ∑ t ∈ univ.filter (fun t => f t=g),q (v t)=0 := by
    rw [← map_sum]
    exact hq (Submodule.subset_span ⟨g,rfl⟩)
  have hh := linear_group_span_bound f hf L (fun t => q (v t)) hz
  have hs : (Submodule.span F2 (Set.range fun t => productVector (v t) (c (f t)))).map
      (ProjectedSpanFloors.twoRowMap a b)=Submodule.span F2 (Set.range fun t => L (f t) (q (v t))) := by
    rw [Submodule.map_span]
    congr 1
    ext z
    constructor
    · rintro ⟨w,⟨t,rfl⟩,rfl⟩
      exact ⟨t,(ProjectedSpanFloors.twoRowMap_product a b (v t) (c (f t))).symm⟩
    · rintro ⟨t,rfl⟩
      exact ⟨productVector (v t) (c (f t)),⟨t,rfl⟩,
        ProjectedSpanFloors.twoRowMap_product a b (v t) (c (f t))⟩
  rwa [hs]

/-- The one-row image obeys the same group-count bound. -/
theorem one_image_span_bound (f : ι → κ) (hf : Function.Surjective f)
    (a : V3) (v : ι → V3) (c : κ → V3)
    (hq : Submodule.span F2 (Set.range (groupSums f v))≤LinearMap.ker (oneFactor a)) :
    Module.finrank F2 ((Submodule.span F2 (Set.range fun t => productVector (v t) (c (f t)))).map
      (ProjectedSpanFloors.oneRowMap a))+Fintype.card κ≤Fintype.card ι := by
  classical
  let q := oneFactor a
  let L : κ → F2 →ₗ[F2] V3 := fun g =>
    {toFun z := z • c g
     map_add' z w := add_smul z w (c g)
     map_smul' z w := (smul_smul z w (c g)).symm}
  have hz (g : κ) : ∑ t ∈ univ.filter (fun t => f t=g),q (v t)=0 := by
    rw [← map_sum]
    exact hq (Submodule.subset_span ⟨g,rfl⟩)
  have hh := linear_group_span_bound f hf L (fun t => q (v t)) hz
  have hs : (Submodule.span F2 (Set.range fun t => productVector (v t) (c (f t)))).map
      (ProjectedSpanFloors.oneRowMap a)=Submodule.span F2 (Set.range fun t => L (f t) (q (v t))) := by
    rw [Submodule.map_span]
    congr 1
    ext z
    constructor
    · rintro ⟨w,⟨t,rfl⟩,rfl⟩
      exact ⟨t,(ProjectedSpanFloors.oneRowMap_product a (v t) (c (f t))).symm⟩
    · rintro ⟨t,rfl⟩
      exact ⟨productVector (v t) (c (f t)),⟨t,rfl⟩,
        ProjectedSpanFloors.oneRowMap_product a (v t) (c (f t))⟩
  rwa [hs]

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.two_image_span_bound
#print axioms Sl3Rank.AltThree.GroupProjection.one_image_span_bound
