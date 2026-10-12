import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite00
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite01
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite02
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite03
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite04
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite05
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite06
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite07
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite08
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite09
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite10
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite11
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite12
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite13
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite14
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite15
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite16
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite17
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite18
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite19
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite20
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite21
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite22
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite23
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite24
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite25
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite26
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite27
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite28
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite29
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite30
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite31
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite32
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite33
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite34
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite35
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite36
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite37
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite38
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite39
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite40
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite41
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite42
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite43
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite44
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite45
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite46
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite47
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite48
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite49
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite50
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite51
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite52
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite53
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite54
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite55
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite56
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite57
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite58
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite59
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite60
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite61
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite62
import P_6_2.output_graph_branch_cover_verification.CommonBaseFinite63
import P_6_2.output_graph_branch_cover_verification.CommonNormalizationCheck
import P_6_2.output_graph_branch_cover_verification.CommonMaskMeanings
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_base_blocks : ∀ n : Fin 64,baseBlockCheck n.val=true := by
  intro n
  fin_cases n
  · exact base_block_00
  · exact base_block_01
  · exact base_block_02
  · exact base_block_03
  · exact base_block_04
  · exact base_block_05
  · exact base_block_06
  · exact base_block_07
  · exact base_block_08
  · exact base_block_09
  · exact base_block_10
  · exact base_block_11
  · exact base_block_12
  · exact base_block_13
  · exact base_block_14
  · exact base_block_15
  · exact base_block_16
  · exact base_block_17
  · exact base_block_18
  · exact base_block_19
  · exact base_block_20
  · exact base_block_21
  · exact base_block_22
  · exact base_block_23
  · exact base_block_24
  · exact base_block_25
  · exact base_block_26
  · exact base_block_27
  · exact base_block_28
  · exact base_block_29
  · exact base_block_30
  · exact base_block_31
  · exact base_block_32
  · exact base_block_33
  · exact base_block_34
  · exact base_block_35
  · exact base_block_36
  · exact base_block_37
  · exact base_block_38
  · exact base_block_39
  · exact base_block_40
  · exact base_block_41
  · exact base_block_42
  · exact base_block_43
  · exact base_block_44
  · exact base_block_45
  · exact base_block_46
  · exact base_block_47
  · exact base_block_48
  · exact base_block_49
  · exact base_block_50
  · exact base_block_51
  · exact base_block_52
  · exact base_block_53
  · exact base_block_54
  · exact base_block_55
  · exact base_block_56
  · exact base_block_57
  · exact base_block_58
  · exact base_block_59
  · exact base_block_60
  · exact base_block_61
  · exact base_block_62
  · exact base_block_63

theorem base_checked : BaseChecked := by
  intro v
  let n : Fin 64:=⟨v.val/32,by have := v.isLt;omega⟩
  have hb := all_base_blocks n
  have hr := (List.all_eq_true.mp hb) (v.val%32)
    (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have he : 32*(v.val/32)+v.val%32=v.val := by omega
  change baseRowCheck (32*(v.val/32)+v.val%32)=true at hr
  rwa [he] at hr

#print axioms all_base_blocks
#print axioms base_checked
end TanukiP62.OutputGraphBranchCover.CommonMasks
