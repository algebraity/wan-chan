import P_6_3.same_color_support_rank_15.SeedFiniteIndices

namespace TanukiP63.Support.SameColorFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Exact original C alignment, three-in-seed embeddings, threshold and lower. -/
theorem seed_block_0_valid : ∀ k : Fin 8, SeedValid (seedIndex ⟨0,by decide⟩ k) := by
  decide +kernel

#print axioms seed_block_0_valid
end
end TanukiP63.Support.SameColorFinite
