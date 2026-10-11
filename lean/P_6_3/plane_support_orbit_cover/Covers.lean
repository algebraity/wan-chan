import P_6_3.plane_support_orbit_cover.CompactCoverBlock0
import P_6_3.plane_support_orbit_cover.CompactCoverBlock1
import P_6_3.plane_support_orbit_cover.CompactCoverBlock2
import P_6_3.plane_support_orbit_cover.CompactCoverBlock3
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock0
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock1
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock2
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock3
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock4
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock5
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock6
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock7
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock8
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock9
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock10
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock11
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock12
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock13
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock14
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock15
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock16
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock17
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock18
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock19
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock20
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock21
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock22
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock23
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock24
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock25
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock26
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock27
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock28
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock29
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock30
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock31
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock32
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock33
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock34
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock35
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock36
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock37
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock38
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock39
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock40
import P_6_3.plane_support_orbit_cover.SameColorCoverBlock41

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

theorem all_same_color_cover_nat_valid : ∀ i : Fin 10706,
    PlaneCoverNatValid (sameColorCompactPlane (SameColorSupportData.planes i))
      (PlaneCoverData.sameColorCover i) := by
  intro i
  obtain ⟨b,k,h⟩ := same_color_block_complete i
  have hb : PlaneCoverNatValid
      (sameColorCompactPlane (SameColorSupportData.planes (sameColorTargetIndex b k)))
      (PlaneCoverData.sameColorCover (sameColorTargetIndex b k)) := by
    fin_cases b
    · exact same_color_cover_block_0_valid k
    · exact same_color_cover_block_1_valid k
    · exact same_color_cover_block_2_valid k
    · exact same_color_cover_block_3_valid k
    · exact same_color_cover_block_4_valid k
    · exact same_color_cover_block_5_valid k
    · exact same_color_cover_block_6_valid k
    · exact same_color_cover_block_7_valid k
    · exact same_color_cover_block_8_valid k
    · exact same_color_cover_block_9_valid k
    · exact same_color_cover_block_10_valid k
    · exact same_color_cover_block_11_valid k
    · exact same_color_cover_block_12_valid k
    · exact same_color_cover_block_13_valid k
    · exact same_color_cover_block_14_valid k
    · exact same_color_cover_block_15_valid k
    · exact same_color_cover_block_16_valid k
    · exact same_color_cover_block_17_valid k
    · exact same_color_cover_block_18_valid k
    · exact same_color_cover_block_19_valid k
    · exact same_color_cover_block_20_valid k
    · exact same_color_cover_block_21_valid k
    · exact same_color_cover_block_22_valid k
    · exact same_color_cover_block_23_valid k
    · exact same_color_cover_block_24_valid k
    · exact same_color_cover_block_25_valid k
    · exact same_color_cover_block_26_valid k
    · exact same_color_cover_block_27_valid k
    · exact same_color_cover_block_28_valid k
    · exact same_color_cover_block_29_valid k
    · exact same_color_cover_block_30_valid k
    · exact same_color_cover_block_31_valid k
    · exact same_color_cover_block_32_valid k
    · exact same_color_cover_block_33_valid k
    · exact same_color_cover_block_34_valid k
    · exact same_color_cover_block_35_valid k
    · exact same_color_cover_block_36_valid k
    · exact same_color_cover_block_37_valid k
    · exact same_color_cover_block_38_valid k
    · exact same_color_cover_block_39_valid k
    · exact same_color_cover_block_40_valid k
    · exact same_color_cover_block_41_valid k
  simpa only [h] using hb

#print axioms all_compact_cover_nat_valid
#print axioms all_same_color_cover_nat_valid
end
end TanukiP63.Support.PlaneFinite
