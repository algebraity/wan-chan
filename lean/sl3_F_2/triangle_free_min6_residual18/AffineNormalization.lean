import sl3_F_2.triangle_free_min6_residual18.AffineSets
import sl3_F_2.triangle_free_min6_residual18.Canonical

namespace Sl3Rank.TriangleFreeResidual.MissingTransport
open Finset Matrix Bits AffineCoordinates
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

noncomputable def canonicalPoints (kind : ℕ) : Finset (Fin 5 → F2) :=
  allAffine\representativePoints kind

theorem coordinates_complement (a : Fin 31) (S : Finset (Fin 5 → F2))
    (h : ∀ x∈S,vec 5 (a.val+1) ⬝ᵥ x=1) :
    S.image (functionalCoordinates a)=allAffine\
      (((univ : Finset (Fin 16))\affineIndices a S).image point4) := by
  rw [← coordinates_image a S h]
  have he : (univ : Finset (Fin 16))\(univ\affineIndices a S)=affineIndices a S := by
    ext u
    simp
  calc
    _ = ((univ : Finset (Fin 16))\(univ\affineIndices a S)).image point4 := congrArg (fun T : Finset (Fin 16) => T.image point4) he.symm
    _ = (univ.image point4)\((univ\affineIndices a S).image point4) := Finset.image_sdiff _ _ point4_injective
    _ = _ := rfl

theorem canonicalPoints_image (r : Rec) (hr : Ready r) (a : Fin 31) (S : Finset (Fin 5 → F2))
    (h : ∀ x∈S,vec 5 (a.val+1) ⬝ᵥ x=1)
    (he : r.missing.toFinset=((univ : Finset (Fin 16))\affineIndices a S).image Fin.val) :
    (canonicalPoints r.kind).image (parityLift r hr)=S.image (functionalCoordinates a) := by
  unfold canonicalPoints
  rw [Finset.image_sdiff _ _ (parityLift r hr).injective,parityLift_allAffine,
    parityLift_representative,he,pointsOfNat_image]
  exact (coordinates_complement a S h).symm

/-- Exact affine cap normalization to the two frozen parity-check point sets. -/
theorem affine_two_types (S : Finset (Fin 5 → F2)) (hc : S.card=12)
    (hAffine : ∃ v : Fin 5 → F2,v≠0 ∧ ∀ x∈S,v ⬝ᵥ x=1) :
    ∃ (kind : Fin 2) (e : (Fin 5 → F2) ≃ₗ[F2] (Fin 5 → F2)),
      (canonicalPoints kind.val).image e=S := by
  classical
  obtain ⟨v,hv,h⟩ := hAffine
  obtain ⟨a,ha⟩ := Sat.AffineCap12.point_cover v hv
  have hh : ∀ x∈S,vec 5 (a.val+1) ⬝ᵥ x=1 := by rw [ha];exact h
  obtain ⟨r,hr,hready,he⟩ := missing_transport
    ((univ : Finset (Fin 16))\affineIndices a S) (missing_four a S hh hc)
  let k : Fin 2 := ⟨r.kind,hready.1⟩
  let e := (parityLift r hready).trans (functionalCoordinates a).symm
  refine ⟨k,e,?_⟩
  change (canonicalPoints r.kind).image ((functionalCoordinates a).symm ∘ parityLift r hready)=S
  rw [← Finset.image_image,canonicalPoints_image r hready a S hh he,Finset.image_image]
  have hi : S.image ((functionalCoordinates a).symm ∘ functionalCoordinates a)=S.image id := by
    apply image_congr
    intro x _
    exact (functionalCoordinates a).symm_apply_apply x
  rw [hi,Finset.image_id]

theorem canonical_parity_points : ∀ k : Fin 2,
    canonicalPoints k.val=univ.image (fun j : Fin 12 => fun i : Fin 5 => Canonical.parity k i j) := by
  decide +kernel

end Sl3Rank.TriangleFreeResidual.MissingTransport
#print axioms Sl3Rank.TriangleFreeResidual.MissingTransport.affine_two_types
