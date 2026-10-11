import P_6_3.three_support_orbit_cover.FiniteIndices

namespace TanukiP63.Support.ThreeFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Actual original target source-image inclusion and lower dominance. -/
theorem target_block_0_valid : ∀ k : Fin 256,
    ThreeCoverNatValid (SameColorSupportData.threes (targetIndex ⟨0,by decide⟩ k))
      (ThreeCoverData.cover (targetIndex ⟨0,by decide⟩ k)) := by
  decide +kernel

#print axioms target_block_0_valid
end
end TanukiP63.Support.ThreeFinite
