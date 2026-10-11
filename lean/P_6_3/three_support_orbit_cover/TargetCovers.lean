import P_6_3.three_support_orbit_cover.CoverBlock0
import P_6_3.three_support_orbit_cover.CachedCoverBlock1
import P_6_3.three_support_orbit_cover.CachedCoverBlock2
import P_6_3.three_support_orbit_cover.CachedCoverBlock3
import P_6_3.three_support_orbit_cover.CachedCoverBlock4
import P_6_3.three_support_orbit_cover.CachedCoverBlock5
import P_6_3.three_support_orbit_cover.CachedCoverBlock6
import P_6_3.three_support_orbit_cover.CachedCoverBlock7
import P_6_3.three_support_orbit_cover.CachedCoverBlock8
import P_6_3.three_support_orbit_cover.CachedCoverBlock9
import P_6_3.three_support_orbit_cover.CachedCoverBlock10
import P_6_3.three_support_orbit_cover.CachedCoverBlock11
import P_6_3.three_support_orbit_cover.CachedCoverBlock12
import P_6_3.three_support_orbit_cover.CachedCoverBlock13
import P_6_3.three_support_orbit_cover.CachedCoverBlock14
import P_6_3.three_support_orbit_cover.CachedCoverBlock15
import P_6_3.three_support_orbit_cover.CachedCoverBlock16
import P_6_3.three_support_orbit_cover.CachedCoverBlock17
import P_6_3.three_support_orbit_cover.CachedCoverBlock18
import P_6_3.three_support_orbit_cover.CachedCoverBlock19
import P_6_3.three_support_orbit_cover.CachedCoverBlock20
import P_6_3.three_support_orbit_cover.CachedCoverBlock21
import P_6_3.three_support_orbit_cover.CachedCoverBlock22
import P_6_3.three_support_orbit_cover.CachedCoverBlock23
import P_6_3.three_support_orbit_cover.CachedCoverBlock24
import P_6_3.three_support_orbit_cover.CachedCoverBlock25
import P_6_3.three_support_orbit_cover.CachedCoverBlock26
import P_6_3.three_support_orbit_cover.CachedCoverBlock27
import P_6_3.three_support_orbit_cover.CachedCoverBlock28
import P_6_3.three_support_orbit_cover.CachedCoverBlock29
import P_6_3.three_support_orbit_cover.CachedCoverBlock30
import P_6_3.three_support_orbit_cover.CachedCoverBlock31
import P_6_3.three_support_orbit_cover.CachedCoverBlock32
import P_6_3.three_support_orbit_cover.CachedCoverBlock33
import P_6_3.three_support_orbit_cover.CachedCoverBlock34
import P_6_3.three_support_orbit_cover.CachedCoverBlock35
import P_6_3.three_support_orbit_cover.CachedCoverBlock36
import P_6_3.three_support_orbit_cover.CachedCoverBlock37
import P_6_3.three_support_orbit_cover.CachedCoverBlock38
import P_6_3.three_support_orbit_cover.CachedCoverBlock39
import P_6_3.three_support_orbit_cover.CachedCoverBlock40
import P_6_3.three_support_orbit_cover.CachedCoverBlock41
import P_6_3.three_support_orbit_cover.CachedCoverBlock42
import P_6_3.three_support_orbit_cover.CachedCoverBlock43
import P_6_3.three_support_orbit_cover.CachedCoverBlock44
import P_6_3.three_support_orbit_cover.CachedCoverBlock45
import P_6_3.three_support_orbit_cover.CachedCoverBlock46
import P_6_3.three_support_orbit_cover.CachedCoverBlock47
import P_6_3.three_support_orbit_cover.CachedCoverBlock48
import P_6_3.three_support_orbit_cover.CachedCoverBlock49
import P_6_3.three_support_orbit_cover.CachedCoverBlock50
import P_6_3.three_support_orbit_cover.CachedCoverBlock51
import P_6_3.three_support_orbit_cover.CachedCoverBlock52
import P_6_3.three_support_orbit_cover.CachedCoverBlock53
namespace TanukiP63.Support.ThreeFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_original_three_cover_blocks : ∀ b : Fin 54, ∀ k : Fin 256, ThreeCoverNatValid (SameColorSupportData.threes (targetIndex b k)) (ThreeCoverData.cover (targetIndex b k)) :=
  (Fin.cases target_block_0_valid (Fin.cases original_cover_block_1_valid (Fin.cases original_cover_block_2_valid (Fin.cases original_cover_block_3_valid (Fin.cases original_cover_block_4_valid (Fin.cases original_cover_block_5_valid (Fin.cases original_cover_block_6_valid (Fin.cases original_cover_block_7_valid (Fin.cases original_cover_block_8_valid (Fin.cases original_cover_block_9_valid (Fin.cases original_cover_block_10_valid (Fin.cases original_cover_block_11_valid (Fin.cases original_cover_block_12_valid (Fin.cases original_cover_block_13_valid (Fin.cases original_cover_block_14_valid (Fin.cases original_cover_block_15_valid (Fin.cases original_cover_block_16_valid (Fin.cases original_cover_block_17_valid (Fin.cases original_cover_block_18_valid (Fin.cases original_cover_block_19_valid (Fin.cases original_cover_block_20_valid (Fin.cases original_cover_block_21_valid (Fin.cases original_cover_block_22_valid (Fin.cases original_cover_block_23_valid (Fin.cases original_cover_block_24_valid (Fin.cases original_cover_block_25_valid (Fin.cases original_cover_block_26_valid (Fin.cases original_cover_block_27_valid (Fin.cases original_cover_block_28_valid (Fin.cases original_cover_block_29_valid (Fin.cases original_cover_block_30_valid (Fin.cases original_cover_block_31_valid (Fin.cases original_cover_block_32_valid (Fin.cases original_cover_block_33_valid (Fin.cases original_cover_block_34_valid (Fin.cases original_cover_block_35_valid (Fin.cases original_cover_block_36_valid (Fin.cases original_cover_block_37_valid (Fin.cases original_cover_block_38_valid (Fin.cases original_cover_block_39_valid (Fin.cases original_cover_block_40_valid (Fin.cases original_cover_block_41_valid (Fin.cases original_cover_block_42_valid (Fin.cases original_cover_block_43_valid (Fin.cases original_cover_block_44_valid (Fin.cases original_cover_block_45_valid (Fin.cases original_cover_block_46_valid (Fin.cases original_cover_block_47_valid (Fin.cases original_cover_block_48_valid (Fin.cases original_cover_block_49_valid (Fin.cases original_cover_block_50_valid (Fin.cases original_cover_block_51_valid (Fin.cases original_cover_block_52_valid (Fin.cases original_cover_block_53_valid (fun i : Fin 0 => Fin.elim0 i)))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem all_original_three_cover_valid : ∀ i : Fin 13800, ThreeCoverNatValid (SameColorSupportData.threes i) (ThreeCoverData.cover i) := by
  intro i
  obtain ⟨b,k,h⟩ := target_block_complete i
  rw [←h]
  exact all_original_three_cover_blocks b k
#print axioms all_original_three_cover_valid
end
end TanukiP63.Support.ThreeFinite
