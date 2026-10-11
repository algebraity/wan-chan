import P_6_3.plane_support_orbit_cover.FiniteIndices

namespace TanukiP63.Support.PlaneFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Actual original target field equations and bound comparison for this block. -/
theorem compact_cover_block_0_valid : ∀ k : Fin 256,
    PlaneCoverNatValid (CompactSupportData.planes (compactTargetIndex ⟨0,by decide⟩ k))
      (PlaneCoverData.compactCover (compactTargetIndex ⟨0,by decide⟩ k)) := by
  decide +kernel

#print axioms compact_cover_block_0_valid
end
end TanukiP63.Support.PlaneFinite
