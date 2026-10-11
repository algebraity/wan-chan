import P_6_3.finite_certificate_chunking.CheckInterfaces
namespace TanukiP63.Support.PlaneFinite
open CachedFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cached_same_color_cover_block_20_valid : ∀ k : Fin 256,
    CachedPlaneCoverNatValid (sameColorTargetIndex 20 k) := by
  decide +kernel

theorem original_same_color_cover_block_20_valid : ∀ k : Fin 256,
    PlaneCoverNatValid (sameColorCompactPlane (SameColorSupportData.planes (sameColorTargetIndex 20 k)))
      (PlaneCoverData.sameColorCover (sameColorTargetIndex 20 k)) := by
  intro k
  rw [←cached_plane_cover_eq]
  exact cached_same_color_cover_block_20_valid k
#print axioms cached_same_color_cover_block_20_valid
#print axioms original_same_color_cover_block_20_valid
end
end TanukiP63.Support.PlaneFinite
