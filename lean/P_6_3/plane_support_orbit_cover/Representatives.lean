import P_6_3.plane_support_orbit_cover.RepresentativeBlock0
import P_6_3.plane_support_orbit_cover.RepresentativeBlock1
import P_6_3.plane_support_orbit_cover.RepresentativeBlock2
import P_6_3.plane_support_orbit_cover.RepresentativeBlock3
import P_6_3.plane_support_orbit_cover.RepresentativeBlock4
import P_6_3.plane_support_orbit_cover.RepresentativeBlock5
import P_6_3.plane_support_orbit_cover.RepresentativeBlock6
import P_6_3.plane_support_orbit_cover.RepresentativeBlock7
import P_6_3.plane_support_orbit_cover.RepresentativeBlock8
import P_6_3.plane_support_orbit_cover.RepresentativeBlock9
import P_6_3.plane_support_orbit_cover.RepresentativeBlock10
import P_6_3.plane_support_orbit_cover.RepresentativeBlock11
import P_6_3.plane_support_orbit_cover.RepresentativeBlock12
import P_6_3.plane_support_orbit_cover.RepresentativeBlock13
import P_6_3.plane_support_orbit_cover.RepresentativeBlock14
import P_6_3.plane_support_orbit_cover.RepresentativeBlock15
import P_6_3.plane_support_orbit_cover.RepresentativeBlock16

namespace TanukiP63.Support.PlaneFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_plane_representatives_nat_valid :
    ∀ i : Fin 526, CompactPlaneNatValid (PlaneCoverData.representatives i) := by
  intro i
  obtain ⟨b,k,h⟩ := representative_block_complete i
  rw [← h]
  fin_cases b
  · exact representative_block_0_valid k
  · exact representative_block_1_valid k
  · exact representative_block_2_valid k
  · exact representative_block_3_valid k
  · exact representative_block_4_valid k
  · exact representative_block_5_valid k
  · exact representative_block_6_valid k
  · exact representative_block_7_valid k
  · exact representative_block_8_valid k
  · exact representative_block_9_valid k
  · exact representative_block_10_valid k
  · exact representative_block_11_valid k
  · exact representative_block_12_valid k
  · exact representative_block_13_valid k
  · exact representative_block_14_valid k
  · exact representative_block_15_valid k
  · exact representative_block_16_valid k

#print axioms all_plane_representatives_nat_valid
end
end TanukiP63.Support.PlaneFinite
