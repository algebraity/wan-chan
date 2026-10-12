import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck00
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck01
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck02
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck03
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck04
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck05
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck06
import P_6_2.output_graph_branch_cover_verification.FixedMaskFastCheck07
import P_6_2.output_graph_branch_cover_verification.CommonBaseAccepted
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
open OutputGraphSymmetry BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem all_fixed_getter_blocks (b : Fin 64) : fixedGetterBlockCheck b.val=true := by
  fin_cases b
  · exact fixed_getter_check_00
  · exact fixed_getter_check_01
  · exact fixed_getter_check_02
  · exact fixed_getter_check_03
  · exact fixed_getter_check_04
  · exact fixed_getter_check_05
  · exact fixed_getter_check_06
  · exact fixed_getter_check_07
  · exact fixed_getter_check_08
  · exact fixed_getter_check_09
  · exact fixed_getter_check_10
  · exact fixed_getter_check_11
  · exact fixed_getter_check_12
  · exact fixed_getter_check_13
  · exact fixed_getter_check_14
  · exact fixed_getter_check_15
  · exact fixed_getter_check_16
  · exact fixed_getter_check_17
  · exact fixed_getter_check_18
  · exact fixed_getter_check_19
  · exact fixed_getter_check_20
  · exact fixed_getter_check_21
  · exact fixed_getter_check_22
  · exact fixed_getter_check_23
  · exact fixed_getter_check_24
  · exact fixed_getter_check_25
  · exact fixed_getter_check_26
  · exact fixed_getter_check_27
  · exact fixed_getter_check_28
  · exact fixed_getter_check_29
  · exact fixed_getter_check_30
  · exact fixed_getter_check_31
  · exact fixed_getter_check_32
  · exact fixed_getter_check_33
  · exact fixed_getter_check_34
  · exact fixed_getter_check_35
  · exact fixed_getter_check_36
  · exact fixed_getter_check_37
  · exact fixed_getter_check_38
  · exact fixed_getter_check_39
  · exact fixed_getter_check_40
  · exact fixed_getter_check_41
  · exact fixed_getter_check_42
  · exact fixed_getter_check_43
  · exact fixed_getter_check_44
  · exact fixed_getter_check_45
  · exact fixed_getter_check_46
  · exact fixed_getter_check_47
  · exact fixed_getter_check_48
  · exact fixed_getter_check_49
  · exact fixed_getter_check_50
  · exact fixed_getter_check_51
  · exact fixed_getter_check_52
  · exact fixed_getter_check_53
  · exact fixed_getter_check_54
  · exact fixed_getter_check_55
  · exact fixed_getter_check_56
  · exact fixed_getter_check_57
  · exact fixed_getter_check_58
  · exact fixed_getter_check_59
  · exact fixed_getter_check_60
  · exact fixed_getter_check_61
  · exact fixed_getter_check_62
  · exact fixed_getter_check_63
theorem fixed_mask_fast_eq (v : Fin 2048) : getFixedMaskFast v.val=fixedMasks[v.val]! := by
  let b : Fin 64 := ⟨v.val/32,by have := v.isLt;omega⟩
  have hb := all_fixed_getter_blocks b
  have hr := (List.all_eq_true.mp hb) (v.val%32)
    (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have he : 32*(v.val/32)+v.val%32=v.val := by omega
  change (getFixedMaskFast (32*(v.val/32)+v.val%32)==fixedMasks[32*(v.val/32)+v.val%32]!)=true at hr
  rw [he] at hr
  exact beq_iff_eq.mp hr
theorem fixed_mask_fast_mem (g : Fin 6) (v : Fin 2048) :
    mem (getFixedMaskFast v.val) g.val ↔ wordAction g v=v := by
  rw [fixed_mask_fast_eq v]
  exact checked_fixed_mem base_checked g v
#print axioms all_fixed_getter_blocks
#print axioms fixed_mask_fast_eq
#print axioms fixed_mask_fast_mem
end TanukiP62.OutputGraphBranchCover.CommonMasks
