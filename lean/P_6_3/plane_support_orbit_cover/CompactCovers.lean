import P_6_3.plane_support_orbit_cover.CompactCoverBlock0
import P_6_3.plane_support_orbit_cover.CompactCoverBlock1
import P_6_3.plane_support_orbit_cover.CompactCoverBlock2
import P_6_3.plane_support_orbit_cover.CompactCoverBlock3


namespace TanukiP63.Support.PlaneFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_compact_cover_nat_valid : ∀ i : Fin 946,
    PlaneCoverNatValid (CompactSupportData.planes i) (PlaneCoverData.compactCover i) := by
  intro i
  obtain ⟨b,k,h⟩ := compact_block_complete i
  have hb : PlaneCoverNatValid (CompactSupportData.planes (compactTargetIndex b k))
      (PlaneCoverData.compactCover (compactTargetIndex b k)) := by
    fin_cases b
    · exact compact_cover_block_0_valid k
    · exact compact_cover_block_1_valid k
    · exact compact_cover_block_2_valid k
    · exact compact_cover_block_3_valid k
  simpa only [h] using hb

#print axioms all_compact_cover_nat_valid
end
end TanukiP63.Support.PlaneFinite
