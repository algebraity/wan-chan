import P_6_2.output_graph_branch_cover_verification.NatRows
import P_6_2.output_graph_branch_cover_verification.CommonMaskData
import P_6_2.output_graph_branch_cover_verification.DescriptorChunks
import P_6_2.output_graph_branch_cover_verification.SpanTransitionChunks
import P_6_2.output_graph_branch_cover_verification.Case0000
namespace TanukiP62.OutputGraphBranchCover.ConcreteNumeric
open Chunked CommonMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def pilotLookup : BranchLookup where
  nodeCount := Case0000.nodeCount
  spanCount := 3406
  descriptorCount := 122816
  transitionCount := 19956
  node := Case0000.getNode
  spanIndex := Case0000.getSpanIndex
  stabilizerMask := Case0000.getStabilizerMask
  descriptorRef := Case0000.getDescriptorRef
  transitionRefs := Case0000.getTransitionRefs
  weight := Case0000.getWeight
  descriptor := getDescriptor
  transition := getSpanTransition
  fixedMask := fun v => fixedMasks[v]!

def allPilotRowsCheck : Bool := (List.range pilotLookup.nodeCount).all (rowCheck pilotLookup)
def pilotRootCheck : Bool :=
  decide (Case0000.rootIndex < pilotLookup.nodeCount) &&
  ((pilotLookup.node Case0000.rootIndex).depth==0) &&
  ((pilotLookup.node Case0000.rootIndex).packedPrefix==0) &&
  (pilotLookup.spanIndex Case0000.rootIndex==0) &&
  (pilotLookup.stabilizerMask Case0000.rootIndex==63)

theorem all_pilot_rows_check : allPilotRowsCheck=true := by decide +kernel
theorem pilot_root_check : pilotRootCheck=true := by decide +kernel

theorem pilot_row_checked (i : Nat) (hi : i<pilotLookup.nodeCount) : rowCheck pilotLookup i=true := by
  exact (List.all_eq_true.mp all_pilot_rows_check) i (List.mem_range.mpr hi)

#print axioms all_pilot_rows_check
#print axioms pilot_root_check
#print axioms pilot_row_checked
end TanukiP62.OutputGraphBranchCover.ConcreteNumeric
