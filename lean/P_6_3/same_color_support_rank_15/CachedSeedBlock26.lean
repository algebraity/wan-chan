import P_6_3.finite_certificate_chunking.CheckInterfaces
namespace TanukiP63.Support.SameColorFinite
open CachedFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cached_seed_block_26_valid : ∀ k : Fin 8, CachedSeedValid (seedIndex 26 k) := by
  decide +kernel

theorem original_seed_block_26_valid : ∀ k : Fin 8, SeedValid (seedIndex 26 k) := by
  intro k
  rw [←cached_seed_eq]
  exact cached_seed_block_26_valid k
#print axioms cached_seed_block_26_valid
#print axioms original_seed_block_26_valid
end
end TanukiP63.Support.SameColorFinite
