import P_6_3.plane_support_orbit_cover.FiniteIndices

namespace TanukiP63.Support.PlaneFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Actual representative input and full-product minor identities for this block. -/
theorem representative_block_13_valid : ∀ k : Fin 32,
    CompactPlaneNatValid (PlaneCoverData.representatives (representativeIndex ⟨13,by decide⟩ k)) := by
  decide +kernel

#print axioms representative_block_13_valid
end
end TanukiP63.Support.PlaneFinite
