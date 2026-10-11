import P_6_3.finite_certificate_chunking.CheckInterfaces
namespace TanukiP63.Support.ThreeFinite
open CachedFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cached_source_block_28_valid : ∀ k : Fin 32,
    CachedSelectedSourceValid (sourceIndex 28 k) := by
  decide +kernel

theorem original_source_block_28_valid : ∀ k : Fin 32, SelectedSourceValid (sourceIndex 28 k) := by
  intro k
  rw [←cached_selected_source_eq]
  exact cached_source_block_28_valid k
#print axioms cached_source_block_28_valid
#print axioms original_source_block_28_valid
end
end TanukiP63.Support.ThreeFinite
