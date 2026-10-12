import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck13_0000
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_13_0000 (b : Nat) (hlo : 0≤b) (hhi : b<1) :
    directBlockCheck 13 (64*b) (min 64 (63-64*b))=true := by
  have he : b=0 := by omega
  subst b
  exact direct_check_13_0000
#print axioms direct_dispatch_13_0000
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
