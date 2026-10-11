import P_6_3.finite_certificate_chunking.CheckInterfaces
namespace TanukiP63.Support.ThreeFinite
open CachedFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cached_cover_block_36_valid : ∀ k : Fin 256,
    CachedThreeCoverNatValid (targetIndex 36 k) := by
  decide +kernel

theorem original_cover_block_36_valid : ∀ k : Fin 256, ThreeCoverNatValid (SameColorSupportData.threes (targetIndex 36 k)) (ThreeCoverData.cover (targetIndex 36 k)) := by
  intro k
  rw [←cached_three_cover_eq]
  exact cached_cover_block_36_valid k
#print axioms cached_cover_block_36_valid
#print axioms original_cover_block_36_valid
end
end TanukiP63.Support.ThreeFinite
