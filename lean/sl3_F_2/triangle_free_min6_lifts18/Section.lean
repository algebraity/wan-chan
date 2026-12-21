import sl3_F_2.triangle_free_min6_residual18.Main
import Mathlib.LinearAlgebra.StdBasis

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Every canonical residual basis has lifts with the selected support bit zero. -/
theorem normalized_section_exists
    (R : (Fin 8 → F2) →ₗ[F2] (Fin 12 → F2))
    (G : (Fin 7 → F2) →ₗ[F2] (Fin 12 → F2))
    (phi : (Fin 8 → F2) →ₗ[F2] F2) (c : Fin 8 → F2)
    (hrange : LinearMap.range G≤LinearMap.range R) (hc : R c=0) (hphi : phi c=1) :
    ∃ L : (Fin 7 → F2) →ₗ[F2] (Fin 8 → F2),R.comp L=G ∧ phi.comp L=0 := by
  classical
  let b := Pi.basisFun F2 (Fin 7)
  have hex (j : Fin 7) : ∃ x,R x=G (b j) := hrange ⟨b j,rfl⟩
  let x : Fin 7 → Fin 8 → F2 := fun j => Classical.choose (hex j)
  have hx (j : Fin 7) : R (x j)=G (b j) := Classical.choose_spec (hex j)
  let y : Fin 7 → Fin 8 → F2 := fun j => x j+phi (x j)•c
  have hyR (j : Fin 7) : R (y j)=G (b j) := by
    change R (x j+phi (x j)•c)=G (b j)
    rw [R.map_add,R.map_smul,hc,smul_zero,add_zero,hx]
  have hyPhi (j : Fin 7) : phi (y j)=0 := by
    change phi (x j+phi (x j)•c)=0
    rw [phi.map_add,phi.map_smul,hphi,smul_eq_mul,mul_one]
    exact F2.add_self _
  let L := b.constr F2 y
  refine ⟨L,?_,?_⟩
  · apply b.ext
    intro j
    rw [LinearMap.comp_apply]
    change R (b.constr F2 y (b j))=G (b j)
    rw [b.constr_basis]
    exact hyR j
  · apply b.ext
    intro j
    rw [LinearMap.comp_apply]
    change phi (b.constr F2 y (b j))=0
    rw [b.constr_basis]
    exact hyPhi j

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.normalized_section_exists
