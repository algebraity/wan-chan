import P_6_2.output_graph_branch_cover_verification.Case0197Lookup
namespace TanukiP62.OutputGraphBranchCover.AcceptedCase0197
open PayloadRows
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem block_00000 : blockCheck caseLookup 0 Case0197.rowBlock00000=true := by decide +kernel
#print axioms block_00000
end TanukiP62.OutputGraphBranchCover.AcceptedCase0197
