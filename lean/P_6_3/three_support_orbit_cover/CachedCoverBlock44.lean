import P_6_3.finite_certificate_chunking.CheckInterfaces
namespace TanukiP63.Support.ThreeFinite
open CachedFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cached_cover_block_44_valid : ∀ k : Fin 256,
    CachedThreeCoverNatValid (targetIndex 44 k) := by
  decide +kernel

theorem original_cover_block_44_valid : ∀ k : Fin 256, ThreeCoverNatValid (SameColorSupportData.threes (targetIndex 44 k)) (ThreeCoverData.cover (targetIndex 44 k)) := by
  intro k
  rw [←cached_three_cover_eq]
  exact cached_cover_block_44_valid k
#print axioms cached_cover_block_44_valid
#print axioms original_cover_block_44_valid
end
end TanukiP63.Support.ThreeFinite
