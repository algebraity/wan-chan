import sl3_F_2.regular_two_eights18.Blocks

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1000000

namespace PlaneSix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

/-- The actual slice rank floor plus both plane restriction ranks is bounded
by its active slot count. This is the general defect statement for any weight. -/
theorem active_defect (D : Decomp ι ι ι 18) (hD : D.eval=τ) (i : Fin 3) :
    6+(planeRows x y*columnMatrix (binaryActive (planeColor D.a x y) i) D.b).rank+
      (planeRows x y*columnMatrix (binaryActive (planeColor D.a x y) i) D.c).rank≤
        binaryWeight (planeColor D.a x y) i := by
  classical
  let S := binaryActive (planeColor D.a x y) i
  have hM : (∑ t∈S,vecMulVec (D.b t) (D.c t))=D.eval.contract1 (planePoint x y i) := by
    symm
    rw [Decomp.contract1_eval_active]
    congr 1
    ext t
    simp only [S,binaryActive,mem_filter,mem_univ,true_and,planeColor_eval]
  have hx : x∈plane x y := Submodule.subset_span (by simp)
  have hy : y∈plane x y := Submodule.subset_span (by simp)
  obtain ⟨hleft,hright⟩ := planeRows_radical (D.eval.contract1 (planePoint x y i)) x y
    (hD ▸ C.symm.contract1_symm _)
    (hD ▸ mem_radical.1 (C.point_radical i hx)) (hD ▸ mem_radical.1 (C.point_radical i hy))
  have hdef := sum_radical_defect S D.b D.c (planeRows x y) (by rwa [hM]) (by rwa [hM])
  have hfloor : 6≤(∑ t∈S,vecMulVec (D.b t) (D.c t)).rank := by rw [hM,hD];exact C.point_rank i
  change 6+(planeRows x y*columnMatrix S D.b).rank+(planeRows x y*columnMatrix S D.c).rank≤S.card
  omega

/-- Restricting either mode of the active slice to its common radical kills
its two-dimensional restricted outer-product sum. -/
theorem active_outer_zero (D : Decomp ι ι ι 18) (hD : D.eval=τ) (i : Fin 3) :
    (∑ t∈binaryActive (planeColor D.a x y) i,
      vecMulVec (planeColor D.b x y t) (planeColor D.c x y t))=0 := by
  classical
  let S := binaryActive (planeColor D.a x y) i
  let L := planeRows x y
  have hM : (∑ t∈S,vecMulVec (D.b t) (D.c t))=D.eval.contract1 (planePoint x y i) := by
    symm
    rw [Decomp.contract1_eval_active]
    congr 1
    ext t
    simp only [S,binaryActive,mem_filter,mem_univ,true_and,planeColor_eval]
  have hx : x∈plane x y := Submodule.subset_span (by simp)
  have hy : y∈plane x y := Submodule.subset_span (by simp)
  obtain ⟨hleft,hright⟩ := planeRows_radical (D.eval.contract1 (planePoint x y i)) x y
    (hD ▸ C.symm.contract1_symm _)
    (hD ▸ mem_radical.1 (C.point_radical i hx)) (hD ▸ mem_radical.1 (C.point_radical i hy))
  have hB : L*columnMatrix S D.b=columnMatrix S (planeColor D.b x y) := by
    ext j t
    change (L*ᵥ D.b t) j=planeColor D.b x y t j
    rw [planeRows_mulVec]
    rfl
  have hC : L*columnMatrix S D.c=columnMatrix S (planeColor D.c x y) := by
    ext j t
    change (L*ᵥ D.c t) j=planeColor D.c x y t j
    rw [planeRows_mulVec]
    rfl
  have hprod : (L*columnMatrix S D.b)*(L*columnMatrix S D.c)ᵀ=0 := by
    rw [Matrix.transpose_mul,Matrix.mul_assoc,← Matrix.mul_assoc (columnMatrix S D.b)
      (columnMatrix S D.c)ᵀ Lᵀ,columnMatrix_mul_transpose,hM,hright,Matrix.mul_zero]
  rw [hB,hC,columnMatrix_mul_transpose] at hprod
  exact hprod

end PlaneSix

theorem plane_columns_rank_two {ι : Type*} [Fintype ι] [DecidableEq ι]
    (f : Fin 18 → ι → F2) (x y : ι → F2) (S : Finset (Fin 18))
    (s t : Fin 18) (hs : s∈S) (ht : t∈S)
    (hfs : planeColor f x y s≠0) (hft : planeColor f x y t≠0)
    (hne : planeColor f x y s≠planeColor f x y t) :
    2≤(planeRows x y*columnMatrix S f).rank := by
  classical
  have hcol : ∀ q : S,(fun j => (planeRows x y*columnMatrix S f) j q)=planeColor f x y q := by
    intro q
    change planeRows x y*ᵥ f q=planeColor f x y q
    rw [planeRows_mulVec]
    rfl
  exact RegularTwoEights.binary_distinct_columns_rank_two _ (⟨s,hs⟩ : S) (⟨t,ht⟩ : S)
    (by rwa [hcol]) (by rwa [hcol]) (by rwa [hcol,hcol])

end Sl3Rank
#print axioms Sl3Rank.PlaneSix.active_defect
#print axioms Sl3Rank.PlaneSix.active_outer_zero
