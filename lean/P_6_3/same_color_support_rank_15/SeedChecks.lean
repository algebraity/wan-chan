import P_6_3.same_color_support_rank_15.SeedBlock0
import P_6_3.same_color_support_rank_15.CachedSeedBlock1
import P_6_3.same_color_support_rank_15.CachedSeedBlock2
import P_6_3.same_color_support_rank_15.CachedSeedBlock3
import P_6_3.same_color_support_rank_15.CachedSeedBlock4
import P_6_3.same_color_support_rank_15.CachedSeedBlock5
import P_6_3.same_color_support_rank_15.CachedSeedBlock6
import P_6_3.same_color_support_rank_15.CachedSeedBlock7
import P_6_3.same_color_support_rank_15.CachedSeedBlock8
import P_6_3.same_color_support_rank_15.CachedSeedBlock9
import P_6_3.same_color_support_rank_15.CachedSeedBlock10
import P_6_3.same_color_support_rank_15.CachedSeedBlock11
import P_6_3.same_color_support_rank_15.CachedSeedBlock12
import P_6_3.same_color_support_rank_15.CachedSeedBlock13
import P_6_3.same_color_support_rank_15.CachedSeedBlock14
import P_6_3.same_color_support_rank_15.CachedSeedBlock15
import P_6_3.same_color_support_rank_15.CachedSeedBlock16
import P_6_3.same_color_support_rank_15.CachedSeedBlock17
import P_6_3.same_color_support_rank_15.CachedSeedBlock18
import P_6_3.same_color_support_rank_15.CachedSeedBlock19
import P_6_3.same_color_support_rank_15.CachedSeedBlock20
import P_6_3.same_color_support_rank_15.CachedSeedBlock21
import P_6_3.same_color_support_rank_15.CachedSeedBlock22
import P_6_3.same_color_support_rank_15.CachedSeedBlock23
import P_6_3.same_color_support_rank_15.CachedSeedBlock24
import P_6_3.same_color_support_rank_15.CachedSeedBlock25
import P_6_3.same_color_support_rank_15.CachedSeedBlock26
import P_6_3.same_color_support_rank_15.CachedSeedBlock27
import P_6_3.same_color_support_rank_15.CachedSeedBlock28
import P_6_3.same_color_support_rank_15.CachedSeedBlock29
import P_6_3.same_color_support_rank_15.CachedSeedBlock30
import P_6_3.same_color_support_rank_15.CachedSeedBlock31
import P_6_3.same_color_support_rank_15.CachedSeedBlock32
import P_6_3.same_color_support_rank_15.CachedSeedBlock33
import P_6_3.same_color_support_rank_15.CachedSeedBlock34
import P_6_3.same_color_support_rank_15.CachedSeedBlock35
import P_6_3.same_color_support_rank_15.CachedSeedBlock36
import P_6_3.same_color_support_rank_15.CachedSeedBlock37
import P_6_3.same_color_support_rank_15.CachedSeedBlock38
import P_6_3.same_color_support_rank_15.CachedSeedBlock39
import P_6_3.same_color_support_rank_15.CachedSeedBlock40
import P_6_3.same_color_support_rank_15.CachedSeedBlock41
import P_6_3.same_color_support_rank_15.CachedSeedBlock42
import P_6_3.same_color_support_rank_15.CachedSeedBlock43
import P_6_3.same_color_support_rank_15.CachedSeedBlock44
import P_6_3.same_color_support_rank_15.CachedSeedBlock45
import P_6_3.same_color_support_rank_15.CachedSeedBlock46
import P_6_3.same_color_support_rank_15.CachedSeedBlock47
import P_6_3.same_color_support_rank_15.CachedSeedBlock48
import P_6_3.same_color_support_rank_15.CachedSeedBlock49
import P_6_3.same_color_support_rank_15.CachedSeedBlock50
import P_6_3.same_color_support_rank_15.CachedSeedBlock51
import P_6_3.same_color_support_rank_15.CachedSeedBlock52
import P_6_3.same_color_support_rank_15.CachedSeedBlock53
import P_6_3.same_color_support_rank_15.CachedSeedBlock54
import P_6_3.same_color_support_rank_15.CachedSeedBlock55
import P_6_3.same_color_support_rank_15.CachedSeedBlock56
import P_6_3.same_color_support_rank_15.CachedSeedBlock57
import P_6_3.same_color_support_rank_15.CachedSeedBlock58
import P_6_3.same_color_support_rank_15.CachedSeedBlock59
import P_6_3.same_color_support_rank_15.CachedSeedBlock60
import P_6_3.same_color_support_rank_15.CachedSeedBlock61
namespace TanukiP63.Support.SameColorFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_original_seed_blocks : ∀ b : Fin 62, ∀ k : Fin 8, SeedValid (seedIndex b k) :=
  (Fin.cases seed_block_0_valid (Fin.cases original_seed_block_1_valid (Fin.cases original_seed_block_2_valid (Fin.cases original_seed_block_3_valid (Fin.cases original_seed_block_4_valid (Fin.cases original_seed_block_5_valid (Fin.cases original_seed_block_6_valid (Fin.cases original_seed_block_7_valid (Fin.cases original_seed_block_8_valid (Fin.cases original_seed_block_9_valid (Fin.cases original_seed_block_10_valid (Fin.cases original_seed_block_11_valid (Fin.cases original_seed_block_12_valid (Fin.cases original_seed_block_13_valid (Fin.cases original_seed_block_14_valid (Fin.cases original_seed_block_15_valid (Fin.cases original_seed_block_16_valid (Fin.cases original_seed_block_17_valid (Fin.cases original_seed_block_18_valid (Fin.cases original_seed_block_19_valid (Fin.cases original_seed_block_20_valid (Fin.cases original_seed_block_21_valid (Fin.cases original_seed_block_22_valid (Fin.cases original_seed_block_23_valid (Fin.cases original_seed_block_24_valid (Fin.cases original_seed_block_25_valid (Fin.cases original_seed_block_26_valid (Fin.cases original_seed_block_27_valid (Fin.cases original_seed_block_28_valid (Fin.cases original_seed_block_29_valid (Fin.cases original_seed_block_30_valid (Fin.cases original_seed_block_31_valid (Fin.cases original_seed_block_32_valid (Fin.cases original_seed_block_33_valid (Fin.cases original_seed_block_34_valid (Fin.cases original_seed_block_35_valid (Fin.cases original_seed_block_36_valid (Fin.cases original_seed_block_37_valid (Fin.cases original_seed_block_38_valid (Fin.cases original_seed_block_39_valid (Fin.cases original_seed_block_40_valid (Fin.cases original_seed_block_41_valid (Fin.cases original_seed_block_42_valid (Fin.cases original_seed_block_43_valid (Fin.cases original_seed_block_44_valid (Fin.cases original_seed_block_45_valid (Fin.cases original_seed_block_46_valid (Fin.cases original_seed_block_47_valid (Fin.cases original_seed_block_48_valid (Fin.cases original_seed_block_49_valid (Fin.cases original_seed_block_50_valid (Fin.cases original_seed_block_51_valid (Fin.cases original_seed_block_52_valid (Fin.cases original_seed_block_53_valid (Fin.cases original_seed_block_54_valid (Fin.cases original_seed_block_55_valid (Fin.cases original_seed_block_56_valid (Fin.cases original_seed_block_57_valid (Fin.cases original_seed_block_58_valid (Fin.cases original_seed_block_59_valid (Fin.cases original_seed_block_60_valid (Fin.cases original_seed_block_61_valid (fun i : Fin 0 => Fin.elim0 i)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem all_original_seed_valid : ∀ i : Fin 492, SeedValid i := by
  intro i
  obtain ⟨b,k,h⟩ := seed_block_complete i
  rw [←h]
  exact all_original_seed_blocks b k
#print axioms all_original_seed_valid
end
end TanukiP63.Support.SameColorFinite
