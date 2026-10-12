import P_6_2.output_graph_branch_cover_verification.CaseLookup
import P_6_2.output_graph_branch_cover_verification.Case0252
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0252
open ConcreteNumeric PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def caseLookup : BranchLookup := makeCaseLookup Case0252.nodeCount Case0252.getRow Case0252.getWeight
theorem parent_binding (i : Nat) : ParentBinding caseLookup i (getRowFromBlocks Case0252.rowBlock i) :=
  make_case_parent_binding _ _ _ i
theorem block_sizes_check : blockSizesCheck caseLookup.nodeCount Case0252.rowBlock=true := by decide +kernel
theorem root_bound : Case0252.rootIndex<caseLookup.nodeCount := by decide +kernel
theorem root_depth : (caseLookup.node Case0252.rootIndex).depth=0 := by decide +kernel
theorem root_prefix : (caseLookup.node Case0252.rootIndex).packedPrefix=0 := by decide +kernel
theorem root_span : caseLookup.spanIndex Case0252.rootIndex=0 := by decide +kernel
theorem root_stabilizer : caseLookup.stabilizerMask Case0252.rootIndex=63 := by decide +kernel
#print axioms block_sizes_check
#print axioms root_bound
#print axioms root_depth
#print axioms root_prefix
#print axioms root_span
#print axioms root_stabilizer
end TanukiP62.OutputGraphBranchCover.AcceptedCase0252
