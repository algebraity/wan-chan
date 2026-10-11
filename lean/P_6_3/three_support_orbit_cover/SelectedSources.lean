import P_6_3.three_support_orbit_cover.SourceBlock0
import P_6_3.three_support_orbit_cover.CachedSourceBlock1
import P_6_3.three_support_orbit_cover.CachedSourceBlock2
import P_6_3.three_support_orbit_cover.CachedSourceBlock3
import P_6_3.three_support_orbit_cover.CachedSourceBlock4
import P_6_3.three_support_orbit_cover.CachedSourceBlock5
import P_6_3.three_support_orbit_cover.CachedSourceBlock6
import P_6_3.three_support_orbit_cover.CachedSourceBlock7
import P_6_3.three_support_orbit_cover.CachedSourceBlock8
import P_6_3.three_support_orbit_cover.CachedSourceBlock9
import P_6_3.three_support_orbit_cover.CachedSourceBlock10
import P_6_3.three_support_orbit_cover.CachedSourceBlock11
import P_6_3.three_support_orbit_cover.CachedSourceBlock12
import P_6_3.three_support_orbit_cover.CachedSourceBlock13
import P_6_3.three_support_orbit_cover.CachedSourceBlock14
import P_6_3.three_support_orbit_cover.CachedSourceBlock15
import P_6_3.three_support_orbit_cover.CachedSourceBlock16
import P_6_3.three_support_orbit_cover.CachedSourceBlock17
import P_6_3.three_support_orbit_cover.CachedSourceBlock18
import P_6_3.three_support_orbit_cover.CachedSourceBlock19
import P_6_3.three_support_orbit_cover.CachedSourceBlock20
import P_6_3.three_support_orbit_cover.CachedSourceBlock21
import P_6_3.three_support_orbit_cover.CachedSourceBlock22
import P_6_3.three_support_orbit_cover.CachedSourceBlock23
import P_6_3.three_support_orbit_cover.CachedSourceBlock24
import P_6_3.three_support_orbit_cover.CachedSourceBlock25
import P_6_3.three_support_orbit_cover.CachedSourceBlock26
import P_6_3.three_support_orbit_cover.CachedSourceBlock27
import P_6_3.three_support_orbit_cover.CachedSourceBlock28
import P_6_3.three_support_orbit_cover.CachedSourceBlock29
import P_6_3.three_support_orbit_cover.CachedSourceBlock30
import P_6_3.three_support_orbit_cover.CachedSourceBlock31
import P_6_3.three_support_orbit_cover.CachedSourceBlock32
import P_6_3.three_support_orbit_cover.CachedSourceBlock33
import P_6_3.three_support_orbit_cover.CachedSourceBlock34
import P_6_3.three_support_orbit_cover.CachedSourceBlock35
import P_6_3.three_support_orbit_cover.CachedSourceBlock36
import P_6_3.three_support_orbit_cover.CachedSourceBlock37
import P_6_3.three_support_orbit_cover.CachedSourceBlock38
import P_6_3.three_support_orbit_cover.CachedSourceBlock39
import P_6_3.three_support_orbit_cover.CachedSourceBlock40
import P_6_3.three_support_orbit_cover.CachedSourceBlock41
import P_6_3.three_support_orbit_cover.CachedSourceBlock42
import P_6_3.three_support_orbit_cover.CachedSourceBlock43
import P_6_3.three_support_orbit_cover.CachedSourceBlock44
import P_6_3.three_support_orbit_cover.CachedSourceBlock45
import P_6_3.three_support_orbit_cover.CachedSourceBlock46
import P_6_3.three_support_orbit_cover.CachedSourceBlock47
namespace TanukiP63.Support.ThreeFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_original_selected_source_blocks : ∀ b : Fin 48, ∀ k : Fin 32, SelectedSourceValid (sourceIndex b k) :=
  (Fin.cases source_block_0_valid (Fin.cases original_source_block_1_valid (Fin.cases original_source_block_2_valid (Fin.cases original_source_block_3_valid (Fin.cases original_source_block_4_valid (Fin.cases original_source_block_5_valid (Fin.cases original_source_block_6_valid (Fin.cases original_source_block_7_valid (Fin.cases original_source_block_8_valid (Fin.cases original_source_block_9_valid (Fin.cases original_source_block_10_valid (Fin.cases original_source_block_11_valid (Fin.cases original_source_block_12_valid (Fin.cases original_source_block_13_valid (Fin.cases original_source_block_14_valid (Fin.cases original_source_block_15_valid (Fin.cases original_source_block_16_valid (Fin.cases original_source_block_17_valid (Fin.cases original_source_block_18_valid (Fin.cases original_source_block_19_valid (Fin.cases original_source_block_20_valid (Fin.cases original_source_block_21_valid (Fin.cases original_source_block_22_valid (Fin.cases original_source_block_23_valid (Fin.cases original_source_block_24_valid (Fin.cases original_source_block_25_valid (Fin.cases original_source_block_26_valid (Fin.cases original_source_block_27_valid (Fin.cases original_source_block_28_valid (Fin.cases original_source_block_29_valid (Fin.cases original_source_block_30_valid (Fin.cases original_source_block_31_valid (Fin.cases original_source_block_32_valid (Fin.cases original_source_block_33_valid (Fin.cases original_source_block_34_valid (Fin.cases original_source_block_35_valid (Fin.cases original_source_block_36_valid (Fin.cases original_source_block_37_valid (Fin.cases original_source_block_38_valid (Fin.cases original_source_block_39_valid (Fin.cases original_source_block_40_valid (Fin.cases original_source_block_41_valid (Fin.cases original_source_block_42_valid (Fin.cases original_source_block_43_valid (Fin.cases original_source_block_44_valid (Fin.cases original_source_block_45_valid (Fin.cases original_source_block_46_valid (Fin.cases original_source_block_47_valid (fun i : Fin 0 => Fin.elim0 i)))))))))))))))))))))))))))))))))))))))))))))))))

theorem all_original_selected_source_valid : ∀ i : Fin 1510, SelectedSourceValid i := by
  intro i
  obtain ⟨b,k,h⟩ := source_block_complete i
  rw [←h]
  exact all_original_selected_source_blocks b k
#print axioms all_original_selected_source_valid
end
end TanukiP63.Support.ThreeFinite
