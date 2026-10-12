import P_6_2.output_graph_branch_cover_verification.Case0285Lookup
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0285
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem block_00000 : blockCheck caseLookup 0 Case0285.rowBlock00000=true := by decide +kernel
#print axioms block_00000
theorem block_00001 : blockCheck caseLookup 64 Case0285.rowBlock00001=true := by decide +kernel
#print axioms block_00001
theorem block_00002 : blockCheck caseLookup 128 Case0285.rowBlock00002=true := by decide +kernel
#print axioms block_00002
theorem block_00003 : blockCheck caseLookup 192 Case0285.rowBlock00003=true := by decide +kernel
#print axioms block_00003
end TanukiP62.OutputGraphBranchCover.AcceptedCase0285
