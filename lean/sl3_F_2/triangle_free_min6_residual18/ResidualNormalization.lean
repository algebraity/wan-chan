import sl3_F_2.triangle_free_min6_residual18.AffineNormalization
import sl3_F_2.triangle_free_min6_residual18.ColumnPermutation
import sl3_F_2.triangle_free_min6_residual18.Cap
import Mathlib.LinearAlgebra.StdBasis

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections MissingTransport
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem basisFun_unit (j : Fin 12) : Pi.basisFun F2 (Fin 12) j=unitWord j := by
  rw [Pi.basisFun_apply]
  funext t
  simp [unitWord,Pi.single_apply,eq_comm]

theorem coordinateEquiv_unit (p : Equiv.Perm (Fin 12)) (j : Fin 12) :
    (coordinateEquiv p).symm (unitWord j)=unitWord (p j) := by
  funext t
  change (if p.symm t=j then (1 : F2) else 0)=(if t=p j then 1 else 0)
  simp only [Equiv.symm_apply_eq]

theorem canonical_column (k : Fin 2) (j : Fin 12) :
    Canonical.parityMap k (unitWord j)=(fun i : Fin 5 => Canonical.parity k i j) := by
  rw [← basisFun_unit,Pi.basisFun_apply]
  calc
    _ = (Canonical.parity k).col j := Matrix.mulVec_single_one (Canonical.parity k) j
    _ = _ := by rfl

theorem canonical_columns_injective : ∀ k : Fin 2,
    Function.Injective (fun j : Fin 12 => fun i : Fin 5 => Canonical.parity k i j) := by decide +kernel

/-- Column matching determines the entire linear parity-check map. -/
theorem parity_map_of_columns (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2))
    (e : (Fin 5 → F2) ≃ₗ[F2] (Fin 5 → F2)) (p : Equiv.Perm (Fin 12)) (k : Fin 2)
    (hc : ∀ j,checkColumn H (p j)=e (fun i : Fin 5 => Canonical.parity k i j)) :
    e.symm.toLinearMap.comp (H.comp (coordinateEquiv p).symm.toLinearMap)=Canonical.parityMap k := by
  apply (Pi.basisFun F2 (Fin 12)).ext
  intro j
  rw [basisFun_unit]
  have hh := congrArg (fun u : Fin 12 → F2 => e.symm (H u)) (coordinateEquiv_unit p j)
  calc
    _ = e.symm (H (unitWord (p j))) := hh
    _ = _ := by
      change e.symm (checkColumn H (p j))=Canonical.parityMap k (unitWord j)
      rw [hc,e.symm_apply_apply,canonical_column]

/-- Every minimum-four dimension-seven residual with an affine parity cap
matches one of the fixed canonical parity-check maps after row/column changes. -/
theorem residual_parity_normalization (C : Submodule F2 (Fin 12 → F2))
    (hmin : ∀ x∈C,x≠0 → 4≤supportWeight x)
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C)
    (hAffine : ∃ v : Fin 5 → F2,v≠0 ∧ ∀ x∈parityPoints H,v ⬝ᵥ x=1) :
    ∃ (k : Fin 2) (e : (Fin 5 → F2) ≃ₗ[F2] (Fin 5 → F2)) (p : Equiv.Perm (Fin 12)),
      e.symm.toLinearMap.comp (H.comp (coordinateEquiv p).symm.toLinearMap)=Canonical.parityMap k := by
  classical
  obtain ⟨k,e,he⟩ := affine_two_types (parityPoints H) (parityPoints_card C hmin H hker) hAffine
  have hsets : univ.image (checkColumn H)=
      univ.image (fun j : Fin 12 => e (fun i : Fin 5 => Canonical.parity k i j)) := by
    have he' : (univ.image (fun j : Fin 12 => fun i : Fin 5 => Canonical.parity k i j)).image e=parityPoints H := by
      simpa only [canonical_parity_points] using he
    rw [Finset.image_image] at he'
    exact he'.symm
  obtain ⟨p,hp⟩ := column_permutation (checkColumn H)
    (fun j : Fin 12 => e (fun i : Fin 5 => Canonical.parity k i j))
    (check_columns_injective C hmin H hker)
    (e.injective.comp (canonical_columns_injective k)) hsets
  exact ⟨k,e,p,parity_map_of_columns H e p k hp⟩

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.residual_parity_normalization
