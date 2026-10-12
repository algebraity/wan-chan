import P_6_2.output_graph_branch_cover_verification.CommonBaseDefinitions
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem normalization_check : normalizationCheck=true := by decide +kernel
#print axioms normalization_check
end TanukiP62.OutputGraphBranchCover.CommonMasks
