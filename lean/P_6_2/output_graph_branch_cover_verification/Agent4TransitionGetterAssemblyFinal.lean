import P_6_2.output_graph_branch_cover_verification.Agent4Transition0000
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0001
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0002
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0003
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0004
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0005
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0006
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0007
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0008
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0009
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0010
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0011
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0012
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0013
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0014
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0015
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0016
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0017
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0018
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0019
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0020
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0021
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0022
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0023
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0024
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0025
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0026
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0027
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0028
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0029
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0030
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0031
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0032
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0033
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0034
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0035
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0036
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0037
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0038
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0039
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0040
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0041
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0042
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0043
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0044
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0045
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0046
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0047
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0048
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0049
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0050
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0051
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0052
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0053
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0054
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0055
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0056
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0057
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0058
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0059
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0060
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0061
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0062
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0063
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0064
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0065
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0066
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0067
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0068
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0069
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0070
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0071
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0072
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0073
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0074
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0075
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0076
import P_6_2.output_graph_branch_cover_verification.Agent4Transition0077
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.SplitIfs
namespace TanukiP62.OutputGraphBranchCover.Agent4TransitionCertificates
open ConcreteNumeric Chunked BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_transition_blocks (b : Fin 78) : transitionBlockCheck (spanTransitionBlock b.val)=true := by
  fin_cases b
  · exact block0000
  · exact block0001
  · exact block0002
  · exact block0003
  · exact block0004
  · exact block0005
  · exact block0006
  · exact block0007
  · exact block0008
  · exact block0009
  · exact block0010
  · exact block0011
  · exact block0012
  · exact block0013
  · exact block0014
  · exact block0015
  · exact block0016
  · exact block0017
  · exact block0018
  · exact block0019
  · exact block0020
  · exact block0021
  · exact block0022
  · exact block0023
  · exact block0024
  · exact block0025
  · exact block0026
  · exact block0027
  · exact block0028
  · exact block0029
  · exact block0030
  · exact block0031
  · exact block0032
  · exact block0033
  · exact block0034
  · exact block0035
  · exact block0036
  · exact block0037
  · exact block0038
  · exact block0039
  · exact block0040
  · exact block0041
  · exact block0042
  · exact block0043
  · exact block0044
  · exact block0045
  · exact block0046
  · exact block0047
  · exact block0048
  · exact block0049
  · exact block0050
  · exact block0051
  · exact block0052
  · exact block0053
  · exact block0054
  · exact block0055
  · exact block0056
  · exact block0057
  · exact block0058
  · exact block0059
  · exact block0060
  · exact block0061
  · exact block0062
  · exact block0063
  · exact block0064
  · exact block0065
  · exact block0066
  · exact block0067
  · exact block0068
  · exact block0069
  · exact block0070
  · exact block0071
  · exact block0072
  · exact block0073
  · exact block0074
  · exact block0075
  · exact block0076
  · exact block0077

theorem transition_block_size (b : Fin 78) :
    (spanTransitionBlock b.val).size = if b.val<77 then 256 else 244 := by
  fin_cases b <;> rfl

theorem transition_block_getter (ts : Array (Nat × Nat × Nat))
    (hc : transitionBlockCheck ts=true) (r : Nat) (hr : r<ts.size) :
    transitionCheck (ts.getD r default)=true := by
  have hm : ts.toList[r] ∈ ts.toList := List.getElem_mem (by simpa using hr)
  have h := transition_block_checks ts hc _ hm
  rw [← Array.getElem_eq_getD (xs:=ts) (i:=r) (h:=hr) default]
  simpa only [Array.getElem_toList] using h

theorem transition_getter_checked (i : Nat) (hi : i<19956) :
    transitionCheck (getSpanTransition i)=true := by
  let b : Fin 78 := ⟨i/256,by omega⟩
  have hs := transition_block_size b
  have hr : i%256<(spanTransitionBlock b.val).size := by
    rw [hs]
    dsimp only [b]
    split_ifs <;> omega
  change transitionCheck ((spanTransitionBlock (i/256)).getD (i%256) default)=true
  exact transition_block_getter _ (all_transition_blocks b) _ hr

theorem transition_getter_meaning (i : Nat) (hi : i<19956) :
    (getSpanTransition i).1<3406 ∧ (getSpanTransition i).2.1<256 ∧
    (getSpanTransition i).2.2<3406 ∧
    getProjectedSpan (getSpanTransition i).2.2=
      getProjectedSpan (getSpanTransition i).1 |||
        translate (maskWord (getSpanTransition i).2.1) (getProjectedSpan (getSpanTransition i).1) := by
  simpa only [transitionCheck,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,and_assoc]
    using transition_getter_checked i hi

#print axioms all_transition_blocks
#print axioms transition_block_size
#print axioms transition_block_getter
#print axioms transition_getter_checked
#print axioms transition_getter_meaning
end TanukiP62.OutputGraphBranchCover.Agent4TransitionCertificates
