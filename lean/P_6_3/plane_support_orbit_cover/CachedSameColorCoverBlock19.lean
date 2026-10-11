import P_6_3.finite_certificate_chunking.CheckInterfaces
namespace TanukiP63.Support.PlaneFinite
open CachedFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cached_same_color_cover_block_19_valid : ∀ k : Fin 256,
    CachedPlaneCoverNatValid (sameColorTargetIndex 19 k) := by
  decide +kernel

theorem original_same_color_cover_block_19_valid : ∀ k : Fin 256,
    PlaneCoverNatValid (sameColorCompactPlane (SameColorSupportData.planes (sameColorTargetIndex 19 k)))
      (PlaneCoverData.sameColorCover (sameColorTargetIndex 19 k)) := by
  intro k
  rw [←cached_plane_cover_eq]
  exact cached_same_color_cover_block_19_valid k
#print axioms cached_same_color_cover_block_19_valid
#print axioms original_same_color_cover_block_19_valid
end
end TanukiP63.Support.PlaneFinite
