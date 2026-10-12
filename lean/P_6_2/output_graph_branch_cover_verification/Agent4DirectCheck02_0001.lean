import P_6_2.output_graph_branch_cover_verification.Agent4DirectInterface
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_check_02_0001 : directBlockCheck 2 64 64=true := by decide +kernel
#print axioms direct_check_02_0001
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
