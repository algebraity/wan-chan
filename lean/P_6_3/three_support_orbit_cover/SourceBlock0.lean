import P_6_3.three_support_orbit_cover.FiniteIndices

namespace TanukiP63.Support.ThreeFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Actual selected original source plane embeddings and strict thresholds. -/
theorem source_block_0_valid : ∀ k : Fin 32,
    SelectedSourceValid (sourceIndex ⟨0,by decide⟩ k) := by
  decide +kernel

#print axioms source_block_0_valid
end
end TanukiP63.Support.ThreeFinite
