import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Rank

namespace Sl3Rank
open Module LinearMap Submodule
set_option maxHeartbeats 400000

/-- Generic radical defect, stated for linear maps. C_R is a subimage of C;
the two zero composites remove independent dimensions before and after C. -/
theorem linear_radical_defect {K V X Y S T : Type*} [Field K]
    [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    [AddCommGroup X] [Module K X] [AddCommGroup Y] [Module K Y]
    [AddCommGroup S] [Module K S] [AddCommGroup T] [Module K T]
    (B : V →ₗ[K] X) (C : Y →ₗ[K] V) (BR : V →ₗ[K] S) (CR : T →ₗ[K] V)
    (hBR : BR.comp C = 0) (hBCR : B.comp CR = 0)
    (hsub : range CR ≤ range C) :
    finrank K (range (B.comp C)) + finrank K (range BR) + finrank K (range CR) ≤
      finrank K V := by
  let U := range C
  let J : Submodule K U := (range CR).comap U.subtype
  have hJmap : J.map U.subtype = range CR :=
    Submodule.map_comap_eq_of_le (by simpa only [Submodule.range_subtype] using hsub)
  have hJfin : finrank K J = finrank K (range CR) :=
    (Submodule.finrank_map_subtype_eq U J).symm.trans
      (congrArg (fun P : Submodule K V => finrank K P) hJmap)
  have hJker : J ≤ ker (B.domRestrict U) := by
    intro v hv
    have hker : range CR ≤ ker B := LinearMap.range_le_ker_iff.mpr hBCR
    have hmem : (v : V) ∈ range CR := hv
    exact hker hmem
  have hJdim := Submodule.finrank_mono hJker
  have hFrange : range (B.domRestrict U) = range (B.comp C) := by
    rw [LinearMap.range_domRestrict,LinearMap.range_comp]
  have hBnull := (B.domRestrict U).finrank_range_add_finrank_ker
  rw [hFrange] at hBnull
  have hUker : U ≤ ker BR := LinearMap.range_le_ker_iff.mpr hBR
  have hUdim := Submodule.finrank_mono hUker
  have hBRnull := BR.finrank_range_add_finrank_ker
  omega

end Sl3Rank
#print axioms Sl3Rank.linear_radical_defect
