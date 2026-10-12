import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck12_0000
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck12_0001
import P_6_2.output_graph_branch_cover_verification.Agent4DirectCheck12_0002
namespace TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem direct_dispatch_12_0000 (b : Nat) (hlo : 0≤b) (hhi : b<3) :
    directBlockCheck 12 (64*b) (min 64 (191-64*b))=true := by
  by_cases h0_3 : b<1
  ·
    have he : b=0 := by omega
    subst b
    exact direct_check_12_0000
  ·
    by_cases h1_3 : b<2
    ·
      have he : b=1 := by omega
      subst b
      exact direct_check_12_0001
    ·
      have he : b=2 := by omega
      subst b
      exact direct_check_12_0002
#print axioms direct_dispatch_12_0000
end TanukiP62.OutputGraphBranchCover.Agent4DirectCertificates
