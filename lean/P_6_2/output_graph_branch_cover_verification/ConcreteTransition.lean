import P_6_2.output_graph_branch_cover_verification.NatDescriptors
import P_6_2.output_graph_branch_cover_verification.SpanPoolChunks
import P_6_2.output_graph_branch_cover_verification.SpanTransitionChunks
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open BitMasks Chunked
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def transitionCheck (t : Nat × Nat × Nat) : Bool :=
  decide (t.1 < 3406) && decide (t.2.1 < 256) && decide (t.2.2 < 3406) &&
    (getProjectedSpan t.2.2 ==
      (getProjectedSpan t.1 ||| translate (maskWord t.2.1) (getProjectedSpan t.1)))
def transitionBlockCheck (ts : Array (Nat × Nat × Nat)) : Bool := ts.toList.all transitionCheck

theorem transition_block_checks (ts : Array (Nat × Nat × Nat)) (h : transitionBlockCheck ts=true) :
    ∀ t ∈ ts.toList,transitionCheck t=true := by
  simpa only [transitionBlockCheck,List.all_eq_true] using h
#print axioms transition_block_checks
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
