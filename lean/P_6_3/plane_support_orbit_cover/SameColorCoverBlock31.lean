import P_6_3.plane_support_orbit_cover.FiniteIndices

namespace TanukiP63.Support.PlaneFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Actual original target field equations and bound comparison for this block. -/
theorem same_color_cover_block_31_valid : ∀ k : Fin 256,
    PlaneCoverNatValid (sameColorCompactPlane (SameColorSupportData.planes (sameColorTargetIndex ⟨31,by decide⟩ k)))
      (PlaneCoverData.sameColorCover (sameColorTargetIndex ⟨31,by decide⟩ k)) := by
  decide +kernel

#print axioms same_color_cover_block_31_valid
end
end TanukiP63.Support.PlaneFinite
