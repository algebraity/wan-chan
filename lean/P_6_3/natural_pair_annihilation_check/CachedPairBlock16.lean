import P_6_3.natural_pair_annihilation_check.FiniteIndices
namespace TanukiP63.Support.PairFinite
open CachedFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cached_pair_block_16_valid : ∀ k : Fin 256, CachedPairRecordNatValid (pairIndex 16 k) := by
  decide +kernel

theorem original_pair_block_16_valid : ∀ k : Fin 256,
    PairRecordNatValid (SameColorSupportData.pairs (pairIndex 16 k)) := by
  intro k
  rw [←cached_pair_eq]
  exact cached_pair_block_16_valid k
#print axioms cached_pair_block_16_valid
#print axioms original_pair_block_16_valid
end
end TanukiP63.Support.PairFinite
