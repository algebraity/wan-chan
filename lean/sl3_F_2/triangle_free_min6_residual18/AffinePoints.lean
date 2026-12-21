import sl3_F_2.triangle_free_min6_residual18.AffineLift
import sl3_F_2.triangle_free_min6_residual18.MissingChecks

namespace Sl3Rank.TriangleFreeResidual.MissingTransport
open Finset Matrix Bits
set_option maxHeartbeats 2400000

noncomputable def affinePoint (x : Fin 4 → F2) : Fin 5 → F2 := Fin.cases 1 x

theorem split_affinePoint (x : Fin 4 → F2) : split5 (affinePoint x)=(1,x) := rfl

theorem affinePoint_numeric : ∀ x : Fin 16,affinePoint (vec 4 x.val)=vec 5 (2*x.val+1) := by decide +kernel

theorem parityLift_point (r : Rec) (hr : Ready r) (x : ℕ) :
    parityLift r hr (affinePoint (vec 4 x))=affinePoint (vec 4 (affineNat r x)) := by
  apply split5.injective
  simp only [parityLift,LinearEquiv.trans_apply,LinearEquiv.apply_symm_apply,split_affinePoint]
  change (1,matrix r*ᵥvec 4 x+1•vec 4 r.translation)=(1,vec 4 (affineNat r x))
  apply Prod.ext
  · rfl
  · rw [one_smul]
    exact (affineNat_vec r x).symm

end Sl3Rank.TriangleFreeResidual.MissingTransport

namespace Sl3Rank.TriangleFreeResidual.AffineCoordinates
open Finset Matrix Bits

noncomputable def functionalCoordinates (a : Fin 31) : (Fin 5 → F2) ≃ₗ[F2] (Fin 5 → F2) where
  toFun x := forward a*ᵥx
  invFun x := inverse a*ᵥx
  left_inv x := (Matrix.mulVec_mulVec x (inverse a) (forward a)).trans
    (by rw [inverse_forward,Matrix.one_mulVec])
  right_inv x := (Matrix.mulVec_mulVec x (forward a) (inverse a)).trans
    (by rw [forward_inverse,Matrix.one_mulVec])
  map_add' x y := Matrix.mulVec_add _ _ _
  map_smul' a x := Matrix.mulVec_smul _ _ _

end Sl3Rank.TriangleFreeResidual.AffineCoordinates
#print axioms Sl3Rank.TriangleFreeResidual.MissingTransport.parityLift_point
