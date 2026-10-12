import P_6_2.output_graph_branch_cover_verification.CommonBaseDefinitions
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem base_block_04 : baseBlockCheck 4=true := by decide +kernel
#print axioms base_block_04
end TanukiP62.OutputGraphBranchCover.CommonMasks
